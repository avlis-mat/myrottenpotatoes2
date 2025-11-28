Rails.application.routes.draw do
  get "reviews/create"
  get "reviews/destroy"
  get "sessions/new"
  get "sessions/create"
  get "sessions/destroy"
  get "users/new"
  get "users/create"
  get "users/show"
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html
  root "movies#index"
  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Movies e suas reviews (nested)
  resources :movies do
    resources :reviews, only: [:create]
  end

  #reviews podem ser deletadas independentemente
  resources :reviews, only: [:destroy]

  #usuários
  resources :users, only: [:new, :create, :show]

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"

  #sessões (login/logout)
  get 'login', to: 'sessions#new'
  post 'login', to: 'sessions#create'
  delete 'logout', to: 'sessions#destroy'
  get 'signup', to: 'users#new'
end
