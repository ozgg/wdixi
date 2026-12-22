# frozen_string_literal: true

# Create table for User model
class CreateUsers < ActiveRecord::Migration[8.1]
  # rubocop:disable-next Metrics/MethodLength
  def change
    create_table :users, comment: 'Users' do |t|
      t.string :slug,
               collation: 'C',
               null: false,
               index: { unique: true },
               comment: 'Slug (case-insensitive)'
      t.string :password_digest, null: false
      t.string :email, collation: 'C', comment: 'Primary email'
      t.boolean :email_confirmed, null: false, default: false
      t.boolean :super_user, null: false, default: false

      t.timestamps
    end
  end
end
