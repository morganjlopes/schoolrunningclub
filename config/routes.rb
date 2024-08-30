Rails.application.routes.draw do
  
  namespace :organizers do
    resources :clubs do
      resources :meetings
    end
  end
  
  devise_for :users, controllers: {
    registrations:      'users/registrations',
    sessions:           'users/sessions',
    unlocks:            'users/unlocks',
    passwords:          'users/passwords',
  }

  root "organizers/clubs#new"
end
