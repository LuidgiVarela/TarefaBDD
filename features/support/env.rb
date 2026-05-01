ENV["RAILS_ENV"] ||= "test"

require File.expand_path("../../config/environment", __dir__)
abort("The Rails environment is running in production mode!") if Rails.env.production?

require "cucumber/rails"
require "database_cleaner/active_record"
require "rspec/expectations"

World(RSpec::Matchers)

ActionController::Base.allow_rescue = false

DatabaseCleaner.strategy = :transaction

Before do
  DatabaseCleaner.start
end

After do
  DatabaseCleaner.clean
end
