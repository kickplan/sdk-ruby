# frozen_string_literal: true

module Kickplan
  module Schemas
    class Account < Schema
      attribute :key, Types::String
      attribute? :name, Types::String

      # Plan keys the account is subscribed to.
      attribute? :plans, Types::Array.of(Types::String)

      # "feature-key/variant-key" strings.
      attribute? :feature_overrides, Types::Array

      # @todo The API accepts these two but never returns them, so they are
      # always nil. Kept so existing callers don't raise.
      attribute? :custom_fields, Types::Hash
      attribute? :account_plans, Types::Array.of(Types::String)
    end
  end
end
