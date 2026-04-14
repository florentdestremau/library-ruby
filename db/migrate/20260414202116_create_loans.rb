class CreateLoans < ActiveRecord::Migration[8.1]
  def change
    create_table :loans do |t|
      t.references :member, null: false, foreign_key: true
      t.references :book, null: false, foreign_key: true
      t.date :borrowed_at
      t.date :due_date
      t.date :returned_at
      t.text :notes

      t.timestamps
    end
  end
end
