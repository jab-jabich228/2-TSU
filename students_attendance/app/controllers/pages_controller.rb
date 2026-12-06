require 'csv'
class PagesController < ApplicationController
  def register
    @groups = Group.all
  end

  def login
  end

  def schedule
    @lessons = Lesson.all
  end

  def teacher_lesson
    @lesson = params[:id] ? Lesson.fing(params[:id]) : Lesson.first
    @groups = @lesson ? @lesson.groups : []
  end

  def student_checkin
    @lesson = params[:id] ? Lesson.find(params[:id]) : Lesson.first
  end

  def export
    @groups = Group.all
  end

  def download_csv
    headers = ["Дата", "Номер пары", "Дисциплина", "Вид занятия", "Группа", "ФИО студента", "Статус", "Время отметки", "Способ"]
    attendances = Attendance.includes(student: :group, lesson: :room).all
    if params[:group_id].present? && params[:group_id] != "all"
      attendances = attendances.joins(:student).where(users: {group_id: params[:group_id]})
    end
    rows = attendances.map do |att| [
      att.lesson.starts_at.to_date,
      att.lesson.starts_at,
      att.lesson.subject,
      att.lesson.lesson_type,
      att.student.group.name,
      att.student.full_name,
      att.status,
      att.checked_in_at,
      att.method
    ]
  end
    csv_data = "\uFEFF" + CSV.generate(col_sep: ";") do |csv|
      csv << headers
      rows.each {|row| csv << row}
    end
    send_data csv_data, filename: "attendance_#{Date.today}.csv", type: "text/csv; charset=utf-8"
  end
end

  private

  def available_lessons
    if Current.user.teacher?
      Current.user.taught_lessons
    else
      Lesson.joins(:lesson_groups).where(lesson_groups: { group_id: Current.user.group_id }).distinct
    end
  end

  def find_lesson
    if params[:id].present?
      available_lessons.find(params[:id])
    else
      available_lessons.order(:starts_at).first
    end
  end
end