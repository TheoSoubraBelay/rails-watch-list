class ReviewsController < ApplicationController
  before_action :set_list

  def create
    @review = @list.reviews.new(review_params)
    if @review.save
      redirect_to @list
    else
      @bookmark = Bookmark.new
      render "lists/show", status: :unprocessable_entity
    end
  end

  def destroy
    review = @list.reviews.find(params[:id])
    review.destroy
    redirect_to @list, status: :see_other
  end

  private

  def set_list
    @list = List.find(params[:list_id])
  end

  def review_params
    params.require(:review).permit(:content, :rating)
  end
end
