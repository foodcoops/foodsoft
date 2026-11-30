class BankGatewayConnector
  # Raised for anything that must not reach the bank or the user as-is: the
  # message is shown to whoever started the action.
  class Error < StandardError; end

  def initialize(bank_gateway)
    @bank_gateway = bank_gateway
  end

  def import_unattended
    res = http_post nil, nil, nil, false
    handle_result res.body
  end

  # Asks the gateway for a url the user is redirected to.
  #
  # The callback url carries a single-use token, so only a redirect that follows
  # a request made here comes back to us.
  def pay_and_import_url(callback_uri, user, payments, reconfigure: false)
    res = http_post callback_uri, user, payments, reconfigure
    location = res.header['Location']
    raise Error, I18n.t('bank_gateway_connector.no_location') if location.blank?

    location
  end

  # Fetches the transactions a gateway just referred us back to.
  #
  # @param callback [BankGatewayCallback] already consumed single-use token
  # @param result [String] reference the gateway handed back
  # @return [Array(Integer, BankGatewayCallback)] number of transactions and the
  #   callback record, which the caller uses to settle pending payments
  def handle_callback(callback:, result:)
    res = http_get validate_result(result), callback
    [handle_result(res.body, callback), callback]
  end

  # The gateway hands back a reference, not a url we chose, and the transactions
  # it points at end up in our books, so it decides which url we fetch with the
  # gateway's own credentials. It has to be a plain path on the host we talk to:
  # anything else is somebody else's server, or another path we never asked for.
  #
  # So it is matched against an allow-list rather than a deny-list -- anything not
  # listed is refused, which is the only posture that holds against the variants
  # of protocol-relative and absolute url that a string check keeps missing.
  # Concretely rejected: '//evil.com/x' (carries its own host, which Net::HTTP
  # would honour), 'http://evil.com/y' (leaves the host entirely), 'result/abc'
  # (no leading slash, so the request line would be origin-form for a path we
  # never asked for), and any '?', '#' or '//'. Real gateway references are token
  # paths, so none of that costs us a legitimate case.
  #
  # A segment of '.' or '..' is refused as well: the character class allows dots,
  # so without that '/..' would pass the pattern and then climb out of the
  # gateway's base path when joined.
  # A path of segments built from characters that can legitimately appear in a
  # URI path. '*' and the percent sign have to stay: the reference is only ever a
  # path on this host, and bank identifiers are opaque -- a transactionId containing
  # '*' or an encoded segment is plausible, and refusing them would break a fetch
  # the gateway really offered.
  RESULT_REFERENCE = %r{\A(/[A-Za-z0-9._~!$&'()*+,;=:@%\-]+)+\z}

  private

  def validate_result(result)
    result = result.to_s
    # What a segment may not be, rather than what it may contain: the path is
    # always sent to the gateway host, so the dangerous shapes are the ones a server
    # resolves against itself -- a parent traversal, and a bare '*' that some
    # backends read as a wildcard route instead of a literal name.
    unsafe = ->(segment) { ['.', '..', '*'].include?(segment) || segment.match?(/\A%2e|%2e%2e\z/i) }
    raise Error, I18n.t('bank_gateway_connector.invalid_result_url') unless result.match?(RESULT_REFERENCE) && result.split('/').none? { |segment| unsafe.call(segment) }

    # A reference handed back by a gateway whose url carries a base path is
    # relative to that base; one from a host-only url is already the full path.
    # Joining blindly turns '/result/x' into '/gateway/result/x', and one that
    # already includes the base into '/gateway/gateway/result/x'.
    base = result_uri.path.to_s
    if base.empty? || base == '/' || result.start_with?(base + '/')
      # Nothing to prepend -- either the gateway has no base path, or the
      # reference already carries it.
      result
    else
      File.join base, result
    end
  rescue Error
    raise
  rescue StandardError
    raise Error, I18n.t('bank_gateway_connector.invalid_result_url')
  end

  # Base path of the gateway, so a reference has to sit below it.
  def result_uri
    @result_uri ||= URI.parse(@bank_gateway.url)
  rescue URI::InvalidURIError
    raise Error, I18n.t('bank_gateway_connector.invalid_gateway_url')
  end

  def handle_result(content, callback = nil)
    return nil if content.blank?

    ret = 0
    unknown = []

    data = JSON.parse content, symbolize_names: true

    result = data.fetch(:result, [])
    allowed = allowed_ibans callback
    result.each do |t|
      iban = t.fetch(:account, {}).fetch(:iban)

      ba = BankAccount.find_by iban: iban
      # The account has to be one of this gateway's: a transaction for any other
      # account is somebody else's money moving through our books.
      if ba.nil? || !gateway_account?(ba)
        unknown << iban
        next
      end
      next if allowed&.exclude?(iban)

      baii = BankAccountInformationImporter.new(ba)
      ret += baii.import_data! t
    end

    Rails.logger.warn "Bank gateway '#{@bank_gateway.name}': imported transactions for unknown IBANs: #{unknown.uniq.join(', ')}" if unknown.any?

    ret
  end

  # Whether this account belongs to the gateway we are talking to.
  def gateway_account?(bank_account)
    bank_account.bank_gateway_id == @bank_gateway.id
  end

  # The IBANs this callback was issued for, when it belongs to one account.
  def allowed_ibans(callback)
    return nil if callback.nil?

    if callback.bank_account
      [callback.bank_account.iban]
    else
      @bank_gateway.bank_accounts.map(&:iban)
    end
  end

  def http_post(callback_uri, user, payments, reconfigure)
    data = {
      accounts: @bank_gateway.bank_accounts.map do |ba|
        {
          iban: ba.iban,
          dateFrom: import_from_date(ba),
          dateTo: '9999-12-31',
          # An entry reference is the bank's own bookmark, not something we
          # invent: a starting date lives in its own column, so a date never ends up
          # here.
          entryReferenceFrom: reference_continuation_point(ba)
        }
      end
    }
    data[:callbackUri] = callback_uri if callback_uri
    data[:payments] = payments if payments
    data[:user] = user&.id.to_s if user.present?
    data[:reconfigure] = true if reconfigure

    # Always the root of the gateway host, as before. The gateway url is a base
    # address, not a request path, and appending it produced '//': a route the
    # bankproxy does not have, which came back as a 405 on a method it does serve
    # at '/'.
    http_request { |http| http.post('/', data.to_json, 'Authorization' => @bank_gateway.authorization, 'Content-Type' => 'application/json') }
  end

  def http_get(path, callback = nil)
    # The credentials come from the gateway the token belongs to, which
    # consume_callback has checked against this one.
    auth = callback&.bank_gateway&.authorization || @bank_gateway.authorization
    http_request { |http| http.get path, 'Authorization' => auth }
  end

  # How far back an account with nothing configured and nothing imported yet may
  # reach. A date is sent for every account rather than none at all:
  # `dateFrom: nil` is the bank's cue to return the entire history, which is
  # thousands of rows on an account that has never been imported.
  DEFAULT_IMPORT_MONTHS = 12

  # The date an account's transactions should be requested from.
  #
  # `import_start_date` is tried rather than called: on a deployment where the
  # column has not been added yet, raising here would fail every import, including
  # the unattended one nobody asked to change.
  #
  # Order of precedence: the newest date we already hold, else the starting date
  # set in admin, else the default window. So a fresh account can be pointed at a
  # known day, and an account with data never has its window dragged back through
  # transactions we already have.
  #
  # With nothing imported yet the window starts a month early rather than on the
  # exact day, so the boundary cannot cut a statement in half.
  def import_from_date(bank_account)
    bank_account.last_transaction_date ||
      bank_account.try(:import_start_date) ||
      (Date.current - DEFAULT_IMPORT_MONTHS.months).beginning_of_month
  end

  # The bank's entry-reference bookmark, sent as-is and only when we have one.
  # A starting date is not this: it lives in its own column now, so asking the bank
  # for entries from '2019-05-01' cannot happen.
  def reference_continuation_point(bank_account)
    bank_account.import_continuation_point.to_s.strip.presence
  end

  def http_request(&)
    url = result_uri
    use_ssl = url.scheme == 'https'
    raise Error, I18n.t('bank_gateway_connector.insecure_gateway_url') unless use_ssl || Rails.env.development?

    ret = Net::HTTP.start(url.hostname, url.port, use_ssl: use_ssl, &)
    if ret.code.to_i >= 400
      message = ret.message
      begin
        details = JSON.parse(ret.body, symbolize_names: true)[:message]
      rescue StandardError
        details = ''
      end
      message = "#{message}: #{details}" if details
      raise Error, message
    end

    ret
  end
end
