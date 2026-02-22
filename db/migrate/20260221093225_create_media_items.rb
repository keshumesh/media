class CreateMediaItems < ActiveRecord::Migration[7.2]
  disable_ddl_transaction!

  def up
    execute <<-SQL
      CREATE TYPE media_status AS ENUM ('draft', 'processing', 'published', 'archived');
      CREATE TYPE video_quality_type AS ENUM ('360p', '480p', '720p', '1080p', '4K');
    SQL

    create_table :media_items do |t|
      t.string :uuid, default: "gen_random_uuid()", null: false
      t.string :title, null: false
      t.string :slug, null: false
      t.text :description
      t.interval :duration
      t.string :file_key
      t.string :thumbnail_key
      t.string :poster_key
      t.column :status, :media_status, default: 'draft'
      t.string :content_type
      t.column :video_quality, :video_quality_type, default: '720p'
      t.bigint :filesize
      t.integer :bitrate
      t.string :codec
      t.string :container_format
      t.jsonb :genres, default: []
      t.tsvector :tags, default: ''
      t.integer :age_rating
      t.date :release_date
      t.jsonb :countries, default: []
      t.jsonb :languages, default: []
      t.jsonb :cast_crew, default: {}
      t.bigint :user_id, null: false
      t.bigint :category_id
      t.bigint :total_views, default: 0
      t.decimal :avg_rating, precision: 3, scale: 2, default: 0
      t.integer :total_ratings, default: 0
      t.timestamp :published_at
      t.timestamp :processed_at 
      t.timestamps
    end
    add_index :media_items, :uuid, unique: true
    add_index :media_items, :slug, unique: true
    add_index :media_items, :status
    add_index :media_items, :tags, using: 'gin'
    add_index :media_items, :genres, using: 'gin' 
    add_index :media_items, :user_id
    add_index :media_items, :created_at
    execute "CREATE INDEX CONCURRENTLY idx_media_items_month ON media_items USING btree ((date_trunc('month', created_at)))"
    add_foreign_key :media_items, :users
  end

  def down
    remove_foreign_key :media_items, :users
    execute "DROP INDEX CONCURRENTLY IF EXISTS idx_media_items_month"
    drop_table :media_items
    execute "DROP TYPE IF EXISTS video_quality_type"
    execute "DROP TYPE IF EXISTS media_status"
  end
end
