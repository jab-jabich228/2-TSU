class CreatePresence < ActiveRecord::Migration[8.1]
  def change
    create_table :presence_marks do |t|
      t.references :user,   null: false, foreign_key: true
      t.references :lesson, null: false, foreign_key: true
      t.string     :device_id, null: false
      t.datetime   :marked_at, null: false
      t.timestamps
    end

    add_index :presence_marks, [ :device_id, :lesson_id ], unique: true
    add_index :presence_marks, [ :user_id,   :lesson_id ], unique: true
  end
end
