class CreateLessons < ActiveRecord::Migration[8.1]
  def change
    create_table :lessons do |t|
      t.string :subject, null: false
      t.string :lesson_type, null: false

      t.datetime :starts_at, null: false
      t.datetime :ends_at, null: false

      t.references :teacher, null: false, foreign_key: { to_table: :users }

      t.references :room, null: false, foreign_key: { to_table: :audiences }

      t.string :status, null: false, default: "scheduled"

      t.timestamps
    end

    add_check_constraint :lessons, "ends_at > starts_at", name: "lessons_valid_time_range"

    add_check_constraint :lessons, "lesson_type IN ('lecture', 'practice', 'laboratory')", name: "lessons_valid_type"
 
    add_check_constraint :lessons, "status IN ('scheduled', 'active', 'completed')", name: "lessons_valid_status"
  end
end