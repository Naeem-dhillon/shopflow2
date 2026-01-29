class OrderItem < ApplicationRecord
 validate :quantity_not_exceed_stock

   def quantity_not_exceed_stock
      if quantity > product.stock
       errors.add(:quantity, "exceeds available stock")
      end
   end
    belongs_to :order
    belongs_to :product
end
