# frozen_string_literal: true

# Create table for Component model
class CreateComponents < ActiveRecord::Migration[8.1]
  # rubocop:disable-next Metrics/MethodLength
  def change
    create_table :components, comment: 'Project components' do |t|
      t.string :slug,
               null: false,
               collation: 'C',
               index: { unique: true },
               comment: 'Component identifier'
      t.integer :priority, limit: 2, default: 1, null: false
      t.boolean :active, null: false, default: true
      t.jsonb :settings, null: false, default: {}
      t.timestamps
    end
  end
end
