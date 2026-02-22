Rails.application.routes.draw do
  get "category/index"
  get "category/show"
  get "category/new"
  get "review/index"
  get "review/show"
  get "review/new"
  get "playlist/index"
  get "playlist/show"
  get "playlist/new"
  get "playlist_item/index"
  get "playlist_item/show"
  get "playlist_item/new"
  get "media_item/index"
  get "media_item/show"
  get "media_item/new"
  get "home/index"
  devise_for :users, controllers: {
    registrations: 'users/registrations',  # Custom signup
    sessions: 'users/sessions'             # Custom login
  }

  # Role-gated routes
  scope module: :admin do
    resources :media_items do
      member do
        patch :moderate
      end
    end
  end

  resources :media_items, only: [:index, :show]  # Public
  authenticate :user, ->(u) { u.creator_or_higher? } do
    resources :media_items, except: [:index, :show]
    resources :playlists
    resources :reviews, only: [:create, :update, :destroy]
    resources :categories, only: [:index, :show]
    resources :users, only: [:show]  # User profiles
  end

  authenticated :user do
    root 'dashboards#show', as: :authenticated_root  # /dashboard for logged-in
  end

  get 'dashboard', to: 'dashboards#show', as: :dashboard


  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/*
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest

  # routes.rb
  get '/test/debug', to: 'test#debug'


  # Defines the root path route ("/")
  root "home#index"
end
