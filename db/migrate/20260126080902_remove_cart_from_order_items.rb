class RemoveCartFromOrderItems < ActiveRecord::Migration[8.0]
  def change
    if column_exists?(:order_items, :cart_id)
      remove_column :order_items, :cart_id
    end
  end
end