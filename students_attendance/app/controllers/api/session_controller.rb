class Api::SessionController < ActionController::API
  def create
    login = params[:login].to_s.strip.downcase
    user = User.find_by("lower(login) = ?", login)

    unless user&.authenticate(params[:password].to_s)
      return render json: { error: "invalid_authenticate" }, status: :unauthorized
    end

    raw = SecureRandom.urlsafe_base64(32)
    user.update!(apiToken: Digest::SHA256.hexdigest(raw))

    render json: { token: raw, login: user.login }, status: :created
  end
end
