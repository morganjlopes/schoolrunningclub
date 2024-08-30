Rails.application.routes.draw do
  namespace :organizers do
    resources :clubs do
      resources :meetings
    end
  end
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Defines the root path route ("/")
  # root "articles#index"
end
