class ApplicationController < ActionController::Base
  include Pundit::Authorization
  # include DeviseTokenAuth::Concerns::SetUserByToken  # API optional - not installed

  before_action :authenticate_user!  # Devise auth required (except public)

  rescue_from Pundit::NotAuthorizedError, with: :user_not_authorized
  rescue_from ActiveRecord::RecordNotFound, with: :record_not_found

  private

  def pundit_user
    current_user  # Devise provides this!
  end

  def user_not_authorized
    flash[:alert] = 'You are not authorized to perform this action.'
    redirect_to(request.referrer || root_path)
  end

  def record_not_found
    flash[:alert] = 'Resource not found.'
    redirect_to media_items_path
  end

  # Configure permitted parameters for Devise
  def configure_permitted_parameters
    devise_parameter_sanitizer.permit(:sign_up, keys: [:username, :role])  # Role on signup?
    devise_parameter_sanitizer.permit(:account_update, keys: [:username])
  end
end
