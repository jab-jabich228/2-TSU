class CreateAudiences < ActiveRecord::Migration[8.1]
  def change
    create_table :audiences do |t|
      t.string :number
      t.string :building
      t.string :external_id

      t.timestamps
    end
  end
end
