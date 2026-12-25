# frozen_string_literal: true

# Inventory: Item
#
# Attributes:
#   created_at [DateTime]
#   name [String]
#   place [Boolean] Can contain other items
#   updated_at [DateTime]
#   user_id [User] (references)
class InventoryItem < ApplicationRecord
  belongs_to :user

  has_many :moves,
           class_name: 'InventoryMove',
           foreign_key: :item_id,
           dependent: :delete_all,
           inverse_of: :item

  validates :name,
            presence: true,
            length: { maximum: 100, minimum: 1 },
            uniqueness: { scope: :user_id }
  validates :place,
            inclusion: { in: [true, false] }
end
