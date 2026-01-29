class ProductsController < ApplicationController
  before_action :require_admin, except: [:index, :show]
  before_action :set_product, only: %i[show edit update destroy]
  before_action :load_categories, only: %i[new edit create update]

  def index
    @products = Product.includes(:category).order(created_at: :desc)
  end

  def show
  end

  def new
    @product = Product.new
  end

  def create
    @product = Product.new(product_params)

    respond_to do |format|
      if @product.save
        format.html { redirect_to products_path, notice: "Product added" }
        format.turbo_stream
      else
        format.html { render :new, status: :unprocessable_entity }
        format.turbo_stream
      end
    end
  end

  def edit
  end

  def update
    respond_to do |format|
      if @product.update(product_params)
        format.html { redirect_to product_path(@product), notice: "Product updated" }
        format.turbo_stream
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.turbo_stream
      end
    end
  end

  def destroy
    @product.destroy

    respond_to do |format|
      format.html { redirect_to products_path, notice: "Product removed" }
      format.turbo_stream
    end
  end

  private

  def set_product
    @product = Product.find(params[:id])
  end

  def load_categories
    @categories = Category.all
  end

  def product_params
    params.require(:product).permit(
      :name, :description, :price, :stock,
      :sku, :active, :category_id
    )
  end
  def product_params
     params.require(:product).permit(
        :name,
        :description,
        :price,
        :stock,
        :sku,
        :active,
        :category_id,
        :image   # (kyunki tum image bhi upload kar rahe ho)
        )
  end
end
