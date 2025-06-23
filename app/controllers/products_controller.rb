class ProductsController < ApplicationController
  before_action :set_product, only: [ :show ]

  def index
    @products = Product.search(search_params).order_by_rating
  end

  def show
  end

  private

  def set_product
    @product = Product.find(params[:id])
  end

  def search_params
    params.permit(:name, :min_rating, :max_rating)
  end
end
