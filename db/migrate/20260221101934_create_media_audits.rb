class CreateMediaAudits < ActiveRecord::Migration[7.2]
  def up
    execute <<-SQL
      CREATE TYPE media_audit_action AS ENUM ('create', 'update', 'publish', 'delete', 'moderate');
    SQL
    create_table :media_audits do |t|

      t.bigint :media_item_id, null: false
      t.bigint :user_id
      t.column :action, :media_audit_action
      t.jsonb :old_values
      t.jsonb :new_values
      t.inet :ip_address
      t.text :user_agent
      t.timestamps
    end
    add_index :media_audits, :media_item_id
    add_index :media_audits, :user_id
    add_index :media_audits, :created_at
    add_foreign_key :media_audits, :media_items
    add_foreign_key :media_audits, :users
  end

  def down
    remove_foreign_key :media_audits, :users
    remove_foreign_key :media_audits, :media_items
    drop_table :media_audits
    execute "DROP TYPE IF EXISTS media_audit_action"
  end
end
