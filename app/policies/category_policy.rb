# Policy for Categories - Admin only can manage, all can view
class CategoryPolicy < ApplicationPolicy
  def index?
    true
  end

  def show?
    true
  end

  def create?
    user&.role_admin?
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
