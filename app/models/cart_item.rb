class CartItem < ApplicationRecord
  belongs_to :cart
  belongs_to :product
  validates :quantity,
            numericality: { only_integer: true, greater_than: 0 }

  validates :product_id,
            uniqueness: { scope: :cart_id }
  before_validation :set_price, on: :create
  def total_price
    price * quantity
  end
  private
  def set_price
    self.price ||= product.price
  end
end
