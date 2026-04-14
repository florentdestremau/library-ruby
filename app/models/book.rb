class Book < ApplicationRecord
  has_many :loans, dependent: :destroy
  has_many :members, through: :loans

  validates :title, presence: true
  validates :author, presence: true
  validates :isbn, presence: true, uniqueness: true

  scope :available, -> { where(available: true) }
  scope :borrowed, -> { where(available: false) }

  def current_loan
    loans.where(returned_at: nil).last
  end

  def borrow!(member, due_date: 3.weeks.from_now)
    raise "Livre non disponible" unless available?
    transaction do
      loans.create!(member: member, borrowed_at: Date.today, due_date: due_date)
      update!(available: false)
    end
  end

  def return!
    loan = current_loan
    raise "Aucun emprunt en cours" unless loan
    transaction do
      loan.update!(returned_at: Date.today)
      update!(available: true)
    end
  end
end
