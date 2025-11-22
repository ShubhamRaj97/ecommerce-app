class User < ApplicationRecord
    has_secure_password
  
    enum :role, { user: 0, admin: 1 }
  
    validates :name, presence: true
    validates :email, presence: true, uniqueness: true
    has_one :user_profile, dependent: :destroy

  end
  