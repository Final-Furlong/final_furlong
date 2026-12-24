class Racing::TopAnnualStablesController < AuthenticatedController
  skip_after_action :verify_pundit_authorization, only: :index

  def index
    year = params.dig(:q, :year_eq)
    params[:q] ||= {}
    params[:q][:year_eq] = Date.current.year if year.blank?
    @query = Racing::StableAnnualRaceRecord.includes(:stable).ransack(params[:q])
    @query.sorts = ["stable_name asc"] if @query.sorts.blank?
    @pagy, @stables = pagy(:countless, @query.result)
  end
end

