class Product < ApplicationRecord
  has_many :reviews, class_name: "Feedback", foreign_key: :product_id, dependent: :destroy

  validates :name, presence: true, uniqueness: true
  validates :description, presence: true
  validates :price, presence: true, numericality: { greater_than_or_equal_to: 0 }
  validates :stock_quantity, presence: true, numericality: { only_integer: true, greater_than_or_equal_to: 0 }

  scope :with_name, ->(name) { where("name LIKE ?", "%#{name}%") }
  scope :with_min_rating, ->(min_rating = 1) {
    joins(:reviews)
    .group("products.id")
    .having("AVG(feedbacks.rating) >= ?", min_rating.to_f)
  }
  scope :with_max_rating, ->(max_rating = 5) {
    joins(:reviews)
      .group("products.id")
      .having("AVG(feedbacks.rating) <= ?", max_rating.to_f)
  }
  scope :order_by_rating, -> {
    joins(:reviews)
    .group("products.id")
    .order("AVG(feedbacks.rating) DESC")
  }

  def rating
    reviews.average(:rating).to_f.round(2)
  end

  def self.search(search_params)
    products = Product.all
    products = products.with_name(search_params[:name]) if search_params[:name].present?
    products = products.with_min_rating(search_params[:min_rating]) if search_params[:min_rating].present?
    products = products.with_max_rating(search_params[:max_rating]) if search_params[:max_rating].present?
    products
  end
end
