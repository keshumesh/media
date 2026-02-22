# app/controllers/admin/base_controller.rb
class Admin::BaseController < ApplicationController
  before_action :authenticate_user!
  before_action :require_admin!

  layout 'admin'  # Optional admin layout

  private

  def require_admin!
    redirect_to root_path, alert: 'Admin access required!' unless current_user.admin?
  end
end
