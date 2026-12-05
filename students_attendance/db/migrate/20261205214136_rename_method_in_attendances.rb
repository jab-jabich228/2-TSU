class RenameMethodInAttendances < ActiveRecord::Migration[8.1]
  def change
    remove_check_constraint :attendances, name: "attendances_valid_method"
    rename_column :attendances, :method, :attendance_method
    add_check_constraint :attendances, "attendance_method IN ('automatic', 'manual')", name: "attendances_valid_method"
  end
end
