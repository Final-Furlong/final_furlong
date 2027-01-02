class Horses::MissingStatsJob < ApplicationJob
  queue_as :latency_5m

  def perform
    batch = GoodJob::Batch.new

    ids = Set.new
    Horses::Horse.not_stillborn.where.not(id: Racing::RacingStats.select(:horse_id)).find_each do |horse|
      batch.add(Horses::GenerateStatsJob.perform_later(id: horse.id))
      ids << horse.id
    end
    Horses::Horse.not_stillborn.where.not(id: ids).where.not(id: Horses::BreedingStats.select(:horse_id)).find_each do |horse|
      batch.add(Horses::GenerateStatsJob.perform_later(id: horse.id))
      ids << horse.id
    end
    Horses::Horse::Racehorse.active.not_stillborn.where.not(id: ids).where.not(id: Racing::RacehorseMetadata.select(:horse_id)).find_each do |horse|
      batch.add(Horses::GenerateStatsJob.perform_later(id: horse.id))
      ids << horse.id
    end
    Horses::Horse.not_stillborn.where.not(id: Horses::FutureEvent.select(:horse_id)).where.not(id: ids).where.not(state: %w[retired deceased]).find_each do |horse|
      next if horse.type == "Horses::Horse::Stud" && horse.famous_stud
      
      batch.add(Horses::GenerateStatsJob.perform_later(id: horse.id))
      ids << horse.id
    end

    batch.enqueue
    store_job_info(outcome: { horses: ids.count })
  end
end
