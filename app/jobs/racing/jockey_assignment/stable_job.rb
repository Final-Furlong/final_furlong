class Racing::JockeyAssignment::StableJob < ApplicationJob
  include GoodJob::ActiveJobExtensions::Concurrency

  queue_as :latency_5m

  retry_on ActiveRecord::RecordInvalid

  good_job_concurrency_rule(
    label: -> { "stable-jockeys-#{arguments.first[:id]}" },
    enqueue_limit: 1
  )

  def perform(id:)
    stable = Account::Stable.find(id)
    return unless stable

    batch = GoodJob::Batch.new
    horse_count = 0
    Horses::Horse::Racehorse.managed_by(stable).active.joins(:race_options).where(race_options: { first_jockey_id: nil }).find_each do |horse|
      batch.add(Racing::JockeyAssignment::HorseJob.set(good_job_labels: ["horse-jockey-#{horse.id}"]).perform_later(id: horse.id))
      horse_count += 1
    end
    batch.enqueue(on_finish: Racing::JockeyAssignment::NotifyFinishedJob, horse_count:, stable_id: id)
  end
end

