class ErrorsController < ApplicationController
  skip_after_action :verify_pundit_authorization

  def not_found
    render status: :not_found
  end

  def unprocessable
    render status: :unprocessable_content
  end

  def internal_error
    render status: :internal_server_error
  end
end

