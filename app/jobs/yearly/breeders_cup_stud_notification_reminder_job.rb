class Yearly::BreedersCupStudNotificationReminderJob < ApplicationJob
  queue_as :latency_30s

  def perform
    stables = 0
    Account::User.active.find_each do |user|
      stable = user.stable
      next unless Horses::Horse::Stud.active.exists?(owner: stable)

      missing_studs = 0
      Horses::Horse::Stud.active.where(owner: stable).find_each do |stud|
        missing_studs += 1 unless stud.nominations.current_year.exists?
      end
      next if missing_studs.zero?

      Game::NotificationCreator.new.create_notification(
        type: ::Notifications::Racing::BreedersCupStudNominationReminderNotification,
        user:
      )
      stables += 1
    end
    store_job_info(outcome: { stables: })
  end
end

