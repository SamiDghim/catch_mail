SolidMail::Engine.routes.draw do
  resources :messages do
    collection do
      delete :clear_all
    end
  end

  root to: 'messages#index'
end