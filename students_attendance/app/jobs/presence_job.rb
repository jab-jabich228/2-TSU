class PresenceJob < ApplicationJob
  def perform
    User.where(presence: true)
           .where(presenceUntil: ..Time.current)
           .update_all(presence: false)
  end
end
