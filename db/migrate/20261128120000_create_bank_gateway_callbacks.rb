class CreateBankGatewayCallbacks < ActiveRecord::Migration[7.2]
  def change
    create_table :bank_gateway_callbacks, id: :integer do |t|
      t.references :bank_gateway, null: false
      t.references :bank_account
      t.string :token, null: false
      t.datetime :expires_at, null: false
      t.datetime :consumed_at
      t.integer :user_id
      t.text :invoice_ids
      t.text :payments_digest
      t.timestamps

      t.index :token, unique: true
      t.index :expires_at
    end
  end
end
