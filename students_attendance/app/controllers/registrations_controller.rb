class RegistrationsController < ApplicationController
  allow_unauthenticated_access only: [:new, :create]

  def new
    @user = User.new
    @groups = Group.order(:name)
  end

  def create
    @user = User.new(user_params)
    @user.role = "student"

    if @user.save
      start_new_session_for @user
      redirect_to root_path, notice: "Registration successful"
    else
      @groups = Group.order(:name)
      flash.now[:alert] = @user.errors.full_messages.to_sentence
      render :new, status: :unprocessable_entity
    end
  end

  private

  def user_params
    params.require(:user).permit(:login, :full_name, :email_address, :password, :password_confirmation, :group_id)
  end
end