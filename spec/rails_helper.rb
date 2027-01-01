# This file is copied to spec/ when you run 'rails generate rspec:install'
require "uri"
require "spec_helper"
ENV["RAILS_ENV"] ||= "test"
require_relative "../config/environment"
# Prevent database truncation if the environment is production
abort("The Rails environment is running in production mode!") if Rails.env.production?

require "rspec/rails"
# Add additional requires below this line. Rails is not loaded until this point!
require "view_component/test_helpers"
require "capybara/rails"
require "capybara/rspec"
require "capybara-screenshot/rspec"
require "factory_bot_rails"
require "factories"
require "axe-rspec"
require "test_prof/recipes/rspec/any_fixture"
using TestProf::AnyFixture::DSL

# Requires supporting ruby files with custom matchers and macros, etc, in
# spec/support/ and its subdirectories. Files matching `spec/**/*_spec.rb` are
# run as spec files by default. This means that files in spec/support that end
# in _spec.rb will both be required and run as specs, causing the specs to be
# run twice. It is recommended that you do not name files matching this glob to
# end with _spec.rb. You can configure this pattern with the --pattern
# option on the command line or in ~/.rspec, .rspec or `.rspec-local`.
#
# The following line is provided for convenience purposes. It has the downside
# of increasing the boot-up time by auto-requiring all files in the support
# directory. Alternatively, in the individual `*_spec.rb` files, manually
# require only the support files necessary.
#
# Dir[Rails.root.join('spec', 'support', '**', '*.rb')].sort.each { |f| require f }
Rails.root.glob("spec/support/**/*.rb").each { |f| require f }

# Checks for pending migrations and applies them before tests are run.
# If you are not using ActiveRecord, you can remove these lines.
begin
  ActiveRecord::Migration.maintain_test_schema!
rescue ActiveRecord::PendingMigrationError => e
  Rails.logger.error e.to_s.strip
  exit 1
end

RSpec.shared_context "fixture:user" do
  let(:user) { fixture(:user) }
end
RSpec.shared_context "fixture:stable" do
  let(:stable) { fixture(:stable) }
end

RSpec.configure do |config|
  config.include TestProf::AnyFixture::DSL

  config.before { |example| Prosopite.scan(example.location) unless example.metadata[:prosopite] == false }
  config.after { Prosopite.finish }

  # Create a user + stable for the whole test run
  config.before(:suite) do
    user = fixture(:user) { FactoryBot.create(:user) }
    fixture(:stable) { user.stable }
  end

  config.include_context "fixture:user"
  config.include_context "fixture:stable"

  config.define_derived_metadata(file_path: %r{/spec/components}) do |metadata|
    metadata[:type] = :component
  end

  config.before(:suite) do
    views = %w[race_records annual_race_records lifetime_race_records race_qualifications stable_race_records stable_annual_race_records broodmare_foal_records stud_foal_records]

    views.each do |view|
      query = <<~SQL.squish
        REFRESH MATERIALIZED VIEW public.#{view};
      SQL
      ActiveRecord::Base.connection.execute query
    end
  end

  config.use_transactional_fixtures = true

  # The different available types are documented in the features, such as in
  # https://relishapp.com/rspec/rspec-rails/docs
  config.infer_spec_type_from_file_location!

  # Filter lines from Rails gems in backtraces.
  config.filter_rails_from_backtrace!
  # arbitrary gems may also be filtered via:
  # config.filter_gems_from_backtrace("gem name")

  config.include ViewComponent::TestHelpers, type: :component
  config.include ViewComponent::SystemSpecHelpers, type: :feature
  config.include ViewComponent::SystemSpecHelpers, type: :system
  config.include Capybara::RSpecMatchers, type: :component
  config.include Capybara::RSpecMatchers, type: :view_component

  config.include Devise::Test::ControllerHelpers, type: :controller
  config.include Devise::Test::ControllerHelpers, type: :view
  config.include Devise::Test::IntegrationHelpers, type: :feature
  config.include Devise::Test::IntegrationHelpers, type: :request
  config.include RSpec::Rails::RequestExampleGroup, type: :request, file_path: %r{spec/api}
  config.include Rails.application.routes.url_helpers, type: :request
  config.include JSONHelpers, type: :request

  config.include AbstractController::Translation # allow t() instead of I18n.t()
  config.include ActiveSupport::Testing::TimeHelpers

  # use selenium for accessibility testing
  config.around(:each, :axe) do |example|
    Capybara.current_driver = :selenium_chrome_headless
    Capybara.javascript_driver = :selenium_chrome_headless

    example.run

    Capybara.javascript_driver = :cuprite
    Capybara.use_default_driver
  end

  # use cuprite for javascript tests
  config.around(:each, :js) do |example|
    Capybara.current_driver = :playwright
    Capybara.javascript_driver = :playwright

    example.run

    Capybara.use_default_driver
  end

  # Performing jobs synchronously
  config.around(:each, type: :job) do |example|
    include ActiveJob::TestHelper

    old_adapter = ActiveJob::Base.queue_adapter
    ActiveJob::Base.queue_adapter = :test
    perform_jobs = example.metadata[:perform_enqueueed_jobs] != false
    ActiveJob::Base.queue_adapter.perform_enqueued_jobs = perform_jobs
    ActiveJob::Base.queue_adapter.perform_enqueued_at_jobs = perform_jobs

    example.run

    ActiveJob::Base.queue_adapter = old_adapter
  end
end

