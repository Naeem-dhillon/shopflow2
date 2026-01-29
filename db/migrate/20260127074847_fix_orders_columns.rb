class FixOrdersColumns < ActiveRecord::Migration[8.1]
  def change
      change_column :orders, :total_price, :decimal, precision: 10, scale: 2
      change_column_null :orders, :shipping_address, true
  end
end
