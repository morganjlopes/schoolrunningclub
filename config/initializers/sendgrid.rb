require 'sendgrid-ruby'

SendGrid::API_KEY = ENV['SENDGRID_API_KEY']
SendGrid::FROM_EMAIL = ENV['SENDGRID_FROM_EMAIL'] || 'noreply@schoolrunningclub.com'
SendGrid::FROM_NAME = ENV['SENDGRID_FROM_NAME'] || 'School Running Club'

ActionMailer::Base.smtp_settings = {
  user_name: 'apikey',
  password: ENV['SENDGRID_API_KEY'],
  domain: 'schoolrunningclub.com',
  address: 'smtp.sendgrid.net',
  port: 587,
  authentication: :plain,
  enable_starttls_auto: true
} 