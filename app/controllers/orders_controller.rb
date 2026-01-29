class OrdersController < ApplicationController
  def create
    cart = current_cart
    if cart.cart_items.empty?
      redirect_to cart_path, alert: "Cart is empty"
      return
    end
    order = current_user.orders.create!(
      total_price: cart.total_price,
       status: "pending"
    )

    cart.cart_items.each do |item|
      if item.quantity > item.product.stock
        redirect_to cart_path, alert: "Not enough stock for #{item.product.name}"
        return
      end
      order.order_items.create!(
        product: item.product,
        quantity: item.quantity,
        price: item.product.price
      )
      item.product.decrement!(:stock, item.quantity)
    end
    cart.clear
    redirect_to order_path(order), notice: "Order placed successfully!"
  end
  def show
    @order = current_user.orders.find(params[:id])
  end
  def index
    @orders = current_user.orders.order(created_at: :desc)
  end
end