class ChatMessagePolicy < ApplicationPolicy
  def create?
    user.present?
  end

  def new?
    create?
  end

  def destroy?
    user&.role_admin? || user == record.user
  end

  def read?
    user.present?
  end

  class Scope < Scope
    def resolve
      scope.all
    end
  end
end
