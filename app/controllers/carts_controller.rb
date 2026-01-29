class CartsController < ApplicationController
  def show
    @cart = current_cart
  end

  def destroy
    current_cart.cart_items.destroy_all

    respond_to do |format|
      format.turbo_stream
      format.html { redirect_to cart_path }
    end
  end
end
