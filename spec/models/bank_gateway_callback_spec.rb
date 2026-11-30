require_relative '../spec_helper'

describe BankGatewayCallback do
  let(:gateway) { create :bank_gateway }
  let(:account) { create :bank_account, bank_gateway: gateway }

  describe '.issue!' do
    it 'stores an unguessable token and a short expiry' do
      callback = described_class.issue! bank_gateway: gateway, bank_account: account, user: nil

      expect(callback).to be_persisted
      expect(callback.token.length).to eq 32
      expect(callback.token).to match(/\A[0-9a-zA-Z_-]{32}\z/)
      expect(callback.expires_at).to be_within(5.seconds).of(Time.now.utc + described_class::VALID_FOR)
      expect(callback.bank_account).to eq account
    end

    # The import action only has an id from params. Passing that as bank_account
    # makes belongs_to raise "BankAccount(#x) expected, got 1", which reached the
    # user as an error banner instead of an import.
    it 'accepts the account by id' do
      callback = described_class.issue! bank_gateway: gateway, bank_account_id: account.id

      expect(callback.reload.bank_account).to eq account
    end

    # An object that is already saved has an id, so this is the shape a caller
    # gets when it passes an account it fetched earlier. Handing both writers to
    # create! reset the association to the nil id, so the callback came back with
    # no account and the import covered every account of the gateway.
    it 'keeps an account that has an id' do
      callback = described_class.issue! bank_gateway: gateway, bank_account: account

      expect(callback.bank_account).to eq account
      expect(callback.reload.bank_account).to eq account
      expect(callback.bank_account_id).to eq account.id
    end

    it 'accepts a nil id, for a callback covering every account' do
      callback = described_class.issue! bank_gateway: gateway, bank_account_id: nil

      expect(callback.reload.bank_account).to be_nil
    end

    it 'refuses both forms of the account rather than guessing' do
      expect { described_class.issue! bank_gateway: gateway, bank_account: account, bank_account_id: account.id }
        .to raise_error ArgumentError
    end

    it 'never issues the same token twice' do
      tokens = Array.new(20) { described_class.issue!(bank_gateway: gateway).token }
      expect(tokens.uniq.length).to eq tokens.length
    end
  end

  describe '.consume!' do
    it 'returns the record and marks it used' do
      callback = described_class.issue! bank_gateway: gateway
      token = callback.token

      expect(described_class.consume!(token)).to eq callback
      expect(callback.reload.consumed_at).not_to be_nil
    end

    it 'refuses a token a second time' do
      callback = described_class.issue! bank_gateway: gateway

      described_class.consume! callback.token
      expect { described_class.consume!(callback.token) }
        .to raise_error described_class::InvalidCallback
    end

    it 'refuses an unknown token' do
      expect { described_class.consume!('not-a-real-token-at-all-000000') }
        .to raise_error described_class::InvalidCallback
    end

    it 'refuses an expired token' do
      callback = described_class.issue! bank_gateway: gateway
      callback.update! expires_at: 1.minute.ago

      expect { described_class.consume!(callback.token) }
        .to raise_error described_class::InvalidCallback
    end

    it 'refuses input that cannot be a token without looking it up' do
      ['', 'x', 'a' * 500, 'has spaces and/slashes'].each do |bad|
        expect { described_class.consume!(bad) }
          .to raise_error described_class::InvalidCallback
      end
    end

    it 'refuses a well formed token that was never issued' do
      expect { described_class.consume!(SecureRandom.urlsafe_base64(described_class::TOKEN_BYTES)) }
        .to raise_error described_class::InvalidCallback
    end

    it 'accepts the token as it arrives from the query string' do
      callback = described_class.issue! bank_gateway: gateway

      expect { described_class.consume!(ActiveSupport::StringInquirer.new(callback.token)) }
        .not_to raise_error
    end
  end

  describe 'invoice ids' do
    it 'round trips' do
      callback = described_class.issue! bank_gateway: gateway, invoice_ids: [3, 1, 2]

      expect(callback.reload.invoice_id_list).to eq [3, 1, 2]
    end

    it 'drops anything that is not an id' do
      callback = described_class.issue! bank_gateway: gateway, invoice_ids: [4, '7', 'drop table', nil, 2.5]

      expect(callback.reload.invoice_id_list).to match_array [4, 7]
    end

    it 'is empty when there were no invoices' do
      expect(described_class.issue!(bank_gateway: gateway).reload.invoice_id_list).to eq []
    end
  end

  describe '.digest' do
    let(:payments) do
      { sepaCreditTransferPayments: [{ creditorAccount: { iban: 'DE33000000' }, amount: '10.0' }] }
    end

    it 'is stable regardless of key order' do
      shuffled = { sepaCreditTransferPayments: [{ amount: '10.0', creditorAccount: { iban: 'DE33000000' } }] }

      expect(described_class.digest(payments)).to eq described_class.digest(shuffled)
    end

    # The digests this replaces collapsed every payload to the same value: the
    # hash was keyed by symbol but sorted via map(&:to_s), so the value lookup
    # used a string and found nil. A nested payload that contributes nothing to
    # the digest is the failure mode to watch for.
    it 'sees the nested payload, not just the top level keys' do
      expect(described_class.canonize(payments)).to include('10.0')
      expect(described_class.canonize(payments)).not_to include('=null')
    end

    it 'differs when the iban differs' do
      other = { sepaCreditTransferPayments: [{ creditorAccount: { iban: 'DE99000000' }, amount: '10.0' }] }

      expect(described_class.digest(payments)).not_to eq described_class.digest(other)
    end

    it 'differs when the amount is a different type' do
      expect(described_class.digest(payments)).not_to eq described_class.digest(payments_with_amount(10.0))
    end

    it 'does not let a colon inside a value forge a key boundary' do
      expect(described_class.digest({ 'x' => 'y:z' })).not_to eq described_class.digest({ 'x:y' => 'z' })
    end

    it 'gives equal values equal digests' do
      expect(described_class.digest(payments)).to eq described_class.digest(deep_copy(payments))
    end

    def payments_with_amount(amount)
      { sepaCreditTransferPayments: [{ creditorAccount: { iban: 'DE33000000' }, amount: amount }] }
    end

    def deep_copy(object)
      Marshal.load(Marshal.dump(object))
    end

    it 'differs when the amount differs' do
      other = { sepaCreditTransferPayments: [{ creditorAccount: { iban: 'DE33000000' }, amount: '11.0' }] }

      expect(described_class.digest(payments)).not_to eq described_class.digest(other)
    end
  end

  describe '.prune!' do
    it 'removes callbacks that have been dead for a week' do
      callback = described_class.issue! bank_gateway: gateway
      callback.update! expires_at: 8.days.ago

      expect { described_class.prune! }.to change { described_class.count }.by(-1)
    end

    it 'removes a consumed callback once it is old enough' do
      callback = described_class.issue! bank_gateway: gateway
      described_class.consume! callback.token
      callback.update! expires_at: 8.days.ago

      expect { described_class.prune! }.to change { described_class.count }.by(-1)
    end

    it 'keeps a callback that is still usable' do
      described_class.issue! bank_gateway: gateway

      expect { described_class.prune! }.not_to change { described_class.count }
    end

    it 'keeps a recently expired callback, so a payment can still be traced' do
      callback = described_class.issue! bank_gateway: gateway
      callback.update! expires_at: 2.days.ago

      expect { described_class.prune! }.not_to change { described_class.count }
    end

    it 'honours a shorter retention, so cron can be tuned per installation' do
      callback = described_class.issue! bank_gateway: gateway
      callback.update! expires_at: 2.days.ago

      expect { described_class.prune!(retain_after_expiry: 1.day) }
        .to change { described_class.count }.by(-1)
    end

    it 'never removes a callback whose expiry is still in the future' do
      callback = described_class.issue! bank_gateway: gateway

      # Aggressive retention must still not redeem a live token early.
      expect { described_class.prune!(retain_after_expiry: 1.day) }
        .not_to change { described_class.count }
      expect(callback).to be_live
    end

    it 'does not depend on columns the table lacks' do
      expect(BankGatewayCallback.column_names).to include('expires_at')
      expect { described_class.prune! }.not_to raise_error
    end
  end
end
