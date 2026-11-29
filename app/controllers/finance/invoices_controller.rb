class Finance::InvoicesController < ApplicationController
  before_action :authenticate_finance_or_invoices

  before_action :find_invoice, only: %i[show edit update destroy]
  before_action :ensure_can_edit, only: %i[edit update destroy]

  def index
    @invoices_all = Invoice.includes(:supplier, :deliveries, :orders).order('date DESC')
    @invoices = @invoices_all.page(params[:page]).per(@per_page)

    respond_to do |format|
      format.js
      format.html { render }
      format.csv do
        send_data InvoicesCsv.new(@invoices_all).to_csv, filename: 'invoices.csv', type: 'text/csv'
      end
    end
  end

  def unpaid
    @suppliers = Supplier.includes(:invoices).where('invoices.paid_on IS NULL').references(:invoices)
  end

  def show; end

  def new
    @invoice = Invoice.new supplier_id: params[:supplier_id]
    @invoice.deliveries << Delivery.find_by_id(params[:delivery_id]) if params[:delivery_id]
    @invoice.orders << Order.find_by_id(params[:order_id]) if params[:order_id]
    fill_deliveries_and_orders_collection @invoice.id, @invoice.supplier_id
  end

  def edit
    fill_deliveries_and_orders_collection @invoice.id, @invoice.supplier_id
  end

  def form_on_supplier_id_change
    fill_deliveries_and_orders_collection params[:invoice_id], params[:supplier_id]
    render layout: false
  end

  def fill_deliveries_and_orders_collection(invoice_id, supplier_id)
    @deliveries_collection = Delivery.where('invoice_id = ? OR (invoice_id IS NULL AND supplier_id = ?)', invoice_id,
                                            supplier_id).order(date: :desc).limit(25)
    @orders_collection = Order.where('invoice_id = ? OR (invoice_id IS NULL AND supplier_id = ?)', invoice_id,
                                     supplier_id).order(ends: :desc).limit(25)
  end

  def create
    @invoice = Invoice.new(params[:invoice])
    @invoice.created_by = current_user

    if @invoice.save
      flash[:notice] = I18n.t('finance.create.notice')
      if @invoice.orders.count == 1 && current_user.role_finance?
        # Redirect to balancing page
        redirect_to new_finance_order_url(order_id: @invoice.orders.first.id)
      else
        redirect_to [:finance, @invoice]
      end
    else
      fill_deliveries_and_orders_collection @invoice.id, @invoice.supplier_id
      render action: 'new'
    end
  end

  def update
    if @invoice.update(params[:invoice])
      redirect_to [:finance, @invoice], notice: I18n.t('finance.update.notice')
    else
      fill_deliveries_and_orders_collection @invoice.id, @invoice.supplier_id
      render :edit
    end
  end

  def destroy
    @invoice.destroy

    redirect_to finance_invoices_url
  end

  def delete_attachment
    attachment = ActiveStorage::Attachment.find(params[:attachment_id])
    attachment.purge_later
    respond_to do |format|
      format.js
    end
  end

  def pay
    if params[:invoices].blank?
      return redirect_to unpaid_finance_invoices_path, alert: I18n.t('finance.invoices.controller.pay.no_invoices')
    end

    ids = params[:invoices].filter_map { |v| Integer(v, exception: false) }
    return redirect_with_alert(:no_invoices) if ids.empty?

    # Unpaid only: a paid invoice must not end up in a transfer twice.
    invoices = Invoice.unpaid.includes(supplier: :supplier_category).where(id: ids)
    return redirect_with_alert(:no_invoices) if invoices.empty?

    bank_gateways = BankGateway
                    .includes({ bank_accounts: { supplier_categories: { suppliers: :invoices } } })
                    .where({ invoices: { id: invoices.ids } })

    unless bank_gateways.length == 1
      return redirect_with_alert(:multiple_bank_gateways)
    end

    bank_gateway = bank_gateways.first

    # Only invoices this gateway can actually pay are sent to the bank. Anything
    # else would be paid out of the wrong account or with a missing IBAN.
    payable, skipped = invoices.partition { |i| payable_by?(bank_gateway, i) }
    return redirect_with_alert(:no_gateway_for_invoices) if payable.empty?

    payments = payable.map { |i| payment_for i }
    digest = BankGatewayCallback.digest(sepaCreditTransferPayments: payments)

    # A transfer is handed over once only: refuse while the very same set of
    # invoices is still waiting for the bank to come back with a confirmation.
    if BankGatewayCallback.live.where(bank_gateway: bank_gateway, payments_digest: digest).exists?
      return redirect_with_alert(:payment_pending)
    end

    callback = BankGatewayCallback.issue! bank_gateway: bank_gateway,
                                          bank_account: paying_bank_account(bank_gateway),
                                          user: current_user,
                                          invoice_ids: payable.map(&:id),
                                          payments_digest: digest

    # The callback record stands in for the gateway here, so pass its gateway
    # explicitly: `callback` is a member route of bank_gateways and takes an id.
    callback_url = url_for(action: :callback, id: bank_gateway.id, token: callback.token, only_path: false)
    user = bank_gateway.unattended_user == current_user ? nil : current_user
    location = bank_gateway.connector.pay_and_import_url callback_url, user, { sepaCreditTransferPayments: payments }

    Rails.logger.info "Bank gateway payment: skipped #{skipped.map(&:number).join(', ')} (no gateway account)" if skipped.any?
    redirect_to location, status: :found, allow_other_host: true
  rescue StandardError => error
    Rails.logger.warn "Bank gateway payment failed: #{error.class}: #{error.message}"
    redirect_to unpaid_finance_invoices_path, alert: t('errors.general_msg', msg: error.message)
  end

  private

  # Back to the unpaid list with one of the messages of this action.
  def redirect_with_alert(key)
    redirect_to unpaid_finance_invoices_path,
                alert: I18n.t("finance.invoices.controller.pay.#{key}")
    nil
  end

  # SEPA payment for one invoice.
  #
  # The currency follows the foodcoop setting rather than being fixed, so a
  # transfer is not built with an amount in a currency the account is not in.
  def payment_for(invoice)
    currency = FoodsoftConfig[:currency] || 'EUR'
    {
      instructedAmount: {
        currency: currency,
        amount: invoice.amount.to_s
      },
      debtorAccount: {
        currency: currency,
        iban: invoice.supplier.supplier_category.bank_account.iban
      },
      creditorName: invoice.supplier.name,
      creditorAccount: {
        iban: invoice.supplier.iban
      },
      remittanceInformationUnstructured: invoice.number,
      requestedExecutionDate: execution_date
    }
  end

  # Next day, moved to the next working day: a bank takes a transfer with a
  # date it cannot execute on and rejects the whole batch.
  def execution_date
    date = Date.current + 1
    date += 1 while date.saturday? || date.sunday?
    date.strftime('%Y-%m-%d')
  end

  # Whether this gateway has a bank account with an IBAN for the supplier's
  # category, which is what a transfer is paid out of.
  def payable_by?(bank_gateway, invoice)
    account = invoice.supplier&.supplier_category&.bank_account
    return false if account.nil? || account.iban.blank?

    bank_gateway.bank_accounts.any? { |ba| ba.id == account.id }
  end

  # The account the transfer goes out of, when all invoices share one.
  def paying_bank_account(bank_gateway)
    ids = bank_gateway.bank_accounts.map(&:id)
    ids.length == 1 ? ids.first : nil
  end

  def find_invoice
    @invoice = Invoice.find(params[:id])
  end

  # Returns true if @current_user can edit the invoice..
  def ensure_can_edit
    return if @invoice.user_can_edit?(current_user)

    deny_access
  end
end
