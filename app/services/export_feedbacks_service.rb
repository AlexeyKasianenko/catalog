# frozen_string_literal: true

class ExportFeedbacksService
  require 'csv'

  def self.call(feedbacks)
    new.call(feedbacks)
  end

  def call(feedbacks)
    generate_csv(feedbacks)
  end

  private

  def generate_csv(feedbacks)
    CSV.generate(headers: true) do |csv|
      csv << ['User Email', 'User Name', 'Product Name', 'Rating', 'Comment', 'Created At']

      feedbacks.each do |feedback|
        csv << [
          feedback.user.email,
          feedback.user.full_name,
          feedback.product.name,
          feedback.rating,
          feedback.comment,
          feedback.created_at.strftime('%Y-%m-%d %H:%M:%S')
        ]
      end
    end
  end
end
