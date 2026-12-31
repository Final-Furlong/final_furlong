ActiveRecordDoctor.configure do
  # Global settings affect all detectors.
  global :ignore_tables, [
    # Ignore internal Rails-related tables.
    "ar_internal_metadata",
    "schema_migrations",
    "action_text_rich_texts",
    "active_storage_attachments",
    "active_storage_blobs",
    "solid_cable_messages",
    "solid_cache_entries",
    "friendly_id_slugs",

    # Add project-specific tables here.
    /\Aff_/,
    /\Agood_job_/
  ]

  global :ignore_models, [
    "ActionMailbox::InboundEmail",
    "ActionText::EncryptedRichText",
    "ActionText::RichText",
    "ActiveStorage::Attachment",
    "ActiveStorage::Blob",
    "ActiveStorage::VariantRecord",
    "SolidCable::Message",
    "SolidCache::Entry",
    "GoodJob::BatchRecord",
    "GoodJob::DiscreteExecution",
    "GoodJob::Execution",
    "GoodJob::Job",
    "GoodJob::Process",
    "GoodJob::Setting",
    "Audited::Audit",
    "FriendlyId::Slug",
    "Legacy::ColorWar",
    "Legacy::ColorWarActivity",
    "Legacy::ColorWarEntry",
    "Legacy::ColorWarGuess",
    "Legacy::ColorWarGuessOrder",
    "Legacy::ColorWarPrize",
    "Legacy::ColorWarPrizeOffer",
    "Legacy::ColorWarRaceVote",
    "Legacy::ColorWarResult",
    "Legacy::ColorWarScore",
    "Legacy::ColorWarSecret",
    "Legacy::ColorWarSetting",
    "Legacy::ColorWarSignup",
    "Legacy::ColorWarTeam",
    "Legacy::Donation",
    "Legacy::FrequentlyAskedQuestion",
    "Legacy::FrequentlyAskedQuestionAnswer",
    "Legacy::FrequentlyAskedQuestionArticle",
    "Legacy::FrequentlyAskedQuestionCategory",
    "Legacy::FrequentlyAskedQuestionQuestion",
    "Legacy::JockeyRecord",
    "Legacy::Record",
    "Legacy::SpeedRecord",
    "Legacy::StableNote"
  ]

  detector :missing_non_null_constraint,
    ignore_columns: [
      "stables.public_id",
      "users.public_id",
      "auctions.public_id",
      "horses.public_id",
      "jockeys.public_id",
      "racetracks.public_id",
      "auction_horses.public_id"
    ]

  detector :missing_presence_validation,
    ignore_attributes: [
      "GoodJob::ConcurrencyClaim.job_id",
      "GoodJob::ConcurrencyClaim.state",
      "GoodJob::ConcurrencyClaim.key",
      "Horses::Horse.status",
      "Horses::Horse::Broodmare.status",
      "Horses::Horse::Foal.status",
      "Horses::Horse::Racehorse.status",
      "Horses::Horse::Stud.status",
      "Account::Setting.dark_mode",
      "Account::Stable.bred_horses_count",
      "Account::Stable.horses_count",
      "Account::Stable.unborn_horses_count",
      "Account::User.encrypted_password",
      "Account::User.failed_attempts",
      "Account::User.sign_in_count",
      "Auctions::Bid.bid_at", # default now() in db
      "Horses::Horse.foals_count",
      "Horses::Horse.unborn_foals_count",
      "Horses::Stallion.foals_count",
      "Horses::Stallion.unborn_foals_count",
      "Horses::BreedingStats.soundness",
      "Horses::Stud::StallionOption.outside_mares_count",
      "Horses::Stud::StallionOption.total_booked_count",
      "Racing::TrainingSchedule.horses_count",
      "Racing::TrainingSchedule.sunday_activities",
      "Racing::TrainingSchedule.monday_activities",
      "Racing::TrainingSchedule.tuesday_activities",
      "Racing::TrainingSchedule.wednesday_activities",
      "Racing::TrainingSchedule.thursday_activities",
      "Racing::TrainingSchedule.friday_activities",
      "Racing::TrainingSchedule.saturday_activities",
      "Racing::FutureRaceEntry.equipment", # default 0
      "Racing::RaceEntry.post_parade", # default 0
      "Racing::RaceEntry.weight", # default 0
      "Racing::RaceResultHorse.earnings", # default 0
      "Racing::RaceResultHorse.points", # default 0
      "Racing::RaceResult.horses_count" # default 0
    ]

  detector :missing_unique_indexes,
    ignore_columns: [
      "Account::User(username)", # includes discarded_at WHERE
      "Account::User(email)", # includes discarded_at WHERE
      "Horses::StallionOption(horse_id)", # indexed as stud_id
      "Racing::DistanceRaceRecord(horse_id)", # group by horse_id view
      "Racing::ConditionRaceRecord(horse_id)", # group by horse_id view
      "Racing::RaceTypeRaceRecord(horse_id)", # group by horse_id view
      "Racing::SurfaceRaceRecord(horse_id)", # group by horse_id view
      "Racing::LifetimeRaceRecord(horse_id)", # group by horse_id view
      "Racing::RaceQualification(horse_id)", # group by horse_id view
      "Racing::TrackSeasonInfo(location_id, season)", # enum that doesn't need lower
      "Racing::StableLifetimeRaceRecord(stable_id)", # group by stable_id view
      "Racing::Qualifications::BreedersCupJuvenile(horse_id)", # view
      "Racing::Qualifications::BreedersCupJuvenileTurf(horse_id)", # view
      "Racing::Qualifications::BreedersCupJuvenileFilly(horse_id)", # view
      "Racing::Qualifications::BreedersCupJuvenileTurfFilly(horse_id)", # view
      "Racing::Qualifications::BreedersCupTurf(horse_id)", # view
      "Racing::Qualifications::BreedersCupTurfFilly(horse_id)", # view
      "Racing::Qualifications::BreedersCupSprint(horse_id)", # view
      "Racing::Qualifications::BreedersCupTurfSprint(horse_id)", # view
      "Racing::Qualifications::BreedersCupMile(horse_id)", # view
      "Racing::Qualifications::BreedersCupDirtMile(horse_id)", # view
      "Racing::Qualifications::BreedersCupTurf(horse_id)", # view
      "Racing::Qualifications::BreedersCupClassic(horse_id)", # view
      "Racing::Qualifications::BreedersCupFillyAndMareSprint(horse_id)", # view
      "Racing::Qualifications::BreedersCupFillyAndMareTurf(horse_id)", # view
      "Racing::Qualifications::BreedersCupDistaff(horse_id)", # view
      "Racing::Qualifications::BreedersCupSteeplechaseSprint(horse_id)", # view
      "Racing::Qualifications::BreedersCupSteeplechaseClassic(horse_id)", # view
      "Racing::Qualifications::BreedersCupSteeplechaseEndurance(horse_id)", # view
      "Racing::Qualifications::BreedersCupSteeplechaseDistaff(horse_id)", # view
      "Racing::Qualifications::BreedersCupSteeplechaseDistaffEndurance(horse_id)" # view
    ]

  detector :unindexed_deleted_at,
    ignore_indexes: [
      "index_users_on_lowercase_username" # includes lowercase username
    ]

  detector :table_without_timestamps,
    ignore_tables: [
      "active_storage_variant_records"
    ]

  detector :missing_foreign_keys,
    ignore_associations: [
      "Racing::AnnualRaceRecord.horse",
      "Racing::LifetimeRaceRecord.horse",
      "Racing::RaceQualification.horse",
      "Racing::DistanceRaceRecord.horse",
      "Racing::ConditionRaceRecord.horse",
      "Racing::EquipmentRaceRecord.horse",
      "Racing::LocationRaceRecord.horse",
      "Racing::RaceRecord.horse",
      "Racing::RaceTypeRaceRecord.horse",
      "Racing::SurfaceRaceRecord.horse",
      "Racing::StableAnnualRaceRecord.stable",
      "Racing::StableLifetimeRaceRecord.stable",
      "Racing::StableRaceRecord.stable",
      "Racing::Qualifications::BreedersCupJuvenile.horse",
      "Racing::Qualifications::BreedersCupJuvenileTurf.horse",
      "Racing::Qualifications::BreedersCupJuvenileFilly.horse",
      "Racing::Qualifications::BreedersCupJuvenileTurfFilly.horse",
      "Racing::Qualifications::BreedersCupTurf.horse",
      "Racing::Qualifications::BreedersCupTurfFilly.horse",
      "Racing::Qualifications::BreedersCupSprint.horse",
      "Racing::Qualifications::BreedersCupTurfSprint.horse",
      "Racing::Qualifications::BreedersCupMile.horse",
      "Racing::Qualifications::BreedersCupDirtMile.horse",
      "Racing::Qualifications::BreedersCupTurf.horse",
      "Racing::Qualifications::BreedersCupClassic.horse",
      "Racing::Qualifications::BreedersCupFillyAndMareSprint.horse",
      "Racing::Qualifications::BreedersCupFillyAndMareTurf.horse",
      "Racing::Qualifications::BreedersCupDistaff.horse",
      "Racing::Qualifications::BreedersCupSteeplechaseSprint.horse",
      "Racing::Qualifications::BreedersCupSteeplechaseClassic.horse",
      "Racing::Qualifications::BreedersCupSteeplechaseEndurance.horse",
      "Racing::Qualifications::BreedersCupSteeplechaseDistaff.horse",
      "Racing::Qualifications::BreedersCupSteeplechaseDistaffEndurance.horse",
      "Racing::Qualifications::BreedersSeries2yoDirt.horse",
      "Racing::Qualifications::BreedersSeries2yoFilliesDirt.horse",
      "Racing::Qualifications::BreedersSeries2yoFilliesTurf.horse",
      "Racing::Qualifications::BreedersSeries2yoTurf.horse",
      "Racing::Qualifications::BreedersSeries3yoDirt.horse",
      "Racing::Qualifications::BreedersSeries3yoFilliesDirt.horse",
      "Racing::Qualifications::BreedersSeries3yoFilliesTurf.horse",
      "Racing::Qualifications::BreedersSeries3yoTurf.horse",
      "Racing::Qualifications::BreedersSeries4yoDirt.horse",
      "Racing::Qualifications::BreedersSeries4yoMaresDirt.horse",
      "Racing::Qualifications::BreedersSeries4yoMaresTurf.horse",
      "Racing::Qualifications::BreedersSeries4yoTurf.horse",
      "Racing::Qualifications::BreedersSeriesFilliesSteeplechase.horse",
      "Racing::Qualifications::BreedersSeriesSteeplechase.horse",
      "Horses::Broodmare::FoalRecord.mare",
      "Horses::Stud::FoalRecord.stud",
      "Racing::BreedersSeriesStableStanding.stable"
    ]

  detector :unindexed_foreign_keys,
    ignore_tables: [
      "horse_genetics",
      "breedings",
      "supplemental_breeders_cup_nominations"
    ]

  detector :extraneous_indexes,
    ignore_tables: [
      "good_jobs",
      "good_job_batches",
      "good_job_executions",
      "good_job_processes",
      "good_job_settings"
    ],
    ignore_indexes: [
      "idx_on_horse_id_first_jockey_id_second_jockey_id_th_b7c0ac41cd"
    ]
end

