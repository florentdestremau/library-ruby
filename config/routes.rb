Rails.application.routes.draw do
  resources :loans do
    member do
      patch :return
    end
  end
  resources :books do
    member do
      post :borrow
    end
  end
  resources :members

  get "up" => "rails/health#show", as: :rails_health_check

  root "books#index"
end
