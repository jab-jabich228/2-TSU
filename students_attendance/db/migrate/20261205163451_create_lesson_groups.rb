class CreateLessonGroups < ActiveRecord::Migration[8.1]
  def change
    create_table :lesson_groups do |t|
      t.references :lesson, null: false, foreign_key: true
      t.references :group, null: false, foreign_key: true

      t.timestamps
    end
  end
end
