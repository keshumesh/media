# Policy for Stream Sessions - Users can view/manage their own streams
class StreamSessionPolicy < ApplicationPolicy
  def index?
    user.present?  # Users can see their own streams
  end

  def show?
    user_is_owner_or_admin?
  end

  def create?
    user.present?  # Any authenticated user can start streaming
  end

  def new?
    create?
  end

  def start?
    create?
  end

  def update_status?
    user_is_owner_or_admin?
  end

  def destroy?
    user_is_owner_or_admin?
  end

  class Scope < Scope
    def resolve
      if user&.role_admin?
        scope.all
      else
        scope.where(user_id: user.id)
      end
    end
  end

  private

  def user_is_owner_or_admin?
    user.present? && (user == record.user || user.role_admin?)
  end
end
