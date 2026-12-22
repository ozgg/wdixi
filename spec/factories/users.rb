# frozen_string_literal: true

FactoryBot.define do
  factory :user do
    sequence(:slug) { |i| "user#{i}" }
    password_digest { BCrypt::Password.create('secret') }
  end
end
