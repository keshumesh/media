class CreateMessageReads < ActiveRecord::Migration[7.2]
  def change
    create_table :message_reads do |t|
      t.references :chat_message, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true
      t.datetime :read_at, null: false
      t.timestamps
    end

    add_index :message_reads, [:chat_message_id, :user_id], unique: true, name: "index_message_reads_unique"
  end
end
