# frozen_string_literal: true

ENV['RAILS_ENV'] = 'test'

require 'rails'
require File.expand_path('rails_app/config/application', File.dirname(__FILE__))

Rails.application.initialize!

require "solid_mail"

RSpec.configure do |config|
  # Enable flags like --only-failures and --next-failure
  config.example_status_persistence_file_path = ".rspec_status"

  # Disable RSpec exposing methods globally on `Module` and `main`
  config.disable_monkey_patching!

  config.expect_with :rspec do |c|
    c.syntax = :expect
  end

  config.before(:each) do
    SolidMail::Message.delete_all
  end
end
