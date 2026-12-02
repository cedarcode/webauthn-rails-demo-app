# frozen_string_literal: true

require "test_helper"
require_relative "support/chrome_reset_without_wildcard_origin"

class ApplicationSystemTestCase < ActionDispatch::SystemTestCase
  driven_by :selenium, using: (ENV["TEST_BROWSER"] || :chrome).to_sym, screen_size: [1400, 1400]

  setup do
    Capybara.app_host = Rails.configuration.webauthn_origin
    Capybara.server_host = "localhost"
    Capybara.server_port = 3030
    Capybara.default_max_wait_time = 20
  end
end
