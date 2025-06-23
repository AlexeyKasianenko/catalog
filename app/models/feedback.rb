class Feedback < ApplicationRecord
  belongs_to :user
  belongs_to :product

  validates :comment, presence: true, length: { minimum: 3 }
  validates :rating, presence: true, numericality: { only_integer: true, greater_than_or_equal_to: 1, less_than_or_equal_to: 5 }

  RATINGS = (1..5).freeze
end
