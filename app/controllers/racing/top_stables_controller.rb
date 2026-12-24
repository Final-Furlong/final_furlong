class Racing::TopStablesController < AuthenticatedController
  skip_after_action :verify_pundit_authorization, only: :index

  def index
    @query = Racing::StableAnnualRaceRecord.ransack(params[:q])
    @query.sorts = ["year asc", "stable_name asc"] if @query.sorts.blank?
    @pagy, @awards = pagy(:countless, @query.result)
  end
end

