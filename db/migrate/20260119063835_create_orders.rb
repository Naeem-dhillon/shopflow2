class CreateOrders < ActiveRecord::Migration[8.1]
  def change
    create_table :orders do |t|
      t.references :user, null: false, foreign_key: true
      t.integer :total_price, null: false
      t.string  :status, null: false, default: "pending"
      t.string  :payment_method
      t.string  :shipping_address, null: false
      t.timestamps
    end

    add_index :orders, :user_id
  end
end