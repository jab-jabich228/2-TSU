class AttendancesController < ApplicationController
  before_action :require_student

  def create
    lesson = Current.user.expected_lessons.find(params[:lesson_id])

    unless lesson.active?
      return redirect_to pages_schedule_path, alert: "Регистрация на занятие закрыта"
    end

    attendance = lesson.attendances.find_or_initialize_by(student: Current.user)

    if attendance.persisted?
      return redirect_to pages_student_checkin_path(id: lesson.id), alert: "Вы уже отметились"
    end

    attendance.assign_attributes(
      checked_in_at: Time.current,
      attendance_method: "automatic",
      status: "pending"
    )

    if attendance.save
      redirect_to pages_student_checkin_path(id: lesson.id), notice: "Отметка отправлена преподавателю"
    else
      redirect_to pages_student_checkin_path(id: lesson.id), alert: attendance.errors.full_messages.join(", ")
    end
  rescue ActiveRecord::RecordNotUnique
    redirect_to pages_schedule_path, alert: "Вы уже отметились"
  end
end