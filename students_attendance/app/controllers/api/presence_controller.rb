class Api::PresenceController < ActionController::API
  def mark
    user=studentToken
    user.markPresence!
    render json: {
        login: user.login,
        presence: true,
        until: user.presenceUntil
      }
  end
  private
  def studentToken
    scheme, token=request.headers["Authorization"].to_s.split(" ",2)
    return unless scheme.to_s.downcase == "bearer" && token.present?
    User.find_by(apiToken: Digest::SHA256.hexdigest(token))
  end
end
