class AddProfileToUsers < ActiveRecord::Migration[8.1]
  def change
    add_column :users, :login, :string, null: false
    add_column :users, :full_name, :string, null: false
    add_column :users, :role, :string, null: false, default: "student"

    add_reference :users, :group, null: true, foreign_key: true

    add_column :users, :external_id, :string

    add_index :users, :login, unique: true

    add_check_constraint :users, "role IN ('student', 'teacher')", name: "users_valid_role"
    
  end
end