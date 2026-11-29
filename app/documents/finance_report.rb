class FinanceReport < RenderPdf
  def initialize(range, options = {})
    # `range` is a range of Dates and is inclusive of its last calendar day.
    @begin = range.begin
    @end = range.max
    # `created_on` is a datetime column: comparing it with a plain Date would
    # truncate to midnight and drop everything after 00:00 on the last day, so
    # queries use explicit datetime bounds spanning the whole period.
    @from = @begin.beginning_of_day
    @to = @end.end_of_day
    super(options)
  end

  def filename
    I18n.t('documents.finance_report.filename', begin: @begin, end: @end) + '.pdf'
  end

  # No running title: the report carries its own title on the first page.
  # Returning `nil` (rather than `false`) also keeps the page footer at its
  # normal height instead of reserving space for an empty header.
  def title
    nil
  end

  # A page with the given title. `layout` is passed on to prawn as a symbol
  # (`:portrait`, `:landscape`), an unknown value makes prawn fall back to
  # portrait, so `nil` may be used to keep the current orientation.
  def new_page(page_title = nil, layout = :portrait)
    start_new_page(layout: layout)

    if page_title
      text page_title, size: 18, style: :bold
      move_down 15
    end

    @started_new_page = true
  end

  # A sub page title, i.e. a section on the current page unless the last
  # heading already started a new one.
  def sub_page(page_title, size: 14, style: :bold)
    move_down 15 unless @started_new_page
    @started_new_page = false

    text page_title, size: size, style: style
  end

  def body
    body_overview
    body_invoices

    # The 'General' page lists transactions that are not assigned to an
    # ordergroup, so it is only worth rendering when there actually are any.
    body_group(nil, t('.general')) if general_rows?

    body_groups_overview
    body_groups
    body_bank_accounts
  end

  def body_overview
    new_page
    sub_page t('.title'), size: 32, style: :normal

    text t('.period', begin: @begin, end: @end)
    move_down 15

    body_overview_ordergroups
    body_overview_bank_accounts
    body_overview_general
  end

  def body_overview_ordergroups
    sub_page Ordergroup.model_name.human(count: 2)

    nice_table_old_in_out_new heading_helper(Ordergroup, :name) do |t|
      sums_begin = FinancialTransactionClass
                   .joins(financial_transaction_types: [:financial_transactions])
                   .where.not(financial_transactions: { ordergroup_id: nil })
                   .where(financial_transactions: { created_on: ...@from })
                   .group(:id)
                   .sum(:amount)

      sums_end = FinancialTransactionClass
                 .joins(financial_transaction_types: [:financial_transactions])
                 .where.not(financial_transactions: { ordergroup_id: nil })
                 .where(financial_transactions: { created_on: ..@to })
                 .group(:id)
                 .sum(:amount)

      financial_transaction_classes = FinancialTransactionClass
                                      .joins(financial_transaction_types: [:financial_transactions])
                                      .where.not(financial_transactions: { ordergroup_id: nil })
                                      .where(financial_transactions: { created_on: @from..@to })
                                      .group(:id)
                                      .order(:name)
                                      .select(:id, :name,
                                              'SUM(CASE WHEN financial_transactions.amount < 0 THEN financial_transactions.amount ELSE 0 END) AS sum_amount_negative',
                                              'SUM(CASE WHEN financial_transactions.amount > 0 THEN financial_transactions.amount ELSE 0 END) AS sum_amount_positive',
                                              'SUM(financial_transactions.amount) AS sum_amount')

      # Also list classes that only carry a balance into the period, otherwise
      # the old/new columns would not add up to the actual balances.
      activity = financial_transaction_classes.index_by(&:id)
      FinancialTransactionClass.where(id: sums_end.keys | activity.keys).order(:name).each do |ftc|
        row = activity[ftc.id]
        t.row ftc.name, sums_begin[ftc.id] || 0, row&.sum_amount_positive || 0,
              row&.sum_amount_negative || 0, sums_end[ftc.id] || 0
      end
    end
  end

  def body_overview_bank_accounts
    sub_page BankAccount.model_name.human(count: 2)

    nice_table_old_in_out_new heading_helper(BankAccount, :name) do |t|
      sums_begin = BankAccount
                   .joins(:bank_transactions)
                   .where(bank_transactions: { date: ...@begin })
                   .group(:id)
                   .sum(:amount)

      sums_transactions = BankAccount
                          .joins(:bank_transactions)
                          .where(bank_transactions: { date: @begin..@end })
                          .group(:id)
                          .select(:id, :name,
                                  'SUM(CASE WHEN bank_transactions.amount > 0 THEN bank_transactions.amount ELSE 0 END) AS sum_amount_positive',
                                  'SUM(CASE WHEN bank_transactions.amount < 0 THEN bank_transactions.amount ELSE 0 END) AS sum_amount_negative')

      sums_end = BankAccount
                 .joins(:bank_transactions)
                 .where(bank_transactions: { date: ..@end })
                 .group(:id)
                 .sum(:amount)

      BankAccount.order(:name).each do |bank_account|
        sums = sums_transactions.detect { |item| item.id == bank_account.id }
        t.row bank_account.name, sums_begin[bank_account.id] || 0,
              sums&.sum_amount_positive || 0, sums&.sum_amount_negative || 0,
              sums_end[bank_account.id] || 0
      end
    end
  end

  def body_overview_general
    return unless general_rows?

    sub_page t('.general')

    nice_table(header: [heading_helper(FinancialTransactionType, :name)]) do |t|
      inital_sums = FinancialTransaction
                    .where(ordergroup_id: nil)
                    .includes(:financial_transaction_type)
                    .where(created_on: ...@from)
                    .group(:financial_transaction_class_id)
                    .sum(:amount)

      inital_invoices_sums = Invoice
                             .joins(supplier: [:supplier_category])
                             .where(paid_on: ...@begin)
                             .group(:financial_transaction_class_id)
                             .sum(:amount)
                             .transform_values(&:-@)

      inital_sums.merge!(inital_invoices_sums) { |_key, v1, v2| v1 + v2 }

      financial_transactions = FinancialTransactionType
                               .joins(:financial_transactions)
                               .where(financial_transactions: { created_on: @from..@to, ordergroup_id: nil })
                               .group(:name)
                               .order(:name)
                               .pluck('financial_transaction_types.name',
                                      'financial_transaction_types.financial_transaction_class_id',
                                      'SUM(financial_transactions.amount)')

      invoices = Invoice
                 .joins(:supplier)
                 .joins('LEFT JOIN supplier_categories ON supplier_categories.id = suppliers.supplier_category_id')
                 .where(invoices: { paid_on: @begin..@end })
                 .group(:supplier_category_id)
                 .pluck('supplier_categories.name',
                        'supplier_categories.financial_transaction_class_id',
                        'SUM(invoices.amount)')

      t.row t('.carry_over'), inital_sums unless inital_sums.empty?

      financial_transactions.each do |row|
        t.row t('.financial_transactions', name: row[0]), { row[1] => row[2] }
      end

      invoices.each do |row|
        t.row t('.invoices', name: row[0]), { row[1] => -row[2] }
      end
    end
  end

  def body_invoices
    new_page Invoice.model_name.human(count: 2)

    SupplierCategory.order(:name).each do |c|
      body_invoice(c.id, c.name)
    end
  end

  def body_invoice(supplier_category_id, name)
    sub_page name

    nice_table(1, header: [
                 heading_helper(Invoice, :paid_on),
                 heading_helper(Invoice, :supplier),
                 heading_helper(Invoice, :number),
                 heading_helper(Invoice, :amount)
               ]) do |t|
      invoices = Invoice
                 .where(paid_on: @begin..@end, supplier_id: Supplier.where(supplier_category_id: supplier_category_id).select(:id))
                 .order(:paid_on)
                 .pluck(:paid_on, :number, :amount, :supplier_id)
      supplier_names = Supplier.where(id: invoices.map { |i| i[3] }).pluck(:id, :name).to_h

      invoices.each do |invoice|
        t.row format_date(invoice[0]), supplier_names[invoice[3]], invoice[1], invoice[2]
      end
    end
  end

  def body_groups_overview
    new_page t('.group_transactions')

    FinancialTransactionClass.order(:name).each do |row|
      body_groups_overview2(row.id, row.name)
    end
  end

  def body_groups_overview2(id, name)
    sub_page name

    nice_table(3, header: [
                 heading_helper(FinancialTransactionClass, :name),
                 t('.income'),
                 t('.expense'),
                 t('.sum')
               ]) do |t|
      FinancialTransactionType
        .joins(:financial_transactions)
        .where(financial_transaction_class: id)
        .where(financial_transactions: { created_on: @from..@to })
        .where.not(financial_transactions: { ordergroup_id: nil })
        .group(:name)
        .order(:name)
        .select(:name,
                'SUM(CASE WHEN financial_transactions.amount < 0 THEN financial_transactions.amount ELSE 0 END) AS sum_amount_negative',
                'SUM(CASE WHEN financial_transactions.amount > 0 THEN financial_transactions.amount ELSE 0 END) AS sum_amount_positive',
                'SUM(financial_transactions.amount) AS sum_amount').each do |ftt|
        t.row ftt.name, ftt.sum_amount_positive, ftt.sum_amount_negative, ftt.sum_amount
      end
    end
  end

  def body_groups
    ids = FinancialTransaction.where.not(ordergroup_id: nil)
                              .where(created_on: @from..@to).distinct.pluck(:ordergroup_id)
    ids |= carried_over_ordergroup_ids

    Ordergroup.where(id: ids).where.not(id: 0).order(:name).pluck(:id, :name).each do |og|
      body_group(og[0], "#{Ordergroup.model_name.human} #{og[1]}")
    end
  end

  def body_group(og_id, og_name)
    new_page og_name, :landscape

    nice_table(header: [
                 heading_helper(FinancialTransaction, :created_on),
                 heading_helper(FinancialTransaction, :financial_transaction_type),
                 heading_helper(FinancialTransaction, :note)
               ]) do |ta|
      # `og_id` is nil for the 'General' page, which carries over the
      # unassigned balance the same way.
      inital_sums = FinancialTransaction.where(ordergroup_id: og_id)
                                        .includes(:financial_transaction_type)
                                        .where(created_on: ...@from)
                                        .group(:financial_transaction_class_id)
                                        .sum(:amount)

      ta.row t('.carry_over'), nil, nil, inital_sums unless inital_sums.empty?

      FinancialTransaction.where(ordergroup_id: og_id, created_on: @from..@to)
                          .includes(:financial_transaction_type).order(:created_on)
                          .pluck(:created_on, 'financial_transaction_types.name', :note, 'financial_transaction_types.financial_transaction_class_id', :amount).each do |t|
        ta.row(format_date(t[0]), t[1], t[2], { t[3] => t[4] })
      end
    end
  end

  def body_bank_accounts
    return unless BankAccount.count.positive?

    inital_sums = BankAccount
                  .joins(:bank_transactions)
                  .where(bank_transactions: { date: ...@begin })
                  .group(:id)
                  .sum(:amount)

    BankAccount.order(:name).each do |bank_account|
      new_page t('.bank_account', name: bank_account.name), :landscape

      nice_table(1, header: [
                   heading_helper(BankTransaction, :date),
                   heading_helper(BankTransaction, :text),
                   heading_helper(BankTransaction, :reference),
                   heading_helper(BankTransaction, :amount)
                 ]) do |t|
        inital_sum = inital_sums[bank_account.id]
        t.row t('.carry_over'), nil, nil, inital_sum if inital_sum

        bank_account.bank_transactions.where(date: @begin..@end).order(:date).each do |bt|
          t.row format_date(bt.date), bt.text, bt.reference, bt.amount
        end
      end
    end
  end

  private

  # Is there anything to show for the foodcoop as a whole rather than one
  # ordergroup, i.e. unassigned transactions in the period or an unassigned
  # balance carried into it? Used to skip an empty 'General' page.
  def general_rows?
    return @general_rows if defined?(@general_rows)

    unassigned = FinancialTransaction.where(ordergroup_id: nil)
    @general_rows = unassigned.where(created_on: @from..@to).exists? ||
                    unassigned.where(created_on: ...@from).sum(:amount) != 0
  end

  # Ordergroups with a non-zero balance from before the period, they get a
  # page even without transactions in the period.
  def carried_over_ordergroup_ids
    FinancialTransaction.where.not(ordergroup_id: nil)
                        .where(created_on: ...@from)
                        .group(:ordergroup_id)
                        .having('SUM(amount) <> 0')
                        .pluck(:ordergroup_id)
  end

  # Column headers of the "old / in / out / new" balance tables.
  def balance_headers
    [t('.balance_old'), t('.income'), t('.expense'), t('.balance_new')]
  end

  # Localizes a key of this document, i.e. `documents.finance_report.<key>`.
  def t(key, options = {})
    I18n.t("documents.finance_report.#{key}", **options)
  end

  # Accumulates rows and, on #data, appends a sum row and lays out the
  # transaction-class columns.
  class Table
    include ActionView::Helpers::NumberHelper

    attr_reader :sum_cols

    def initialize(sum_cols, header = nil)
      @sum_cols = sum_cols
      @header = header
      @data = []
      @found = Set.new
    end

    def header(new_header)
      @header = new_header
    end

    def row(label, *rest)
      # `nil` is allowed as a placeholder for any column, so the first hash is
      # taken as the amounts per transaction class and everything else as
      # plain columns.
      amounts = rest.detect { |v| v.is_a?(Hash) }
      columns = rest.reject { |v| v.equal?(amounts) }

      @data << [label, *columns, amounts]

      @found.merge(amounts.keys) if amounts
    end

    # Builds the table rows, including the sum row.
    #
    # This is destructive (amounts are formatted in place and the transaction
    # class columns are appended to the header), so it is memoized.
    def data
      @rows ||= build_rows # rubocop:disable Naming/MemoizedInstanceVariableName
    end

    private

    def build_rows
      raise 'missing table header' unless @header

      unless @sum_cols
        ftc_map = {}
        FinancialTransactionClass.sorted.find(@found.to_a).each do |ftc|
          ftc_map[ftc.id] = @header.length
          @header << ftc.name
        end
        @sum_cols = ftc_map.size

        @data.map! do |*cells, amounts|
          ret = cells
          Array(amounts).each do |key, value|
            col = ftc_map[key]
            ret[col] = value if col
          end

          ret
        end
      end

      sum_row = []
      @header.length.times { sum_row << nil }

      range = @header.length - @sum_cols..@header.length - 1

      range.each do |idx|
        sum_row[idx] = 0
      end

      @data.each do |r|
        range.each do |idx|
          sum_row[idx] += r[idx] if r[idx]
          r[idx] = number_to_currency(r[idx]).tr("\u202F", ' ') if r[idx]
        end
      end

      sum_row[0] = I18n.t('documents.finance_report.sum')
      range.each do |idx|
        sum_row[idx] = number_to_currency(sum_row[idx]).tr("\u202F", ' ')
      end

      [@header, *@data, sum_row]
    end
  end

  # Balance table with the columns <name> / old / incoming / outgoing / new.
  def nice_table_old_in_out_new(name, &)
    nice_table(4, header: [name, nil, *balance_headers], &)
  end

  def nice_table(sum_count = nil, header: nil)
    t = Table.new sum_count, header

    yield t

    data = t.data
    # `sum_count` is nil when the transaction class columns are collected
    # instead of being given up front.
    sum_cols = t.sum_cols

    table data, width: bounds.width,
                cell_style: { size: fontsize(8), overflow: :shrink_to_fit } do |table|
      table.header = true
      table.cells.border_width = 1
      table.cells.border_color = '666666'
      table.cells.borders = [:bottom]
      table.row(0).border_bottom_width = 2

      w = data[0].length - 1
      table.columns(w - sum_cols + 1..w).align = :right
      table.columns(w - sum_cols + 1..w).width = 70
      table.row(data.length - 1).columns(0..w).borders = [:top]
      table.row(data.length - 1).border_top_width = 2
    end
  end
end
