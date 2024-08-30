class User < ApplicationRecord
  include EnsureUuid
  
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable, :recoverable, :rememberable, :validatable, :trackable
  
  visitable :ahoy_visit
  has_paper_trail
end
