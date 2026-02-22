class ChangeStreamSessionsUuidColumnTypeToUuid < ActiveRecord::Migration[7.2]
  def change
    execute "ALTER TABLE stream_sessions ALTER COLUMN session_uuid DROP DEFAULT"
    execute "ALTER TABLE stream_sessions ALTER COLUMN session_uuid TYPE uuid USING CASE WHEN session_uuid = 'gen_random_uuid()' THEN gen_random_uuid() ELSE session_uuid::uuid END"
    execute "ALTER TABLE stream_sessions ALTER COLUMN session_uuid SET DEFAULT gen_random_uuid()"
  end
end
