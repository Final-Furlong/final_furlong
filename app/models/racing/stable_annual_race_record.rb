module Racing
  class StableAnnualRaceRecord < ApplicationRecord
    include RaceRecordable

    self.table_name = "stable_annual_race_records"
    self.primary_key = [:stable_id, :year]

    belongs_to :stable, class_name: "Account::Stable", inverse_of: :annual_race_records

    scope :ordered, -> { order(year: :asc) }
    scope :by_year, ->(year) { where(year:) }

    def self.refresh
      Scenic.database.refresh_materialized_view(table_name, concurrently: true, cascade: false)
    end

    def self.populated?
      Scenic.database.populated?(table_name)
    end

    def self.ransackable_attributes(_auth_object = nil)
      %w[earnings fourths points seconds stakes_fourths stakes_seconds stakes_starts stakes_thirds stakes_wins starts thirds wins year win_percent second_percent third_percent fourth_percent stakes_win_percent stakes_second_percent stakes_third_percent stakes_fourth_percent otb_percent]
    end

    def self.ransackable_associations(_auth_object = nil)
      %w[stable]
    end

    def win_percentage
      percentage(wins, starts)
    end

    def second_percentage
      percentage(seconds, starts)
    end

    def third_percentage
      percentage(thirds, starts)
    end

    def fourth_percentage
      percentage(fourths, starts)
    end

    def otb_percentage
      percentage(wins + seconds + thirds, starts)
    end

    def percentage(numerator, denominator)
      return 0 if denominator.zero?

      (numerator.fdiv(denominator) * 100).round
    end
  end
end

# == Schema Information
#
# Table name: stable_annual_race_records
# Database name: primary
#
#  earnings              :bigint
#  fourth_percent        :float            indexed
#  fourths               :bigint
#  otb_percent           :float            indexed
#  points                :bigint
#  second_percent        :float            indexed
#  seconds               :bigint
#  stakes_fourth_percent :float            indexed
#  stakes_fourths        :bigint
#  stakes_otb_percent    :float            indexed
#  stakes_second_percent :float            indexed
#  stakes_seconds        :bigint
#  stakes_starts         :bigint
#  stakes_third_percent  :float            indexed
#  stakes_thirds         :bigint
#  stakes_win_percent    :float            indexed
#  stakes_wins           :bigint
#  starts                :bigint
#  third_percent         :float            indexed
#  thirds                :bigint
#  win_percent           :float            indexed
#  wins                  :bigint
#  year                  :integer          primary key, uniquely indexed => [stable_id], indexed
#  stable_id             :bigint           primary key, uniquely indexed => [year]
#
# Indexes
#
#  index_stable_annual_race_records_on_fourth_percent         (fourth_percent)
#  index_stable_annual_race_records_on_otb_percent            (otb_percent)
#  index_stable_annual_race_records_on_second_percent         (second_percent)
#  index_stable_annual_race_records_on_stable_id_and_year     (stable_id,year) UNIQUE
#  index_stable_annual_race_records_on_stakes_fourth_percent  (stakes_fourth_percent)
#  index_stable_annual_race_records_on_stakes_otb_percent     (stakes_otb_percent)
#  index_stable_annual_race_records_on_stakes_second_percent  (stakes_second_percent)
#  index_stable_annual_race_records_on_stakes_third_percent   (stakes_third_percent)
#  index_stable_annual_race_records_on_stakes_win_percent     (stakes_win_percent)
#  index_stable_annual_race_records_on_third_percent          (third_percent)
#  index_stable_annual_race_records_on_win_percent            (win_percent)
#  index_stable_annual_race_records_on_year                   (year)
#

