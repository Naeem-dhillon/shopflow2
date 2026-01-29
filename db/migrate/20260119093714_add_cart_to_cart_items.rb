class AddCartToCartItems < ActiveRecord::Migration[8.1]
  def change
    add_reference :cart_items, :cart, null: false, foreign_key: true
  end
end
