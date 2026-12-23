# frozen_string_literal: true

module Increase
  module Models
    # @see Increase::Resources::Cards#update_encrypted_pin
    class CardUpdateEncryptedPinParams < Increase::Internal::Type::BaseModel
      extend Increase::Internal::Type::RequestParameters::Converter
      include Increase::Internal::Type::RequestParameters

      # @!attribute card_id
      #   The identifier of the Card to update the PIN for.
      #
      #   @return [String]
      required :card_id, String

      # @!attribute encrypted_pin
      #   The PIN, encrypted in your end user's browser with the Card PIN encryption
      #   library for this Card. Treat this as an opaque string.
      #
      #   @return [String]
      required :encrypted_pin, String

      # @!method initialize(card_id:, encrypted_pin:, request_options: {})
      #   @param card_id [String] The identifier of the Card to update the PIN for.
      #
      #   @param encrypted_pin [String]
      #     The PIN, encrypted in your end user's browser with the Card PIN encryption
      #     library for this Card. Treat this as an opaque string.
      #
      #   @param request_options [Increase::RequestOptions, Hash{Symbol=>Object}]
    end
  end
end
