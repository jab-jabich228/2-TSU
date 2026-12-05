class Group < ApplicationRecord
  has_many :students, -> { where(role: "student") }, class_name: "User"

  has_many :lesson_groups
  has_many :lessons, through: :lesson_groups

  validates :name, presence: true, uniqueness: true
end