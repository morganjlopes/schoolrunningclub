class ApplicationController < ActionController::Base
  include Pagy::Backend
  before_action :set_paper_trail_whodunnit
  after_action :_track_action

  def set_club
    @club = Club.find(params[:club_id])
  end

  protected

  def after_sign_in_path_for(resource)
    stored_location_for(resource) || (resource.is_admin? ? organizers_clubs_path : root_path)
  end

  def after_sign_out_path_for(_scope)
    new_user_session_path
  end

  def _track_action
    ahoy.track "Ran action", request.path_parameters
  end
end
