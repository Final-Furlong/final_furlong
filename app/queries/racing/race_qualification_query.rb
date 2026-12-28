module Racing
  class RaceQualificationQuery
    attr_reader :race, :status, :query

    module Scopes
      def ordered
        order(name: :asc)
      end
    end

    def initialize(race: nil, status: nil)
      @race = race
      @status = status
      @query = Horses::Horse::Racehorse.extending(Scopes)
    end

    def qualified(apply_settings: true)
      @query = @query.managed_by(Current.stable).joins(:racehorse_metadata).where.missing(:race_entries)
      if apply_settings
        @query = CurrentStable::RacehorsePolicy::Scope.new(Current.user, query).resolve
      end
      @query = @query.joins(:race_qualification)
      @query = if race.race_type == "stakes"
        @query.joins(:race_qualification).merge(Racing::RaceQualification.send(:qualified_for, race.race_type))
      else
        @query.joins(:race_qualification).merge(Racing::RaceQualification.send(:max_qualified_for, race.race_type))
      end
      @query = case status
      when "stakes", "allowance"
        @query.merge(Racing::RaceQualification.send(:qualified_for_exactly, status)) if status.present?
      when nil, ""
        @query
      else
        @query.merge(Racing::RaceQualification.send(:qualified_for, status))
      end
      if race
        @query = @query.merge(Racing::RaceQualification.send(:qualified_for_exactly, "claiming")) if race.claiming?
        days = (race.date - Date.current).to_i
        @query = @query.merge(::Racing::RacehorseMetadata.shippable_to_location(race.racetrack.location_id, Current.stable.available_balance, days))
        @query = @query.min_age(min_age, race.date.year).max_age(max_age, race.date.year)
        @query = @query.female if female_only
        @query = @query.not_female if male_only
        @query = @query.joins(:race_options)
        unless race.requires_qualification
          @query = @query.merge(Racing::RaceOption.distance_matching(distance))
        end
        @query = @query.merge(Racing::RaceOption.send(surface_name.to_sym))
        @query = if surface_type.flat?
          @query.merge(Racing::RaceOption.send(surface_type.to_sym))
        else
          @query.merge(Racing::RaceOption.not_excluded_from_jumping)
        end
      end
      @query
    end

    delegate :with_stable, to: :query

    delegate :ordered, to: :query

    delegate :min_age, :max_age, :female_only, :male_only, :distance,
      :surface_name, :race_surface_type, to: :race

    private

    def surface_type
      race.race_surface_type.inquiry
    end
  end
end

