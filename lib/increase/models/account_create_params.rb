# frozen_string_literal: true

module Increase
  module Models
    # @see Increase::Resources::Accounts#create
    class AccountCreateParams < Increase::Internal::Type::BaseModel
      extend Increase::Internal::Type::RequestParameters::Converter
      include Increase::Internal::Type::RequestParameters

      # @!attribute name
      #   The name you choose for the Account.
      #
      #   @return [String]
      required :name, String

      # @!attribute entity_id
      #   The identifier for the Entity that will own the Account.
      #
      #   @return [String, nil]
      optional :entity_id, String

      # @!attribute funding
      #   Whether the Account is funded by a loan or by deposits.
      #
      #   @return [Symbol, Increase::Models::AccountCreateParams::Funding, nil]
      optional :funding, enum: -> { Increase::AccountCreateParams::Funding }

      # @!attribute informational_entity_id
      #   The identifier of an Entity that, while not owning the Account, is associated
      #   with its activity. This is generally the beneficiary of the funds.
      #
      #   @return [String, nil]
      optional :informational_entity_id, String

      # @!attribute loan
      #   The Loan that will fund the Account. Required if `funding` is `loan`.
      #
      #   @return [Hash{Symbol=>Object}, nil]
      optional :loan, Increase::Internal::Type::HashOf[Increase::Internal::Type::Unknown]

      # @!attribute program_id
      #   The identifier for the Program that this Account falls under. Required if your
      #   Group operates more than one Program. List your [Programs](#programs) to find
      #   their identifiers.
      #
      #   @return [String, nil]
      optional :program_id, String

      # @!method initialize(name:, entity_id: nil, funding: nil, informational_entity_id: nil, loan: nil, program_id: nil, request_options: {})
      #   @param name [String] The name you choose for the Account.
      #
      #   @param entity_id [String] The identifier for the Entity that will own the Account.
      #
      #   @param funding [Symbol, Increase::Models::AccountCreateParams::Funding]
      #     Whether the Account is funded by a loan or by deposits.
      #
      #   @param informational_entity_id [String]
      #     The identifier of an Entity that, while not owning the Account, is associated
      #     with its activity. This is generally the beneficiary of the funds.
      #
      #   @param loan [Hash{Symbol=>Object}] The Loan that will fund the Account. Required if `funding` is `loan`.
      #
      #   @param program_id [String]
      #     The identifier for the Program that this Account falls under. Required if your
      #     Group operates more than one Program. List your [Programs](#programs) to find
      #     their identifiers.
      #
      #   @param request_options [Increase::RequestOptions, Hash{Symbol=>Object}]

      # Whether the Account is funded by a loan or by deposits.
      module Funding
        extend Increase::Internal::Type::Enum

        # An account funded by a loan. Before opening a loan account, contact support@increase.com to set up a loan program.
        LOAN = :loan

        # An account funded by deposits.
        DEPOSITS = :deposits

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
