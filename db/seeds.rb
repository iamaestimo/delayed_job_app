# Users
User.create!(email: "john@example.com")
User.create!(email: "jane@example.com")

# Subscriptions
Subscription.create!(user: User.first, expires_at: 5.days.from_now)
Subscription.create!(user: User.second, expires_at: 2.days.from_now)
