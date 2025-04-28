Rails.application.routes.draw do
  
  scope module: 'public' do
    resources :clubs, only: [:show] do
      resources :students, only: [:new, :create] do
        member do
          get :confirmation
        end
      end
    end
    
    get 'pages/home'
    get 'pages/about'
    get 'pages/contact'
  end

  namespace :organizers do
    resources :clubs do
      resources :meetings
      resources :students
      resource :email, only: [:new, :create], controller: 'emails'
    end

    resources :meeting_students
  end
  
  devise_for :users, controllers: {
    registrations:      'users/registrations',
    sessions:           'users/sessions',
    unlocks:            'users/unlocks',
    passwords:          'users/passwords',
  }

  root "public/pages#home"
end
