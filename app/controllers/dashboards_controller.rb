# app/controllers/dashboards_controller.rb
class DashboardsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_dashboard_data

  def show
    # Dashboard is available to all authenticated users
  end

  private

  def set_dashboard_data 
    @user_stats = current_user.media_stats
    @recent_uploads = current_user.media_items.published.order(created_at: :desc).limit(5)
    @awaiting_moderation = current_user.media_items.where(status: 'processing').limit(5) if current_user.moderator_or_higher?
    @top_playlists = current_user.playlists.order(total_views: :desc).limit(3)
  end
end
