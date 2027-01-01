module CurrentStable
  class BreedersSeriesNominationsController < AuthenticatedController
    def new
      authorize Current.stable, :nominate_breeders_series?
    end

    def create
      authorize Current.stable, :nominate_breeders_series?

      result = Racing::BreedersSeriesNominator.new.nominate_series(series: params[:series], stable: Current.stable)
      if result.created?
        series_name = I18n.t("racing.breeders_series_qualifiers.index.series_title_#{params[:series].downcase}")
        flash[:success] = t(".success", series: series_name)
      else
        flash[:error] = result.error
      end
      remaining_series = Account::StablePolicy.new(Current.user, Current.stable).outstanding_stable_breeders_series
      ::Notifications::Racing::BreedersSeriesNominationReminderNotification.where(user: Current.user).delete_all unless remaining_series.any?
      redirect_to remaining_series.any? ? new_stable_breeders_series_nomination_path : current_stable_path
    end
  end
end

