# frozen_string_literal: true

# Migration for creating languages table
class CreateLanguages < ActiveRecord::Migration[8.1]
  def change
    create_table :languages, comment: 'Languages' do |t|
      t.string :code,
               limit: 35,
               collation: 'C',
               null: false,
               index: { unique: true },
               comment: 'Locale code (IETF BCP 47 / RFC 4656)'
      t.timestamps
    end
  end
end
