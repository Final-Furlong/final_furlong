module Racing
  class LifetimeRaceRecord < ApplicationRecord
    include RaceRecordable
    include ActionView::Helpers::NumberHelper

    self.table_name = "lifetime_race_records"
    self.primary_key = :horse_id

    belongs_to :horse, class_name: "Horses::Horse", inverse_of: :lifetime_race_record

    scope :by_horse, ->(id) { where(horse_id: id) }
    scope :raced, -> { where(starts: 1..) }
    scope :winner, -> { where(wins: 1..) }
    scope :not_stakes_level, -> { where("stakes_wins + stakes_seconds + stakes_thirds = ?", 0) }
    scope :stakes_level, -> { where("stakes_wins + stakes_seconds + stakes_thirds >= ?", 1) }
    scope :single_stakes_winner, -> { where(stakes_wins: 1) }
    scope :not_stakes_winner, -> { where(stakes_wins: 0) }
    scope :stakes_winner, -> { where(stakes_wins: 1..) }
    scope :multi_stakes_winner, -> { where("stakes_wins > ?", 1) }
    scope :millionaire, -> { where(earnings: 1_000_000..1_999_999) }
    scope :multi_millionaire, -> { where(earnings: 2_000_000) }
    scope :ordered_by_performance, -> { order(Arel.sql("stakes_wins DESC, stakes_seconds DESC, stakes_thirds DESC, stakes_fourths DESC, wins DESC, seconds DESC, thirds DESC, fourths DESC, (points / starts) DESC")) }

    def self.refresh
      Scenic.database.refresh_materialized_view(table_name, concurrently: true, cascade: false)
    end

    def self.populated?
      Scenic.database.populated?(table_name)
    end

    def to_s
      return I18n.t("horse.unraced") if unraced?

      "#{race_record_races_only} - #{number_with_delimiter(points)}#{"pt".pluralize(points)} - #{Game::MoneyFormatter.new(earnings)}"
    end

    def pedigree_text
      return I18n.t("horse.unraced") if unraced?

      [I18n.t("horse.starts_wins_count", starts:, count: wins), [Config::Game.currency, money_abbreviation].join("")].join(" - ")
    end

    def track_record
      description
    end

    def unraced?
      starts.to_i.zero?
    end

    def stakes_performance?
      return false if stakes_starts.to_i.zero?

      stakes_wins.to_i.positive? || stakes_seconds.to_i.positive? || stakes_thirds.to_i.positive?
    end

    def surface_icons
      return [] if unraced?

      horse.surface_race_record.surface_list.map { |surface| { letter: surface_letters(surface), style: surface_style(surface), surface: surface_name(surface) } }
    end

    def surface_name(surface)
      case surface.to_s.downcase
      when "dirt", "turf"
        surface.to_s.titleize
      else
        "Steeplechase"
      end
    end

    def surface_letters(surface)
      case surface.to_s.downcase
      when "dirt"
        "D"
      when "turf"
        "T"
      when "jump", "steeplechase"
        "SC"
      end
    end

    def surface_style(surface)
      case surface.to_s.downcase
      when "dirt"
        "warning"
      when "turf"
        "success"
      when "jump", "steeplechase"
        "secondary"
      end
    end

    def race_record_races_only
      record = starts.to_s
      record += "(#{stakes_starts})" if stakes_starts.positive?
      record += "-#{wins}"
      record += "(#{stakes_wins})" if stakes_wins.positive?
      record += "-#{seconds}"
      record += "(#{stakes_seconds})" if stakes_seconds.positive?
      record += "-#{thirds}"
      record += "(#{stakes_thirds})" if stakes_thirds.positive?
      record += "-#{fourths}"
      record += "(#{stakes_fourths})" if stakes_fourths.positive?
      record
    end
  end
end

# == Schema Information
#
# Table name: lifetime_race_records
# Database name: primary
#
#  description        :text
#  earnings           :bigint
#  fourths            :integer
#  money_abbreviation :text
#  points             :bigint
#  seconds            :integer
#  stakes_fourths     :integer
#  stakes_seconds     :integer
#  stakes_starts      :integer
#  stakes_thirds      :integer
#  stakes_wins        :integer
#  starts             :integer
#  thirds             :integer
#  title_abbreviation :text
#  top_win_abbr       :text
#  wins               :integer
#  horse_id           :bigint           primary key, uniquely indexed
#
# Indexes
#
#  index_lifetime_race_records_on_horse_id  (horse_id) UNIQUE
#

