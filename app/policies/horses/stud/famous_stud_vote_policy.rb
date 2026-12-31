module Horses::Stud
  class FamousStudVotePolicy < ::ApplicationPolicy
    def create?
      return false unless logged_in?
      needed_studs = if Notifications::Breeding::Stud::FamousStudVotingEndedNotification.exists?
        studs = Notifications::Breeding::Stud::FamousStudVotingEndedNotification.first
        @stud_names = studs.params["tied_studs"].split(",")
        Config::Game.famous_stud_count - Horses::Horse::Stud.where(state: "active").where.not(name: @stud_names).where.associated(:famous_stud).select(:name).distinct.count
      else
        Config::Game.famous_stud_count
      end
      return false if Horses::Stud::FamousStudVote.where(voter: Current.user).count >= needed_studs

      Notifications::Breeding::Stud::FamousStudVotingEndedNotification.exists? ||
        Notifications::Breeding::Stud::FamousStudVotingNotification.exists?
    end
  end
end

