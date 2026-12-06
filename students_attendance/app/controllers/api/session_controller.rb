class Api::SessionController < ActionController::API
  def create
    email = (params[:email].presence || params[:login]).to_s.strip.downcase
    user = User.find_by(email_address: email)

    unless user&.authenticate(params[:password].to_s)
      return render json: { error: "invalid_authenticate" }, status: :unauthorized
    end

    raw = SecureRandom.urlsafe_base64(32)
    user.update!(apiToken: Digest::SHA256.hexdigest(raw))

    render json: { token: raw, login: user.login, email: user.email_address }, status: :created
  end
end
