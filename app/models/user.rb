class User < ApplicationRecord
  include EnsureUuid
  
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable, :recoverable, :rememberable, :validatable, :trackable
  
  visitable :ahoy_visit
  has_paper_trail

  scope :organizers, -> { where(is_admin: true) }

  def name
    "#{first_name} #{last_name}"
  end

  # Anyone may have signed up with this email, so the old password must stop working.
  # Returns the token for a one-time "choose your password" link.
  def grant_organizer_access!
    update!(is_admin: true, password: SecureRandom.base58(32))
    set_reset_password_token
  end

  def revoke_organizer_access!
    update!(is_admin: false)
  end
end
