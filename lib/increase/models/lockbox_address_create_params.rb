# frozen_string_literal: true

module Increase
  module Models
    # @see Increase::Resources::LockboxAddresses#create
    class LockboxAddressCreateParams < Increase::Internal::Type::BaseModel
      extend Increase::Internal::Type::RequestParameters::Converter
      include Increase::Internal::Type::RequestParameters

      # @!attribute description
      #   The description you choose for the Lockbox Address.
      #
      #   @return [String, nil]
      optional :description, String

      # @!attribute state
      #   The two-letter United States Postal Service (USPS) abbreviation for the state
      #   the Lockbox Address should be located in.
      #
      #   Defaults to `TX`.
      #
      #   @return [Symbol, Increase::Models::LockboxAddressCreateParams::State, nil]
      optional :state, enum: -> { Increase::LockboxAddressCreateParams::State }

      # @!method initialize(description: nil, state: nil, request_options: {})
      #   @param description [String] The description you choose for the Lockbox Address.
      #
      #   @param state [Symbol, Increase::Models::LockboxAddressCreateParams::State]
      #     The two-letter United States Postal Service (USPS) abbreviation for the state
      #     the Lockbox Address should be located in.
      #
      #     Defaults to `TX`.
      #
      #   @param request_options [Increase::RequestOptions, Hash{Symbol=>Object}]

      # The two-letter United States Postal Service (USPS) abbreviation for the state
      # the Lockbox Address should be located in.
      #
      # Defaults to `TX`.
      module State
        extend Increase::Internal::Type::Enum

        # Texas
        TX = :TX

        # California
        CA = :CA

        # Georgia
        GA = :GA

        # Florida
        FL = :FL

        # District of Columbia
        DC = :DC

        # Indiana
        IN = :IN

        # North Carolina
        NC = :NC

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
