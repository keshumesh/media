class Users::SessionsController < Devise::SessionsController
  skip_before_action :authenticate_user!, only: [:new, :create]

  protected

  def after_sign_in_path_for(resource)
    dashboard_path  # Redirect to dashboard after login
  end

  def after_sign_out_path_for(resource)
    root_path
  end
end
