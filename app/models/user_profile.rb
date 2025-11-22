class UserProfile < ApplicationRecord
  belongs_to :user
  validates :phone, presence: true
  validates :zipcode, presence: true
end
