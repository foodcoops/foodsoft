class Finance::BankGatewaysController < Finance::BaseController
  # The bank refers the user back here. Nobody is logged in at that point and no
  # CSRF token can be carried, so this action is reached without the finance
  # login. What may be done in its place is decided by consume_callback, which
  # needs a valid single-use token issued by us.
  skip_before_action :verify_authenticity_token, only: :callback
  skip_before_action :authenticate, only: :callback

  before_action :find_bank_gateway

  def callback
    callback = BankGatewayCallback.consume! params[:token]
    raise BankGatewayCallback::InvalidCallback, :unknown unless callback.bank_gateway_id == @bank_gateway.id

    bank_account = callback.bank_account
    redirect_to_url = redirect_url_for bank_account

    count, = @bank_gateway.connector.handle_callback callback: callback, result: params[:result]
    settle_pending_payments callback
    @bank_gateway.bank_accounts.each(&:assign_unlinked_transactions) unless bank_account

    # Back to where the user came from, or to the account that was imported.
    redirect_back fallback_location: redirect_to_url, notice: t('.notice', count: count)
  rescue StandardError => error
    report_callback_failure error
    redirect_to_url ||= redirect_url_for nil
    redirect_to redirect_to_url, alert: t('errors.general_msg', msg: error.message)
  end

  def import
    # An id, so it can be looked up for the callback record instead of trusted
    # as it arrives.
    bank_account_id = Integer(params[:bank_account], exception: false)
    # The callback may only ever cover an account of this gateway, otherwise a
    # token issued for one gateway could be used to pull in another's account.
    bank_account_id = nil unless @bank_gateway.bank_accounts.exists?(id: bank_account_id)
    callback = BankGatewayCallback.issue! bank_gateway: @bank_gateway, bank_account_id: bank_account_id, user: current_user

    reconfigure = params[:reconfigure].present?
    return deny_access if reconfigure && !@bank_gateway.can_reconfigure?(current_user)

    user = @bank_gateway.unattended_user ? nil : current_user
    callback_uri = url_for(action: :callback, only_path: false, token: callback.token)

    location = @bank_gateway.connector.pay_and_import_url callback_uri, user, nil, reconfigure: reconfigure
    redirect_to location, status: :found, allow_other_host: true
  rescue StandardError => error
    redirect_to finance_bank_accounts_url, alert: t('errors.general_msg', msg: error.message)
  end

  private

  def redirect_url_for(bank_account)
    bank_account ? finance_bank_account_transactions_url(bank_account) : unpaid_finance_invoices_path
  end

  # A callback that was refused is worth knowing about in the log, but the
  # detail of why must not end up in the browser of whoever tried it.
  def report_callback_failure(error)
    return unless error.is_a?(BankGatewayCallback::InvalidCallback)

    Rails.logger.warn "Bank gateway callback refused (#{@bank_gateway.name}): #{error.reason}"
  end

  # Clears the invoices that were waiting for this transfer once the bank took
  # it, so they can be paid again if the transfer turns out to be wrong, and
  # cannot be handed over a second time while it is still outstanding.
  #
  # Only meaningful for a payment: an import callback has no digest, and matching
  # on nil would reach every pending import through `IS NULL` and settle them.
  def settle_pending_payments(callback)
    return if callback.payments_digest.blank? || callback.invoice_id_list.empty?

    BankGatewayCallback.where(bank_gateway_id: callback.bank_gateway_id)
                       .where(payments_digest: callback.payments_digest)
                       .update_all(consumed_at: Time.now.utc)
  end

  def find_bank_gateway
    @bank_gateway = BankGateway.find(params[:id])
  end
end
