class Users::RegistrationsController < Devise::RegistrationsController
  # Allow signup without login requirement
  skip_before_action :authenticate_user!, only: [:new, :create]

  before_action :configure_sign_up_params, only: [:create]

  protected

  def configure_sign_up_params
    devise_parameter_sanitizer.permit(:sign_up, keys: [:username, :email])
  end

  def after_sign_up_path_for(resource)
    # Auto-confirm user in development for easier testing
    if Rails.env.development? && resource.persisted?
      resource.update(confirmed_at: Time.current) if resource.respond_to?(:confirmed_at)
    end
    root_path
  end

  def after_update_path_for(resource)
    root_path
  end
end
