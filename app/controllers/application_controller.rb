class ApplicationController < ActionController::API
  private

  def authenticate_user!
    token = request.headers["Authorization"]&.split(" ")&.last
    
    unless token
      render json: { error: "Token байхгүй" }, status: :unauthorized
      return
    end

    decoded = JWT.decode(token, Rails.application.secret_key_base, true, algorithm: "HS256")
    @current_user = User.find(decoded[0]["user_id"])

  rescue JWT::ExpiredSignature
    render json: { error: "Token хугацаа дууссан" }, status: :unauthorized
  rescue JWT::DecodeError
    render json: { error: "Token буруу" }, status: :unauthorized
  rescue Mongoid::Errors::DocumentNotFound
    render json: { error: "Хэрэглэгч олдсонгүй" }, status: :unauthorized
  end
end