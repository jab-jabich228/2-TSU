# Демо-данные для проверки системы присутствия.
# Скрипт идемпотентен: записи находятся по ключевым полям и обновляются при повторном запуске.
# Повторный запуск не меняет уже выданные API-токены.
# Запуск: bin/rails db:seed

password = "Demo12345!"

# Группы
group_a = Group.find_or_create_by!(name: "Пиб-2606а")
group_b = Group.find_or_create_by!(name: "Пиб-2606б")

# Аудитории (корпус УЛК)
room_301 = Audience.find_or_create_by!(building: "УЛК", number: "301")
room_202 = Audience.find_or_create_by!(building: "УЛК", number: "202")

# Преподаватель
teacher = User.find_or_initialize_by(email_address: "teacher@example.com")
teacher.assign_attributes(
  login: "teacher",
  full_name: "Алексей Смирнов",
  role: "teacher",
  password: password,
  password_confirmation: password
)
teacher.save!

# Студенты: 3 в группе А, 2 в группе Б
students = [
  [ "Петров Иван",     "petrov",     group_a ],
  [ "Кузнецова Мария", "kuznetsova", group_a ],
  [ "Соколов Дмитрий", "sokolov",    group_a ],
  [ "Смирнова Анна",   "smirnova",   group_b ],
  [ "Волков Алексей",  "volkov",     group_b ]
].map do |full_name, login, group|
  student = User.find_or_initialize_by(login: login)
  student.assign_attributes(
    email_address: "#{login}@example.com",
    full_name: full_name,
    role: "student",
    group: group,
    password: password,
    password_confirmation: password
  )
  student.save!
  student
end

# Пары: «Базы данных» в УЛК-301 у группы А, «Программирование на Ruby» в УЛК-202 у группы Б.
# Окно времени — вокруг текущего момента, статус active, чтобы API принимал отметки сразу.
db_lesson = Lesson.find_or_initialize_by(subject: "Базы данных", teacher: teacher)
db_lesson.assign_attributes(
  lesson_type: "lecture",
  room: room_301,
  starts_at: Time.current - 10.minutes,
  ends_at: Time.current + 40.minutes,
  status: "active"
)
db_lesson.save!

ruby_lesson = Lesson.find_or_initialize_by(subject: "Программирование на Ruby", teacher: teacher)
ruby_lesson.assign_attributes(
  lesson_type: "practice",
  room: room_202,
  starts_at: Time.current - 10.minutes,
  ends_at: Time.current + 40.minutes,
  status: "active"
)
ruby_lesson.save!

LessonGroup.find_or_create_by!(lesson: db_lesson, group: group_a)
LessonGroup.find_or_create_by!(lesson: ruby_lesson, group: group_b)

group_a_students = students.select { |s| s.group_id == group_a.id }
group_b_students = students.select { |s| s.group_id == group_b.id }

group_a_students.each { |s| LessonStudent.find_or_create_by!(lesson: db_lesson, student: s) }
group_b_students.each { |s| LessonStudent.find_or_create_by!(lesson: ruby_lesson, student: s) }

# API-токены: выдаются один раз, в базе хранится хеш.
# Повторный запуск сида токены не перевыпускает.
puts "=" * 78
puts "Демо-данные созданы. Пароль для входа: #{password}"
puts "-" * 78
students.each do |student|
  lesson = student.group_id == group_a.id ? db_lesson : ruby_lesson

  if student.apiToken.blank?
    raw = SecureRandom.urlsafe_base64(32)
    student.update!(apiToken: Digest::SHA256.hexdigest(raw))
    token_info = raw
  else
    token_info = "уже выдан (хранится хешем)"
  end

  puts "#{student.group.name} | #{student.full_name}"
  puts "  login: #{student.login}"
  puts "  email: #{student.email_address}"
  puts "  lesson: #{lesson.subject} (id=#{lesson.id}, аудитория #{lesson.room.building}-#{lesson.room.number})"
  puts "  token: #{token_info}"
  puts "-" * 78
end
puts "Teacher: #{teacher.email_address} (пароль #{password})"
puts "=" * 78
