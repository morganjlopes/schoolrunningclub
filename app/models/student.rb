class Student < ApplicationRecord
  include EnsureUuid
  extend FriendlyId
  friendly_id :name_and_grade, use: [:slugged, :history]
  visitable :ahoy_visit

  has_paper_trail

  belongs_to :user, required: false
  belongs_to :club

  has_many :meeting_students, -> { order(meeting_id: :desc) }, dependent: :destroy
  has_many :meetings, -> { order(start_at: :desc) }, through: :meeting_students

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

  def alias
    "#{first_name} #{last_name[0]}."
  end

  def name_and_grade
    "#{first_name} #{last_name} #{grade}"
  end

  def meeting_student(meeting)
    meeting_students.find_by(meeting: meeting)
  end

  def total_distance_in_meters
    meeting_students.sum(:distance_in_meters)
  end

  def average_laps_per_meeting
    meeting_students.average(:laps_count).round(2)
  end

  def average_distance_per_meeting
    meeting_students.average(:distance_in_meters)
  end

  def self.guardians
    user_ids = self.pluck(:user_id).uniq

    User.where(id: user_ids)
  end

  def self.grades
    self.pluck(:grade).uniq.sort
  end

  private

  def _ensure_user
    return if user_id.present? || user.blank?

    # Devise strips and downcases email on write, so match a returning guardian the same way.
    existing_user = User.find_first_by_auth_conditions(email: user.email)

    if existing_user
      self.user = existing_user
    else
      user.password = SecureRandom.hex(8)
    end
  end
end
