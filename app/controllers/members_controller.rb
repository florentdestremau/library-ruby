class MembersController < ApplicationController
  before_action :set_member, only: %i[show edit update destroy]

  def index
    @members = Member.order(:last_name, :first_name)
    @members = @members.active if params[:filter] == "active"
    @members = @members.where(active: false) if params[:filter] == "inactive"
    if params[:search].present?
      query = "%#{params[:search]}%"
      @members = @members.where("first_name LIKE ? OR last_name LIKE ? OR email LIKE ? OR membership_number LIKE ?", query, query, query, query)
    end
  end

  def show
    @current_loans = @member.loans.active.includes(:book)
    @past_loans = @member.loans.returned.includes(:book).order(returned_at: :desc).limit(10)
  end

  def new
    @member = Member.new(active: true)
  end

  def edit
  end

  def create
    @member = Member.new(member_params)
    respond_to do |format|
      if @member.save
        format.html { redirect_to @member, notice: "Adhérent créé avec succès." }
        format.json { render :show, status: :created, location: @member }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @member.errors, status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|
      if @member.update(member_params)
        format.html { redirect_to @member, notice: "Adhérent mis à jour.", status: :see_other }
        format.json { render :show, status: :ok, location: @member }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @member.errors, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @member.destroy!
    respond_to do |format|
      format.html { redirect_to members_path, notice: "Adhérent supprimé.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private

  def set_member
    @member = Member.find(params.expect(:id))
  end

  def member_params
    params.expect(member: [ :first_name, :last_name, :email, :phone, :address, :membership_number, :active ])
  end
end
