class CreateReviews < ActiveRecord::Migration[7.2]
  disable_ddl_transaction!

  def up
    create_table :reviews do |t|

      t.bigint :user_id, null: false
      t.bigint :media_item_id, null: false
      t.integer :rating, null: false
      t.string :title, null: false
      t.text :body
      t.boolean :is_moderated, default: false
      t.timestamp :moderated_at
      t.bigint :moderator_id
      t.timestamps
    end
    add_index :reviews, :user_id
    add_index :reviews, :media_item_id
    add_index :reviews, :moderator_id
    add_index :reviews, [:user_id, :media_item_id], unique: true
    add_check_constraint :reviews, "rating >= 1 AND rating <= 5", name: "rating_range"
    add_foreign_key :reviews, :users
    add_foreign_key :reviews, :media_items
    add_foreign_key :reviews, :users, column: :moderator_id, name: "fk_reviews_moderators"
  end

  def down
    remove_foreign_key :reviews, column: :moderator_id
    remove_foreign_key :reviews, :media_items
    remove_foreign_key :reviews, :users
    remove_check_constraint :reviews, name: "rating_range"
    drop_table :reviews
  end
end
