class Daily::DeleteReminderNotificationsJob < ApplicationJob
  queue_as :latency_30s

  def perform
    return if run_today?

    count = if Date.current > stud_nomination_date
      ::Notifications::Racing::BreedersCupStudNominationReminderNotification.delete_all
    elsif Date.current > stable_bs_nomination_date
      ::Notifications::Racing::BreedersSeriesNominationReminderNotification
    elsif Date.current > weanling_nomination_date
      ::Notifications::Racing::BreedersCupWeanlingNominationReminderNotification.delete_all
    end
    store_job_info(outcome: { count: })
  end

  private

  def stable_bs_nomination_date
    Date.new(Date.current.year, Config::Racing.breeders_series_nomination_deadline_month, Config::Racing.breeders_series_nomination_deadline_day)
  end

  def stud_nomination_date
    Date.new(Date.current.year, Config::Racing.breeders_cup_stud_nomination_deadline_month, Config::Racing.breeders_cup_stud_nomination_deadline_day)
  end

  def weanling_nomination_date
    Date.new(Date.current.year, 12, 31)
  end
end

