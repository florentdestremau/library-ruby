json.extract! book, :id, :title, :author, :isbn, :genre, :publisher, :year, :description, :available, :created_at, :updated_at
json.url book_url(book, format: :json)
