class SubscriptionMailer < ApplicationMailer
  # Subject can be set in your I18n file at config/locales/en.yml
  # with the following lookup:
  #
  #   en.subscription_mailer.reminder.subject
  #
  def reminder(user, subscription)
    @subscription = subscription
    mail(
      to:      user.email,
      subject: "Your subscription expires #{helpers.time_ago_in_words(subscription.expires_at)}"
    )
  end
end
