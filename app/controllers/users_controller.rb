class UsersController < ApplicationController
  def new
    @user = User.new
  end

  def create
    @user = User.new(user_params)
    if @user.save
      session[:user_id] = @user.id #login automatico
      redirect_to movies_path, notice: "Usuário criado com sucesso!"
    else
      render :new, status: :unprocessable_entity
    end  
  end

  def show
    @user = User.find(params[:id])
    @reviews = @user.reviews.includes(:movie)
  end

  private

  def user_params
    params.require(:user).permit(:username, :email, :password, :password_confirmation)
  end
end
