class CreateChatRooms < ActiveRecord::Migration[7.2]
  def change
    create_table :chat_rooms do |t|
      t.string :name, null: false
      t.bigint :created_by_id, null: false
      t.timestamps
    end

    add_index :chat_rooms, :name
    add_foreign_key :chat_rooms, :users, column: :created_by_id
  end
end
