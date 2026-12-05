class LessonGroup < ApplicationRecord
  belongs_to :lesson
  belongs_to :group

  validates :group_id, uniqueness: {scope: :lesson_id}
end