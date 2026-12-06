class LessonStatusJob < ApplicationJob
  def perform(now = Time.current)
    Lesson.where(status: "scheduled").where("starts_at <= ?", now).update_all(status: "active")
    Lesson.where(status: "active").where("ends_at < ?", now).update_all(status: "completed")
  end
end
