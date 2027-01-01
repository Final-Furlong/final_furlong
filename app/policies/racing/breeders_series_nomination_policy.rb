module Racing
  class BreedersSeriesNominationPolicy < ApplicationPolicy
    def create?
      return false unless logged_in?
      return false unless record.year == Date.current.year

      !Racing::BreedersSeriesNomination.exists?(stable: record.stable, year: record.year, series_type: record.series_type)
    end
  end
end

