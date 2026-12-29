class Meeting < ApplicationRecord
  include EnsureUuid
  extend FriendlyId
  friendly_id :start_date, use: [:slugged, :history]
  visitable :ahoy_visit

  has_paper_trail
  
  belongs_to :club

  has_many :meeting_students, dependent: :destroy
  has_many :students, through: :meeting_students

  validates :start_at,               presence: true
  validates :lap_distance_in_meters, presence: true
  validate  :_unique_date, if: :start_at

  def checked_in_students
    checkedin_ids = meeting_students.where.not(checkin_at: nil).pluck(:student_id)
    students.where(id: checkedin_ids)
  end

  def grades
    club.students.grades
  end

  def name
    start_at.strftime("%A, %B %e, %Y")
  end

  def start_date
    start_at&.to_date
  end

  def total_laps_count
    meeting_students.sum(:laps_count)
  end

  def total_distance_in_meters
    meeting_students.sum(:distance_in_meters)
  end

  def total_distance_in_miles
    total_distance_in_meters / 1609.344
  end

  def mark_as_complete!
    return if completed_at.present?
    
    update(completed_at: Time.zone.now)

    meeting_students.each do |meeting_student|
      UserMailer.meeting_confirmation(meeting_student).deliver_now
    end
  end

  private

  def _unique_date
    if club.meetings.where(start_at: start_at.beginning_of_day..start_at.end_of_day).where.not(id: id).any?
      errors.add(:start_at, "A meeting already exists on this date.")
    end
  end
end
