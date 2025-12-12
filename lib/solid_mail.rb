# frozen_string_literal: true

require 'fileutils'
require_relative "solid_mail/version"
require_relative "solid_mail/delivery_method"
require_relative "solid_mail/app/models/solid_mail/message"
require "rails/engine"

module SolidMail
  class Error < StandardError; end

  class Engine < ::Rails::Engine
    isolate_namespace SolidMail

    config.generators do |g|
      g.test_framework :rspec
      g.fixture_replacement :factory_bot
      g.factory_bot dir: "spec/factories"
    end

    config.paths['db/migrate'] = 'lib/solid_mail/db/migrate'

    initializer "solid_mail.assets.precompile" do |app|
      # Only add assets if sprockets is available
      if app.config.respond_to?(:assets)
        app.config.assets.precompile += %w[
          solid_mail/application.css
          solid_mail/application.js
          vendor/bootstrap.min.css
          vendor/fontawesome.min.css
          vendor/bootstrap.bundle.min.js
        ]
      end
    end

    initializer "solid_mail.setup_delivery_method" do |app|
      if Rails.env.development? && app.config.action_mailer.delivery_method == :smtp
        app.config.action_mailer.delivery_method = :solid_mail
      end
    end
  end
end
