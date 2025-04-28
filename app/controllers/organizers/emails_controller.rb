class Organizers::EmailsController < Organizers::BaseController
  before_action :set_club

  def new
    @recipients = @club.students.guardians.pluck(:email)
  end

  def create
    subject = params[:email][:subject]
    body = params[:email][:body]
    @recipients = @club.students.guardians.pluck(:email)

    if subject.blank? || body.blank?
      flash[:alert] = "Subject and body are required."
      render :new
      return
    end

    begin
      ClubMailer.club_announcement(@club, subject, body, @recipients).deliver_now
      flash[:notice] = "Email sent successfully to #{@recipients.count} recipients."
      redirect_to organizers_club_path(@club)
    rescue => e
      flash[:alert] = "Failed to send email: #{e.message}"
      render :new
    end
  end

  private

  def set_club
    @club = Club.friendly.find(params[:club_id])
  end
end 