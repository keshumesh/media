class CreatePlaylists < ActiveRecord::Migration[7.2]
  disable_ddl_transaction!

  def up
    execute <<-SQL
      CREATE TYPE playlist_visibility AS ENUM ('public', 'unlisted', 'private');
    SQL

    create_table :playlists do |t|

      t.uuid :uuid, default: "gen_random_uuid()", null: false
      t.string :name, null: false
      t.string :slug, null: false
      t.text :description
      t.boolean :is_public, default: true
      t.column :visibility, :playlist_visibility, default: 'public'
      t.string :thumbnail_key
      t.integer :total_items, default: 0
      t.bigint :total_views, default: 0
      t.bigint :user_id, null: false
      t.timestamps
    end
    add_index :playlists, :uuid, unique: true
    add_index :playlists, :slug, unique: true
    add_index :playlists, :user_id
    add_index :playlists, :created_at
    execute "CREATE INDEX CONCURRENTLY idx_playlists_month ON playlists USING btree ((date_trunc('month', created_at)))"
    add_foreign_key :playlists, :users
  end

  def down
    remove_foreign_key :playlists, :users
    execute "DROP INDEX CONCURRENTLY IF EXISTS idx_playlists_month"
    drop_table :playlists
    execute "DROP TYPE IF EXISTS playlist_visibility"
  end
end
