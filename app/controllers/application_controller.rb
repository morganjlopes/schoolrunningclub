class ApplicationController < ActionController::Base
  include Pagy::Backend
  before_action :set_paper_trail_whodunnit
  after_action :_track_action

  def set_club
    @club = Club.find(params[:club_id])
  end

  protected

  def _track_action
    ahoy.track "Ran action", request.path_parameters
  end

  private

  # A visitor's variant moves to their account at sign-in; both ids join to ahoy_visits.
  def field_test_participant
    [ahoy.user, ahoy.visitor_token]
  end
end
