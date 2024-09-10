class Public::PagesController < ApplicationController
  def home
    redirect_to club_path(Club.first) if Club.first.present?
  end

  def about
  end

  def contact
  end
end
