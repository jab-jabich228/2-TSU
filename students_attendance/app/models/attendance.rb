class Attendance < ApplicationRecord
  belongs_to :student, class_name: "User"
  belongs_to :lesson

  enum :attendance_method, {
    automatic: "automatic",
    manual: "manual"
  }, validate: true

  enum :status, {
    pending: "pending",
    confirmed: "confirmed",
    rejected: "rejected"
  }, validate: true

  validates :checked_in_at, presence: true
  validates :student_id, uniqueness: { scope: :lesson_id }

  validate :student_is_expected

  private

  def student_is_expected
    return unless lesson && student_id

    unless lesson.lesson_students.exists?(student_id: student_id)
      errors.add(:student, "is not expected at this lesson")
    end
  end
end