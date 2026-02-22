class CreateUsers < ActiveRecord::Migration[7.2]
  def change
    create_table :users do |t|
      t.string :uuid, default: "gen_random_uuid()", null: false
      t.string :email, null: false
      t.string :username, null: false
      t.string :encrypted_password
      t.string :role, default: 'user'
      t.datetime :email_verified_at
      t.boolean :profile_complete, default: false
      t.string :subscription_tier, default: 'free'
      t.datetime :last_seen_at
      t.timestamps
    end
    add_index :users, :uuid, unique: true
    add_index :users, :email, unique: true
    add_index :users, :username, unique: true
  end
end