class SubscriptionReminderJob < ApplicationJob
  queue_as :default

  # Called from scheduler (whenever or cron) or directly
  def perform
    Subscription
      .where(expires_at: 3.days.from_now.beginning_of_day..3.days.from_now.end_of_day)
      .includes(:user)
      .find_each do |sub|
        SubscriptionMailer.reminder(sub.user, sub).deliver_later
      end
  end
end
