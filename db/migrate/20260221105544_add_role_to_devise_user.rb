class AddRoleToDeviseUser < ActiveRecord::Migration[7.2]
  # Role column already exists in users table from initial migration
  # This migration is kept for history but performs no operations
  def change
  end
end
