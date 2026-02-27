class CategoriesController < ApplicationController
  before_action :authenticate_user!, except: [:index, :show]
  before_action :set_category, only: [:show, :edit, :update, :destroy]

  # GET /categories
  def index
    @categories = Category.all.order(:name)
  end

  # GET /categories/:id
  def show
    @media_items = @category.media_items.paginate(page: params[:page], per_page: 10)
  end

  # GET /categories/new
  def new
    @category = Category.new
    authorize @category, :new?
  rescue Pundit::NotAuthorizedError
    redirect_to categories_path, alert: "Only administrators can create categories. Please contact an admin for access."
  end

  # POST /categories
  def create
    @category = Category.new(category_params)
    authorize @category, :create?
    
    if @category.save
      redirect_to @category, notice: 'Category was successfully created.'
    else
      render :new, status: :unprocessable_entity
    end
  rescue Pundit::NotAuthorizedError
    redirect_to categories_path, alert: "Only administrators can create categories."
  end

  # GET /categories/:id/edit
  def edit
    authorize @category, :edit?
  rescue Pundit::NotAuthorizedError
    redirect_to categories_path, alert: "Only administrators can edit categories."
  end

  # PATCH/PUT /categories/:id
  def update
    authorize @category, :update?
    
    if @category.update(category_params)
      redirect_to @category, notice: 'Category was successfully updated.'
    else
      render :edit, status: :unprocessable_entity
    end
  rescue Pundit::NotAuthorizedError
    redirect_to categories_path, alert: "Only administrators can update categories."
  end

  # DELETE /categories/:id
  def destroy
    authorize @category, :destroy?
    @category.destroy
    redirect_to categories_url, notice: 'Category was successfully destroyed.'
  rescue Pundit::NotAuthorizedError
    redirect_to categories_path, alert: "Only administrators can delete categories."
  end

  private

  def set_category
    @category = Category.find(params[:id])
  end

  def category_params
    params.require(:category).permit(:name, :description, :parent_id, :sort_order)
  end
end
