class PlaylistsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_playlist, only: [:show, :edit, :update, :destroy]

  # GET /playlists
  def index
    @playlists = current_user.playlists.order(created_at: :desc).paginate(page: params[:page], per_page: 10)
  end

  # GET /playlists/:id
  def show
    @playlist_items = @playlist.playlist_items.includes(:media_item).paginate(page: params[:page], per_page: 10)
  end

  # GET /playlists/new
  def new
    @playlist = Playlist.new
  end

  # POST /playlists
  def create
    @playlist = current_user.playlists.new(playlist_params)
    if @playlist.save
      redirect_to @playlist, notice: 'Playlist was successfully created.'
    else
      render :new
    end
  end

  # GET /playlists/:id/edit
  def edit
  end

  # PATCH/PUT /playlists/:id
  def update
    if @playlist.update(playlist_params)
      redirect_to @playlist, notice: 'Playlist was successfully updated.'
    else
      render :edit
    end
  end

  # DELETE /playlists/:id
  def destroy
    @playlist.destroy
    redirect_to playlists_url, notice: 'Playlist was successfully destroyed.'
  end

  private

  def set_playlist
    @playlist = Playlist.find(params[:id])
    authorize_user!
  end

  def authorize_user!
    redirect_to playlists_url, notice: 'Not authorized' unless @playlist.user == current_user
  end

  def playlist_params
    params.require(:playlist).permit(:name, :description, :visibility, :is_public)
  end
end
