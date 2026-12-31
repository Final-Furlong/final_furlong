module Racing
  class TriggerRaceJob < ApplicationJob
    include GoodJob::ActiveJobExtensions::Concurrency

    queue_as :latency_2m

    class RaceRunError < StandardError; end
    class CodeSetupError < StandardError; end
    class PreRaceError < StandardError; end

    retry_on HTTParty::NetworkError
    retry_on RaceRunError
    retry_on TypeError

    good_job_concurrency_rule(
      label: -> { "race-run-#{arguments.first[:date]}-#{arguments.first[:number]}" },
      enqueue_limit: 2,
      perform_limit: 1
    )

    def perform(date: Date.current, number: 1)
      race = Racing::RaceSchedule.find_by(date:, number:)
      return unless race

      if Racing::RaceEntry.joins(:race).where(race:).needs_pre_race.exists?
        User::SendDeveloperNotifications.call(title: "FF Races Need Attention", message: "Races are missing pre-race stuff!")
        raise PreRaceError.new("Race #{race.id} needs pre-race stuff!")
      end

      if Racing::RaceResult.exists?(date:, number:)
        if max_race?(number:)
          return
        else
          Racing::TriggerRaceJob.set(good_job_labels: ["race-run-#{date}-#{number + 1}"], wait: 10.seconds).perform_later(date:, number: number + 1)
        end
      end

      response = HTTParty.post(url, body: { id: race.id }, headers: { "X_API_KEY" => api_key })
      set_sentry_context(response)
      if response.blank? || response.parsed_response&.blank?
        Racing::TriggerRaceJob.set(good_job_labels: ["race-run-#{date}-#{number}"], wait: 10.seconds).perform_later(date:, number:)
      elsif response.code == 200
        if max_race?(number:)
          Racing::RaceResultFinisherJob.set(good_job_labels: ["race-finish-#{date}"], wait: 1.minute).perform_later(date:)
        else
          Racing::TriggerRaceJob.set(good_job_labels: ["race-run-#{date}-#{number + 1}"], wait: 10.seconds).perform_later(date:, number: number + 1)
        end
      else
        body = JSON.parse(response.parsed_response, symbolize_names: true)
        message = body[:message]
        if message == "cannot write to file" || message.starts_with?("Cannot open ")
          raise CodeSetupError.new(message)
        else
          raise RaceRunError.new(message)
        end
      end
    end

    private

    def url
      Rails.application.credentials.php_app.url!
    end

    def api_key
      Rails.application.credentials.php_app.api_key!
    end

    def set_sentry_context(response)
      if Rails.env.local?
        Rails.logger.info response.inspect
      else
        Sentry.configure_scope do |scope|
          scope.set_context(
            "response",
            { http_data: response }
          )
        end
      end
    end

    def max_race?(number:)
      number == Config::Racing.max_races_per_day
    end
  end
end

