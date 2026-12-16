module Horses::Stud
  class FamousStudVotePolicy < ::ApplicationPolicy
    def create?
      return false unless logged_in?
      return false if Horses::Stud::FamousStudVote.where(voter: Current.user).count >= Config::Game.famous_stud_count

      min_date = Date.new(Date.current.year, 12, 31) - Config::Game.famous_stud_voting_days.days
      min_date -= 1.day
      return false unless Date.current >= min_date
      max_date = Date.new(Date.current.year, 12, 31)

      Date.current < max_date
    end
  end
end

