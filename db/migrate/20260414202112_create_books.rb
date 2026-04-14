class CreateBooks < ActiveRecord::Migration[8.1]
  def change
    create_table :books do |t|
      t.string :title
      t.string :author
      t.string :isbn
      t.string :genre
      t.string :publisher
      t.integer :year
      t.text :description
      t.boolean :available

      t.timestamps
    end
    add_index :books, :isbn, unique: true
  end
end
