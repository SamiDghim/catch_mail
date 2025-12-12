# frozen_string_literal: true

require 'fileutils'
require_relative "catch_mail/version"
require_relative "catch_mail/delivery_method"
require_relative "catch_mail/app/models/catch_mail/message"
require "rails/engine"

module CatchMail
  class Error < StandardError; end

  class Engine < ::Rails::Engine
    isolate_namespace CatchMail

    config.generators do |g|
      g.test_framework :rspec
      g.fixture_replacement :factory_bot
      g.factory_bot dir: "spec/factories"
    end

    config.paths['db/migrate'] = 'lib/catch_mail/db/migrate'

    initializer "catch_mail.assets.precompile" do |app|
      # Only add assets if sprockets is available
      if app.config.respond_to?(:assets)
        app.config.assets.precompile += %w[
          catch_mail/application.css
          catch_mail/application.js
          vendor/bootstrap.min.css
          vendor/fontawesome.min.css
          vendor/bootstrap.bundle.min.js
        ]
      end
    end

    initializer "catch_mail.setup_delivery_method" do |app|
      if Rails.env.development? && app.config.action_mailer.delivery_method == :smtp
        app.config.action_mailer.delivery_method = :catch_mail
      end
    end
  end
end
