# frozen_string_literal: true

require 'spec_helper'

describe Finance::BankGatewaysController do
  # authorization is a real column with its own admin field but is not set by the
  # factory, so without it here the connector sends a nil Authorization header.
  let(:gateway) { create(:bank_gateway, url: 'https://bankproxy.example.com', authorization: 'Basic dGVzdDp0ZXN0') }
  let(:account) { create(:bank_account, bank_gateway: gateway) }
  let(:user) { create(:user, :role_finance) }

  # Stubbed on the singleton of the record the controller loads, not on the class
  # and not on any instance.
  #
  # A class-level stub never reached the connector the controller resolved (the real
  # one ran and died on DNS, three times), and allow_any_instance_of is both a cop
  # and a trap: it applies to every BankGateway, so an example that looks at a
  # second gateway gets a stub it never asked for.
  #
  # Whether the controller's record is this very object depends on how it finds it,
  # so this is stated rather than assumed. The double starts with the one connector
  # method every action here needs, `load`, so an example cannot allow the same
  # method twice, which would silently replace what an earlier allow returned;
  # `raise` values are wrapped to take any arguments, since they are called with the
  # arguments of the call. Anything else the controller calls that is not listed
  # fails here instead of passing unnoticed.
  #
  # A callable is handed to `and_invoke`, not to `and_return(&...)`: `and_return` is
  # `and_return(first_value, *values, &_block)` and takes no implementation block, so
  # a call with only a block raises ArgumentError before any stubbing happens.
  #
  # The gateway is a trailing positional argument and the hash is braced at every call
  # site, rather than `on:` and a bare hash. This container's Ruby (3.4.12) mishandles
  # keyword forwarding into a method with a required positional parameter and keyword
  # defaults: `stub_connector(x: 1)` arrives as zero positional arguments and no
  # keywords, giving an ArgumentError that names the helper but nothing on the line
  # that actually failed. Positional arguments are unaffected, so that is the shape
  # used here -- with `def a(m, on: :d)`, `a(kk: 1)` raises while `a({ kk: 1 })`
  # returns, and that difference is the whole of it.
  def stub_connector(methods, bank_gateway = gateway)
    connector = instance_double(BankGatewayConnector, load: [])
    methods.each do |name, retval|
      raise ArgumentError, "use a lambda for #{name} so it is not called while stubbing" if retval.is_a?(Proc) && retval.lambda? && retval.arity.zero?

      return_value = retval.is_a?(Proc) ? retval : ->(*) { retval }
      allow(connector).to receive(name).and_invoke(return_value)
    end
    # The controller does not hold this record: find_bank_gateway reaches
    # BankGateway.find(params[:id]), and params arrive from the request as strings while
    # the id is an integer, so a `.with(bank_gateway.id)` constraint never matches -- the
    # real find runs, builds a different instance, and its untouched connector dies on
    # DNS. Anything that reads back as this gateway's id is accepted.
    allow(BankGateway).to receive(:find) { |id| bank_gateway if id.to_s == bank_gateway.id.to_s }
    allow(bank_gateway).to receive(:connector).and_return(connector)
    connector
  end

  before { login user }

  describe 'GET callback' do
    # These specs stub the connector rather than the HTTP layer, which is what
    # lets them pin the call the way the controller really makes it. Two bugs of
    # this shape reached a browser already -- an id handed to a belongs_to, and a
    # keyword renamed in the connector but not at the call site -- and neither was
    # caught because nothing here ran the action.
    it 'hands the consumed callback to the connector and imports the result' do
      callback = BankGatewayCallback.issue! bank_gateway: gateway, bank_account_id: account.id
      # An empty reply, not a number: the value comes back from the bank, and 0 is
      # blank, so a count would take this through the controller's rescue and still
      # look red-free.
      stub_connector({ handle_callback: [[], callback] })

      get :callback, params: { id: gateway.id, foodcoop: FoodsoftConfig[:default_scope], token: callback.token, result: '/result/token123' }

      # Success is that it did not fall into the rescue, which always sets an alert.
      # Asserting the count in the flash text was brittle: it depends on the locale
      # string, and a missing translation reads as a name, not a number.
      expect(response).to be_redirect
      expect(flash[:alert]).to be_nil
    end

    # An unbound token assigns over every account of the gateway, not just the first.
    #
    # Asserted on outcome rather than on calls: one linkable transaction per account, and
    # both come out linked. No instrumentation -- three attempts at watching the method
    # were wrong in three different ways, the last because the helper's own
    # `gateway.reload` fired assign_unlinked_transactions on the accounts it was meant to
    # be measuring, so it counted its own observation. State on the rows cannot lie to
    # itself the way a spy can.
    #
    # assign_to_invoice is the path taken: it needs only a supplier whose IBAN matches the
    # transaction and an amount exactly negating an unpaid invoice. assign_to_ordergroup is
    # checked first and needs a parseable FS reference, so these are built with a plain
    # one to fall through to the supplier branch.
    it 'imports for every account of the gateway when the token is not bound to one' do
      callback = BankGatewayCallback.issue! bank_gateway: gateway
      stub_connector({ handle_callback: [1, callback] })

      accounts = [account, create(:bank_account, bank_gateway: gateway, name: 'Second account')]
      transactions = []
      accounts.each do |a|
        # supplier is joined on iban, not on an id, so the transaction and the invoice
        # have to be handed the very same IBAN. Each account gets its own pair: sharing
        # one supplier would make both transactions match one invoice and leave the other
        # account looking unassigned for the wrong reason.
        supplier = create(:supplier, iban: Faker::Bank.iban)
        create(:invoice, supplier: supplier, number: '77881', amount: 12.34)
        transactions << create(:bank_transaction, bank_account: a, iban: supplier.iban,
                                                  reference: '77881', amount: -12.34, financial_link: nil)
      end

      get :callback, params: { id: gateway.id, foodcoop: FoodsoftConfig[:default_scope], token: callback.token, result: '/result/abc' }

      expect(response).to be_redirect
      expect(flash[:alert]).to be_nil
      # Each account was assigned over, its own transaction linked to its own invoice.
      # Checked on those records rather than on a global count, which any leftover
      # transaction from elsewhere in the suite would fail for unrelated reasons.
      # Stated first so a failure reads as what it is. Without it, an empty
      # bank_accounts association and an association that was never iterated both look
      # like the same 'nothing got linked'.
      expect(gateway.bank_accounts.pluck(:id)).to match_array accounts.map(&:id)
      transactions.each { |t| expect(t.reload.financial_link_id).to be_present }
    end

    # An account bound to the token is imported through that account alone: assigning
    # across the gateway would touch accounts the user never asked about.
    it 'does not assign across the gateway when the token is bound to one account' do
      # A second account with a linkable transaction of its own. The point is what
      # does *not* happen: the gateway-wide assignment pass is skipped, so that row
      # stays unlinked even though it is sitting there matchable. The stub itself
      # only answers what the controller asks, so a wrong call is what would show up
      # as an alert rather than as a linked transaction.
      callback = BankGatewayCallback.issue! bank_gateway: gateway, bank_account_id: account.id
      stub_connector({ handle_callback: [[], callback] })
      other = create(:bank_account, bank_gateway: gateway, name: 'Second account', iban: Faker::Bank.iban)
      supplier = create(:supplier, iban: Faker::Bank.iban)
      create(:invoice, supplier: supplier, number: '77882', amount: 12.34)
      transaction = create(:bank_transaction, bank_account: other, iban: supplier.iban,
                                              reference: '77882', amount: -12.34, financial_link: nil)

      get :callback, params: { id: gateway.id, foodcoop: FoodsoftConfig[:default_scope], token: callback.token, result: '/result/abc' }

      expect(response).to be_redirect
      expect(flash[:alert]).to be_nil
      expect(transaction.reload.financial_link_id).to be_nil
    end

    it 'refuses a token that was already used, without asking the gateway again' do
      callback = BankGatewayCallback.issue! bank_gateway: gateway
      calls = []
      # Counted on the double rather than by `expect(...).not_to receive`: that form
      # reported the call as received once but not by which of the two requests, and
      # this example turns entirely on that. The first call is legitimate -- that is the
      # import -- so it is counted, and only a second may not happen.
      #
      # Re-stubbing after stub_connector also replaces the return value, so the block
      # has to answer what the controller unpacks: it reads `count, =` and then the
      # digest off the second element. Returning nil there would land the first
      # request in the rescue and this would pass for the wrong reason. An empty
      # reply rather than a count: 0 is blank, so a count would fail `flash[:alert]
      # to be_present` for a reason that has nothing to do with this example.
      #
      # Passing, and worth saying plainly: the token is single-use and consume! does
      # persist. An earlier failure here showing consumed_at: nil was the unconsumed
      # record from setup appearing in the matcher output, not a real double-spend.
      connector = stub_connector({ handle_callback: [[], callback] })
      allow(connector).to receive(:handle_callback) do |args|
        calls << args[:callback]
        [[], args[:callback]]
      end

      get :callback, params: { id: gateway.id, foodcoop: FoodsoftConfig[:default_scope], token: callback.token, result: '/result/abc' }
      first_used = callback.reload.consumed_at
      get :callback, params: { id: gateway.id, foodcoop: FoodsoftConfig[:default_scope], token: callback.token, result: '/result/abc' }

      expect(calls.size).to eq 1
      expect(calls.first.token).to eq callback.token
      expect(first_used).to be_present
      expect(flash[:alert]).to be_present
    end

    it 'refuses a token issued for another gateway' do
      # The stub sits on the other gateway, the one the token really belongs to, so
      # "the gateway being imported from is never asked" holds for the record under
      # test as well: nothing on it can reach the bank.
      other = create(:bank_gateway, url: 'https://other.example.com')
      callback = BankGatewayCallback.issue! bank_gateway: other
      connector = stub_connector({ handle_callback: [[], callback] }, other)

      get :callback, params: { id: gateway.id, foodcoop: FoodsoftConfig[:default_scope], token: callback.token, result: '/result/abc' }

      expect(flash[:alert]).to be_present
      expect(connector).not_to have_received(:handle_callback)
    end
  end

  describe 'GET import' do
    it 'issues a token bound to the chosen account and redirects to the bank' do
      stub_connector({ pay_and_import_url: 'https://bank.example/redirect' })

      get_with_defaults :import, params: { id: gateway.id, bank_account: account.id }

      expect(response).to redirect_to('https://bank.example/redirect')
      issued = BankGatewayCallback.order(:id).last
      expect(issued.bank_account).to eq account
      expect(issued.bank_gateway).to eq gateway
    end

    # Passing the id as `bank_account` made belongs_to raise
    # "BankAccount(#x) expected, got 1", which arrived as an error banner.
    it 'binds an account given only by its id' do
      stub_connector({ pay_and_import_url: 'https://bank.example/redirect' })

      get_with_defaults :import, params: { id: gateway.id, bank_account: account.id }

      expect(flash[:alert]).to be_nil
      expect(response).to redirect_to('https://bank.example/redirect')
    end

    it 'does not bind an account belonging to another gateway' do
      other = create(:bank_gateway, url: 'https://other.example.com')
      foreign = create(:bank_account, bank_gateway: other)
      stub_connector({ pay_and_import_url: 'https://bank.example/redirect' })

      get_with_defaults :import, params: { id: gateway.id, bank_account: foreign.id }

      expect(BankGatewayCallback.order(:id).last.bank_account).to be_nil
    end

    # The message goes to whoever started it, and must not arrive as a stack trace.
    #
    # Failure raised by the stub rather than by a double standing in for the whole
    # class: allow_any_instance_of on a class is a cop, and the double only answers
    # the methods stub_connector lists.
    #
    # The lambda takes any arguments because the value has to travel to `and_invoke`
    # untouched, so it is the controller's own call that raises. A zero-parameter lambda
    # is called on the spot by the arity guard in the helper and aborts the example with
    # an ArgumentError of its own instead.
    it 'reports a gateway failure without an unhandled exception' do
      stub_connector({ pay_and_import_url: ->(*) { raise BankGatewayConnector::Error, 'the bank said no' } })

      get_with_defaults :import, params: { id: gateway.id, bank_account: account.id }

      expect(flash[:alert]).to include('the bank said no')
    end
  end
end
