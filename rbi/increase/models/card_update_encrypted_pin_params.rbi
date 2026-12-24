# typed: strong

module Increase
  module Models
    class CardUpdateEncryptedPinParams < Increase::Internal::Type::BaseModel
      extend Increase::Internal::Type::RequestParameters::Converter
      include Increase::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(
            Increase::CardUpdateEncryptedPinParams,
            Increase::Internal::AnyHash
          )
        end

      # The identifier of the Card to update the PIN for.
      sig { returns(String) }
      attr_accessor :card_id

      # The PIN, encrypted in your end user's browser with the Card PIN encryption
      # library for this Card. Treat this as an opaque string.
      sig { returns(String) }
      attr_accessor :encrypted_pin

      sig do
        params(
          card_id: String,
          encrypted_pin: String,
          request_options: Increase::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # The identifier of the Card to update the PIN for.
        card_id:,
        # The PIN, encrypted in your end user's browser with the Card PIN encryption
        # library for this Card. Treat this as an opaque string.
        encrypted_pin:,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            card_id: String,
            encrypted_pin: String,
            request_options: Increase::RequestOptions
          }
        )
      end
      def to_hash
      end
    end
  end
end
