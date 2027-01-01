Rails.application.configure do
  config.good_job = {
    preserve_job_records: true,
    retry_on_unhandled_error: false,
    on_thread_error: ->(exception) { Sentry.capture_exception(exception) },
    queues: "latency_30s:2; latency_2m,latency_30s:2; *:2",
    max_threads: 5,
    dequeue_query_sort: :scheduled_at,
    enable_cron: true,
    cron_graceful_restart_period: 10.minutes,
    cron: {
      auto_workouts: {
        cron: "34 0 * * *",
        class: "Workouts::AutoWorkoutJob",
        enabled_by_default: -> { Rails.env.production? }
      },
      auto_breed: {
        cron: "34 3 * * *",
        class: "Horses::AutobreedMaresJob",
        enabled_by_default: -> { Rails.env.production? }
      },
      canary_health_check: {
        cron: "*/5 * * * *",
        class: "CanaryJob",
        enabled_by_default: -> { Rails.env.production? }
      },
      daily_update: {
        cron: "17 1 * * *",
        class: "Daily::MorningUpdatesJob",
        enabled_by_default: -> { Rails.env.production? }
      },
      yearly_update: {
        cron: "1 1 1 1 *",
        class: "Yearly::StartOfYearJob",
        enabled_by_default: -> { Rails.env.production? }
      },
      yearly_bc_weanlings_reminder: {
        cron: "1 1 1 9 *",
        class: "Yearly::BreedersCupWeanlingNotificationReminderJob",
        enabled_by_default: -> { Rails.env.production? }
      },
      famous_stud_retirement: {
        cron: "1 3 25 11 *",
        class: "Breeding::FamousStudRetirementJob",
        enabled_by_default: -> { Rails.env.production? }
      },
      famous_stud_nomination: {
        cron: "1 3 25 11 *",
        class: "Breeding::FamousStudNominationJob",
        enabled_by_default: -> { Rails.env.production? }
      },
      famous_stud_voting: {
        cron: "1 3 17 12 *",
        class: "Breeding::FamousStudVotingJob",
        enabled_by_default: -> { Rails.env.production? }
      },
      horse_energy_fitness: {
        cron: "25 1 * * *",
        class: "Racing::EnergyFitnessUpdaterJob",
        enabled_by_default: -> { Rails.env.production? }
      },
      horse_natural_energy: {
        cron: "29 1 * * *",
        class: "Racing::NaturalEnergyUpdaterJob",
        enabled_by_default: -> { Rails.env.production? }
      },
      horse_racing_data: {
        cron: "7 2 * * *",
        class: "UpdateRacehorseStatsJob",
        enabled_by_default: -> { Rails.env.production? }
      },
      auction_create_monthly_auction: {
        cron: "1 0 1 1,3,4,5,7,9,10 *", # first day of every month that does not have another auction
        class: "Auctions::CreateMonthlyAuctionJob",
        enabled_by_default: -> { Rails.env.production? }
      },
      auction_create_broodmare: {
        cron: "9 0 1 12 *", # first day of Dec
        class: "Auctions::CreateBroodmareAuctionJob",
        enabled_by_default: -> { Rails.env.production? }
      },
      auction_create_two_year_old: {
        cron: "9 0 1 2 *", # first day of Feb
        class: "Auctions::CreateTwoYearOldAuctionJob",
        enabled_by_default: -> { Rails.env.production? }
      },
      auction_create_mixed: {
        cron: "9 0 1 6 *", # first day of June
        class: "Auctions::CreateMixedAuctionJob",
        enabled_by_default: -> { Rails.env.production? }
      },
      auction_create_select: {
        cron: "9 0 1 8 *", # first day of August
        class: "Auctions::CreateSelectAuctionJob",
        enabled_by_default: -> { Rails.env.production? }
      },
      auction_create_foal: {
        cron: "9 0 1 11 *", # first day of November
        class: "Auctions::CreateFoalAuctionJob",
        enabled_by_default: -> { Rails.env.production? }
      },
      auction_delete_empty: {
        cron: "45 23 * * *",
        class: "Daily::DeleteEmptyAuctionsJob",
        enabled_by_default: -> { Rails.env.production? }
      },
      auction_sales: {
        cron: "8 * * * *",
        class: "Auctions::TriggerSalesProcessingJob",
        enabled_by_default: -> { Rails.env.production? }
      },
      race_entry_filler: {
        cron: "14 9 * * 2,5", # Tues/Fri AM
        class: "Racing::RaceFiller::RaceJob",
        enabled_by_default: -> { Rails.env.production? }
      },
      race_entry_prerace: {
        cron: "14 10 * * 2,5", # Tues/Fri AM
        class: "Racing::PreRace::ProcessingJob",
        enabled_by_default: -> { Rails.env.production? }
      },
      race_entry_prerace_shipping: {
        cron: "50 10 * * 2,5", # Tues/Fri AM
        class: "Racing::PreRace::ShippingJob",
        enabled_by_default: -> { Rails.env.production? }
      },
      race_runner: {
        cron: "14 10 * * 3,6", # Wed/Sat AM
        class: "Racing::TriggerRaceJob",
        kwargs: -> { { date: Date.current } },
        set: -> { { good_job_label: ["race-run-#{Date.current}-1"] } },
        enabled_by_default: -> { Rails.env.production? }
      },
      race_future_entry_process: {
        cron: "44 2 * * 1,2,4,5", # Mon/Tues/Fri/Sat AM
        class: "Racing::FutureEntryProcessingJob",
        enabled_by_default: -> { Rails.env.production? }
      },
      race_breeders_cup_selection: {
        cron: "14 11 * 9,10 *", # Tues/Fri AM
        class: "Racing::BreedersCup::BulkSelectionJob",
        enabled_by_default: -> { Rails.env.production? }
      },
      race_breeders_series_selection: {
        cron: "20 11 * 10,11 *", # Tues/Fri AM
        class: "Racing::BreedersSeries::BulkSelectionJob",
        enabled_by_default: -> { Rails.env.production? }
      }
    },
    dashboard_default_locale: :en
  }
end

