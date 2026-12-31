module Horse
  class PedigreesController < ApplicationController
    skip_after_action :verify_pundit_authorization, only: :show

    def show
      @horse = Horses::Horse.includes(:lifetime_race_record, sire: [:lifetime_race_record, sire: :lifetime_race_record, dam: :lifetime_race_record], dam: [:lifetime_race_record, sire: :lifetime_race_record, dam: :lifetime_race_record]).find(params[:id])
      authorize @horse, :show?
    end
  end
end

