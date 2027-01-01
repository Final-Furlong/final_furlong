class Yearly::BreedersCupWeanlingNotificationReminderJob < ApplicationJob
  queue_as :latency_30s

  def perform
    stables = 0
    Account::User.active.find_each do |user|
      stable = user.stable
      next unless Horses::Horse::Foal.weanling.active.managed_by(stable).joins(sire: :nominations).where(sire: { stud_breeders_cup_nominations: { year: Date.current.year } }).where.missing(:breeders_cup_nomination).exists?

      Game::NotificationCreator.new.create_notification(
        type: ::Notifications::Racing::BreedersCupWeanlingNominationReminderNotification,
        user:
      )
      stables += 1
    end
    store_job_info(outcome: { stables: })
  end
end

