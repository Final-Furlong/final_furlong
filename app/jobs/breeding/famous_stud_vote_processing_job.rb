class Breeding::FamousStudVoteProcessingJob < ApplicationJob
  queue_as :latency_30s

  def perform
    results = Horses::Stud::FamousStudVote.group(:subject_type, :subject_id).count.sort_by { |arr| arr.last }.reverse
    needed_studs = if Notifications::Breeding::Stud::FamousStudVotingEndedNotification.exists?
      studs = Notifications::Breeding::Stud::FamousStudVotingEndedNotification.first
      @stud_names = studs.params["tied_studs"].split(",")
      Config::Game.famous_stud_count - Horses::Horse::Stud.where(state: "active").where.not(name: @stud_names).where.associated(:famous_stud).count
    else
      Config::Game.famous_stud_count
    end
    top_studs = results.slice(0, needed_studs)
    other_studs = results.slice(needed_studs, 1_000)
    min_vote = top_studs.last.last
    count = results.count { |item| item[1] >= min_vote }
    delete_notifications
    ties = if count > Config::Game.famous_stud_count
      # do tie-breaker vote
      results.select { |item| item[1] == min_vote }
    else
      []
    end
    kept_studs = []
    new_studs = []
    tied_studs = []
    removed_studs = []
    non_voted_studs = []
    top_studs.each do |stud|
      if ties.include?(stud)
        tied_studs << stud.first.first.constantize.find(stud.first.last).name
      elsif stud.first.first == "Horses::Horse"
        kept_studs << stud.first.last
      elsif stud.first.first == "Horses::Stud::FamousStudNomination"
        this_stud = stud.first.first.constantize.find(stud.first.last)
        new_stud = Stud::FamousStudCreator.new.create_stud(stud: this_stud)
        new_studs << new_stud.id
      end
    end
    other_studs.each do |stud|
      if ties.include?(stud)
        tied_studs << stud.first.first.constantize.find(stud.first.last).name
      elsif stud.first.first == "Horses::Horse"
        removed_studs << stud.first.last
        this_stud = stud.first.first.constantize.find(stud.first.last)
        this_stud.update(state: "retired")
      elsif stud.first.first == "Horses::Stud::FamousStudNomination"
        this_stud = stud.first.first.constantize.find(stud.first.last)
        non_voted_studs << this_stud.name
        this_stud.delete
      end
    end
    Horses::Stud::FamousStudNomination.where.not(id: Horses::Stud::FamousStudVote.where(subject_type: "Horses::Stud::FamousStudNomination").select(:subject_id)).find_each do |non_voted_stud|
      non_voted_studs << non_voted_stud.name
      non_voted_stud.delete
    end
    Horses::Stud::FamousStudVote.delete_all
    send_notifications(kept_studs, new_studs, tied_studs, removed_studs, non_voted_studs)
  end

  private

  def delete_notifications
    Notifications::Breeding::Stud::FamousStudVotingEndedNotification.delete_all
    Notifications::Breeding::Stud::FamousStudVotingNotification.delete_all
  end

  def send_notifications(kept_studs, new_studs, tied_studs, removed_studs, non_voted_studs)
    deadline = Date.current + Config::Game.famous_stud_voting_days.days
    Account::User.active.find_each do |user|
      Game::NotificationCreator.new.create_notification(
        type: ::Notifications::Breeding::Stud::FamousStudVotingEndedNotification,
        user:,
        params: { kept_studs:, new_studs:, tied_studs:, removed_studs:, non_voted_studs:, date: deadline }
      )
    end
    if tied_studs.any?
      Breeding::FamousStudVoteProcessingJob.set(wait_until: deadline.end_of_day + 5.minutes).perform_later
    end
  end
end

