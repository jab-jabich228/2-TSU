class User < ApplicationRecord
  has_secure_password

  has_many :sessions, dependent: :destroy

  normalizes :email_address, with: ->(e) { e.strip.downcase }
  normalizes :login, with: ->(l) { l.strip.downcase }

  enum :role, {
    student: "student",
    teacher: "teacher"
  }, validate: true

  belongs_to :group, optional: true

  has_many :taught_lessons, class_name: "Lesson", foreign_key: :teacher_id, dependent: :restrict_with_error
  has_many :attendances, foreign_key: :student_id, dependent: :destroy
  has_many :lesson_students, foreign_key: :student_id, dependent: :delete_all
  has_many :presence_marks, dependent: :delete_all
  has_many :expected_lessons, through: :lesson_students, source: :lesson

  validates :email_address, presence: true, uniqueness: true
  validates :login, presence: true, uniqueness: true
  validates :full_name, presence: true
  validates :group, presence: true, if: :student?
  validates :group, absence: true, if: :teacher?
  validates :password, length: { minimum: 8 }, allow_nil: true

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
