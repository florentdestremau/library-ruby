json.extract! loan, :id, :member_id, :book_id, :borrowed_at, :due_date, :returned_at, :notes, :created_at, :updated_at
json.url loan_url(loan, format: :json)
