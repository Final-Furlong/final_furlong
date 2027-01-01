class Horses::GenerateStatsJob < ApplicationJob
  queue_as :latency_30s

  def perform(id:)
    horse = Horses::Horse.find(id)
    return if horse.stillborn?

    Horses::MissingStatsCreator.new.create_stats(horse:)
  end
end

