class CreateLessonStudents < ActiveRecord::Migration[8.1]
  def change
    create_table :lesson_students do |t|
      t.references :lesson, null: false, foreign_key: true

      t.references :student, null: false, foreign_key: { to_table: :users }

      t.timestamps
    end

    add_index :lesson_students, [:lesson_id, :student_id], unique: true
  end
end