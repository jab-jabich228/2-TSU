class User < ApplicationRecord
  has_secure_password
  has_many :sessions, dependent: :destroy

  normalizes :email_address, with: ->(e) { e.strip.downcase }
  PRESENCE_TTL = 10.minutes

  def markPresence!
    update!(
      presence: true,
      presenceUntil: PRESENCE_TTL.from_now,
      lastSeen: Time.current
    )
  end

  def presenceNow?
    presence? && presenceUntil.present? && presenceUntil.future?
  end
end
