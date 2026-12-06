class Api::PresenceController < ActionController::API
  def mark
    user = user_token
    device_id = params[:device_id].to_s.strip
    lesson = Lesson.current_for(user)
    fully = PresenceMark.find_by(device_id: device_id, lesson: lesson)
    if fully && fully.user_id != user.id
      return render json: { error: "device_already_used" }, status: :conflict
    end

    begin
      PresenceMark.create!(user: user, lesson: lesson, device_id: device_id, marked_at: Time.current)
    rescue ActiveRecord::RecordNotUnique
      unless PresenceMark.exists?(user_id: user.id, lesson_id: lesson.id)
        return render json: { error: "device_already_used" }, status: :conflict
      end
    end
    attendance = lesson.attendances.find_or_initialize_by(student: user)

    unless attendance.persisted?
      attendance.assign_attributes(
        checked_in_at: Time.current,
        attendance_method: "automatic",
        status: "confirmed"
      )
      attendance.save!
    end
    user.markPresence!
    render json: {
      login: user.login,
      presence: true,
      until: user.presenceUntil,
      lesson_id: lesson.id
    }
  end

  private

  def user_token
    scheme, token = request.headers["Authorization"].to_s.split(" ", 2)
    return unless scheme.to_s.downcase == "bearer" && token.present?

    User.find_by(apiToken: Digest::SHA256.hexdigest(token))
  end
end
