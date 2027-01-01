class Yearly::BreedersSeriesNotificationReminderJob < ApplicationJob
  queue_as :latency_30s

  def perform
    stables = 0
    Account::User.active.find_each do |user|
      stable = user.stable
      series = Account::StablePolicy.new(user, stable).outstanding_stable_breeders_series
      next if series.blank?

      Game::NotificationCreator.new.create_notification(
        type: ::Notifications::Racing::BreedersSeriesNominationReminderNotification,
        user:
      )
      stables += 1
    end
    store_job_info(outcome: { stables: })
  end
end

