Rails.application.routes.draw do
  mount LetterOpenerWeb::Engine, at: "/letter_opener" if Rails.env.development?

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
      resources :meetings do
        member do
          get :report
          put :mark_as_complete
        end
      end

      resources :students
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
