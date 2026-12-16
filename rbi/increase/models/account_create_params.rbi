# typed: strong

module Increase
  module Models
    class AccountCreateParams < Increase::Internal::Type::BaseModel
      extend Increase::Internal::Type::RequestParameters::Converter
      include Increase::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(Increase::AccountCreateParams, Increase::Internal::AnyHash)
        end

      # The name you choose for the Account.
      sig { returns(String) }
      attr_accessor :name

      # The identifier for the Entity that will own the Account.
      sig { returns(T.nilable(String)) }
      attr_reader :entity_id

      sig { params(entity_id: String).void }
      attr_writer :entity_id

      # Whether the Account is funded by a loan or by deposits.
      sig do
        returns(T.nilable(Increase::AccountCreateParams::Funding::OrSymbol))
      end
      attr_reader :funding

      sig do
        params(funding: Increase::AccountCreateParams::Funding::OrSymbol).void
      end
      attr_writer :funding

      # The identifier of an Entity that, while not owning the Account, is associated
      # with its activity. This is generally the beneficiary of the funds.
      sig { returns(T.nilable(String)) }
      attr_reader :informational_entity_id

      sig { params(informational_entity_id: String).void }
      attr_writer :informational_entity_id

      # The Loan that will fund the Account. Required if `funding` is `loan`.
      sig { returns(T.nilable(T::Hash[Symbol, T.anything])) }
      attr_reader :loan

      sig { params(loan: T::Hash[Symbol, T.anything]).void }
      attr_writer :loan

      # The identifier for the Program that this Account falls under. Required if your
      # Group operates more than one Program. List your [Programs](#programs) to find
      # their identifiers.
      sig { returns(T.nilable(String)) }
      attr_reader :program_id

      sig { params(program_id: String).void }
      attr_writer :program_id

      sig do
        params(
          name: String,
          entity_id: String,
          funding: Increase::AccountCreateParams::Funding::OrSymbol,
          informational_entity_id: String,
          loan: T::Hash[Symbol, T.anything],
          program_id: String,
          request_options: Increase::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # The name you choose for the Account.
        name:,
        # The identifier for the Entity that will own the Account.
        entity_id: nil,
        # Whether the Account is funded by a loan or by deposits.
        funding: nil,
        # The identifier of an Entity that, while not owning the Account, is associated
        # with its activity. This is generally the beneficiary of the funds.
        informational_entity_id: nil,
        # The Loan that will fund the Account. Required if `funding` is `loan`.
        loan: nil,
        # The identifier for the Program that this Account falls under. Required if your
        # Group operates more than one Program. List your [Programs](#programs) to find
        # their identifiers.
        program_id: nil,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            name: String,
            entity_id: String,
            funding: Increase::AccountCreateParams::Funding::OrSymbol,
            informational_entity_id: String,
            loan: T::Hash[Symbol, T.anything],
            program_id: String,
            request_options: Increase::RequestOptions
          }
        )
      end
      def to_hash
      end

      # Whether the Account is funded by a loan or by deposits.
      module Funding
        extend Increase::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias { T.all(Symbol, Increase::AccountCreateParams::Funding) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        # An account funded by a loan. Before opening a loan account, contact support@increase.com to set up a loan program.
        LOAN =
          T.let(:loan, Increase::AccountCreateParams::Funding::TaggedSymbol)

        # An account funded by deposits.
        DEPOSITS =
          T.let(:deposits, Increase::AccountCreateParams::Funding::TaggedSymbol)

        sig do
          override.returns(
            T::Array[Increase::AccountCreateParams::Funding::TaggedSymbol]
          )
        end
        def self.values
        end
      end
    end
  end
end
