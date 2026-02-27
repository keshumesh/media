# app/controllers/admin/media_items_controller.rb
class Admin::MediaItemsController < Admin::BaseController
  def moderate
    @media_item = MediaItem.find(params[:id])
    authorize @media_item, :moderate?
    
    if @media_item.update(status: 'published')
      flash[:notice] = 'Media approved!'
    else
      flash[:alert] = 'Moderation failed.'
    end
    redirect_to dashboard_path
  end

  def index
    @media_items = MediaItem.where(status: 'pending').paginate(page: params[:page], per_page: 10)
  end

  def show
    @media_item = MediaItem.find(params[:id])
  end

  def new
    @media_item = MediaItem.new
    @categories = Category.all
  end

  def create
    @media_item = MediaItem.new(media_item_params.except(:file_key))
    @media_item.user = current_user
    upload = params.dig(:media_item, :file_key)
    @media_item.file_key = store_upload(upload) if upload.present?
    
    if @media_item.save
      redirect_to admin_media_item_path(@media_item), notice: 'Media item was successfully created.'
    else
      @categories = Category.all
      render :new
    end
  end

  def edit
    @media_item = MediaItem.find(params[:id])
    @categories = Category.all
  end

  def update
    @media_item = MediaItem.find(params[:id])
    upload = params.dig(:media_item, :file_key)
    attrs = media_item_params.except(:file_key)
    attrs[:file_key] = store_upload(upload) if upload.present?
    if @media_item.update(attrs)
      redirect_to admin_media_item_path(@media_item), notice: 'Media item was successfully updated.'
    else
      render :edit
    end
  end

  def destroy
    @media_item = MediaItem.find(params[:id])
    @media_item.destroy
    redirect_to admin_media_items_url, notice: 'Media item was successfully destroyed.'
  end

  private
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
