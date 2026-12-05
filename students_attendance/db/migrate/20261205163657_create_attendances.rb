class CreateAttendances < ActiveRecord::Migration[8.1]
  def change
    create_table :attendances do |t|
      t.references :student, null: false, foreign_key: true
      t.references :lesson, null: false, foreign_key: true
      t.datetime :checked_in_at
      t.string :method
      t.string :status
      t.datetime :confirmed_at

      t.timestamps
    end
  end
end
