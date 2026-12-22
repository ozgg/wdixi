# frozen_string_literal: true

# User
#
# Attributes:
#   created_at [DateTime]
#   email [String] Primary email
#   email_confirmed [Boolean]
#   password_digest [String]
#   slug [String]
#   super_user [Boolean] User has super privileges
#   updated_at [DateTime]
class User < ApplicationRecord
  has_secure_password

  normalizes :email, with: -> { it.strip.presence }
  validates :email,
            uniqueness: { case_sensitive: false },
            allow_nil: true,
            format: URI::MailTo::EMAIL_REGEXP,
            length: { maximum: 200 }
  validates :email_confirmed, inclusion: { in: [true, false] }
  validates :slug,
            uniqueness: { case_sensitive: false },
            format: /\A[_a-z0-9]+\z/i,
            length: { minimum: 1, maximum: 20 }
  validates :super_user, inclusion: { in: [true, false] }
end
