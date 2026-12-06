# Тестовые данные. Группы
group1 = Group.find_or_create_by!(name: "ПИбд-2412б")
group2 = Group.find_or_create_by!(name: "ПИбд-2413б")

# аудитория
room1 = Audience.find_or_create_by!(number: "302", building: "1")
room2 = Audience.find_or_create_by!(number: "302а", building: "1")

# преподаватель
teacher = User.find_or_create_by!(email_address: "teacher@example.com") do |u|
  u.login = "teacher"
  u.full_name = "Алексей Смирнов"
  u.password = "Demo12345!"
  u.role = "teacher"
end

# студенты
student1 = User.find_or_create_by!(email_address: "student1@example.com") do |u|
  u.login = "student1"
  u.full_name = "Иван Иванов"
  u.password = "Demo12345!"
  u.role = "student"
  u.group = group1
end

student2 = User.find_or_create_by!(email_address: "student2@example.com") do |u|
  u.login = "student2"
  u.full_name = "Пётр Петров"
  u.password = "Demo12345!"
  u.role = "student"
  u.group = group1
end

student3 = User.find_or_create_by!(email_address: "student3@example.com") do |u|
  u.login = "student3"
  u.full_name = "Анна Соколова"
  u.password = "Demo12345!"
  u.role = "student"
  u.group = group2
end

# пара
lesson = Lesson.find_or_create_by!(subject: "Базы данных", teacher: teacher, room: room1, starts_at: Time.current.beginning_of_day + 10.hours) do |l|
  l.lesson_type = "lecture"
  l.ends_at = l.starts_at + 90.minutes
  l.status = "scheduled"
end

# группы на паре
LessonGroup.find_or_create_by!(lesson: lesson, group: group1)
LessonGroup.find_or_create_by!(lesson: lesson, group: group2)

# ожидаемые студенты
[student1, student2, student3].each do |student|
  LessonStudent.find_or_create_by!(lesson: lesson, student: student)
end

puts "Seed completed successfully!"