class Horses::SetupRacehorseJob < ApplicationJob
  queue_as :latency_30s

  retry_on ActiveRecord::RecordInvalid

  def perform(id:)
    horse = Horses::Horse::Racehorse.find(id)
    return unless horse

    horse.setup_racing
  end
end

