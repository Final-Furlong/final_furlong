class Racing::TopLifetimeStablesController < AuthenticatedController
  skip_after_action :verify_pundit_authorization, only: :index

  def index
    @query = Racing::StableLifetimeRaceRecord.includes(:stable).ransack(params[:q])
    @query.sorts = ["end_year desc", "start_year asc", "stable_name asc"] if @query.sorts.blank?
    @pagy, @stables = pagy(:countless, @query.result)
  end
end

