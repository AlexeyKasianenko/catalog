# frozen_string_literal: true

class FeedbacksController <ApplicationController
  def create
    @product = Product.find(params[:product_id])
    @feedback = @product.reviews.build(feedback_params)
    if @feedback.save
      redirect_to @product, notice: "Feedback was successfully created."
    else
      redirect_to @product, notice: "Feedback was not created."
    end
  end

  def export
    feedbacks = if params[:product_id].to_i == 0
                  Feedback.includes(:user, :product)
                else
                  Feedback.includes(:user, :product).where(product_id: params[:product_id])
    end
    csv = ExportFeedbacksService.call(feedbacks)
    send_data csv, filename: "feedbacks-#{Time.current.strftime('%Y%m%d%H%M%S')}.csv"
  end

  private

  def feedback_params
    params.require(:feedback).permit(:user_id, :rating, :comment)
  end
end
