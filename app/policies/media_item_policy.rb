class MediaItemPolicy < ApplicationPolicy
  attr_reader :user, :record

  def initialize(user, record)
    @user = user
    @record = record
  end

  # ADMIN ONLY: Show the upload form (GET /media_items/new)
  def new?
    user&.role_admin?
  end

  # ADMIN ONLY: Submit upload form (POST /media_items)
  def create?
    user&.role_admin?
  end

  # All can view media list
  def index?
    true
  end

  # Published content visible to all, others only to owner/admin
  def show?
    return true if record.published?
    user_is_owner_or_admin?
  end

  # ADMIN ONLY: Edit media
  def edit?
    user&.role_admin?
  end

  # ADMIN ONLY: Update media
  def update?
    user&.role_admin?
  end

  # ADMIN ONLY: Moderate media
  def moderate?
    user&.role_admin?
  end

  # ADMIN ONLY: Delete media
  def destroy?
    user&.role_admin?
  end

  # ADMIN ONLY: Upload video, image, or media files
  def upload_file?
    user&.role_admin?
  end

  # Strong params - only admin can set any attributes
  def permitted_attributes_for_create
    if user&.role_admin?
      %i[title description file_key content_type status category_id release_date]
    else
      []
    end
  end

  def permitted_attributes_for_update
    if user&.role_admin?
      %i[title description file_key content_type status category_id release_date]
    else
      []
    end
  end

  private

  def user_is_owner_or_admin?
    user.present? && (user == record.user || user.role_admin?)
  end

  class Scope < Scope
    def resolve
      if user&.role_admin?
        scope.all
      else
        scope.published
      end
    end
  end
end
