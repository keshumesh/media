# Policy for Playlists - Users can create/manage their own playlists
class PlaylistPolicy < ApplicationPolicy
  def index?
    user.present?
  end

  def show?
    record.public? || user_is_owner_or_admin?
  end

  def create?
    user.present?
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
      if user&.role_admin?
        scope.all
      else
        scope.where(user_id: user.id).or(scope.where(visibility: 'public'))
      end
    end
  end

  private

  def user_is_owner_or_admin?
    user.present? && (user == record.user || user.role_admin?)
  end
end
