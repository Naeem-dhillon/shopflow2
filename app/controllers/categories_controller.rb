class CategoriesController < ApplicationController
  def index
     @categories = Category.all
  end

  def show
    @category = Category.find(params[:id])
    @products = @category.products
  end
end
     # https://maps.app.goo.gl/tqpEwHvmNiaLqVDT9?g_st=aw
   