class ClubMailer < ApplicationMailer
  def club_announcement(club, subject, body, recipients)
    @club = club
    @body = body

    from_address = "#{ENV['SENDGRID_FROM_NAME'] || 'School Running Club'} <#{ENV['SENDGRID_FROM_EMAIL'] || 'noreply@schoolrunningclub.com'}>"

    mail(
      to: recipients,
      subject: subject,
      from: from_address
    )
  end
end 