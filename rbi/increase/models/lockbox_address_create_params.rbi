# typed: strong

module Increase
  module Models
    class LockboxAddressCreateParams < Increase::Internal::Type::BaseModel
      extend Increase::Internal::Type::RequestParameters::Converter
      include Increase::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(
            Increase::LockboxAddressCreateParams,
            Increase::Internal::AnyHash
          )
        end

      # The description you choose for the Lockbox Address.
      sig { returns(T.nilable(String)) }
      attr_reader :description

      sig { params(description: String).void }
      attr_writer :description

      # The two-letter United States Postal Service (USPS) abbreviation for the state
      # the Lockbox Address should be located in.
      #
      # Defaults to `TX`.
      sig do
        returns(
          T.nilable(Increase::LockboxAddressCreateParams::State::OrSymbol)
        )
      end
      attr_reader :state

      sig do
        params(
          state: Increase::LockboxAddressCreateParams::State::OrSymbol
        ).void
      end
      attr_writer :state

      sig do
        params(
          description: String,
          state: Increase::LockboxAddressCreateParams::State::OrSymbol,
          request_options: Increase::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # The description you choose for the Lockbox Address.
        description: nil,
        # The two-letter United States Postal Service (USPS) abbreviation for the state
        # the Lockbox Address should be located in.
        #
        # Defaults to `TX`.
        state: nil,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            description: String,
            state: Increase::LockboxAddressCreateParams::State::OrSymbol,
            request_options: Increase::RequestOptions
          }
        )
      end
      def to_hash
      end

      # The two-letter United States Postal Service (USPS) abbreviation for the state
      # the Lockbox Address should be located in.
      #
      # Defaults to `TX`.
      module State
        extend Increase::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, Increase::LockboxAddressCreateParams::State)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        # Texas
        TX =
          T.let(:TX, Increase::LockboxAddressCreateParams::State::TaggedSymbol)

        # California
        CA =
          T.let(:CA, Increase::LockboxAddressCreateParams::State::TaggedSymbol)

        # Georgia
        GA =
          T.let(:GA, Increase::LockboxAddressCreateParams::State::TaggedSymbol)

        # Florida
        FL =
          T.let(:FL, Increase::LockboxAddressCreateParams::State::TaggedSymbol)

        # District of Columbia
        DC =
          T.let(:DC, Increase::LockboxAddressCreateParams::State::TaggedSymbol)

        # Indiana
        IN =
          T.let(:IN, Increase::LockboxAddressCreateParams::State::TaggedSymbol)

        # North Carolina
        NC =
          T.let(:NC, Increase::LockboxAddressCreateParams::State::TaggedSymbol)

        sig do
          override.returns(
            T::Array[Increase::LockboxAddressCreateParams::State::TaggedSymbol]
          )
        end
        def self.values
        end
      end
    end
  end
end
