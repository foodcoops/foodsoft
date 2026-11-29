require_relative '../spec_helper'

describe BankGatewayConnector do
  subject(:connector) { described_class.new gateway }

  let(:gateway) { create(:bank_gateway, url: 'https://bankproxy.example.com', authorization: 'Basic dGVzdDp0ZXN0') }

  # validate_result is private: nothing outside the connector may fetch a url it
  # picked itself. The rules it enforces are worth pinning directly, so this goes
  # through the object rather than widening its interface.
  def validate(value, url: nil)
    target = url ? described_class.new(create(:bank_gateway, url: url)) : connector
    target.send :validate_result, value
  end

  describe '#validate_result' do
    # The reference comes back from the gateway, so it is the one place where a
    # value we did not choose decides which url we fetch with the gateway's own
    # credentials. Everything but a plain path on this host has to be refused.
    it 'accepts a plain path reference' do
      expect(validate('/result/abc123')).to eq '/result/abc123'
    end

    it 'accepts a multi-segment path with the characters a token can carry' do
      expect(validate('/result/abc-def_1.2:3')).to eq '/result/abc-def_1.2:3'
    end

    [
      ['//evil.example.com/x', 'a protocol-relative url would switch host'],
      ['http://evil.example.com/y', 'an absolute url would leave the gateway'],
      ['https://bankproxy.example.com.evil.example.com/z', 'a lookalike host'],
      ['', 'nothing at all'],
      ['result/abc', 'no leading slash'],
      ['/result/x?target=//evil.example.com', 'a query is a second target'],
      ['/result/x#frag', 'a fragment'],
      ['/a//b', 'consecutive slashes'],
      ['/../etc/passwd', 'a parent path segment'],
      ['/result/../admin', 'a parent path segment mid-path'],
      ['/result/./x', 'a self path segment'],
      ['/result/x y', 'a space'],
      ["/result/x\nHost: evil", 'a newline, which would start a second request'],
      ['/*', 'a wildcard']
    ].each do |value, why|
      it "refuses #{value.inspect} (#{why})" do
        expect { validate(value) }.to raise_error BankGatewayConnector::Error
      end
    end

    context 'when the gateway url carries a base path' do
      let(:base) { 'https://bankproxy.example.com/gateway' }

      it 'resolves a relative reference against that base' do
        expect(validate('/result/abc', url: base)).to eq '/gateway/result/abc'
      end

      it 'does not double the base when the reference already includes it' do
        expect(validate('/gateway/result/abc', url: base)).to eq '/gateway/result/abc'
      end

      it 'still refuses another host' do
        expect { validate('//evil.example.com/x', url: base) }
          .to raise_error BankGatewayConnector::Error
      end
    end
  end

  describe '#import_from_date' do
    # dateFrom: nil is the bank's cue to return the whole history, so an account
    # that has never been imported has to get a bound rather than none.
    it 'bounds a first import instead of asking for everything' do
      account = double(last_transaction_date: nil, import_start_date: nil)

      expect(connector.send(:import_from_date, account)).to eq (Date.current - 12.months).beginning_of_month
    end

    it 'rounds the default window to the start of a month' do
      date = connector.send(:import_from_date, double(last_transaction_date: nil, import_start_date: nil))

      expect(date.day).to eq 1
    end

    # The point of the admin field: an account whose real history starts earlier
    # or later than the default can be aimed at that date.
    it 'uses the starting date set in admin when nothing has been imported' do
      account = double(last_transaction_date: nil, import_start_date: Date.new(2019, 5, 1))

      expect(connector.send(:import_from_date, account)).to eq Date.new(2019, 5, 1)
    end

    # An already-populated account knows its own place; a starting date left over
    # from before must not drag the window back through rows we hold already.
    it 'prefers the newest imported date over a starting date' do
      account = double(last_transaction_date: Date.new(2026, 6, 15), import_start_date: Date.new(2019, 5, 1))

      expect(connector.send(:import_from_date, account)).to eq Date.new(2026, 6, 15)
    end

    it 'uses the newest date we already hold once anything has been imported' do
      account = double(last_transaction_date: Date.new(2026, 6, 15), import_start_date: nil)

      expect(connector.send(:import_from_date, account)).to eq Date.new(2026, 6, 15)
    end
  end

  describe '#reference_continuation_point' do
    it 'sends a bank entry reference as the bank gave it' do
      account = double(import_continuation_point: 'E1')

      expect(connector.send(:reference_continuation_point, account)).to eq 'E1'
    end

    # A starting date belongs to its own column, so whatever lands here is the
    # bank's reference and can be sent verbatim.
    it 'sends the reference without reformatting it' do
      account = double(import_continuation_point: '  0045  ')

      expect(connector.send(:reference_continuation_point, account)).to eq '0045'
    end

    it 'sends nothing when the account has no continuation point' do
      expect(connector.send(:reference_continuation_point, double(import_continuation_point: nil))).to be_nil
      expect(connector.send(:reference_continuation_point, double(import_continuation_point: '  '))).to be_nil
    end
  end

  describe '#pay_and_import_url' do
    # Building the post path from the gateway url turned a host-only url into
    # '//', which the bankproxy has no route for -- it came back as a 405 on a
    # method it does serve at '/'. Pinning the root so that cannot come back.
    it 'posts to the root of the gateway host, not to a path built from the url' do
      # Stubbed on the class, not on Net::HTTP instances: http_request goes through
      # Net::HTTP.start, which constructs its own object, so an instance stub is never
      # reached and the example ends up looking bankproxy.example.com up for real.
      http = double('http')
      allow(Net::HTTP).to receive(:start) do |_host, _port, _opts, &block|
        block.call(http)
      end

      # Built the way the real response behaves: #header returns the response itself
      # and lookup is case-insensitive, so a plain hash keyed on 'location' would not
      # answer res.header['Location'] -- the very thing pay_and_import_url reads -- and
      # the connector would correctly report that no redirect came back.
      response = double('response', code: '302', message: 'Found')
      allow(response).to receive(:header).and_return(response)
      allow(response).to receive(:[]).with('Location').and_return(['https://bank.example/redirect'])

      # There is no 'X-Redirect-To' header anywhere in this codebase or upstream: the
      # place to come back to travels in the JSON body as callbackUri, which is what
      # this pins. Asserting a header instead would have had us invent one.
      expect(http).to receive(:post) do |path, body, headers|
        expect(path).to eq '/'
        expect(headers['Content-Type']).to eq 'application/json'
        expect(headers['Authorization']).to eq gateway.authorization
        expect(JSON.parse(body, symbolize_names: true)[:callbackUri]).to eq 'https://coop/callback'
        response
      end

      connector.pay_and_import_url('https://coop/callback', nil, nil)
    end
  end
end
