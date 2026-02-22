class ChangeMediaItemsUuidColumnTypeToUuid < ActiveRecord::Migration[7.2]
  def change
    execute "ALTER TABLE media_items ALTER COLUMN uuid DROP DEFAULT"
    execute "ALTER TABLE media_items ALTER COLUMN uuid TYPE uuid USING CASE WHEN uuid = 'gen_random_uuid()' THEN gen_random_uuid() ELSE uuid::uuid END"
    execute "ALTER TABLE media_items ALTER COLUMN uuid SET DEFAULT gen_random_uuid()"
  end
end
