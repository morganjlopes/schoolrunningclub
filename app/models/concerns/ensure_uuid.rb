module EnsureUuid
  extend ActiveSupport::Concern
 
  included do
    before_validation :_ensure_uuid
  end

  def _ensure_uuid
    self.uuid = SecureRandom.uuid if defined?(self.uuid) && self.uuid.nil?
  end
end
