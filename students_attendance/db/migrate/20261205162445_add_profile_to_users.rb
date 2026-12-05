class AddProfileToUsers < ActiveRecord::Migration[8.1]
  def change
    add_column :users, :login, :string
    add_column :users, :full_name, :string
    add_column :users, :role, :integer
    add_reference :users, :group, null: false, foreign_key: true
    add_column :users, :external_id, :string
  end
end
