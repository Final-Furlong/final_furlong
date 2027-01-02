module Account
  class StablePolicy < ApplicationPolicy
    class Scope < ApplicationPolicy::Scope
      def resolve
        scope.joins(:user).merge(Account::User.active).not_color_war.not_game
      end
    end

    def index?
      true
    end

    def edit?
      record.user == user
    end

    def update?
      edit?
    end

    def show?
      true
    end

    def impersonate?
      admin? && record.user != user
    end

    def show_alerts?
      record.user == user
    end

    def show_highlights?
      return true if Racing::BreedersSeriesStableStanding.exists?(breeder_id: record.id)

      Game::EclipseAward.exists?(category: %w[stable breeder], awardable_id: record.id)
    end

    def send_private_message?
      return false unless logged_in?
      return false if record.user.discourse_id.blank?

      record != stable
    end

    def nominate_breeders_cup?
      return false unless logged_in?
      return false unless record == stable

      Horses::Horse::Foal.weanling.active.managed_by(Current.stable).joins(sire: :nominations).where(sire: { stud_breeders_cup_nominations: { year: Date.current.year } }).where.missing(:breeders_cup_nomination).exists?
    end

    def nominate_breeders_series?
      return false unless logged_in?
      return false unless record == stable
      return false if Racing::BreedersSeriesNomination.where(stable: record, year: Date.current.year).count == Racing::BreedersSeriesNomination::SERIES_TYPES.count
      return false if Date.current.month > Config::Racing.breeders_series_nomination_deadline_month ||
        (Date.current.month == Config::Racing.breeders_series_nomination_deadline_month && Date.current.day > Config::Racing.breeders_series_nomination_deadline_day)

      outstanding_stable_breeders_series.any?
    end

    def outstanding_stable_breeders_series
      Prosopite.pause if defined?(Prosopite)
      series = []
      %w[2yo 3yo 4yo steeplechase].each do |category|
        query = Horses::Horse::Racehorse.joins(:breeder).where(breeder: stable).active
        query = case category
        when "2yo"
          query.with_yob(Date.current.year - 2).joins(:race_options).merge(Racing::RaceOption.flat)
        when "3yo"
          query.with_yob(Date.current.year - 3).joins(:race_options).merge(Racing::RaceOption.flat)
        when "4yo"
          query.max_yob(Date.current.year - 4).joins(:race_options).merge(Racing::RaceOption.flat)
        when "steeplechase"
          query.min_age(3).joins(:race_options).merge(Racing::RaceOption.jump)
        end
        if query.exists?
          series_nominations = []
          Racing::BreedersSeriesNomination::SERIES_TYPES.dup.select { |val| val.start_with?(category) }.each do |series_type|
            series_nominations << Racing::BreedersSeriesNomination.exists?(series_type:, stable: Current.stable, year: Date.current.year)
          end
          series << category if series_nominations.any? { |val| val == false }
        end
      end
      Prosopite.resume if defined?(Prosopite)
      series
    end
  end
end

