# frozen_string_literal: true

# Inventory: Item movement
#
# Attributes:
#   created_at [DateTime]
#   item_id [InventroyItem] item
#   place_id [InventroyItem] (optional) current place
#   updated_at [DateTime]
class InventoryMove < ApplicationRecord
  belongs_to :item, class_name: 'InventoryItem'
  belongs_to :place, class_name: 'InventoryItem', optional: true

  validate :place_ownership
  validate :place_type

  private

  def place_ownership
    return if place_id.nil?
    return if place.user_id == item&.user_id

    errors.add(:place, :has_different_owner)
  end

  def place_type
    return if place.nil?
    return if place.place?

    errors.add(:place, :is_not_place)
  end
end
