Rails.application.routes.draw do
  mount SolidMail::Engine => '/solid_mail'

  root 'test#index'
end