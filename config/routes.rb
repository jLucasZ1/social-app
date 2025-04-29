Rails.application.routes.draw do
  resources :posts
  resource :registrations, only: [:new, :create]
  resource :session
  resources :passwords, param: :token
  get "up" => "rails/health#show", as: :rails_health_check

  root "pages#home"
end
