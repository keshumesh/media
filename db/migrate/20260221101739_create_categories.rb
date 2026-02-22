class CreateCategories < ActiveRecord::Migration[7.2]
  def up
    create_table :categories do |t|
      
      t.string :name, null: false, limit: 100
      t.string :slug, null: false, limit: 100
      t.text :description
      t.bigint :parent_id
      t.integer :level, default: 0
      t.integer :sort_order, default: 0
      t.timestamps
    end
    add_index :categories, :slug, unique: true
    add_index :categories, :parent_id
    add_foreign_key :categories, :categories, column: :parent_id, name: "fk_categories_parents"
  end

  def down
    remove_foreign_key :categories, column: :parent_id
    drop_table :categories
  end
end
