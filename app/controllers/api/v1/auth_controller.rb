module Api
  module V1
    class AuthController < ApplicationController
      
      # POST /api/v1/auth/register
      def register
        user = User.new(user_params)
        
        if user.save
          token = generate_token(user.id.to_s)
          render json: {
            message: "Бүртгэл амжилттай",
            token: token,
            user: {
              id: user.id,
              username: user.username,
              email: user.email
            }
          }, status: :created
        else
          render json: { errors: user.errors.full_messages }, status: :unprocessable_entity
        end
      end

      # POST /api/v1/auth/login
      def login
        user = User.find_by(email: params[:email])

        if user&.authenticate(params[:password])
          token = generate_token(user.id.to_s)
          render json: {
            message: "Нэвтрэлт амжилттай",
            token: token,
            user: {
              id: user.id,
              username: user.username,
              email: user.email
            }
          }, status: :ok
        else
          render json: { error: "Имэйл эсвэл нууц үг буруу" }, status: :unauthorized
        end
      end

      private

      def user_params
        params.permit(:username, :email, :password, :password_confirmation)
      end

      def generate_token(user_id)
        JWT.encode(
          { user_id: user_id, exp: 7.days.from_now.to_i },
          Rails.application.secret_key_base,
          "HS256"
        )
      end
    end
  end
end