module CurrentStable
  class HorsePolicy < ApplicationPolicy
    include Dry::Monads[:result]

    class Scope < ApplicationPolicy::Scope
      def resolve
        scope.managed_by(stable)
      end
    end

    def show?
      owner? || leaser?
    end

    def give_to_game?
      return false if record.deceased?
      return false if record.stillborn?

      owner?
    end

    def geld?
      return false if record.deceased?
      return false if record.female?
      return false if record.gelding?

      owner?
    end

    def change_status?
      return false if record.leaser_id.present?
      return false if record.deceased?
      return false if record.retired?

      owner? || admin?
    end

    def change_owner?
      admin?
    end

    def view_stats?
      return true if manager? && record.racehorse? && record.active?

      !record.stillborn?
    end

    def view_height_stats?
      !record.stillborn?
    end

    def view_comments?
      return false unless logged_in?

      record.comments.visible_by_all.exists?
    end

    def create_comment?
      owner?
    end

    def status_retired?
      return false if record.retired?
      return false if record.deceased?
      return false if record.unborn?

      true
    end

    def status_broodmare?
      return false unless status_retired?
      return false unless record.female?
      return false if record.broodmare?
      return true if record.historical_injuries.retireable.exists?
      return true if record.lifetime_race_record&.starts.to_i >= Config::Racing.min_races_to_retire

      false
    end

    def status_stud?
      return false unless status_retired?
      return false if record.stud?
      return false if record.female?
      return false if record.gelding?

      status_stud_result.success?
    end

    def status_stud_result
      reasons = []
      reasons << :not_old_enough if record.age < Config::Breedings.min_age
      lrr = record.lifetime_race_record
      reasons << :unraced unless lrr

      if lrr
        reasons << :not_enough_races if lrr.starts.to_i < Config::Racing.min_races_to_retire
        reasons << :not_enough_stakes_wins if lrr.stakes_wins.to_i < Config::Racing.min_stud_stakes_wins
        stakes_places = lrr.stakes_seconds.to_i + lrr.stakes_thirds
        stakes_places += (lrr.stakes_wins - Config::Racing.min_stud_stakes_wins)
        reasons << :not_enough_stakes_places if stakes_places < Config::Racing.min_stud_stakes_places

        grade_1_wins = record.race_result_finishes.by_finish(1).joins(:race).merge(Racing::RaceResult.by_grade("Grade 1")).count
        reasons << :not_enough_grade_1_wins if grade_1_wins < Config::Racing.min_stud_grade_1_stakes_wins
        grade_1_places = record.race_result_finishes.by_max_finish(3).joins(:race).merge(Racing::RaceResult.by_grade("Grade 1")).count
        reasons << :not_enough_grade_1_places if grade_1_places < Config::Racing.min_stud_grade_1_stakes_places
      end

      return Failure(reasons.map(&:to_s).join(",")) unless reasons.empty?

      Success()
    end

    def ship?
      return false unless record.active?

      shipment = if record.racehorse?
        Horses::Racehorse::Shipment.new(horse: record)
      elsif record.broodmare?
        Horses::Broodmare::Shipment.new(horse: record)
      else
        return false
      end
      HorseShipmentPolicy.new(user, shipment).create?
    end

    def consign_to_auction?
      return false unless owner?
      return false unless record.active?
      return false if record.current_lease&.persisted?
      return false if record.sale_offer&.persisted?
      return false if record.auction_horse&.persisted?
      return false if Auction.valid_for_horse(record).empty?
      if record.sales.count.positive?
        last_sale_date = record.sales.maximum(:date)
        return true if last_sale_date < Date.current - Config::Sales.minimum_wait_from_last_sale.days

        if record.racehorse?
          races_count = record.race_result_finishes.joins(:race).merge(Racing::RaceResult.since_date(last_sale_date)).count
          races_count >= Config::Sales.minimum_races
        elsif record.stud?
          return false # TODO: hook up bookings check
        else
          return false
        end
      elsif record.date_of_birth > Date.current - Config::Sales.minimum_age.days
        return false
      end

      true
    end

    def remove_from_auction?
      return false unless owner?
      auction_horse = record.auction_horse
      return false unless auction_horse
      return false unless auction_horse.persisted?
      auction = auction_horse.auction

      auction.future?
    end

    def view_events?
      return false if record.stillborn?
      return true if owner?

      view_sales?
    end

    def view_sales?
      logged_in?
    end

    def view_highlights?
      false
    end

    def view_shipping?
      return false unless manager?

      record.racehorse? || record.broodmare?
    end

    def view_workouts?
      return false unless manager?

      record.racehorse?
    end

    def view_jump_trials?
      view_workouts?
    end

    def view_injuries?
      true
    end

    def create_workout?
      return false unless manager?
      return false unless record.racehorse? && record.active?

      !record.workouts.exists?(date: Date.current)
    end

    def view_boarding?
      return false unless manager?

      record.racehorse? && record.active?
    end

    def nominate_weanling?
      # TODO: migrate BC noms + implement them
      false
    end

    private

    def leaser?
      return false if record.current_lease.blank?

      record.current_lease.leaser == user&.stable
    end

    def owner?
      return false unless stable

      record.owner_id == stable.id
    end

    def manager?
      return false unless stable

      record.manager_id == stable.id
    end
  end
end

