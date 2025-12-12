require 'rails'
require 'solid_mail'

module TestApp
  class Application < Rails::Application
    config.load_defaults Rails::VERSION::STRING.to_f

    config.secret_key_base = 'test_secret_key_base'

    # Database configuration
    config.paths['config/database'] = 'config/database.yml'

    config.middleware.use ActionDispatch::Cookies
    config.middleware.use ActionDispatch::Session::CookieStore
    config.middleware.use ActionDispatch::Flash

    config.active_support.test_order = :random
  end
end