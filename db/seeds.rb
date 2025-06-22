require 'ffaker'

# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

5.times do |i|
  User.find_or_create_by!(
    email: FFaker::Internet.email,
    first_name: FFaker::Name.first_name,
    last_name: FFaker::Name.last_name
  )
end

10.times do |i|
  Product.find_or_create_by!(
    name: FFaker::Product.product_name,
    description: FFaker::Lorem.paragraph,
    price: (i + 1) * 10.00,
    stock_quantity: (i + 1) * 5,
    image_url: FFaker::Image.url
  )
end

Product.all.each do |product|
  5.times do
    product.reviews.find_or_create_by!(
      comment: FFaker::Lorem.paragraph,
      rating: rand(1..5),
      user: User.order("RANDOM()").first
    )
  end
end
