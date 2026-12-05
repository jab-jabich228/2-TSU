class LessonStudent < ApplicationRecord
  belongs_to :lesson
  belongs_to :student, class_name: "User"

  validates :student_id, uniqueness: {scope: :lesson_id}
  validate :correct_student_role

  private

  def correct_student_role
    unless student&.student?
      errors.add(:student, "must have student role")
    end
  end
end