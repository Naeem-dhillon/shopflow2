class Order < ApplicationRecord
  belongs_to :user
  has_many :order_items, dependent: :destroy
  def calculate_total
    order_items.sum { |item| item.price * item.quantity }
  end
end
