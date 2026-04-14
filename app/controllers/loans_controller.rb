class LoansController < ApplicationController
  before_action :set_loan, only: %i[show edit update destroy return]

  def index
    @loans = Loan.includes(:member, :book).order(created_at: :desc)
    @loans = @loans.active if params[:filter] == "active"
    @loans = @loans.returned if params[:filter] == "returned"
    @loans = @loans.overdue if params[:filter] == "overdue"
  end

  def show
  end

  def new
    @loan = Loan.new(borrowed_at: Date.today, due_date: 3.weeks.from_now)
    @members = Member.active.order(:last_name)
    @books = Book.available.order(:title)
  end

  def edit
    @members = Member.active.order(:last_name)
    @books = Book.order(:title)
  end

  def create
    @loan = Loan.new(loan_params)

    respond_to do |format|
      if @loan.save
        @loan.book.update!(available: false)
        format.html { redirect_to @loan, notice: "Emprunt créé avec succès." }
        format.json { render :show, status: :created, location: @loan }
      else
        @members = Member.active.order(:last_name)
        @books = Book.available.order(:title)
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @loan.errors, status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|
      if @loan.update(loan_params)
        format.html { redirect_to @loan, notice: "Emprunt mis à jour.", status: :see_other }
        format.json { render :show, status: :ok, location: @loan }
      else
        @members = Member.active.order(:last_name)
        @books = Book.order(:title)
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @loan.errors, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @loan.destroy!
    respond_to do |format|
      format.html { redirect_to loans_path, notice: "Emprunt supprimé.", status: :see_other }
      format.json { head :no_content }
    end
  end

  def return
    if @loan.returned?
      redirect_to @loan, alert: "Ce livre a déjà été rendu."
    else
      @loan.update!(returned_at: Date.today)
      @loan.book.update!(available: true)
      redirect_to @loan, notice: "Livre rendu avec succès."
    end
  end

  private

  def set_loan
    @loan = Loan.find(params.expect(:id))
  end

  def loan_params
    params.expect(loan: [ :member_id, :book_id, :borrowed_at, :due_date, :returned_at, :notes ])
  end
end
