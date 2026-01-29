class ApplicationController < ActionController::Base
  before_action :authenticate_user!
  before_action :configure_permitted_parameters, if: :devise_controller?
  helper_method :current_cart

  def current_cart
    current_user.cart || current_user.create_cart
  end

 def require_admin
  unless current_user&.admin?
    redirect_to root_path, alert: "You must be admin to access this page"
  end
 end
  protected

  def configure_permitted_parameters
    devise_parameter_sanitizer.permit(:sign_up, keys: [:name])
    devise_parameter_sanitizer.permit(:account_update, keys: [:name])
  end
end
