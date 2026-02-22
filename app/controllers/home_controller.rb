# app/controllers/home_controller.rb
class HomeController < ApplicationController
  # Skip auth for landing page
  skip_before_action :authenticate_user!, only: :index
  
  def index
    # Featured media for non-logged users
    @featured_media = MediaItem.published.limit(6).order('total_views DESC')
  end
end
