# frozen_string_literal: true

Rails.application.routes.draw do
  root "pages#home"

  get "ueber-uns",            to: "pages#about",         as: :about
  get "leistungen",           to: "pages#services",      as: :services
  get "mehrwert",             to: "pages#benefits",      as: :benefits
  get "zielgruppen",          to: "pages#audiences",     as: :audiences
  get "vorgehensweise",       to: "pages#process_steps", as: :process_steps
  get "warum-dieser-ansatz",  to: "pages#why",           as: :why

  get  "kontakt",             to: "contacts#new",        as: :contact
  post "kontakt",             to: "contacts#create",     as: :contact_submit

  get "impressum",            to: "pages#impressum",     as: :impressum
  get "datenschutz",          to: "pages#datenschutz",   as: :datenschutz

  get "up" => "rails/health#show", as: :rails_health_check
end
