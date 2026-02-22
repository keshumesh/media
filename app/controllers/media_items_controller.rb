class MediaItemsController < ApplicationController
  before_action :authenticate_user!
  
  def index
    @media_items = MediaItem.all
  end

  def show
    @media_item = MediaItem.find(params[:id])
  end

  def new
    @media_item = MediaItem.new
  end

  def create
    @media_item = MediaItem.new(media_item_params)
    if @media_item.save
      redirect_to @media_item, notice: 'Media item was successfully created.'
    else
      render :new
    end
  end

  def edit
    @media_item = MediaItem.find(params[:id])
  end

  def update
    @media_item = MediaItem.find(params[:id])
    if @media_item.update(media_item_params)
      redirect_to @media_item, notice: 'Media item was successfully updated.'
    else
      render :edit
    end
  end

  def destroy
    @media_item = MediaItem.find(params[:id])
    @media_item.destroy
    redirect_to media_items_url, notice: 'Media item was successfully destroyed.'
  end

  private

  def media_item_params
    params.require(:media_item).permit(:title, :description, :media_type, :url)
  end
end
