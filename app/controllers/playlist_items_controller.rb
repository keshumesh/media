class PlaylistItemsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_playlist
  before_action :authorize_playlist!
  before_action :set_playlist_item, only: [:destroy, :move]

  # GET /playlists/:playlist_id/playlist_items/new - Add media item modal
  def new
    @playlist_item = @playlist.playlist_items.new
    @available_media_items = MediaItem.where.not(id: @playlist.media_items.pluck(:id)).order(title: :asc).paginate(page: params[:page], per_page: 20)
  end

  # POST /playlists/:playlist_id/playlist_items
  def create
    @playlist_item = @playlist.playlist_items.new(playlist_item_params)
    if @playlist_item.save
      redirect_to @playlist, notice: 'Media item added to playlist.'
    else
      @available_media_items = MediaItem.where.not(id: @playlist.media_items.pluck(:id)).order(title: :asc)
      render :new
    end
  end

  # DELETE /playlists/:playlist_id/playlist_items/:id
  def destroy
    media_title = @playlist_item.media_item.title
    @playlist_item.destroy
    redirect_to @playlist, notice: "#{media_title} removed from playlist."
  end

  # PATCH /playlists/:playlist_id/playlist_items/:id/move
  def move
    new_position = params[:position].to_i
    current_position = @playlist_item.position
    
    if new_position > current_position
      # Moving down
      PlaylistItem.where(playlist_id: @playlist.id)
        .where("position > ? AND position <= ?", current_position, new_position)
        .update_all("position = position - 1")
    elsif new_position < current_position
      # Moving up
      PlaylistItem.where(playlist_id: @playlist.id)
        .where("position >= ? AND position < ?", new_position, current_position)
        .update_all("position = position + 1")
    end
    
    @playlist_item.update(position: new_position)
    redirect_to @playlist, notice: 'Playlist item reordered.'
  end

  private

  def set_playlist
    @playlist = Playlist.find(params[:playlist_id])
  end

  def authorize_playlist!
    redirect_to playlists_url, notice: 'Not authorized' unless @playlist.user == current_user
  end

  def set_playlist_item
    @playlist_item = @playlist.playlist_items.find(params[:id])
  end

  def playlist_item_params
    params.require(:playlist_item).permit(:media_item_id, :position)
  end
end
