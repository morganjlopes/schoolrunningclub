class Student < ApplicationRecord
  include EnsureUuid
  extend FriendlyId
  friendly_id :name_and_grade, use: [:slugged, :history]
  visitable :ahoy_visit

  has_paper_trail

  belongs_to :user, required: false
  belongs_to :club

  has_many :meeting_students, dependent: :destroy
  has_many :meetings, through: :meeting_students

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

  def self.guardians
    user_ids = self.pluck(:user_id).uniq

    User.where(id: user_ids)
  end

  def self.grades
    self.pluck(:grade).uniq.sort
  end

  private

  def _ensure_user
    return true if self.user_id.present? || self.user.present? == false

    existing_users = User.where(email: self.user.email)
    does_user_exist = existing_users.present?

    if does_user_exist
      self.user = existing_users.first
    else
      self.user.password = SecureRandom.hex(8)
    end
  end
end
