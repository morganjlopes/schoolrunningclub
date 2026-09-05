class UserMailer < ApplicationMailer
  helper ApplicationHelper
  default from: 'noreply@schoolrunningclub.com'

  def meeting_confirmation(meeting_student)
    @meeting_student = meeting_student
    @student         = @meeting_student.student
    @guardian        = @student.user
    @club            = @meeting_student.club
    @meeting         = @meeting_student.meeting

    if @guardian.present? && @guardian.email.present?
      mail to: @guardian.email,
           subject: "Today's Rundown for #{ @student.first_name } from #{ @club.name }",
           reply_to: "morganjlopes@gmail.com"
    end
  end
end
