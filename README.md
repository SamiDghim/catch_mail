# SolidMail

A simple email catcher for Rails development, similar to Mailhog. It intercepts emails sent during development, stores them in memory, and provides a web interface to view, search, and filter them in real-time.

## Installation

Add this line to your application's Gemfile:

```ruby
gem 'solid_mail'
```

And then execute:

```bash
bundle install
```

## Usage

### Configuration

The gem automatically sets the delivery method to `:solid_mail` in the development environment if it's currently set to `:smtp` (the default). If you have a custom delivery method configured, you may need to manually set it:

```ruby
config.action_mailer.delivery_method = :solid_mail
```

### Mounting the Engine

In your `config/routes.rb`, mount the engine:

```ruby
mount SolidMail::Engine => '/solid_mail'
```

### Accessing the Interface

Visit `http://localhost:3000/solid_mail` to view the caught emails.

### Features

- **In-Memory Storage**: Emails are stored in memory for fast access, lost on server restart
- **Self-Contained**: No external CDN dependencies - all assets included locally
- **Modern UI**: Bootstrap-based responsive interface with Font Awesome icons
- **Real-time Updates**: The interface polls for new emails every 3 seconds
- **Email Statistics**: Dashboard showing total emails, recent activity
- **Search**: Search by subject, body, from, or to
- **Filter by Date**: Filter emails by date range
- **View Details**: Click on an email to view the full content
- **Delete**: Delete individual emails or clear all
- **Responsive Design**: Works on desktop and mobile devices

## Development

After checking out the repo, run `bin/setup` to install dependencies. Then, run `rake spec` to run the tests. You can also run `bin/console` for an interactive prompt that will allow you to experiment.

### Testing

The gem includes a comprehensive test suite:

- **Unit Tests**: Test the core `DeliveryMethod` functionality
- **Test Rails App**: A minimal Rails application in `spec/rails_app/` for integration testing
- **RSpec Configuration**: Proper test setup for both unit and integration tests

Run the tests with:
```bash
bundle exec rspec
```

The test suite covers:
- Email interception and storage
- Search and filtering functionality
- Web interface operations
- Real-time updates

To install this gem onto your local machine, run `bundle exec rake install`. To release a new version, update the version number in `version.rb`, and then run `bundle exec rake release`.

## Contributing

Bug reports and pull requests are welcome on GitHub at https://github.com/samydghim/solid_mail.
