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
  attr_accessor :guardian_tshirt_size

  accepts_nested_attributes_for :user

  validates :first_name,           presence: true
  validates :last_name,            presence: true
  validates :grade,                presence: true
  validates :tshirt_size,          presence: true

  before_validation :_ensure_user

  def name
    "#{first_name} #{last_name}"
  end

  def name_and_grade
    "#{first_name} #{last_name} #{grade}"
  end

  private

  def _ensure_user
    existing_users = User.where(email: self.user.email)
    does_user_exist = existing_users.present?

    if does_user_exist
      self.user = existing_users.first
    else
      self.user.password = SecureRandom.hex(8)
    end
  end

  def _user_information
    existing_user = User.find_or_create_by(email: self.guardian_email) do |user|
      user.first_name  = self.guardian_first_name
      user.last_name   = self.guardian_last_name
      user.phone       = self.guardian_phone
      user.password    = SecureRandom.hex(8)
      user.tshirt_size = self.guardian_tshirt_size
    end

    self.user = existing_user if existing_user.present?
  end
end
