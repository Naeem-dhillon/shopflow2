class Admin::ProductsController < ApplicationController
  before_action :require_admin
  layout "admin"

  def index
    @products = Product.all
  end

  def destroy
    Product.find(params[:id]).destroy
    redirect_to admin_products_path, notice: "Product deleted"
  end
end
