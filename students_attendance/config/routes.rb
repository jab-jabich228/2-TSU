Rails.application.routes.draw do
  root "pages#login"

  resource :session
  resources :passwords, param: :token

  get "pages/register"
  get "pages/login"
  get "pages/schedule"
  get "pages/teacher_lesson"
  get "pages/student_checkin"
  get "pages/export"
  get "pages/download_csv"

  post "register", to: "registrations#create"
  post "attendances", to: "attendances#create"
  post "lessons/:id/update_attendance", to: "lessons#update_attendance"

  get "up" => "rails/health#show", as: :rails_health_check
end