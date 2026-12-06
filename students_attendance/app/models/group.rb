class Group < ApplicationRecord
  has_many :students, -> { where(role: "student") }, class_name: "User", dependent: :restrict_with_error

  has_many :lesson_groups, dependent: :delete_all
  has_many :lessons, through: :lesson_groups

  validates :name, presence: true, uniqueness: true
end