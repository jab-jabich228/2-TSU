class CreateAttendances < ActiveRecord::Migration[8.1]
  def change
    create_table :attendances do |t|
      t.references :student, null: false, foreign_key: { to_table: :users }
      t.references :lesson, null: false, foreign_key: true
      t.datetime :checked_in_at, null: false
      t.string :method, null: false
      t.string :status, null: false, default: "pending"
      t.datetime :confirmed_at
      t.timestamps
    end

    add_index :attendances, [:student_id, :lesson_id], unique: true
    add_check_constraint :attendances, "method IN ('automatic', 'manual')", name: "attendances_valid_method"
    add_check_constraint :attendances, "status IN ('pending', 'confirmed', 'rejected')", name: "attendances_valid_status"
  end
end