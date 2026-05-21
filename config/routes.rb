Rails.application.routes.draw do
  root to: "lists#index"

  resources :lists, only: [ :index, :show, :new, :create ] do
    resources :bookmarks, only: [ :new, :create ]
    resources :reviews, only: [ :create, :destroy ]
  end

  resources :bookmarks, only: [ :destroy ]
end
