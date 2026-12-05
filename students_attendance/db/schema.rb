# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_12_05_214136) do
  create_table "attendances", force: :cascade do |t|
    t.integer "student_id", null: false
    t.integer "lesson_id", null: false
    t.datetime "checked_in_at", null: false
    t.string "attendance_method", null: false
    t.string "status", default: "pending", null: false
    t.datetime "confirmed_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["lesson_id"], name: "index_attendances_on_lesson_id"
    t.index ["student_id", "lesson_id"], name: "index_attendances_on_student_id_and_lesson_id", unique: true
    t.index ["student_id"], name: "index_attendances_on_student_id"
    t.check_constraint "attendance_method IN ('automatic', 'manual')", name: "attendances_valid_method"
    t.check_constraint "status IN ('pending', 'confirmed', 'rejected')", name: "attendances_valid_status"
  end

  create_table "audiences", force: :cascade do |t|
    t.string "number", null: false
    t.string "building", null: false
    t.string "external_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["building", "number"], name: "index_audiences_on_building_and_number", unique: true
  end

  create_table "groups", force: :cascade do |t|
    t.string "name", null: false
    t.string "external_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_groups_on_name", unique: true
  end

  create_table "lesson_groups", force: :cascade do |t|
    t.integer "lesson_id", null: false
    t.integer "group_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["group_id"], name: "index_lesson_groups_on_group_id"
    t.index ["lesson_id", "group_id"], name: "index_lesson_groups_on_lesson_id_and_group_id", unique: true
    t.index ["lesson_id"], name: "index_lesson_groups_on_lesson_id"
  end

  create_table "lesson_students", force: :cascade do |t|
    t.integer "lesson_id", null: false
    t.integer "student_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["lesson_id", "student_id"], name: "index_lesson_students_on_lesson_id_and_student_id", unique: true
    t.index ["lesson_id"], name: "index_lesson_students_on_lesson_id"
    t.index ["student_id"], name: "index_lesson_students_on_student_id"
  end

  create_table "lessons", force: :cascade do |t|
    t.string "subject", null: false
    t.string "lesson_type", null: false
    t.datetime "starts_at", null: false
    t.datetime "ends_at", null: false
    t.integer "teacher_id", null: false
    t.integer "room_id", null: false
    t.string "status", default: "scheduled", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["room_id"], name: "index_lessons_on_room_id"
    t.index ["teacher_id"], name: "index_lessons_on_teacher_id"
    t.check_constraint "ends_at > starts_at", name: "lessons_valid_time_range"
    t.check_constraint "lesson_type IN ('lecture', 'practice', 'laboratory')", name: "lessons_valid_type"
    t.check_constraint "status IN ('scheduled', 'active', 'completed')", name: "lessons_valid_status"
  end

  create_table "presence_marks", force: :cascade do |t|
    t.integer "user_id", null: false
    t.integer "lesson_id", null: false
    t.string "device_id", null: false
    t.datetime "marked_at", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["device_id", "lesson_id"], name: "index_presence_marks_on_device_id_and_lesson_id", unique: true
    t.index ["lesson_id"], name: "index_presence_marks_on_lesson_id"
    t.index ["user_id", "lesson_id"], name: "index_presence_marks_on_user_id_and_lesson_id", unique: true
    t.index ["user_id"], name: "index_presence_marks_on_user_id"
  end

  create_table "sessions", force: :cascade do |t|
    t.integer "user_id", null: false
    t.string "ip_address"
    t.string "user_agent"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_sessions_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "email_address", null: false
    t.string "password_digest", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "login", null: false
    t.string "full_name", null: false
    t.string "role", default: "student", null: false
    t.integer "group_id"
    t.string "external_id"
    t.string "apiToken"
    t.boolean "presence", default: false, null: false
    t.datetime "presenceUntil"
    t.datetime "lastSeen"
    t.index ["apiToken"], name: "index_users_on_apiToken", unique: true
    t.index ["email_address"], name: "index_users_on_email_address", unique: true
    t.index ["group_id"], name: "index_users_on_group_id"
    t.index ["login"], name: "index_users_on_login", unique: true
    t.check_constraint "role IN ('student', 'teacher')", name: "users_valid_role"
  end

  add_foreign_key "attendances", "lessons"
  add_foreign_key "attendances", "users", column: "student_id"
  add_foreign_key "lesson_groups", "groups"
  add_foreign_key "lesson_groups", "lessons"
  add_foreign_key "lesson_students", "lessons"
  add_foreign_key "lesson_students", "users", column: "student_id"
  add_foreign_key "lessons", "audiences", column: "room_id"
  add_foreign_key "lessons", "users", column: "teacher_id"
  add_foreign_key "presence_marks", "lessons"
  add_foreign_key "presence_marks", "users"
  add_foreign_key "sessions", "users"
  add_foreign_key "users", "groups"
end
