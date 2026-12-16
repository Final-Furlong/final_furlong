module Stud
  class FamousStudVoteProcessor
    def create_votes(stable:, params:)
      result = Result.new

      ids = []
      params["ids"].each do |id|
        next if [0, "0"].include?(id)

        ids << id
      end

      if ids.count + Horses::Stud::FamousStudVote.where(voter: stable.user).count > Config::Game.famous_stud_count
        result.error = I18n.t("services.famous_stud_vote_processor.too_many_studs")
        return result
      end

      ids.each do |id|
        type, id = id.split("-")
        subject = type.constantize.find(id)
        vote = Horses::Stud::FamousStudVote.find_or_initialize_by(voter: stable.user, subject:)
        result.created = vote.save
      end

      result
    end

    class Result
      attr_accessor :created, :error

      def initialize(created: false, error: nil)
        @created = created
        @error = error
      end

      def created?
        @created
      end
    end
  end
end

