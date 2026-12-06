require "csv"

class PagesController < ApplicationController
  allow_unauthenticated_access only: [:register, :login]

  before_action :require_teacher, only: [:teacher_lesson, :export, :download_csv]
  before_action :require_student, only: [:student_checkin]

  def register
    @groups = Group.order(:name)
  end

  def login
  end

  def schedule
    @lessons = available_lessons.order(:starts_at)
  end

  def teacher_lesson
    @lesson = find_lesson
    return head :not_found unless @lesson

    @groups = @lesson.groups
    @students = @lesson.students
    @attendances = @lesson.attendances
  end

  def student_checkin
    @lesson = find_lesson
    return head :not_found unless @lesson

    @attendance = @lesson.attendances.find_by(student: Current.user)
  end

  def export
    @groups = Group.joins(:lessons).where(lessons: { teacher_id: Current.user.id }).distinct
  end

  def download_csv
    attendances = Attendance.joins(:lesson).where(lessons: { teacher_id: Current.user.id })

    if params[:group_id].present? && params[:group_id] != "all"
      attendances = attendances.joins(:student).where(users: { group_id: params[:group_id] })
    end

    csv = "﻿" + CSV.generate(col_sep: ";") do |row|
      row << ["Дата", "Дисциплина", "Вид занятия", "Группа", "ФИО", "Статус", "Время отметки", "Способ"]

      attendances.includes(student: :group, lesson: :room).each do |att|
        row << [
          att.lesson.starts_at.to_date,
          att.lesson.subject,
          att.lesson.lesson_type,
          att.student.group&.name,
          att.student.full_name,
          att.status,
          att.checked_in_at,
          att.attendance_method
        ]
      end
    end

    send_data csv, filename: "attendance.csv", type: "text/csv; charset=utf-8"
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