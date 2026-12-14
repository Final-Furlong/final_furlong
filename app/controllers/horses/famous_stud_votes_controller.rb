class Horses::FamousStudVotesController < AuthenticatedController
  skip_after_action :verify_pundit_authorization, only: :index

  def index
    @horses = Horses::Horse::Stud.where(state: "active").where.associated(:famous_stud).to_a
    @horses += Horses::Stud::FamousStudNomination.all.to_a
    @horses = @horses.shuffle
  end

  def new
    vote = Horses::Stud::FamousStudVote.new
    authorize vote, :create?
  end

  def create
    vote = Horses::Stud::FamousStudNomination.new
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

