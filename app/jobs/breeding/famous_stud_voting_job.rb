class Breeding::FamousStudVotingJob < ApplicationJob
  queue_as :latency_30s

  def perform
    deadline = Date.current + Config::Game.famous_stud_voting_days.days
    delete_nomination_notifications
    send_notifications(deadline)
    Breeding::FamousStudVoteProcessingJob.set(wait_until: deadline.end_of_day + 5.minutes).perform_later
  end

  private

  def delete_nomination_notifications
    Notifications::Breeding::Stud::FamousStudNominationNotification.delete_all
  end

  def send_notifications(deadline)
    Account::User.active.find_each do |user|
      Game::NotificationCreator.new.create_notification(
        type: ::Notifications::Breeding::Stud::FamousStudVotingNotification,
        user:,
        params: { date: deadline }
      )
    end
  end
end

