class User < ApplicationRecord
  has_many :reviews, class_name: 'Feedback', foreign_key: :user_id, dependent: :destroy

  validates :email, presence: true, uniqueness: true
  validates :first_name, presence: true
  validates :last_name, presence: true

  def full_name
    "#{first_name} #{last_name}"
  end
end
