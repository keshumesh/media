Rails.application.routes.draw do
  mount ActionCable.server => "/cable"

  # Authentication
  devise_for :users, controllers: {
    registrations: 'users/registrations',  # Custom signup
    sessions: 'users/sessions'             # Custom login
  }

  # Admin routes
  namespace :admin do
    resources :media_items do
      member do
        patch :moderate
      end
    end
  end

  # Authenticated user routes
  authenticate :user do
    # Only admins can create/edit/delete media items
    resources :media_items, only: [:new, :create, :edit, :update, :destroy] do
      resources :reviews
      resources :stream_sessions, only: [:create] do
        member do
          get :start
        end
      end
    end
    resources :categories
    resources :playlists do
      resources :playlist_items, only: [:new, :create, :destroy] do
        member do
          patch :move
        end
      end
    end
    resources :stream_sessions, only: [:index, :show, :destroy] do
      member do
        patch :update_status
      end
    end
    resources :chat_rooms, only: [:index, :show, :new, :create] do
      resources :chat_messages, only: [:create] do
        member do
          post :read
        end
      end
    end
    resources :users, only: [:show]  # User profiles
  end

  # Public media items (everyone can view)
  resources :media_items, only: [:index, :show] do
    resources :reviews, only: [:index, :show]
  end

  authenticated :user do
    root 'dashboards#show', as: :authenticated_root  # /dashboard for logged-in
  end

  get 'dashboard', to: 'dashboards#show', as: :dashboard

  # Health check
  get "up" => "rails/health#show", as: :rails_health_check

  # PWA routes
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest

  # Test debug
  get '/test/debug', to: 'test#debug'

  # Root route
  root "home#index"
end
