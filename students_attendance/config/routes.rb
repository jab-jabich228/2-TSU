Rails.application.routes.draw do
  root "pages#schedule"

  resource :session
  resources :passwords, param: :token

  namespace :api do
    post "presence", to: "presence#mark"
    post "session",  to: "session#create"
  end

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
  post "pages/update_attendance"
  post "pages/checkin"

  get "up" => "rails/health#show", as: :rails_health_check
end
