# Policy for Playlist Items - Users can manage items in their playlists
class PlaylistItemPolicy < ApplicationPolicy
  def index?
    record.playlist.public? || user_is_owner_or_admin?
  end

  def show?
    index?
  end

  def create?
    user_is_owner_or_admin?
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

  def move?
    user_is_owner_or_admin?
  end

  class Scope < Scope
    def resolve
      scope.all  # Scoping handled by Playlist
    end
  end

  private

  def user_is_owner_or_admin?
    user.present? && (user == record.playlist.user || user.role_admin?)
  end
end
