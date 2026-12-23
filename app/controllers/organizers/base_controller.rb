class Organizers::BaseController < ApplicationController
  layout 'organizers'

  before_action :authenticate_user!
  before_action :require_organizer!

  private

  def require_organizer!
    return if current_user.is_admin?

    render 'users/shared/not_authorized', formats: :html, layout: 'application', status: :forbidden
  end
end
