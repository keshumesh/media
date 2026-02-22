class CreatePlaylistItems < ActiveRecord::Migration[7.2]
  disable_ddl_transaction!

  def up
    create_table :playlist_items do |t|

      t.bigint :playlist_id, null: false
      t.bigint :media_item_id, null: false
      t.integer :position, null: false
      t.timestamp :added_at, default: -> { "NOW()" }
      t.timestamps
    end
    add_index :playlist_items, :playlist_id
    add_index :playlist_items, :media_item_id
    add_index :playlist_items, :position
    add_index :playlist_items, :added_at
    add_index :playlist_items, [:playlist_id, :position], unique: true
    execute "CREATE INDEX CONCURRENTLY idx_playlist_items_month ON playlist_items USING btree ((date_trunc('month', added_at)))"
    add_foreign_key :playlist_items, :playlists
    add_foreign_key :playlist_items, :media_items
  end

  def down
    remove_foreign_key :playlist_items, :media_items
    remove_foreign_key :playlist_items, :playlists
    execute "DROP INDEX CONCURRENTLY IF EXISTS idx_playlist_items_month"
    drop_table :playlist_items
  end
end
