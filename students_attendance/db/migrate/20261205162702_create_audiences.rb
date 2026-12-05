class CreateAudiences < ActiveRecord::Migration[8.1]
  def change
    create_table :audiences do |t|
      t.string :number, null: false
      t.string :building, null: false
      t.string :external_id
      t.timestamps
    end

    add_index :audiences, [:building, :number], unique: true
  end
end