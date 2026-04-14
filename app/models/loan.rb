class Loan < ApplicationRecord
  belongs_to :member
  belongs_to :book

  validates :borrowed_at, presence: true
  validates :due_date, presence: true

  scope :active, -> { where(returned_at: nil) }
  scope :returned, -> { where.not(returned_at: nil) }
  scope :overdue, -> { active.where("due_date < ?", Date.today) }

  def returned?
    returned_at.present?
  end

  def overdue?
    !returned? && due_date < Date.today
  end

  def days_overdue
    return 0 unless overdue?
    (Date.today - due_date).to_i
  end
end
