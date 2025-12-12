# frozen_string_literal: true

require_relative "lib/catch_mail/version"

Gem::Specification.new do |spec|
  spec.name = "catch_mail"
  spec.version = CatchMail::VERSION
  spec.authors = ["Sami Dghim"]
  spec.email = ["samidghim@gmail.com"]

  spec.summary = "A simple email catcher for Rails development"
  spec.description = "CatchMail is a Rails engine that intercepts emails in development, stores them in memory, and provides a web interface to view, search, and filter them in real-time."
  spec.homepage = "https://github.com/samydghim/catch_mail"
  spec.required_ruby_version = ">= 3.2.0"

  spec.metadata["allowed_push_host"] = "https://rubygems.org"
  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = "https://github.com/samydghim/catch_mail"

  # Specify which files should be added to the gem when it is released.
  # The `git ls-files -z` loads the files in the RubyGem that have been added into git.
  gemspec = File.basename(__FILE__)
  spec.files = IO.popen(%w[git ls-files -z], chdir: __dir__, err: IO::NULL) do |ls|
    ls.readlines("\x0", chomp: true).reject do |f|
      (f == gemspec) ||
        f.start_with?(*%w[bin/ Gemfile .gitignore .rspec spec/ .github/])
    end
  end
  spec.bindir = "exe"
  spec.executables = spec.files.grep(%r{\Aexe/}) { |f| File.basename(f) }
  spec.require_paths = ["lib"]

  # Uncomment to register a new dependency of your gem
  spec.add_dependency "rails", ">= 7.0"

  # For more information and examples about making a new gem, check out our
  # guide at: https://bundler.io/guides/creating_gem.html
end
