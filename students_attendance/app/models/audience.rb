class Audience < ApplicationRecord
  has_many :lessons, foreign_key: :room_id

  normalizes :number, with: ->(n) {n.strip.downcase}

  validates :number, presence: true
  validates :building, presence: true
  validates :number, uniqueness: {scope: :building}
end