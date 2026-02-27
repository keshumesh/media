# Base policy for all Pundit policies
class ApplicationPolicy
  attr_reader :user, :record

  def initialize(user, record)
    @user = user
    @record = record
  end

  # Default deny all actions
  def index?
    false
  end

  def show?
    false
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

  class Scope
    def initialize(user, scope)
      @user = user
      @scope = scope
    end

    def resolve
      raise NotImplementedError, "You must define #resolve in #{self.class}"
    end

    private

    attr_reader :user, :scope
  end
end
