class Club < ApplicationRecord
  include EnsureUuid
  extend FriendlyId
  friendly_id :name, use: [:slugged, :history]
  visitable :ahoy_visit

  has_paper_trail

  has_many :meetings, dependent: :destroy
  has_many :students, dependent: :destroy

  validates :name, presence: true
end
