class HorsesController < ApplicationController
  include NonNumericIdOnly

  before_action :set_horse, except: :index
  before_action :authorize_horse, except: %i[index gelding geld]
  before_action :set_status_counts, only: :index

  attr_accessor :horses, :horse, :statuses, :active_status, :query

  helper_method :horses, :horse, :statuses, :active_status, :query, :params

  def index # rubocop:disable Metrics/AbcSize
    authorize Horses::Horse

    set_active_status
    set_gender_select
    @query = policy_scope(Horses::Horse).includes(:owner).ransack(params[:q])
    query.sorts = "name asc" if query.sorts.blank?

    @pagy, @horses = pagy(query.result)
  end

  def show
  end

  def edit
  end

  def edit_name
  end

  def update
    result = Horses::NameUpdater.new.change_name(horse: @horse, params: horse_params)
    @horse.reload
    if result.updated?
      redirect_to horse_path(@horse), success: t(".success", name: @horse.name)
    else
      respond_to do |format|
        format.html { render :edit_name, status: :unprocessable_content }

        format.turbo_stream do
          render turbo_stream: turbo_stream.update("horse_name", partial: "horses/edit_name_form", locals: { horse: @horse })
        end
      end
    end
  end

  def gelding
    @horse = Horses::Horse.find(params[:id])
    authorize @horse, :geld?, policy_class: CurrentStable::HorsePolicy
  end

  def geld
    @horse = Horses::Horse.find(params[:id])
    authorize @horse, :geld?, policy_class: CurrentStable::HorsePolicy
    result = Horses::Gelder.new.geld(horse: @horse)
    @horse.reload
    if result.updated?
      flash[:success] = t(".success", name: @horse.name)
    else
      flash[:error] = result.error
    end
    redirect_to horse_path(@horse)
  end

  private

  def authorize_horse
    authorize @horse
  end

  def set_horse
    @horse = Horses::Horse.find(params[:id])
  end

  def horse_params
    params.expect(horse: [:name, :gender])
  end

  def set_active_status
    if (type_query = params.dig(:q, :type_eq))
      @active_status = type_query.gsub("Horses::Horse::", "").downcase.to_sym
      if @active_status == :foal
        @active_status = (params.dig(:q, :age_eq).to_i == 1) ? :yearling : :weanling
      end
    elsif (state_query = params.dig(:q, :state_eq))
      @active_status = state_query.to_sym
    else
      starting_status
    end
  end

  def starting_status
    @active_status = set_first_status
    params[:q] ||= {}
    if %i[retired deceased].include? set_first_status
      params[:q][:state_eq] = set_first_status
    else
      params[:q][:type_eq] = "Horses::Horse::#{set_first_status.to_s.capitalize}"
      params[:q][:state_eq] = "active"
    end
  end

  def set_first_status
    return :racehorse if statuses.fetch(:racehorse, 0).positive?

    statuses.keys.first&.to_sym || :racehorse
  end

  def set_gender_select
    params[:q][:gender_in] = params[:q][:gender_in].split(",") if params.dig(:q, :gender_in)
  end

  def set_status_counts
    query = params.to_unsafe_hash["q"].symbolize_keys if params[:q]
    @statuses = Horses::SearchStatusCount.run(query:).result
  end
end

