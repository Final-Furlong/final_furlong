class Racing::JockeyAssignment::NotifyFinishedJob < ApplicationJob
  queue_as :latency_30s

  def perform(batch, _context)
    stable = Account::Stable.find(batch.properties[:stable_id])
    return unless stable

    Game::NotificationCreator.new.create_notification(
      type: ::Notifications::Racing::HorseJockeyAssignmentNotification,
      user: stable.user,
      params: { horses: batch.properties[:horse_count] }
    )
  end
end

