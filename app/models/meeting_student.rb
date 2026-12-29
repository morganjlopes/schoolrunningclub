class MeetingStudent < ApplicationRecord
  belongs_to :meeting
  belongs_to :student

  scope :checked_in, -> { where.not(checkin_at: nil).where(checked_out: nil) }
  scope :checked_out, -> { where.not(checkout_at: nil) }

  validates :meeting_id, uniqueness: { scope: :student_id }

  before_save :_ensure_distance_in_meters

  def is_checked_in?
    checkin_at.present? && checkout_at.nil?
  end

  def is_checked_out?
    checkin_at.present? && checkout_at.present?
  end

  def club
    meeting.club
  end

  private

  def _ensure_distance_in_meters
    if laps_count.present? && meeting.lap_distance_in_meters.present?
      self.distance_in_meters = meeting.lap_distance_in_meters * laps_count
    end
  end

end
