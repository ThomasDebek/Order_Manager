Rails.application.routes.draw do
  resources :orders do
    member do
      patch :toggle_status
    end
  end
  root to: "orders#index"
end
