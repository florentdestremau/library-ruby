# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_04_14_202116) do
  create_table "books", force: :cascade do |t|
    t.string "author"
    t.boolean "available"
    t.datetime "created_at", null: false
    t.text "description"
    t.string "genre"
    t.string "isbn"
    t.string "publisher"
    t.string "title"
    t.datetime "updated_at", null: false
    t.integer "year"
    t.index ["isbn"], name: "index_books_on_isbn", unique: true
  end

  create_table "loans", force: :cascade do |t|
    t.integer "book_id", null: false
    t.date "borrowed_at"
    t.datetime "created_at", null: false
    t.date "due_date"
    t.integer "member_id", null: false
    t.text "notes"
    t.date "returned_at"
    t.datetime "updated_at", null: false
    t.index ["book_id"], name: "index_loans_on_book_id"
    t.index ["member_id"], name: "index_loans_on_member_id"
  end

  create_table "members", force: :cascade do |t|
    t.boolean "active"
    t.text "address"
    t.datetime "created_at", null: false
    t.string "email"
    t.string "first_name"
    t.string "last_name"
    t.string "membership_number"
    t.string "phone"
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_members_on_email", unique: true
    t.index ["membership_number"], name: "index_members_on_membership_number", unique: true
  end

  add_foreign_key "loans", "books"
  add_foreign_key "loans", "members"
end
