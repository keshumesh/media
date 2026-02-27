class MediaItemsController < ApplicationController
  before_action :authenticate_user!, except: [:index, :show]
  before_action :set_media_item, only: [:show, :edit, :update, :destroy]
  before_action :enforce_authorization, only: [:new, :create, :edit, :update, :destroy]
  
  def index
    @media_items = MediaItem.paginate(page: params[:page], per_page: 10)
  end

  def show
    @media_item = MediaItem.find(params[:id])
  end

  def new
    @media_item = MediaItem.new
    authorize @media_item, :new?
    @categories = Category.all
  rescue Pundit::NotAuthorizedError
    redirect_to media_items_path, alert: "Only administrators can upload media. Please contact an admin for access."
  end

  def create
    @media_item = MediaItem.new
    authorize @media_item, :create?
    
    @media_item.user = current_user
    @media_item.attributes = media_item_params.except(:file_key)
    
    # Handle file upload
    upload = params.dig(:media_item, :file_key)
    if upload.present?
      authorize @media_item, :upload_file?
      @media_item.file_key = store_upload(upload)
    end
    
    if @media_item.save
      redirect_to @media_item, notice: 'Media item was successfully created.'
    else
      @categories = Category.all
      render :new, status: :unprocessable_entity
    end
  rescue Pundit::NotAuthorizedError
    redirect_to media_items_path, alert: "Only administrators can upload media files."
  end

  def edit
    authorize @media_item, :edit?
    @categories = Category.all
  rescue Pundit::NotAuthorizedError
    redirect_to media_items_path, alert: "Only administrators can edit media items."
  end

  def update
    authorize @media_item, :update?
    
    attrs = media_item_params.except(:file_key)
    
    # Handle file upload
    upload = params.dig(:media_item, :file_key)
    if upload.present?
      authorize @media_item, :upload_file?
      attrs[:file_key] = store_upload(upload)
    end
    
    if @media_item.update(attrs)
      redirect_to @media_item, notice: 'Media item was successfully updated.'
    else
      @categories = Category.all
      render :edit, status: :unprocessable_entity
    end
  rescue Pundit::NotAuthorizedError
    redirect_to media_items_path, alert: "Only administrators can update media items."
  end

  def destroy
    authorize @media_item, :destroy?
    @media_item.destroy
    redirect_to media_items_url, notice: 'Media item was successfully destroyed.'
  rescue Pundit::NotAuthorizedError
    redirect_to media_items_path, alert: "Only administrators can delete media items."
  end

  private

  def set_media_item
    @media_item = MediaItem.find(params[:id])
  end

  def enforce_authorization
    # This is called before each action to ensure user is authenticated
    # Specific action authorization is handled by Pundit in each action
  end

  def media_item_params
    params.require(:media_item).permit(:title, :description, :content_type, :file_key, :status, :category_id, :release_date)
  end

  def store_upload(upload)
    filename = "#{SecureRandom.uuid}_#{File.basename(upload.original_filename)}"
    upload_dir = Rails.root.join('public', 'uploads')
    FileUtils.mkdir_p(upload_dir)
    File.open(upload_dir.join(filename), 'wb') { |file| file.write(upload.read) }
    filename
  end
end
