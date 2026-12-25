# frozen_string_literal: true

# Create table for Item moves for Inventory component
class CreateInventoryMoves < ActiveRecord::Migration[8.1]
  # rubocop:disable-next Metrics/MethodLength
  def change
    create_table :inventory_moves, comment: 'Inventory: move history for items' do |t|
      t.bigint :item_id, null: false, comment: 'Item (inventory_items with place = false)'
      t.bigint :place_id, comment: 'Place (inventory_items with place = true)'
      t.timestamps
    end

    add_foreign_key :inventory_moves,
                    :inventory_items,
                    column: :item_id,
                    on_update: :cascade,
                    on_delete: :cascade

    add_foreign_key :inventory_moves,
                    :inventory_items,
                    column: :place_id,
                    on_update: :cascade,
                    on_delete: :nullify
  end
end
