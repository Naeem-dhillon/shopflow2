class Cart < ApplicationRecord
  belongs_to :user
  has_many :cart_items, dependent: :destroy
  def add_product(product)
    item = cart_items.find_or_initialize_by(product_id: product.id)
    new_quantity = item.quantity.to_i + 1

    return false if new_quantity > product.stock

    item.quantity = new_quantity
    item.save
  end
  def update_quantity(item_id, qty)
    item = cart_items.find_by(id: item_id)
    return false unless item
    qty = qty.to_i
    if qty <= 0
      item.destroy
      return true
    end
    return false if qty > item.product.stock

    item.update(quantity: qty)
  end
  def remove_product(product_id)
    item = cart_items.find_by(product_id: product_id)
    item.destroy if item
  end
  def total_price
    cart_items.includes(:product).sum do |item|
      item.product.price * item.quantity
    end
  end
  def empty?
    cart_items.empty?
  end
  def clear
    cart_items.destroy_all
  end
  def valid_for_checkout?
    cart_items.any?
  end
end