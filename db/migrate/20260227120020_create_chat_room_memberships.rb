class CreateChatRoomMemberships < ActiveRecord::Migration[7.2]
  def change
    create_table :chat_room_memberships do |t|
      t.references :chat_room, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true
      t.string :role, null: false, default: "member"
      t.timestamps
    end

    add_index :chat_room_memberships, [:chat_room_id, :user_id], unique: true, name: "index_chat_room_memberships_unique"
  end
end
