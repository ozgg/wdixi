# frozen_string_literal: true

FactoryBot.define do
  factory :inventory_move do
    transient do
      user { association(:user) }
    end

    item { association(:inventory_item, user:) }
    place { association(:inventory_item, :place, user:) }
  end
end
