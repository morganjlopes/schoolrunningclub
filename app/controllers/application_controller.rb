class ApplicationController < ActionController::Base
  include Pagy::Backend
  before_action :set_paper_trail_whodunnit
  after_action :_track_action

  protected

  def _track_action
    ahoy.track "Ran action", request.path_parameters
  end
end
