Rails.application.routes.draw do
  root "pages#login"

  resource :session
  resources :passwords, param: :token
  namespace :api do
    post "presence", to: "presence#mark"
    post "session",  to: "session#create"
  end
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html
  root "pages#login"
  get "pages/register"
  get "pages/login"
  get "pages/schedule"
  get "pages/teacher_lesson"
  get "pages/student_checkin"
  get "pages/export"
  get "pages/download_csv"
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  post "register", to: "registrations#create"
  post "attendances", to: "attendances#create"
  post "lessons/:id/update_attendance", to: "lessons#update_attendance"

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

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"
end
