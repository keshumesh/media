class MediaItemPolicy < ApplicationPolicy
  attr_reader :user, :record

  def initialize(user, record)
    @user = user
    @record = record
  end

  # NEW action - Show the form (GET /media_items/new)
  def new?
    user.creator_or_higher?  # Only creators+ can see upload form
  end

  # CREATE action - Submit form (POST /media_items)
  def create?
    user.creator_or_higher?  # Same permission to submit
  end

  def index?
    true  # All authenticated users can list
  end

  def show?
    record.published? || user_has_access?
  end

  def update?
    user == record.user || user.moderator_or_higher?
  end

  def moderate?
    user.moderator_or_higher?
  end

  def destroy?
    user == record.user || user.admin?
  end

  # Strong params per action/role
  def permitted_attributes_for_create
    %i[title description duration genre tags age_rating release_date]
  end

  def permitted_attributes_for_update
    if user.admin?
      %i[title description status genre tags age_rating video_quality]
    elsif user == record.user
      %i[title description genre tags]
    else
      []
    end
  end

  private

  def user_has_access?
    user.present? && (user.creator_or_higher? || record.user_id == user.id)
  end

  class Scope < Scope
    def resolve
      if user.admin?
        scope.all
      elsif user.moderator_or_higher?
        scope.where(status: %i[published processing])
      else
        scope.published
      end
    end
  end
end
