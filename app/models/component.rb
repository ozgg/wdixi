# frozen_string_literal: true

# Component entity and settings
#
# Attributes:
#   active [Boolean]
#   created_at [DateTime]
#   priority [Integer]
#   settings [JSON]
#   slug [String]
#   updated_at [DateTime]
class Component < ApplicationRecord
  include FlatPriority

  validates :active, inclusion: { in: [true, false] }
  validates :slug,
            presence: true,
            uniqueness: { case_sensitive: false },
            format: { with: /\A[a-z][a-z0-9_]{1,93}[a-z0-9]\z/ }
end
