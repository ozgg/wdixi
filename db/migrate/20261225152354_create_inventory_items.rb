# frozen_string_literal: true

# Create table for Item in Inventory component
class CreateInventoryItems < ActiveRecord::Migration[8.1]
  def change
    create_table :inventory_items, comment: 'Inventory: items and places' do |t|
      t.references :user, null: false, foreign_key: { on_update: :cascade, on_delete: :cascade }
      t.string :name, null: false
      t.boolean :place, null: false, default: false, comment: 'May contain other items'
      t.timestamps
    end

    add_index :inventory_items, %i[user_id name], unique: true
  end
end
