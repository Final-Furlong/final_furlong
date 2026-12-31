module CurrentStable
  class JockeyAssignmentsController < AuthenticatedController
    skip_after_action :verify_pundit_authorization

    def create
      Racing::JockeyAssignment::StableJob.set(good_job_labels: ["stable-jockeys-#{Current.stable.id}"]).perform_later(id: Current.stable.id)

      flash[:success] = t(".success")
      redirect_to stable_trainings_path
    end
  end
end

