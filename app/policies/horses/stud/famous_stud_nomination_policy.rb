module Horses::Stud
  class FamousStudNominationPolicy < ::ApplicationPolicy
    class Scope < ApplicationPolicy::Scope
      def resolve
        scope.current_year
      end
    end

    def create?
      return false unless logged_in?

      min_date = Date.new(Date.current.year, 12, 31) - Config::Game.famous_stud_nominating_days.days - Config::Game.famous_stud_voting_days.days
      return false unless Date.current >= min_date
      max_date = Date.new(Date.current.year, 12, 31) - Config::Game.famous_stud_voting_days.days

      Date.current < max_date
    end
  end
end

