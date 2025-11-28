class ReviewsController < ApplicationController
  before_action :require_login

  def create
    @movie = Movie.find(params[:movie_id])
    @review = @movie.reviews.build(review_params)
    @review.user = current_user

    if @review.save
      redirect_to @movie, notice: "Avaliação criada com sucesso!"
    else
      redirect_to @movie, alert: @review.errors.full_messages.join(", ")
    end
  end

  def destroy
    @review = current_user.reviews.find(params[:id])
    @review.destroy
    redirect_to movie_path(@review.movie), notice: "Avaliação removida com sucesso!"
  end

  private

  def review_params
    params.require(:review).permit(:title, :content, :rating)
  end

  def require_login
    unless current_user
      redirect_to login_path, alert: "Você precisa estar logado para realizar essa ação."
    end
  end
end
