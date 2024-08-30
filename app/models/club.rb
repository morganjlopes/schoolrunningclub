class Club < ApplicationRecord
  include EnsureUuid
  extend FriendlyId
  friendly_id :name, use: [:slugged, :history]
  visitable :ahoy_visit

  has_paper_trail

  validates :name, presence: true
end
