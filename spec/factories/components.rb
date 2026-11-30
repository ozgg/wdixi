# frozen_string_literal: true

FactoryBot.define do
  factory :component do
    sequence(:slug) { |i| "component_#{i}" }
  end
end
