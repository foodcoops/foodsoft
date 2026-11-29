class AddImportStartDateToBankAccounts < ActiveRecord::Migration[7.2]
  def change
    # Where an account's history starts, set in admin. Separate from
    # import_continuation_point, which doubles as the bank's entry-reference
    # bookmark and so cannot also hold a person's date without one overwriting the
    # other.
    add_column :bank_accounts, :import_start_date, :date
  end
end
