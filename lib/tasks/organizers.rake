namespace :organizers do
  desc "Create or promote an organizer and print a one-time link to choose a password (EMAIL=person@example.com)"
  task grant: :environment do
    user  = User.find_or_initialize_by(email: ENV.fetch("EMAIL").strip.downcase)
    token = user.grant_organizer_access!
    link  = Rails.application.routes.url_helpers.edit_user_password_url(
      reset_password_token: token, **ActionMailer::Base.default_url_options
    )

    puts "#{user.email} is an organizer. Choose a password within #{Devise.reset_password_within.inspect}:"
    puts link
  end

  desc "Remove organizer access (EMAIL=person@example.com)"
  task revoke: :environment do
    user = User.find_by!(email: ENV.fetch("EMAIL").strip.downcase)
    user.revoke_organizer_access!

    puts "#{user.email} is no longer an organizer."
  end

  desc "List everyone with organizer access"
  task list: :environment do
    puts User.organizers.order(:email).pluck(:email)
  end
end
