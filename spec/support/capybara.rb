# frozen_string_literal: true

# Railsの`driven_by :selenium`は、ブロックでオプションを設定する前にChromeとChromeDriverの場所を
# 確定させる。そのため`browser_version`を後から指定しても反映されない。
# Capybaraのドライバーを直接登録し、Selenium Managerに指定バージョンのChromeを取得させる。
Capybara.register_driver :headless_chrome do |app|
  options = Selenium::WebDriver::Chrome::Options.new
  options.add_argument("--headless")
  options.add_argument("--disable-search-engine-choice-screen")
  options.browser_version = ENV["CHROME_VERSION"] if ENV["CHROME_VERSION"].present?

  Capybara::Selenium::Driver.new(app, browser: :chrome, options: options)
end

RSpec.configure do |config|
  config.before(type: :system) do
    driven_by :headless_chrome
  end
end
