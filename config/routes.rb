Rails.application.routes.draw do
  root "customers#index"

  get "/customers/alphabetized", to: "customers#alphabetized", as: :customers_alphabetized
  get "/customers/missing_email", to: "customers#missing_email", as: :customers_missing_email

  devise_for :admin_users, ActiveAdmin::Devise.config
  ActiveAdmin.routes(self)

  get "up" => "rails/health#show", as: :rails_health_check
end
