Rails.application.routes.draw do
  # ROTAS DO DEVISE (padrão)
  devise_for :customers

  # ROOTS
  devise_scope :customer do
    authenticated :customer do
      root to: "products#index", as: :authenticated_root
    end

    unauthenticated :customer do
      root to: "devise/sessions#new", as: :unauthenticated_root
    end
  end

  # ROTAS NORMAIS
  resources :products
  resources :categories
  resources :orders

  # ROTAS ADMIN
  namespace :admin do
    get "/", to: "dashboard#index"

    resources :products
    resources :categories
    resources :orders do
      get :new_item, on: :collection
    end

    resources :customers, only: [:index, :destroy]
  end
end
