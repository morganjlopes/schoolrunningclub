class Meeting < ApplicationRecord
  include EnsureUuid
  extend FriendlyId
  friendly_id :start_date, use: [:slugged, :history]
  visitable :ahoy_visit

  has_paper_trail
  
  belongs_to :club

  validates :start_at,               presence: true
  validates :lap_distance_in_meters, presence: true
  validate  :_unique_date, if: :start_at

  def name
    start_at.strftime("%A, %B %e, %Y")
  end

  def start_date
    start_at&.to_date
  end

  private

  def _unique_date
    if club.meetings.where(start_at: start_at.beginning_of_day..start_at.end_of_day).where.not(id: id).any?
      errors.add(:start_at, "A meeting already exists on this date.")
    end
  end
end
