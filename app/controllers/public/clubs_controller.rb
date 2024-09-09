class Public::ClubsController < ApplicationController
  before_action :set_club, only: %i[ show ]

  def show
  end

  private
    def set_club
      @club = Club.friendly.find(params[:id])
    end
end
