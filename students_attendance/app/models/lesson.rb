class Lesson < ApplicationRecord
  belongs_to :teacher, class_name: "User"
  belongs_to :room,    class_name: "Audience"
  has_many :lesson_groups, dependent: :destroy
  has_many :lesson_students, dependent: :destroy

  scope :ongoing, ->(at = Time.current) {
    where("starts_at <= :t AND ends_at >= :t", t: at)
  }
  def self.current_for(user, at = Time.current)
    ongoing(at).where(
      "EXISTS (SELECT 1 FROM lesson_students ls
                  WHERE ls.lesson_id = lessons.id AND ls.student_id = :uid)",
       uid: user.id
    ).order(starts_at: :desc).first
  end
end
