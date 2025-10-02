Rails.application.routes.draw do
  root "days#index"
  get "is_it_friday", to: "days#index"
end
