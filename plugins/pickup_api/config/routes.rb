Rails.application.routes.draw do
  scope '/:foodcoop' do
    namespace :api do
      namespace :v2 do
        resources :pickup, only: %i[index show update]
      end
      namespace :v1 do
        resources :pickup, only: %i[index show update]
      end
    end
  end
end
