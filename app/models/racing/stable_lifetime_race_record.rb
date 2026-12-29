module Racing
  class StableLifetimeRaceRecord < ApplicationRecord
    include RaceRecordable

    self.table_name = "stable_lifetime_race_records"
    self.primary_key = :stable_id

    belongs_to :stable, class_name: "Account::Stable", inverse_of: :lifetime_race_record

    def self.refresh
      Scenic.database.refresh_materialized_view(table_name, concurrently: true, cascade: false)
    end

    def self.populated?
      Scenic.database.populated?(table_name)
    end

    def self.ransackable_associations(_auth_object = nil)
      %w[stable]
    end

    def self.ransackable_attributes(_auth_object = nil)
      %w[earnings end_year fourth_percent fourths otb_percent points second_percent seconds stable_id stakes_fourth_percent stakes_fourths stakes_otb_percent stakes_second_percent stakes_seconds stakes_starts stakes_third_percent stakes_thirds stakes_win_percent stakes_wins start_year starts third_percent thirds win_percent wins]
    end
  end
end

# == Schema Information
#
# Table name: stable_lifetime_race_records
# Database name: primary
#
#  earnings              :bigint
#  end_year              :integer
#  fourth_percent        :float
#  fourths               :integer
#  otb_percent           :float
#  points                :bigint
#  second_percent        :float
#  seconds               :bigint
#  stakes_fourth_percent :float
#  stakes_fourths        :integer
#  stakes_otb_percent    :float
#  stakes_second_percent :float
#  stakes_seconds        :integer
#  stakes_starts         :bigint
#  stakes_third_percent  :float
#  stakes_thirds         :integer
#  stakes_win_percent    :float
#  stakes_wins           :bigint
#  start_year            :integer
#  starts                :bigint
#  third_percent         :float
#  thirds                :integer
#  win_percent           :float
#  wins                  :bigint
#  stable_id             :bigint           primary key
#

