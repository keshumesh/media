# Policy for Reviews - Users can create/edit/delete their own reviews
class ReviewPolicy < ApplicationPolicy
  def index?
    true
  end

  def show?
    true
  end

  def create?
    user.present?  # Any authenticated user can create reviews
  end

  def new?
    create?
  end

  def update?
    user_is_owner_or_admin?
  end

  def edit?
    update?
  end

  def destroy?
    user_is_owner_or_admin?
  end

  class Scope < Scope
    def resolve
      scope.all
    end
  end

  private

  def user_is_owner_or_admin?
    user.present? && (user == record.user || user.role_admin?)
  end
end
