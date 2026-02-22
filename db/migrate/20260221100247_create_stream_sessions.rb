class CreateStreamSessions < ActiveRecord::Migration[7.2]
  disable_ddl_transaction!

  def up
      execute <<-SQL

        CREATE TYPE stream_quality AS ENUM ('144p', '360p', '720p', '1080p', '4k');
        CREATE TYPE stream_status AS ENUM ('watching', 'paused', 'completed', 'abandoned');
      SQL

    create_table :stream_sessions do |t|
      t.string :session_uuid, default: "gen_random_uuid()", null: false
      t.bigint :user_id, null: false
      t.bigint :media_item_id, null: false
      t.timestamp :session_start, default: -> { "NOW()" }
      t.timestamp :session_end
      t.string :device_type
      t.string :platform
      t.inet :ip_address
      t.string :country_code, limit: 2
      t.column :quality, :stream_quality, default: '720p'
      t.integer :avg_bitrate
      t.bigint :total_bytes
      t.integer :buffering_events, default: 0
      t.column :status, :stream_status, default: 'watching'
      t.timestamps
    end
    add_index :stream_sessions, :session_uuid, unique: true
    add_index :stream_sessions, :user_id
    add_index :stream_sessions, :media_item_id
    add_index :stream_sessions, :session_start
    add_index :stream_sessions, :session_end
    add_index :stream_sessions, :device_type
    add_index :stream_sessions, :platform
    add_index :stream_sessions, :ip_address
    add_index :stream_sessions, :country_code
    add_index :stream_sessions, :quality
    add_index :stream_sessions, :status
    add_foreign_key :stream_sessions, :users
    add_foreign_key :stream_sessions, :media_items
  end

  def down
    remove_foreign_key :stream_sessions, :media_items
    remove_foreign_key :stream_sessions, :users
    drop_table :stream_sessions
    execute "DROP TYPE IF EXISTS stream_status"
    execute "DROP TYPE IF EXISTS stream_quality"
  end
end
