class CreateMembers < ActiveRecord::Migration[8.1]
  def change
    create_table :members do |t|
      t.string :first_name
      t.string :last_name
      t.string :email
      t.string :phone
      t.text :address
      t.string :membership_number
      t.boolean :active

      t.timestamps
    end
    add_index :members, :email, unique: true
    add_index :members, :membership_number, unique: true
  end
end
