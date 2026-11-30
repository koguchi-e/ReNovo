# frozen_string_literal: true

RSpec.configure do |config|
  config.before(type: :system) do
    driven_by :selenium, using: :headless_chrome do |options|
      options.browser_version = ENV["CHROME_VERSION"] if ENV["CHROME_VERSION"].present?
    end
  end
end
