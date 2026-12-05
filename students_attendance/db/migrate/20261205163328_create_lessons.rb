class CreateLessons < ActiveRecord::Migration[8.1]
  def change
    create_table :lessons do |t|
      t.string :subject
      t.string :lesson_type
      t.datetime :starts_at
      t.datetime :ends_at
      t.references :teacher, null: false, foreign_key: true
      t.references :room, null: false, foreign_key: true
      t.string :status

      t.timestamps
    end
  end
end
