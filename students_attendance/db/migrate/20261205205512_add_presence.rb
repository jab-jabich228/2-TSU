class AddPresence < ActiveRecord::Migration[8.1]
  def change
    add_column :users, :apiToken, :string
    add_column :users, :presence,          :boolean, default: false, null: false
    add_column :users, :presenceUntil,    :datetime
    add_column :users, :lastSeen,     :datetime
    add_index  :users, :apiToken, unique: true
  end
end
