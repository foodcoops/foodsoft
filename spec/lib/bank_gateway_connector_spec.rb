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

  # An account as the connector sees it: the fields the import methods read, and
  # nothing else. Checked against BankAccount, so a typo or a renamed column fails
  # here rather than quietly returning nil -- with a plain double an unstubbed
  # method answers nil and every rule below would look right for the wrong reason.
  # The rest of the model is stubbed out, hence :as_null_object (a stubbed method
  # has to be allowed before it can be re-allowed with a return value).
  def connector_account(**overrides)
    attrs = { import_continuation_point: nil, last_transaction_date: nil, import_start_date: nil }.merge(overrides)
    instance_double(BankAccount, **attrs).tap do |double|
      allow(double).to receive(:as_null_object).and_return(double)
    end
  end

  describe '#import_from_date' do
    # dateFrom: nil is the bank's cue to return the whole history, so an account
    # that has never been imported has to get a bound rather than none.
    it 'bounds a first import instead of asking for everything' do
      account = connector_account

      expect(connector.send(:import_from_date, account)).to eq (Date.current - 12.months).beginning_of_month
    end

    it 'rounds the default window to the start of a month' do
      date = connector.send(:import_from_date, connector_account)

      expect(date.day).to eq 1
    end

    # The point of the admin field: an account whose real history starts earlier
    # or later than the default can be aimed at that date.
    it 'uses the starting date set in admin when nothing has been imported' do
      account = connector_account(import_start_date: Date.new(2019, 5, 1))

      expect(connector.send(:import_from_date, account)).to eq Date.new(2019, 5, 1)
    end

    # An already-populated account knows its own place; a starting date left over
    # from before must not drag the window back through rows we hold already.
    it 'prefers the newest imported date over a starting date' do
      account = connector_account(last_transaction_date: Date.new(2026, 6, 15), import_start_date: Date.new(2019, 5, 1))

      expect(connector.send(:import_from_date, account)).to eq Date.new(2026, 6, 15)
    end

    it 'uses the newest date we already hold once anything has been imported' do
      account = connector_account(last_transaction_date: Date.new(2026, 6, 15))

      expect(connector.send(:import_from_date, account)).to eq Date.new(2026, 6, 15)
    end
  end

  describe '#reference_continuation_point' do
    it 'sends a bank entry reference as the bank gave it' do
      account = connector_account(import_continuation_point: 'E1')

      expect(connector.send(:reference_continuation_point, account)).to eq 'E1'
    end

    # A starting date belongs to its own column, so whatever lands here is the
    # bank's reference and can be sent verbatim.
    it 'sends the reference without reformatting it' do
      account = connector_account(import_continuation_point: '  0045  ')

      expect(connector.send(:reference_continuation_point, account)).to eq '0045'
    end

    it 'sends nothing when the account has no continuation point' do
      expect(connector.send(:reference_continuation_point, connector_account)).to be_nil
      expect(connector.send(:reference_continuation_point, connector_account(import_continuation_point: '  ')))
        .to be_nil
    end
  end

  describe '#pay_and_import_url' do
    def http_response(code, message, location)
      # Built the way a real response behaves: #header returns the response itself
      # and lookup is case-insensitive, so a plain hash keyed on 'location' would not
      # answer res.header['Location'] -- the very thing pay_and_import_url reads -- and
      # the connector would correctly report that no redirect came back.
      response = Net::HTTPResponse.new('1.1', code, message)
      response['Location'] = location
      response
    end

    # Building the post path from the gateway url turned a host-only url into
    # '//', which the bankproxy has no route for -- it came back as a 405 on a
    # method it does serve at '/'. Pinning the root so that cannot come back.
    it 'posts to the root of the gateway host, not to a path built from the url' do
      # The transport is the seam this example is about, so it is replaced here and the
      # real connector runs above it. `Net::HTTP.start` builds its own object, so the
      # instance the block receives is one this example made -- a real Net::HTTP with
      # only its post swapped out, never reaching the network.
      http = Net::HTTP.new('bankproxy.example.com', 443)
      response = http_response('302', 'Found', 'https://bank.example/redirect')
      captured = {}
      # The connector calls `Net::HTTP.start(host, port, use_ssl: true) { |h| h.post '/',
      # body, headers }` -- one block argument, so start gets no trailing positional hash
      # while post gets three arguments and no keyword hash. rspec-mocks reads a trailing
      # Hash as keywords, so spelling either call with positionals alone
      # (`with('/', anything, anything)`) matches nothing and the real request goes out to
      # DNS. Forwarding `|*args|` sidesteps both traps; the arguments are read off
      # `captured` below, where the way they came in cannot matter.
      allow(http).to receive(:post) do |*args|
        path, body, headers = args
        captured[:path] = path
        captured[:body] = body
        captured[:headers] = headers
        response
      end
      allow(Net::HTTP).to receive(:start) { |*_args, &block| block.call(http) }

      # There is no 'X-Redirect-To' header anywhere in this codebase or upstream: the
      # place to come back to travels in the JSON body as callbackUri, which is what
      # this pins. Asserting a header instead would have had us invent one.
      #
      # The action first, the assertions after it: the post happens inside the block
      # Net::HTTP.start receives, so nothing has reached `http` until the call below has
      # been made. Verified against the object the stub hands that block rather than
      # through `with(...)`, whose trailing hash rspec-mocks reads as keywords when the
      # connector posts three positionals.
      location = connector.pay_and_import_url('https://coop/callback', nil, nil)

      expect(http).to have_received(:post)
      expect(captured[:path]).to eq '/'
      expect(captured[:headers]['Content-Type']).to eq 'application/json'
      expect(captured[:headers]['Authorization']).to eq gateway.authorization
      expect(JSON.parse(captured[:body], symbolize_names: true)[:callbackUri]).to eq 'https://coop/callback'

      expect(location).to eq 'https://bank.example/redirect'
    end
  end
end
