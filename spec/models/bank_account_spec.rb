require_relative '../spec_helper'

describe BankAccount do
  # The starting date is a real date column, so the interesting cases are the ones
  # where a submitted value cannot be read as a date -- and what happens to the
  # account then.
  describe '#import_start_date' do
    it 'is a date once saved' do
      account = create(:bank_account, import_start_date: '2019-05-01')

      expect(account.reload.import_start_date).to eq Date.new(2019, 5, 1)
    end

    it 'is empty when unset' do
      expect(build(:bank_account).import_start_date).to be_nil
    end

    # A date field can still be typed into, and a value Rails refuses to cast must
    # not pass silently: an ignored starting date leaves the account asking for
    # more transactions than anyone intended, with nothing on screen to say why.
    it 'refuses something that is not a date' do
      account = build(:bank_account, import_start_date: 'whenever')

      expect(account).not_to be_valid
      expect(account.errors[:import_start_date]).to be_present
    end

    # Measured rather than assumed: the date cast turns 'whenever' into nil, so the
    # value has to be caught from the raw submission -- checking `changes` instead
    # would see [nil, nil] exactly as if the field had been left empty.
    it 'reads as no date while still reporting what was submitted' do
      account = build(:bank_account, import_start_date: 'whenever')

      expect(account.import_start_date).to be_nil
      expect(account.read_attribute_before_type_cast(:import_start_date)).to eq 'whenever'
    end

    # Leaving the field empty is not a mistake, it is the way to say 'no starting
    # date', and the gateway then uses its own window.
    it 'accepts an empty field' do
      expect(build(:bank_account, import_start_date: '')).to be_valid
      expect(build(:bank_account, import_start_date: '   ')).to be_valid
    end

    it 'accepts nothing at all, which means fall back to the default window' do
      expect(build(:bank_account, import_start_date: '')).to be_valid
      expect(build(:bank_account, import_start_date: nil)).to be_valid
    end
  end

  # The field is new, so deployments that have the code but not the column would
  # otherwise fail on reading an account, which is the modal and every import.
  describe 'without the starting date column' do
    before do
      allow(described_class).to receive(:import_start_date_column?).and_return false
    end

    # Nothing was submitted for the missing field, so there is nothing to check.
    it 'does not try to validate a column that is not there' do
      # A persisted account, so `not_to have_received` really means 'never called':
      # on a fresh build every attribute read falls back to the type cast of the
      # default value, which would answer as a call to the method being watched.
      account = create(:bank_account, import_start_date: 'whenever')
      allow(account).to receive(:import_start_date)

      expect(account).to be_valid
      expect(account).not_to have_received(:import_start_date)
      account.valid?
    end

    # Without the fallback the whole admin page would go down on a server that
    # simply has not been migrated yet.
    it 'lets the gateway fall back to its default window' do
      account = create(:bank_account)
      gateway = create(:bank_gateway, url: 'https://bankproxy.example.com')
      account.update!(bank_gateway: gateway)

      from = gateway.connector.send(:import_from_date, account.reload)

      expect(from).to eq (Date.current - 12.months).beginning_of_month
    end
  end

  describe '#import_continuation_point' do
    # The starting date lives in its own column precisely so this one is left to
    # the bank. Editing an unrelated field of the account must not disturb it.
    it 'survives an unrelated edit to the account' do
      account = create(:bank_account, import_continuation_point: 'E1')

      account.update!(name: 'Renamed', import_start_date: '2019-05-01')

      expect(account.reload.import_continuation_point).to eq 'E1'
      expect(account.import_start_date).to eq Date.new(2019, 5, 1)
    end
  end
end
