class Lesson < ApplicationRecord
  belongs_to :teacher, class_name: "User"
  belongs_to :room, class_name: "Audience"

  has_many :lesson_groups
  has_many :groups, through: :lesson_groups

  has_many :lesson_students
  has_many :students, through: :lesson_students

  has_many :attendances

  enum :lesson_type, {
    lecture: "lecture",
    practice: "practice",
    laboratory: "laboratory"
  }, validate: true

  enum :status, {
    scheduled: "scheduled",
    active: "active",
    completed: "completed"
  }, validate: true

  validates :subject, :starts_at, :ends_at, presence: true

  validate :correct_time_range
  validate :correct_teacher_role

  private

  def correct_time_range
    return unless starts_at && ends_at

    if ends_at <= starts_at
      errors.add(:ends_at, "must be after starts_at")
    end
  end

  def correct_teacher_role
    unless teacher&.teacher?
      errors.add(:teacher, "must have teacher role")
    end
  end
end