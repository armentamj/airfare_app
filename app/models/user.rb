class User < ApplicationRecord
  has_secure_password
  has_many :sessions, dependent: :destroy

  normalizes :email_address, with: ->(e) { e.strip.downcase }

  generates_token_for :password_reset, expires_in: 1.hour do
    password_salt&.last(10)
  end

  def verify_email!
    update!(email_verified: true, email_verified_at: Time.current)
  end
end
