class Public::PagesController < ApplicationController
  def home
    redirect_to club_path(Club.last) if Club.last.present?
  end

  def about
  end

  def contact
  end
end
