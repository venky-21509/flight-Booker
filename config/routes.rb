Rails.application.routes.draw do
  root "flights#index"
  resources :flights, only: [:index]

  resources :bookings, only: [:new, :create, :show] do
    collection do
      get :search, action: :search_form
      post :search
    end
  end

  get "up" => "rails/health#show", as: :rails_health_check
end
