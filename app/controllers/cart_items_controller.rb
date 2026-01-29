class CartItemsController < ApplicationController
  def create
    product = Product.find(params[:product_id])
    @cart = current_cart

    if @cart.add_product(product)
      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to cart_path, notice: "Product added to cart" }
      end
    else
      redirect_to products_path, alert: "Not enough stock available"
    end
  end

  def update
    @cart = current_cart

    if @cart.update_quantity(params[:id], params[:quantity])
      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to cart_path, notice: "Quantity updated" }
      end
    else
      redirect_to cart_path, alert: "Stock not available"
    end
  end

  def destroy
    @cart_item = current_cart.cart_items.find(params[:id])
    @cart_item.destroy

    respond_to do |format|
      format.turbo_stream
      format.html { redirect_to cart_path, notice: "Item removed" }
    end
  end
end
