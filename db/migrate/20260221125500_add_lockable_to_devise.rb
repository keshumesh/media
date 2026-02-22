class AddLockableToDevise < ActiveRecord::Migration[7.2]
  def change
    change_table :users do |t|
      ## Lockable
      t.integer  :failed_attempts, default: 0, null: false
      t.string   :unlock_token
      t.datetime :locked_at
    end

    add_index :users, :unlock_token, unique: true
  end
end
