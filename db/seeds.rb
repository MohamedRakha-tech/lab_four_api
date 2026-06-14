# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
User.destroy_all
Post.destroy_all

u1 = User.create!(
  name: "Ahmed",
  email: "ahmed@test.com"
)

u2 = User.create!(
  name: "Ali",
  email: "ali@test.com"
)

Post.create!(
  title: "Rails API",
  content: "Learning Rails API",
  user: u1
)

Post.create!(
  title: "REST API",
  content: "CRUD operations",
  user: u2
)