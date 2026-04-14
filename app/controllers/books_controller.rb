class BooksController < ApplicationController
  before_action :set_book, only: %i[show edit update destroy borrow]

  def index
    @books = Book.order(:title)
    @books = @books.available if params[:filter] == "available"
    @books = @books.borrowed if params[:filter] == "borrowed"
    if params[:search].present?
      query = "%#{params[:search]}%"
      @books = @books.where("title LIKE ? OR author LIKE ?", query, query)
    end
  end

  def show
    @current_loan = @book.current_loan
  end

  def new
    @book = Book.new(available: true)
  end

  def edit
  end

  def create
    @book = Book.new(book_params)
    respond_to do |format|
      if @book.save
        format.html { redirect_to @book, notice: "Livre créé avec succès." }
        format.json { render :show, status: :created, location: @book }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @book.errors, status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|
      if @book.update(book_params)
        format.html { redirect_to @book, notice: "Livre mis à jour.", status: :see_other }
        format.json { render :show, status: :ok, location: @book }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @book.errors, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @book.destroy!
    respond_to do |format|
      format.html { redirect_to books_path, notice: "Livre supprimé.", status: :see_other }
      format.json { head :no_content }
    end
  end

  def borrow
    if !@book.available?
      redirect_to @book, alert: "Ce livre n'est pas disponible."
      return
    end
    @members = Member.active.order(:last_name)
  end

  private

  def set_book
    @book = Book.find(params.expect(:id))
  end

  def book_params
    params.expect(book: [ :title, :author, :isbn, :genre, :publisher, :year, :description, :available ])
  end
end
