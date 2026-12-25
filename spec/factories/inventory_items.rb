# frozen_string_literal: true

FactoryBot.define do
  factory :inventory_item do
    user
    sequence(:name) { |i| "Item #{i}" }

    trait :place do
      place { true }
    end
  end
end
