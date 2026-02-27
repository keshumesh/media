# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[7.2].define(version: 2026_02_27_120040) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pgcrypto"
  enable_extension "plpgsql"

  # Custom types defined in this database.
  # Note that some types may not work with other database engines. Be careful if changing database.
  create_enum "media_audit_action", ["create", "update", "publish", "delete", "moderate"]
  create_enum "media_status", ["draft", "processing", "published", "archived"]
  create_enum "playlist_visibility", ["public", "unlisted", "private"]
  create_enum "stream_quality", ["144p", "360p", "720p", "1080p", "4k"]
  create_enum "stream_status", ["watching", "paused", "completed", "abandoned"]
  create_enum "video_quality_type", ["360p", "480p", "720p", "1080p", "4K"]

  create_table "active_storage_attachments", force: :cascade do |t|
    t.string "name", null: false
    t.string "record_type", null: false
    t.bigint "record_id", null: false
    t.bigint "blob_id", null: false
    t.datetime "created_at", null: false
    t.index ["blob_id"], name: "index_active_storage_attachments_on_blob_id"
    t.index ["record_type", "record_id", "name", "blob_id"], name: "index_active_storage_attachments_uniqueness", unique: true
  end

  create_table "active_storage_blobs", force: :cascade do |t|
    t.string "key", null: false
    t.string "filename", null: false
    t.string "content_type"
    t.text "metadata"
    t.string "service_name", null: false
    t.bigint "byte_size", null: false
    t.string "checksum"
    t.datetime "created_at", null: false
    t.index ["key"], name: "index_active_storage_blobs_on_key", unique: true
  end

  create_table "active_storage_variant_records", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.string "variation_digest", null: false
    t.index ["blob_id", "variation_digest"], name: "index_active_storage_variant_records_uniqueness", unique: true
  end

  create_table "categories", force: :cascade do |t|
    t.string "name", limit: 100, null: false
    t.string "slug", limit: 100, null: false
    t.text "description"
    t.bigint "parent_id"
    t.integer "level", default: 0
    t.integer "sort_order", default: 0
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["parent_id"], name: "index_categories_on_parent_id"
    t.index ["slug"], name: "index_categories_on_slug", unique: true
  end

  create_table "chat_messages", force: :cascade do |t|
    t.bigint "chat_room_id", null: false
    t.bigint "user_id", null: false
    t.text "content"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["chat_room_id"], name: "index_chat_messages_on_chat_room_id"
    t.index ["created_at"], name: "index_chat_messages_on_created_at"
    t.index ["user_id"], name: "index_chat_messages_on_user_id"
  end

  create_table "chat_room_memberships", force: :cascade do |t|
    t.bigint "chat_room_id", null: false
    t.bigint "user_id", null: false
    t.string "role", default: "member", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["chat_room_id", "user_id"], name: "index_chat_room_memberships_unique", unique: true
    t.index ["chat_room_id"], name: "index_chat_room_memberships_on_chat_room_id"
    t.index ["user_id"], name: "index_chat_room_memberships_on_user_id"
  end

  create_table "chat_rooms", force: :cascade do |t|
    t.string "name", null: false
    t.bigint "created_by_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_chat_rooms_on_name"
  end

  create_table "media_audits", force: :cascade do |t|
    t.bigint "media_item_id", null: false
    t.bigint "user_id"
    t.enum "action", enum_type: "media_audit_action"
    t.jsonb "old_values"
    t.jsonb "new_values"
    t.inet "ip_address"
    t.text "user_agent"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["created_at"], name: "index_media_audits_on_created_at"
    t.index ["media_item_id"], name: "index_media_audits_on_media_item_id"
    t.index ["user_id"], name: "index_media_audits_on_user_id"
  end

  create_table "media_items", force: :cascade do |t|
    t.uuid "uuid", default: -> { "gen_random_uuid()" }, null: false
    t.string "title", null: false
    t.string "slug", null: false
    t.text "description"
    t.interval "duration"
    t.string "file_key"
    t.string "thumbnail_key"
    t.string "poster_key"
    t.enum "status", default: "draft", enum_type: "media_status"
    t.string "content_type"
    t.enum "video_quality", default: "720p", enum_type: "video_quality_type"
    t.bigint "filesize"
    t.integer "bitrate"
    t.string "codec"
    t.string "container_format"
    t.jsonb "genres", default: []
    t.tsvector "tags", default: ""
    t.integer "age_rating"
    t.date "release_date"
    t.jsonb "countries", default: []
    t.jsonb "languages", default: []
    t.jsonb "cast_crew", default: {}
    t.bigint "user_id", null: false
    t.bigint "category_id"
    t.bigint "total_views", default: 0
    t.decimal "avg_rating", precision: 3, scale: 2, default: "0.0"
    t.integer "total_ratings", default: 0
    t.datetime "published_at", precision: nil
    t.datetime "processed_at", precision: nil
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index "date_trunc('month'::text, created_at)", name: "idx_media_items_month"
    t.index ["created_at"], name: "index_media_items_on_created_at"
    t.index ["genres"], name: "index_media_items_on_genres", using: :gin
    t.index ["slug"], name: "index_media_items_on_slug", unique: true
    t.index ["status"], name: "index_media_items_on_status"
    t.index ["tags"], name: "index_media_items_on_tags", using: :gin
    t.index ["user_id"], name: "index_media_items_on_user_id"
    t.index ["uuid"], name: "index_media_items_on_uuid", unique: true
  end

  create_table "message_reads", force: :cascade do |t|
    t.bigint "chat_message_id", null: false
    t.bigint "user_id", null: false
    t.datetime "read_at", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["chat_message_id", "user_id"], name: "index_message_reads_unique", unique: true
    t.index ["chat_message_id"], name: "index_message_reads_on_chat_message_id"
    t.index ["user_id"], name: "index_message_reads_on_user_id"
  end

  create_table "playlist_items", force: :cascade do |t|
    t.bigint "playlist_id", null: false
    t.bigint "media_item_id", null: false
    t.integer "position", null: false
    t.datetime "added_at", precision: nil, default: -> { "now()" }
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index "date_trunc('month'::text, added_at)", name: "idx_playlist_items_month"
    t.index ["added_at"], name: "index_playlist_items_on_added_at"
    t.index ["media_item_id"], name: "index_playlist_items_on_media_item_id"
    t.index ["playlist_id", "position"], name: "index_playlist_items_on_playlist_id_and_position", unique: true
    t.index ["playlist_id"], name: "index_playlist_items_on_playlist_id"
    t.index ["position"], name: "index_playlist_items_on_position"
  end

  create_table "playlists", force: :cascade do |t|
    t.uuid "uuid", default: -> { "gen_random_uuid()" }, null: false
    t.string "name", null: false
    t.string "slug", null: false
    t.text "description"
    t.boolean "is_public", default: true
    t.enum "visibility", default: "public", enum_type: "playlist_visibility"
    t.string "thumbnail_key"
    t.integer "total_items", default: 0
    t.bigint "total_views", default: 0
    t.bigint "user_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index "date_trunc('month'::text, created_at)", name: "idx_playlists_month"
    t.index ["created_at"], name: "index_playlists_on_created_at"
    t.index ["slug"], name: "index_playlists_on_slug", unique: true
    t.index ["user_id"], name: "index_playlists_on_user_id"
    t.index ["uuid"], name: "index_playlists_on_uuid", unique: true
  end

  create_table "reviews", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.bigint "media_item_id", null: false
    t.integer "rating", null: false
    t.string "title", null: false
    t.text "body"
    t.boolean "is_moderated", default: false
    t.datetime "moderated_at", precision: nil
    t.bigint "moderator_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["media_item_id"], name: "index_reviews_on_media_item_id"
    t.index ["moderator_id"], name: "index_reviews_on_moderator_id"
    t.index ["user_id", "media_item_id"], name: "index_reviews_on_user_id_and_media_item_id", unique: true
    t.index ["user_id"], name: "index_reviews_on_user_id"
    t.check_constraint "rating >= 1 AND rating <= 5", name: "rating_range"
  end

  create_table "stream_sessions", force: :cascade do |t|
    t.uuid "session_uuid", default: -> { "gen_random_uuid()" }, null: false
    t.bigint "user_id", null: false
    t.bigint "media_item_id", null: false
    t.datetime "session_start", precision: nil, default: -> { "now()" }
    t.datetime "session_end", precision: nil
    t.string "device_type"
    t.string "platform"
    t.inet "ip_address"
    t.string "country_code", limit: 2
    t.enum "quality", default: "720p", enum_type: "stream_quality"
    t.integer "avg_bitrate"
    t.bigint "total_bytes"
    t.integer "buffering_events", default: 0
    t.enum "status", default: "watching", enum_type: "stream_status"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["country_code"], name: "index_stream_sessions_on_country_code"
    t.index ["device_type"], name: "index_stream_sessions_on_device_type"
    t.index ["ip_address"], name: "index_stream_sessions_on_ip_address"
    t.index ["media_item_id"], name: "index_stream_sessions_on_media_item_id"
    t.index ["platform"], name: "index_stream_sessions_on_platform"
    t.index ["quality"], name: "index_stream_sessions_on_quality"
    t.index ["session_end"], name: "index_stream_sessions_on_session_end"
    t.index ["session_start"], name: "index_stream_sessions_on_session_start"
    t.index ["session_uuid"], name: "index_stream_sessions_on_session_uuid", unique: true
    t.index ["status"], name: "index_stream_sessions_on_status"
    t.index ["user_id"], name: "index_stream_sessions_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.uuid "uuid", default: -> { "gen_random_uuid()" }, null: false
    t.string "email", null: false
    t.string "username"
    t.string "encrypted_password"
    t.string "role", default: "user"
    t.datetime "email_verified_at"
    t.boolean "profile_complete", default: false
    t.string "subscription_tier", default: "free"
    t.datetime "last_seen_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.string "confirmation_token"
    t.datetime "confirmed_at"
    t.datetime "confirmation_sent_at"
    t.integer "failed_attempts", default: 0, null: false
    t.string "unlock_token"
    t.datetime "locked_at"
    t.integer "sign_in_count", default: 0, null: false
    t.datetime "current_sign_in_at"
    t.datetime "last_sign_in_at"
    t.string "current_sign_in_ip"
    t.string "last_sign_in_ip"
    t.datetime "timeout_at"
    t.string "unconfirmed_email"
    t.index ["confirmation_token"], name: "index_users_on_confirmation_token", unique: true
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
    t.index ["unlock_token"], name: "index_users_on_unlock_token", unique: true
    t.index ["username"], name: "index_users_on_username", unique: true
    t.index ["uuid"], name: "index_users_on_uuid", unique: true
  end

  add_foreign_key "active_storage_attachments", "active_storage_blobs", column: "blob_id"
  add_foreign_key "active_storage_variant_records", "active_storage_blobs", column: "blob_id"
  add_foreign_key "categories", "categories", column: "parent_id", name: "fk_categories_parents"
  add_foreign_key "chat_messages", "chat_rooms"
  add_foreign_key "chat_messages", "users"
  add_foreign_key "chat_room_memberships", "chat_rooms"
  add_foreign_key "chat_room_memberships", "users"
  add_foreign_key "chat_rooms", "users", column: "created_by_id"
  add_foreign_key "media_audits", "media_items"
  add_foreign_key "media_audits", "users"
  add_foreign_key "media_items", "users"
  add_foreign_key "message_reads", "chat_messages"
  add_foreign_key "message_reads", "users"
  add_foreign_key "playlist_items", "media_items"
  add_foreign_key "playlist_items", "playlists"
  add_foreign_key "playlists", "users"
  add_foreign_key "reviews", "media_items"
  add_foreign_key "reviews", "users"
  add_foreign_key "reviews", "users", column: "moderator_id", name: "fk_reviews_moderators"
  add_foreign_key "stream_sessions", "media_items"
  add_foreign_key "stream_sessions", "users"
end
