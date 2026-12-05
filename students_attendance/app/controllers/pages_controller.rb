require 'csv'
class PagesController < ApplicationController
  allow_unauthenticated_access only: [:login, :register, :create_user]

  def register
    @groups = Group.all
  end
  def create_user
    user = User.new(params.require(:user).permit(:full_name, :email_address, :login, :password, :role, :group_id))
    if user.save
      start_new_session_for(user)
      redirect_to pages_schedule_path
    else
      redirect_to pages_register_path
    end
  end

  def login
  end

  def schedule
    @lessons = Lesson.all
  end

  def update_attendance
    lesson = Lesson.find(params[:lesson_id])
    present_ids = params[:present_studIds] || []

    lesson.groups.each do |group|
      group.students.each do |student|
        att = Attendance.find_or_initialize_by(lesson: lesson, student: student)
        if present_ids.include?(student.id.to_s)
          att.checked_in_at ||= Time.current
          att.attendance_method ||= "manual"
          att.status = "confirmed"
          att.save
        elsif att.persisted?
          att.update(status: "rejected")
        end
      end
    end

    redirect_to pages_teacher_lesson_path(id: lesson.id)
  end

  def teacher_lesson
    @lesson = params[:id] ? Lesson.find(params[:id]) : Lesson.first
    @groups = @lesson ? @lesson.groups : []
  end

  def student_checkin
    @lesson = params[:id] ? Lesson.find(params[:id]) : Lesson.first
  end

  def checkin
    lesson = Lesson.find(params[:lesson_id])
    att = Attendance.find_or_initialize_by(lesson: lesson, student: Current.user)
    att.checked_in_at = Time.current
    att.attendance_method = "automatic"
    att.status = "pending"
    att.save
    redirect_to pages_student_checkin_path(id: lesson.id)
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
      att.attendance_method
    ]
  end
    csv_data = "\uFEFF" + CSV.generate(col_sep: ";") do |csv|
      csv << headers
      rows.each {|row| csv << row}
    end
    send_data csv_data, filename: "attendance_#{Date.today}.csv", type: "text/csv; charset=utf-8"
  end
end
