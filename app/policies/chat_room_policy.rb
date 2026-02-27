class ChatRoomPolicy < ApplicationPolicy
  def index?
    user.present?
  end

  def show?
    user.present?
  end

  def create?
    user.present?
  end

  def new?
    create?
  end

  def update?
    user&.role_admin?
  end

  def edit?
    update?
  end

  def destroy?
    user&.role_admin?
  end

  class Scope < Scope
    def resolve
      scope.all
    end
  end
end
