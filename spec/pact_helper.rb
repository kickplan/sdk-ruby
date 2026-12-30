# frozen_string_literal: true

require "pact/consumer/rspec"
require "kickplan"

Pact.service_consumer "KickplanSDK" do
  has_pact_with "KickplanAPI" do
    mock_service :kickplan_api do
      port 1234
    end
  end
end

# Kickplan rejects tokens unless they are `prefix_short_long`, with 8 characters in
# `short` and 24 in `long`. Its Pact setup registers this same value.
PACT_TOKEN = "pact_testpact_testpacttestpacttestpact"

Kickplan[:pact].configure do |config|
  config.adapter = :http
  config.endpoint = "http://localhost:1234/api"
  config.access_token = PACT_TOKEN
end

Pact.configure do |config|
  config.pact_dir = File.expand_path("pacts", __dir__)
  # Specs run in random order; keep the committed contract stable anyway.
  config.pactfile_write_order = :alphabetical
  config.log_dir = File.expand_path("../spec/pact_logs", __dir__)
end

module PactHelpers
  def pact_client
    Kickplan.client(:pact)
  end
end

RSpec.configure do |config|
  config.include PactHelpers
end
