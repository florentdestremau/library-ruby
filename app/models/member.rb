class Member < ApplicationRecord
  has_many :loans, dependent: :destroy
  has_many :books, through: :loans

  validates :first_name, presence: true
  validates :last_name, presence: true
  validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :membership_number, presence: true, uniqueness: true

  before_validation :generate_membership_number, on: :create

  scope :active, -> { where(active: true) }

  def full_name
    "#{first_name} #{last_name}"
  end

  def current_loans
    loans.where(returned_at: nil)
  end

  private

  def generate_membership_number
    self.membership_number ||= "MBR-#{SecureRandom.alphanumeric(6).upcase}"
  end
end
