class Student < ApplicationRecord
  include EnsureUuid
  extend FriendlyId
  friendly_id :name_and_grade, use: [:slugged, :history]
  visitable :ahoy_visit

  has_paper_trail

  belongs_to :user, required: false
  belongs_to :club

  attr_accessor :guardian_first_name
  attr_accessor :guardian_last_name
  attr_accessor :guardian_phone
  attr_accessor :guardian_email

  validates :first_name,           presence: true
  validates :last_name,            presence: true
  validates :grade,                presence: true
  validates :guardian_first_name,  presence: true, on: :create
  validates :guardian_last_name,   presence: true, on: :create
  validates :guardian_phone,       presence: true, on: :create
  validates :guardian_email,       presence: true, on: :create

  before_create :_user_information

  def name
    "#{first_name} #{last_name}"
  end

  def name_and_grade
    "#{first_name} #{last_name} #{grade}"
  end

  private

  def _user_information
    existing_user = User.find_or_create_by(email: self.guardian_email) do |user|
      user.first_name = self.guardian_first_name
      user.last_name  = self.guardian_last_name
      user.phone      = self.guardian_phone
      user.password   = SecureRandom.hex(8)
    end

    self.user = existing_user if existing_user.present?
  end
end
