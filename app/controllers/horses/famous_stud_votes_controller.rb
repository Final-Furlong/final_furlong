class Horses::FamousStudVotesController < AuthenticatedController
  skip_after_action :verify_pundit_authorization, only: :index

  def index
    if Notifications::Breeding::Stud::FamousStudVotingEndedNotification.exists?
      studs = Notifications::Breeding::Stud::FamousStudVotingEndedNotification.first
      @stud_names = studs.params["tied_studs"].split(",")
      @horses = Horses::Horse::Stud.where(state: "active", name: @stud_names).where.associated(:famous_stud).to_a
      @horses += Horses::Stud::FamousStudNomination.where(name: @stud_names).to_a
      @tie_breaker = true
      @deadline = Date.parse(studs.params["date"])
    else
      @horses = Horses::Horse::Stud.where(state: "active").where.associated(:famous_stud).to_a
      @horses += Horses::Stud::FamousStudNomination.all.to_a
      @tie_breaker = false
    end
    @horses = @horses.shuffle
  end

  def new
    vote = Horses::Stud::FamousStudVote.new
    authorize vote, :create?
  end

  def create
    vote = Horses::Stud::FamousStudVote.new
    authorize vote, :create?

    result = Stud::FamousStudVoteProcessor.new.create_votes(stable: Current.stable, params:)
    if result.created?
      flash[:success] = t(".success")
    else
      flash[:error] = result.error
    end
    redirect_to horses_famous_stud_votes_path
  end
end

