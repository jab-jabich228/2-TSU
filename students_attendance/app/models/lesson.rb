class Lesson < ApplicationRecord
  belongs_to :teacher
  belongs_to :room
end
