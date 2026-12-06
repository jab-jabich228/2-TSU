class Audience < ApplicationRecord
  has_many :lessons, foreign_key: :room_id, dependent: :restrict_with_error

  normalizes :number, with: ->(n) {n.strip.downcase}

  validates :number, presence: true
  validates :building, presence: true
  validates :number, uniqueness: {scope: :building}
end