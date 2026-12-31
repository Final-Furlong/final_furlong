class Racing::JockeyAssignment::HorseJob < ApplicationJob
  include GoodJob::ActiveJobExtensions::Concurrency

  queue_as :latency_30s

  retry_on ActiveRecord::RecordInvalid

  good_job_concurrency_rule(
    label: -> { "horse-jockeys-#{arguments.first[:id]}" },
    enqueue_limit: 1
  )

  def perform(id:)
    horse = Horses::Horse.find(id)
    return unless horse.racehorse?
    return unless horse.active?
    return unless (options = horse.race_options)
    return if options.first_jockey && options.second_jockey && options.third_jockey

    best_jockeys = Racing::HorseJockeyRelationship.where(horse:).for_type(options.racehorse_type).ordered_by_happiness.limit(3).to_a
    ids = []
    best_jockeys.each do |relationship|
      ids << relationship.jockey_id
    end
    while ids.count < 3
      jockey = Racing::Jockey.send(options.racehorse_type.to_sym).where.not(id: ids).order("RANDOM()").limit(1).first
      ids << jockey.id
    end
    ids.each_with_index do |jockey_id, index|
      case index
      when 0
        options.first_jockey_id ||= jockey_id
      when 1
        options.second_jockey_id ||= jockey_id
      when 2
        options.third_jockey_id ||= jockey_id
      end
    end
    options.save
  end
end

