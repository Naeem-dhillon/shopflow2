# db/seeds.rb

puts "===== Seeding Started ====="

# -----------------------------
# CATEGORIES
# -----------------------------
puts "Seeding categories..."

categories = []

[
  { name: "Electronics", description: "Electronic items and gadgets" },
  { name: "Clothing",    description: "Men and women clothing" },
  { name: "Books",       description: "Educational and general books" }
].each do |data|
  categories << Category.find_or_create_by!(name: data[:name]) do |c|
    c.description = data[:description]
  end
end

puts "Categories seeded: #{Category.count}"

# -----------------------------
# USERS
# -----------------------------
puts "Seeding users..."

users = []

5.times do |i|
  users << User.find_or_create_by!(email: "user#{i + 1}@example.com") do |u|
    u.name   = "User #{i + 1}"
    u.phone  = "0300#{rand(1000000..9999999)}"
    u.role   = "customer"
    u.active = true
    u.password = "password123"
  end
end

puts "Users seeded: #{User.count}"

# -----------------------------
# PRODUCTS
# -----------------------------
puts "Seeding products..."

10.times do |i|
  Product.find_or_create_by!(sku: "SKU-#{i + 100}") do |p|
    p.name        = "Product #{i + 1}"
    p.description = "Dummy description for product #{i + 1}"
    p.price       = rand(500..5000)
    p.stock       = rand(1..50)
    p.active      = true
    p.category    = categories.sample
  end
end

puts "Products seeded: #{Product.count}"

# -----------------------------
# CARTS
# -----------------------------
puts "Seeding carts..."

users.each do |user|
  Cart.find_or_create_by!(user_id: user.id)
end

puts "Carts seeded: #{Cart.count}"

# -----------------------------
# CART ITEMS
# -----------------------------
puts "Seeding cart items..."

Cart.all.each do |cart|
  Product.limit(3).each do |product|
    CartItem.find_or_create_by!(
      cart_id: cart.id,
      product_id: product.id
    ) do |ci|
      ci.quantity = rand(1..3)
    end
  end
end

puts "Cart items seeded: #{CartItem.count}"

# -----------------------------
# ORDERS
# -----------------------------
puts "Seeding orders..."

users.each do |user|
  Order.find_or_create_by!(
    user_id: user.id,
    status: "pending"
  ) do |o|
    o.payment_method   = "cash_on_delivery"
    o.shipping_address = "Dummy Address, Karachi"
    o.total_price      = rand(1500..9000)
  end
end

puts "Orders seeded: #{Order.count}"

puts "===== Seeding Completed Successfully ====="
AdminUser.create!(email: 'admin@example.com', password: 'password', password_confirmation: 'password') if Rails.env.development?
User.create!(
  name: "Super Admin",
  email: "admin@example.com",
  password: "password",
  password_confirmation: "password",
  admin: true
)