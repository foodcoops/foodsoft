class BankAccount < ApplicationRecord
  has_many :bank_transactions, dependent: :destroy
  has_many :supplier_categories, dependent: :nullify
  belongs_to :bank_gateway, optional: true

  # Where the gateway should start reading this account's history, set in admin.
  # Per account rather than per gateway because one gateway fronts several accounts
  # and each has its own past.
  #
  # Held in its own column so the form can be a plain date field. Sharing
  # `import_continuation_point` instead -- which is also the bank's entry-reference
  # bookmark -- means an unrelated edit to the account resubmits whatever the form
  # did not show and quietly wipes that bookmark, sending the next import back to
  # the whole history.
  #
  # The message is looked up by symbol under activerecord.errors.models.bank_account
  # -- writing I18n.t('...') here would resolve relative to the view, not the locale
  # root, and fail at class load. That block already exists in each locale, so the
  # key was merged into it rather than added near the top: two `errors:` keys in one
  # file would make the later, keyless one win.
  #
  # A value that cannot be read as a date is refused rather than ignored: an
  # ignored one leaves the account asking for more transactions than anyone
  # intended, with nothing on screen to say why. Blank is fine and means fall back
  # to the gateway's own window.
  validate :import_start_date_is_a_date, if: :import_start_date_column?

  normalize_attributes :name, :iban, :description

  # Whether this database actually has the starting-date column yet. The point of
  # the check is that an absent column must not take the whole application with it:
  # an un-migrated server loses the field and falls back to the default window
  # rather than failing the admin modal and every import.
  #
  # Not memoised. Rails memoises its own column list and clears that cache on
  # DDL, so asking through `columns_hash` follows a migration inside one process --
  # which is what the test suite does between examples, and what a long-running
  # server needs after `rake db:migrate` so it does not have to be restarted.
  def self.import_start_date_column?
    columns_hash.key?('import_start_date')
  end

  def import_start_date_column?
    self.class.import_start_date_column?
  end

  # A submitted starting date that cannot be read as a date is refused rather than
  # ignored: an ignored one leaves the account asking for more transactions than
  # anyone intended, with nothing on screen to say why. Blank is fine and means fall
  # back to the gateway's own window.
  #
  # The raw submission has to be what is examined. A date column casts what it
  # cannot read to nil, and `changes` then holds [nil, nil] -- identical to a field
  # left empty -- so comparing that way accepts 'whenever' and stores nothing.
  # Before-type-cast keeps the text as submitted, which is also what Rails renders
  # back into the field so the person sees what they typed.
  def import_start_date_is_a_date
    raw = read_attribute_before_type_cast(:import_start_date)
    return if raw.nil? || raw.to_s.strip.empty?
    return if import_start_date.present?

    errors.add(:import_start_date, :invalid_start_date)
  end

  validates :name, presence: true, uniqueness: true, length: { minimum: 2 }
  validates :iban, presence: true, uniqueness: true
  validates :iban, format: { with: /\A[A-Z]{2}[0-9]{2}[0-9A-Z]{,30}\z/ }
  validates :balance, numericality: { message: I18n.t('bank_account.model.invalid_balance') }

  # @return [Function] Method wich can be called to import transaction from a bank or nil if unsupported
  def find_connector
    klass = BankAccountConnector.find iban
    klass.new self if klass
  end

  def assign_unlinked_transactions
    count = 0
    bank_transactions.without_financial_link.includes(:supplier, :user).find_each do |t|
      count += 1 if t.assign_to_ordergroup || t.assign_to_invoice
    end
    count
  end

  def last_transaction_date
    bank_transactions.order(date: :desc).first&.date
  end
end
