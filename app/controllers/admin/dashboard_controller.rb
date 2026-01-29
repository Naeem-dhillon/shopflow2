class Admin::DashboardController < ApplicationController
  before_action :require_admin
  layout "admin"

  def index
    @products = Product.count
    @users = User.count
    @orders = Order.count rescue 0
  end
end
