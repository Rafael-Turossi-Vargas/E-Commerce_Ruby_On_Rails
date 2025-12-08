Rails.application.routes.draw do
  devise_for :customers

  devise_scope :customer do
    authenticated :customer do
      root to: "products#index", as: :authenticated_root
    end

    unauthenticated :customer do
      root to: "devise/sessions#new", as: :unauthenticated_root
    end
  end

  resources :products
  resources :categories
  resources :orders

  namespace :admin do
    get "/", to: "dashboard#index"

    resources :products
    resources :categories
    resources :orders do
      get :new_item, on: :collection
    end

    # AJUSTE DAS ROTAS DE CLIENTES
    resources :customers, only: [:index, :destroy]
  end
end
