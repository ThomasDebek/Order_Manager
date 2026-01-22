require 'faker'

Order.destroy_all
puts "Orders cleared"

STATUSES = %w[pending paid shipped]

10.times do
  Order.create!(
    user_name: Faker::Name.name,
    total_price: rand(50..1000),
    status: STATUSES.sample,
    created_at: rand(0..7).days.ago
  )
end

puts "Created #{Order.count} orders"
