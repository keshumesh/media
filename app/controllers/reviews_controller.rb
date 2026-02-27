class ReviewsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_media_item
  before_action :set_review, only: [:show, :edit, :update, :destroy]

  # GET /media_items/:media_item_id/reviews
  def index
    @reviews = @media_item.reviews.order(created_at: :desc).paginate(page: params[:page], per_page: 10)
  end

  # GET /media_items/:media_item_id/reviews/:id
  def show
  end

  # GET /media_items/:media_item_id/reviews/new
  def new
    @review = @media_item.reviews.new
  end

  # POST /media_items/:media_item_id/reviews
  def create
    @review = @media_item.reviews.new(review_params)
    @review.user = current_user
    
    if @review.save
      redirect_to media_item_path(@media_item), notice: 'Review was successfully created.'
    else
      render :new
    end
  end

  # GET /media_items/:media_item_id/reviews/:id/edit
  def edit
    authorize_user!
  end

  # PATCH/PUT /media_items/:media_item_id/reviews/:id
  def update
    authorize_user!
    if @review.update(review_params)
      redirect_to media_item_path(@media_item), notice: 'Review was successfully updated.'
    else
      render :edit
    end
  end

  # DELETE /media_items/:media_item_id/reviews/:id
  def destroy
    authorize_user!
    @review.destroy
    redirect_to media_item_path(@media_item), notice: 'Review was successfully deleted.'
  end

  private

  def set_media_item
    @media_item = MediaItem.find(params[:media_item_id])
  end

  def set_review
    @review = @media_item.reviews.find(params[:id])
  end

  def authorize_user!
    redirect_to media_items_path, notice: 'Not authorized' unless @review.user == current_user || current_user.moderator_or_higher?
  end

  def review_params
    params.require(:review).permit(:title, :rating, :body)
  end
end
