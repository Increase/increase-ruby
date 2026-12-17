# frozen_string_literal: true

module Increase
  module Models
    # @see Increase::Resources::Cards#create
    class Card < Increase::Internal::Type::BaseModel
      # @!attribute id
      #   The card identifier.
      #
      #   @return [String]
      required :id, String

      # @!attribute account_id
      #   The identifier for the account this card belongs to.
      #
      #   @return [String]
      required :account_id, String

      # @!attribute authorization_controls
      #   Controls that restrict how this card can be used.
      #
      #   @return [Increase::Models::Card::AuthorizationControls, nil]
      required :authorization_controls, -> { Increase::Card::AuthorizationControls }, nil?: true

      # @!attribute billing_address
      #   The Card's billing address.
      #
      #   @return [Increase::Models::Card::BillingAddress]
      required :billing_address, -> { Increase::Card::BillingAddress }

      # @!attribute bin
      #   The Bank Identification Number (BIN) of the Card.
      #
      #   @return [String]
      required :bin, String

      # @!attribute card_program
      #   Details about the specific type of card program the Card was created with.
      #
      #   @return [Increase::Models::Card::CardProgram]
      required :card_program, -> { Increase::Card::CardProgram }

      # @!attribute cardholder_name
      #   The name of the cardholder. Used to respond to Account Name Inquiry requests
      #   from acquirers in Card Validations.
      #
      #   @return [Increase::Models::Card::CardholderName, nil]
      required :cardholder_name, -> { Increase::Card::CardholderName }, nil?: true

      # @!attribute created_at
      #   The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
      #   the Card was created.
      #
      #   @return [Time]
      required :created_at, Time

      # @!attribute description
      #   The card's description for display purposes.
      #
      #   @return [String, nil]
      required :description, String, nil?: true

      # @!attribute digital_wallet
      #   The contact information used in the two-factor steps for digital wallet card
      #   creation. At least one field must be present to complete the digital wallet
      #   steps.
      #
      #   @return [Increase::Models::Card::DigitalWallet, nil]
      required :digital_wallet, -> { Increase::Card::DigitalWallet }, nil?: true

      # @!attribute entity_id
      #   The identifier for the entity associated with this card.
      #
      #   @return [String, nil]
      required :entity_id, String, nil?: true

      # @!attribute expiration_month
      #   The month the card expires in M format (e.g., August is 8).
      #
      #   @return [Integer]
      required :expiration_month, Integer

      # @!attribute expiration_year
      #   The year the card expires in YYYY format (e.g., 2025).
      #
      #   @return [Integer]
      required :expiration_year, Integer

      # @!attribute idempotency_key
      #   The idempotency key you chose for this object. This value is unique across
      #   Increase and is used to ensure that a request is only processed once. Learn more
      #   about [idempotency](https://increase.com/documentation/idempotency-keys).
      #
      #   @return [String, nil]
      required :idempotency_key, String, nil?: true

      # @!attribute last4
      #   The last 4 digits of the Card's Primary Account Number.
      #
      #   @return [String]
      required :last4, String

      # @!attribute renewals
      #   Completed renewals of this Card, sorted by `renewed_at` in ascending order. Each
      #   renewal records the expiration date the Card had before it was renewed.
      #
      #   @return [Array<Increase::Models::Card::Renewal>]
      required :renewals, -> { Increase::Internal::Type::ArrayOf[Increase::Card::Renewal] }

      # @!attribute replacement_for
      #   Details about the Card this Card replaces, if it was created as a replacement.
      #
      #   @return [Increase::Models::Card::ReplacementFor, nil]
      required :replacement_for, -> { Increase::Card::ReplacementFor }, nil?: true

      # @!attribute status
      #   This indicates if payments can be made with the card.
      #
      #   @return [Symbol, Increase::Models::Card::Status]
      required :status, enum: -> { Increase::Card::Status }

      # @!attribute type
      #   A constant representing the object's type. For this resource it will always be
      #   `card`.
      #
      #   @return [Symbol, Increase::Models::Card::Type]
      required :type, enum: -> { Increase::Card::Type }

      # @!method initialize(id:, account_id:, authorization_controls:, billing_address:, bin:, card_program:, cardholder_name:, created_at:, description:, digital_wallet:, entity_id:, expiration_month:, expiration_year:, idempotency_key:, last4:, renewals:, replacement_for:, status:, type:)
      #   Cards may operate on credit, debit, or prepaid BINs. They’ll immediately work
      #   for online purchases after you create them. All cards work on a good funds
      #   model, and maintain a maximum limit of 100% of the Account’s available balance
      #   at the time of transaction. Funds are deducted from the Account upon transaction
      #   settlement. For more information, see our guide on
      #   [managing cards](https://increase.com/documentation/managing-cards).
      #
      #   @param id [String] The card identifier.
      #
      #   @param account_id [String] The identifier for the account this card belongs to.
      #
      #   @param authorization_controls [Increase::Models::Card::AuthorizationControls, nil]
      #     Controls that restrict how this card can be used.
      #
      #   @param billing_address [Increase::Models::Card::BillingAddress] The Card's billing address.
      #
      #   @param bin [String] The Bank Identification Number (BIN) of the Card.
      #
      #   @param card_program [Increase::Models::Card::CardProgram]
      #     Details about the specific type of card program the Card was created with.
      #
      #   @param cardholder_name [Increase::Models::Card::CardholderName, nil]
      #     The name of the cardholder. Used to respond to Account Name Inquiry requests
      #     from acquirers in Card Validations.
      #
      #   @param created_at [Time]
      #     The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
      #     the Card was created.
      #
      #   @param description [String, nil] The card's description for display purposes.
      #
      #   @param digital_wallet [Increase::Models::Card::DigitalWallet, nil]
      #     The contact information used in the two-factor steps for digital wallet card
      #     creation. At least one field must be present to complete the digital wallet
      #     steps.
      #
      #   @param entity_id [String, nil] The identifier for the entity associated with this card.
      #
      #   @param expiration_month [Integer] The month the card expires in M format (e.g., August is 8).
      #
      #   @param expiration_year [Integer] The year the card expires in YYYY format (e.g., 2025).
      #
      #   @param idempotency_key [String, nil]
      #     The idempotency key you chose for this object. This value is unique across
      #     Increase and is used to ensure that a request is only processed once. Learn more
      #     about [idempotency](https://increase.com/documentation/idempotency-keys).
      #
      #   @param last4 [String] The last 4 digits of the Card's Primary Account Number.
      #
      #   @param renewals [Array<Increase::Models::Card::Renewal>]
      #     Completed renewals of this Card, sorted by `renewed_at` in ascending order. Each
      #     renewal records the expiration date the Card had before it was renewed.
      #
      #   @param replacement_for [Increase::Models::Card::ReplacementFor, nil]
      #     Details about the Card this Card replaces, if it was created as a replacement.
      #
      #   @param status [Symbol, Increase::Models::Card::Status]
      #     This indicates if payments can be made with the card.
      #
      #   @param type [Symbol, Increase::Models::Card::Type]
      #     A constant representing the object's type. For this resource it will always be
      #     `card`.

      # @see Increase::Models::Card#authorization_controls
      class AuthorizationControls < Increase::Internal::Type::BaseModel
        # @!attribute merchant_acceptor_identifier
        #   Restricts which Merchant Acceptor IDs are allowed or blocked for authorizations
        #   on this card.
        #
        #   @return [Increase::Models::Card::AuthorizationControls::MerchantAcceptorIdentifier, nil]
        required :merchant_acceptor_identifier,
                 -> { Increase::Card::AuthorizationControls::MerchantAcceptorIdentifier },
                 nil?: true

        # @!attribute merchant_category_code
        #   Restricts which Merchant Category Codes are allowed or blocked for
        #   authorizations on this card.
        #
        #   @return [Increase::Models::Card::AuthorizationControls::MerchantCategoryCode, nil]
        required :merchant_category_code,
                 -> { Increase::Card::AuthorizationControls::MerchantCategoryCode },
                 nil?: true

        # @!attribute merchant_country
        #   Restricts which merchant countries are allowed or blocked for authorizations on
        #   this card.
        #
        #   @return [Increase::Models::Card::AuthorizationControls::MerchantCountry, nil]
        required :merchant_country, -> { Increase::Card::AuthorizationControls::MerchantCountry }, nil?: true

        # @!attribute usage
        #   Controls how many times this card can be used.
        #
        #   @return [Increase::Models::Card::AuthorizationControls::Usage, nil]
        required :usage, -> { Increase::Card::AuthorizationControls::Usage }, nil?: true

        # @!method initialize(merchant_acceptor_identifier:, merchant_category_code:, merchant_country:, usage:)
        #   Controls that restrict how this card can be used.
        #
        #   @param merchant_acceptor_identifier [Increase::Models::Card::AuthorizationControls::MerchantAcceptorIdentifier, nil]
        #     Restricts which Merchant Acceptor IDs are allowed or blocked for authorizations
        #     on this card.
        #
        #   @param merchant_category_code [Increase::Models::Card::AuthorizationControls::MerchantCategoryCode, nil]
        #     Restricts which Merchant Category Codes are allowed or blocked for
        #     authorizations on this card.
        #
        #   @param merchant_country [Increase::Models::Card::AuthorizationControls::MerchantCountry, nil]
        #     Restricts which merchant countries are allowed or blocked for authorizations on
        #     this card.
        #
        #   @param usage [Increase::Models::Card::AuthorizationControls::Usage, nil]
        #     Controls how many times this card can be used.

        # @see Increase::Models::Card::AuthorizationControls#merchant_acceptor_identifier
        class MerchantAcceptorIdentifier < Increase::Internal::Type::BaseModel
          # @!attribute allowed
          #   The Merchant Acceptor IDs that are allowed for authorizations on this card.
          #
          #   @return [Array<Increase::Models::Card::AuthorizationControls::MerchantAcceptorIdentifier::Allowed>, nil]
          required :allowed,
                   -> {
                     Increase::Internal::Type::ArrayOf[Increase::Card::AuthorizationControls::MerchantAcceptorIdentifier::Allowed]
                   },
                   nil?: true

          # @!attribute blocked
          #   The Merchant Acceptor IDs that are blocked for authorizations on this card.
          #
          #   @return [Array<Increase::Models::Card::AuthorizationControls::MerchantAcceptorIdentifier::Blocked>, nil]
          required :blocked,
                   -> {
                     Increase::Internal::Type::ArrayOf[Increase::Card::AuthorizationControls::MerchantAcceptorIdentifier::Blocked]
                   },
                   nil?: true

          # @!method initialize(allowed:, blocked:)
          #   Restricts which Merchant Acceptor IDs are allowed or blocked for authorizations
          #   on this card.
          #
          #   @param allowed [Array<Increase::Models::Card::AuthorizationControls::MerchantAcceptorIdentifier::Allowed>, nil]
          #     The Merchant Acceptor IDs that are allowed for authorizations on this card.
          #
          #   @param blocked [Array<Increase::Models::Card::AuthorizationControls::MerchantAcceptorIdentifier::Blocked>, nil]
          #     The Merchant Acceptor IDs that are blocked for authorizations on this card.

          class Allowed < Increase::Internal::Type::BaseModel
            # @!attribute identifier
            #   The Merchant Acceptor ID.
            #
            #   @return [String]
            required :identifier, String

            # @!method initialize(identifier:)
            #   @param identifier [String] The Merchant Acceptor ID.
          end

          class Blocked < Increase::Internal::Type::BaseModel
            # @!attribute identifier
            #   The Merchant Acceptor ID.
            #
            #   @return [String]
            required :identifier, String

            # @!method initialize(identifier:)
            #   @param identifier [String] The Merchant Acceptor ID.
          end
        end

        # @see Increase::Models::Card::AuthorizationControls#merchant_category_code
        class MerchantCategoryCode < Increase::Internal::Type::BaseModel
          # @!attribute allowed
          #   The Merchant Category Codes that are allowed for authorizations on this card.
          #
          #   @return [Array<Increase::Models::Card::AuthorizationControls::MerchantCategoryCode::Allowed>, nil]
          required :allowed,
                   -> {
                     Increase::Internal::Type::ArrayOf[Increase::Card::AuthorizationControls::MerchantCategoryCode::Allowed]
                   },
                   nil?: true

          # @!attribute blocked
          #   The Merchant Category Codes that are blocked for authorizations on this card.
          #
          #   @return [Array<Increase::Models::Card::AuthorizationControls::MerchantCategoryCode::Blocked>, nil]
          required :blocked,
                   -> {
                     Increase::Internal::Type::ArrayOf[Increase::Card::AuthorizationControls::MerchantCategoryCode::Blocked]
                   },
                   nil?: true

          # @!method initialize(allowed:, blocked:)
          #   Restricts which Merchant Category Codes are allowed or blocked for
          #   authorizations on this card.
          #
          #   @param allowed [Array<Increase::Models::Card::AuthorizationControls::MerchantCategoryCode::Allowed>, nil]
          #     The Merchant Category Codes that are allowed for authorizations on this card.
          #
          #   @param blocked [Array<Increase::Models::Card::AuthorizationControls::MerchantCategoryCode::Blocked>, nil]
          #     The Merchant Category Codes that are blocked for authorizations on this card.

          class Allowed < Increase::Internal::Type::BaseModel
            # @!attribute code
            #   The Merchant Category Code (MCC).
            #
            #   @return [String]
            required :code, String

            # @!method initialize(code:)
            #   @param code [String] The Merchant Category Code (MCC).
          end

          class Blocked < Increase::Internal::Type::BaseModel
            # @!attribute code
            #   The Merchant Category Code (MCC).
            #
            #   @return [String]
            required :code, String

            # @!method initialize(code:)
            #   @param code [String] The Merchant Category Code (MCC).
          end
        end

        # @see Increase::Models::Card::AuthorizationControls#merchant_country
        class MerchantCountry < Increase::Internal::Type::BaseModel
          # @!attribute allowed
          #   The merchant countries that are allowed for authorizations on this card.
          #
          #   @return [Array<Increase::Models::Card::AuthorizationControls::MerchantCountry::Allowed>, nil]
          required :allowed,
                   -> {
                     Increase::Internal::Type::ArrayOf[Increase::Card::AuthorizationControls::MerchantCountry::Allowed]
                   },
                   nil?: true

          # @!attribute blocked
          #   The merchant countries that are blocked for authorizations on this card.
          #
          #   @return [Array<Increase::Models::Card::AuthorizationControls::MerchantCountry::Blocked>, nil]
          required :blocked,
                   -> {
                     Increase::Internal::Type::ArrayOf[Increase::Card::AuthorizationControls::MerchantCountry::Blocked]
                   },
                   nil?: true

          # @!method initialize(allowed:, blocked:)
          #   Restricts which merchant countries are allowed or blocked for authorizations on
          #   this card.
          #
          #   @param allowed [Array<Increase::Models::Card::AuthorizationControls::MerchantCountry::Allowed>, nil]
          #     The merchant countries that are allowed for authorizations on this card.
          #
          #   @param blocked [Array<Increase::Models::Card::AuthorizationControls::MerchantCountry::Blocked>, nil]
          #     The merchant countries that are blocked for authorizations on this card.

          class Allowed < Increase::Internal::Type::BaseModel
            # @!attribute country
            #   The ISO 3166-1 alpha-2 country code.
            #
            #   @return [String]
            required :country, String

            # @!method initialize(country:)
            #   @param country [String] The ISO 3166-1 alpha-2 country code.
          end

          class Blocked < Increase::Internal::Type::BaseModel
            # @!attribute country
            #   The ISO 3166-1 alpha-2 country code.
            #
            #   @return [String]
            required :country, String

            # @!method initialize(country:)
            #   @param country [String] The ISO 3166-1 alpha-2 country code.
          end
        end

        # @see Increase::Models::Card::AuthorizationControls#usage
        class Usage < Increase::Internal::Type::BaseModel
          # @!attribute category
          #   Whether the card is for a single use or multiple uses.
          #
          #   @return [Symbol, Increase::Models::Card::AuthorizationControls::Usage::Category]
          required :category, enum: -> { Increase::Card::AuthorizationControls::Usage::Category }

          # @!attribute multi_use
          #   Controls for multi-use cards. Required if and only if `category` is `multi_use`.
          #
          #   @return [Increase::Models::Card::AuthorizationControls::Usage::MultiUse, nil]
          required :multi_use, -> { Increase::Card::AuthorizationControls::Usage::MultiUse }, nil?: true

          # @!attribute single_use
          #   Controls for single-use cards. Required if and only if `category` is
          #   `single_use`.
          #
          #   @return [Increase::Models::Card::AuthorizationControls::Usage::SingleUse, nil]
          required :single_use, -> { Increase::Card::AuthorizationControls::Usage::SingleUse }, nil?: true

          # @!method initialize(category:, multi_use:, single_use:)
          #   Controls how many times this card can be used.
          #
          #   @param category [Symbol, Increase::Models::Card::AuthorizationControls::Usage::Category]
          #     Whether the card is for a single use or multiple uses.
          #
          #   @param multi_use [Increase::Models::Card::AuthorizationControls::Usage::MultiUse, nil]
          #     Controls for multi-use cards. Required if and only if `category` is `multi_use`.
          #
          #   @param single_use [Increase::Models::Card::AuthorizationControls::Usage::SingleUse, nil]
          #     Controls for single-use cards. Required if and only if `category` is
          #     `single_use`.

          # Whether the card is for a single use or multiple uses.
          #
          # @see Increase::Models::Card::AuthorizationControls::Usage#category
          module Category
            extend Increase::Internal::Type::Enum

            # The card can only be used for a single authorization.
            SINGLE_USE = :single_use

            # The card can be used for multiple authorizations.
            MULTI_USE = :multi_use

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see Increase::Models::Card::AuthorizationControls::Usage#multi_use
          class MultiUse < Increase::Internal::Type::BaseModel
            # @!attribute spending_limits
            #   Spending limits for this card. The most restrictive limit applies if multiple
            #   limits match.
            #
            #   @return [Array<Increase::Models::Card::AuthorizationControls::Usage::MultiUse::SpendingLimit>, nil]
            required :spending_limits,
                     -> {
                       Increase::Internal::Type::ArrayOf[Increase::Card::AuthorizationControls::Usage::MultiUse::SpendingLimit]
                     },
                     nil?: true

            # @!method initialize(spending_limits:)
            #   Controls for multi-use cards. Required if and only if `category` is `multi_use`.
            #
            #   @param spending_limits [Array<Increase::Models::Card::AuthorizationControls::Usage::MultiUse::SpendingLimit>, nil]
            #     Spending limits for this card. The most restrictive limit applies if multiple
            #     limits match.

            class SpendingLimit < Increase::Internal::Type::BaseModel
              # @!attribute interval
              #   The interval at which the spending limit is enforced.
              #
              #   @return [Symbol, Increase::Models::Card::AuthorizationControls::Usage::MultiUse::SpendingLimit::Interval]
              required :interval,
                       enum: -> { Increase::Card::AuthorizationControls::Usage::MultiUse::SpendingLimit::Interval }

              # @!attribute merchant_category_codes
              #   The Merchant Category Codes (MCCs) this spending limit applies to. If not set,
              #   the limit applies to all transactions.
              #
              #   @return [Array<Increase::Models::Card::AuthorizationControls::Usage::MultiUse::SpendingLimit::MerchantCategoryCode>, nil]
              required :merchant_category_codes,
                       -> {
                         Increase::Internal::Type::ArrayOf[Increase::Card::AuthorizationControls::Usage::MultiUse::SpendingLimit::MerchantCategoryCode]
                       },
                       nil?: true

              # @!attribute settlement_amount
              #   The maximum settlement amount permitted in the given interval.
              #
              #   @return [Integer]
              required :settlement_amount, Integer

              # @!method initialize(interval:, merchant_category_codes:, settlement_amount:)
              #   @param interval [Symbol, Increase::Models::Card::AuthorizationControls::Usage::MultiUse::SpendingLimit::Interval]
              #     The interval at which the spending limit is enforced.
              #
              #   @param merchant_category_codes [Array<Increase::Models::Card::AuthorizationControls::Usage::MultiUse::SpendingLimit::MerchantCategoryCode>, nil]
              #     The Merchant Category Codes (MCCs) this spending limit applies to. If not set,
              #     the limit applies to all transactions.
              #
              #   @param settlement_amount [Integer] The maximum settlement amount permitted in the given interval.

              # The interval at which the spending limit is enforced.
              #
              # @see Increase::Models::Card::AuthorizationControls::Usage::MultiUse::SpendingLimit#interval
              module Interval
                extend Increase::Internal::Type::Enum

                # The spending limit applies over the lifetime of the card.
                ALL_TIME = :all_time

                # The spending limit applies per transaction.
                PER_TRANSACTION = :per_transaction

                # The spending limit applies per day. Resets nightly at midnight UTC.
                PER_DAY = :per_day

                # The spending limit applies per week. Resets weekly on Mondays at midnight UTC.
                PER_WEEK = :per_week

                # The spending limit applies per month. Resets on the first of the month, midnight UTC.
                PER_MONTH = :per_month

                # @!method self.values
                #   @return [Array<Symbol>]
              end

              class MerchantCategoryCode < Increase::Internal::Type::BaseModel
                # @!attribute code
                #   The Merchant Category Code (MCC).
                #
                #   @return [String]
                required :code, String

                # @!method initialize(code:)
                #   @param code [String] The Merchant Category Code (MCC).
              end
            end
          end

          # @see Increase::Models::Card::AuthorizationControls::Usage#single_use
          class SingleUse < Increase::Internal::Type::BaseModel
            # @!attribute settlement_amount
            #   The settlement amount constraint for this single-use card.
            #
            #   @return [Increase::Models::Card::AuthorizationControls::Usage::SingleUse::SettlementAmount]
            required :settlement_amount,
                     -> { Increase::Card::AuthorizationControls::Usage::SingleUse::SettlementAmount }

            # @!method initialize(settlement_amount:)
            #   Controls for single-use cards. Required if and only if `category` is
            #   `single_use`.
            #
            #   @param settlement_amount [Increase::Models::Card::AuthorizationControls::Usage::SingleUse::SettlementAmount]
            #     The settlement amount constraint for this single-use card.

            # @see Increase::Models::Card::AuthorizationControls::Usage::SingleUse#settlement_amount
            class SettlementAmount < Increase::Internal::Type::BaseModel
              # @!attribute comparison
              #   The operator used to compare the settlement amount.
              #
              #   @return [Symbol, Increase::Models::Card::AuthorizationControls::Usage::SingleUse::SettlementAmount::Comparison]
              required :comparison,
                       enum: -> { Increase::Card::AuthorizationControls::Usage::SingleUse::SettlementAmount::Comparison }

              # @!attribute value
              #   The settlement amount value.
              #
              #   @return [Integer]
              required :value, Integer

              # @!method initialize(comparison:, value:)
              #   The settlement amount constraint for this single-use card.
              #
              #   @param comparison [Symbol, Increase::Models::Card::AuthorizationControls::Usage::SingleUse::SettlementAmount::Comparison]
              #     The operator used to compare the settlement amount.
              #
              #   @param value [Integer] The settlement amount value.

              # The operator used to compare the settlement amount.
              #
              # @see Increase::Models::Card::AuthorizationControls::Usage::SingleUse::SettlementAmount#comparison
              module Comparison
                extend Increase::Internal::Type::Enum

                # The settlement amount must be exactly the specified value.
                EQUALS = :equals

                # The settlement amount must be less than or equal to the specified value.
                LESS_THAN_OR_EQUALS = :less_than_or_equals

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end
          end
        end
      end

      # @see Increase::Models::Card#billing_address
      class BillingAddress < Increase::Internal::Type::BaseModel
        # @!attribute city
        #   The city of the billing address.
        #
        #   @return [String, nil]
        required :city, String, nil?: true

        # @!attribute line1
        #   The first line of the billing address.
        #
        #   @return [String, nil]
        required :line1, String, nil?: true

        # @!attribute line2
        #   The second line of the billing address.
        #
        #   @return [String, nil]
        required :line2, String, nil?: true

        # @!attribute postal_code
        #   The postal code of the billing address.
        #
        #   @return [String, nil]
        required :postal_code, String, nil?: true

        # @!attribute state
        #   The US state of the billing address.
        #
        #   @return [String, nil]
        required :state, String, nil?: true

        # @!method initialize(city:, line1:, line2:, postal_code:, state:)
        #   The Card's billing address.
        #
        #   @param city [String, nil] The city of the billing address.
        #
        #   @param line1 [String, nil] The first line of the billing address.
        #
        #   @param line2 [String, nil] The second line of the billing address.
        #
        #   @param postal_code [String, nil] The postal code of the billing address.
        #
        #   @param state [String, nil] The US state of the billing address.
      end

      # @see Increase::Models::Card#card_program
      class CardProgram < Increase::Internal::Type::BaseModel
        # @!attribute commercial_choice_omni
        #   Details for a Commercial Choice Omni card. Present if and only if `program_type`
        #   is equal to `commercial_choice_omni`.
        #
        #   @return [Increase::Models::Card::CardProgram::CommercialChoiceOmni, nil]
        required :commercial_choice_omni, -> { Increase::Card::CardProgram::CommercialChoiceOmni }, nil?: true

        # @!attribute fleet
        #   Details for a fleet card. Present if and only if `program_type` is equal to
        #   `fleet`.
        #
        #   @return [Increase::Models::Card::CardProgram::Fleet, nil]
        required :fleet, -> { Increase::Card::CardProgram::Fleet }, nil?: true

        # @!attribute program_type
        #   The type of card.
        #
        #   @return [Symbol, Increase::Models::Card::CardProgram::ProgramType]
        required :program_type, enum: -> { Increase::Card::CardProgram::ProgramType }

        # @!method initialize(commercial_choice_omni:, fleet:, program_type:)
        #   Details about the specific type of card program the Card was created with.
        #
        #   @param commercial_choice_omni [Increase::Models::Card::CardProgram::CommercialChoiceOmni, nil]
        #     Details for a Commercial Choice Omni card. Present if and only if `program_type`
        #     is equal to `commercial_choice_omni`.
        #
        #   @param fleet [Increase::Models::Card::CardProgram::Fleet, nil]
        #     Details for a fleet card. Present if and only if `program_type` is equal to
        #     `fleet`.
        #
        #   @param program_type [Symbol, Increase::Models::Card::CardProgram::ProgramType] The type of card.

        # @see Increase::Models::Card::CardProgram#commercial_choice_omni
        class CommercialChoiceOmni < Increase::Internal::Type::BaseModel
          # @!attribute rate
          #   The interchange rate for the card as a string containing a decimal number. For
          #   example, 2.5% would be represented as "0.025".
          #
          #   @return [String, nil]
          required :rate, String, nil?: true

          # @!method initialize(rate:)
          #   Details for a Commercial Choice Omni card. Present if and only if `program_type`
          #   is equal to `commercial_choice_omni`.
          #
          #   @param rate [String, nil]
          #     The interchange rate for the card as a string containing a decimal number. For
          #     example, 2.5% would be represented as "0.025".
        end

        # @see Increase::Models::Card::CardProgram#fleet
        class Fleet < Increase::Internal::Type::BaseModel
          # @!attribute prompts
          #   The data the terminal prompts the cardholder for when the card is used, in
          #   order. If not present, the cardholder is not prompted.
          #
          #   @return [Array<Increase::Models::Card::CardProgram::Fleet::Prompt>, nil]
          required :prompts,
                   -> { Increase::Internal::Type::ArrayOf[Increase::Card::CardProgram::Fleet::Prompt] },
                   nil?: true

          # @!attribute purchase_restrictions
          #   Restricts what the card can be used to purchase at fuel merchants. If not
          #   present, the card is not restricted.
          #
          #   @return [Increase::Models::Card::CardProgram::Fleet::PurchaseRestrictions, nil]
          required :purchase_restrictions,
                   -> { Increase::Card::CardProgram::Fleet::PurchaseRestrictions },
                   nil?: true

          # @!method initialize(prompts:, purchase_restrictions:)
          #   Details for a fleet card. Present if and only if `program_type` is equal to
          #   `fleet`.
          #
          #   @param prompts [Array<Increase::Models::Card::CardProgram::Fleet::Prompt>, nil]
          #     The data the terminal prompts the cardholder for when the card is used, in
          #     order. If not present, the cardholder is not prompted.
          #
          #   @param purchase_restrictions [Increase::Models::Card::CardProgram::Fleet::PurchaseRestrictions, nil]
          #     Restricts what the card can be used to purchase at fuel merchants. If not
          #     present, the card is not restricted.

          class Prompt < Increase::Internal::Type::BaseModel
            # @!attribute category
            #   The data to prompt for.
            #
            #   @return [Symbol, Increase::Models::Card::CardProgram::Fleet::Prompt::Category]
            required :category, enum: -> { Increase::Card::CardProgram::Fleet::Prompt::Category }

            # @!method initialize(category:)
            #   @param category [Symbol, Increase::Models::Card::CardProgram::Fleet::Prompt::Category]
            #     The data to prompt for.

            # The data to prompt for.
            #
            # @see Increase::Models::Card::CardProgram::Fleet::Prompt#category
            module Category
              extend Increase::Internal::Type::Enum

              # A generic identifier. The terminal prompts for "User ID".
              GENERIC_IDENTIFIER = :generic_identifier

              # The identifier of the vehicle.
              VEHICLE_IDENTIFIER = :vehicle_identifier

              # The identifier of the driver.
              DRIVER_IDENTIFIER = :driver_identifier

              # The odometer reading of the vehicle.
              ODOMETER_READING = :odometer_reading

              # The trailer number.
              TRAILER_NUMBER = :trailer_number

              # The employee number.
              EMPLOYEE_NUMBER = :employee_number

              # The work order or purchase order number. Do not use this for cards that are also stored on file with merchants.
              WORK_ORDER_OR_PURCHASE_ORDER_NUMBER = :work_order_or_purchase_order_number

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # @see Increase::Models::Card::CardProgram::Fleet#purchase_restrictions
          class PurchaseRestrictions < Increase::Internal::Type::BaseModel
            # @!attribute allowed_categories
            #   The categories of products and services the card can be used to purchase.
            #   Purchases in every other category are restricted.
            #
            #   @return [Array<Increase::Models::Card::CardProgram::Fleet::PurchaseRestrictions::AllowedCategory>]
            required :allowed_categories,
                     -> { Increase::Internal::Type::ArrayOf[Increase::Card::CardProgram::Fleet::PurchaseRestrictions::AllowedCategory] }

            # @!attribute allowed_gasoline_grades
            #   The grades of gasoline the card can be used to purchase. If not present, every
            #   grade is allowed.
            #
            #   @return [Array<Increase::Models::Card::CardProgram::Fleet::PurchaseRestrictions::AllowedGasolineGrade>, nil]
            required :allowed_gasoline_grades,
                     -> {
                       Increase::Internal::Type::ArrayOf[Increase::Card::CardProgram::Fleet::PurchaseRestrictions::AllowedGasolineGrade]
                     },
                     nil?: true

            # @!method initialize(allowed_categories:, allowed_gasoline_grades:)
            #   Restricts what the card can be used to purchase at fuel merchants. If not
            #   present, the card is not restricted.
            #
            #   @param allowed_categories [Array<Increase::Models::Card::CardProgram::Fleet::PurchaseRestrictions::AllowedCategory>]
            #     The categories of products and services the card can be used to purchase.
            #     Purchases in every other category are restricted.
            #
            #   @param allowed_gasoline_grades [Array<Increase::Models::Card::CardProgram::Fleet::PurchaseRestrictions::AllowedGasolineGrade>, nil]
            #     The grades of gasoline the card can be used to purchase. If not present, every
            #     grade is allowed.

            class AllowedCategory < Increase::Internal::Type::BaseModel
              # @!attribute category
              #   The category that is allowed.
              #
              #   @return [Symbol, Increase::Models::Card::CardProgram::Fleet::PurchaseRestrictions::AllowedCategory::Category]
              required :category,
                       enum: -> { Increase::Card::CardProgram::Fleet::PurchaseRestrictions::AllowedCategory::Category }

              # @!method initialize(category:)
              #   @param category [Symbol, Increase::Models::Card::CardProgram::Fleet::PurchaseRestrictions::AllowedCategory::Category]
              #     The category that is allowed.

              # The category that is allowed.
              #
              # @see Increase::Models::Card::CardProgram::Fleet::PurchaseRestrictions::AllowedCategory#category
              module Category
                extend Increase::Internal::Type::Enum

                # Dispensed gasoline, including ethanol blends.
                GASOLINE = :gasoline

                # Dispensed diesel, including biodiesel, diesel exhaust fluid, and heating oil.
                DIESEL = :diesel

                # Dispensed off-road fuels, such as non-taxable gasoline and diesel and reefer fuel.
                OFF_ROAD_FUEL = :off_road_fuel

                # Electric vehicle charging.
                ELECTRIC_VEHICLE_CHARGING = :electric_vehicle_charging

                # Dispensed compressed or liquefied natural gas, including hydrogen blends.
                NATURAL_GAS = :natural_gas

                # Dispensed kerosene.
                KEROSENE = :kerosene

                # Aviation fuels.
                AVIATION_FUEL = :aviation_fuel

                # Marine fuels.
                MARINE_FUEL = :marine_fuel

                # Packaged fuels sold in bulk, including containers of diesel exhaust fluid.
                PACKAGED_FUEL = :packaged_fuel

                # Vehicle products and services, such as motor oil, car washes, and repairs.
                VEHICLE_PRODUCTS_AND_SERVICES = :vehicle_products_and_services

                # Aviation products and services.
                AVIATION_PRODUCTS_AND_SERVICES = :aviation_products_and_services

                # Marine products and services.
                MARINE_PRODUCTS_AND_SERVICES = :marine_products_and_services

                # General merchandise.
                MERCHANDISE = :merchandise

                # Store services.
                STORE_SERVICES = :store_services

                # Tobacco products.
                TOBACCO = :tobacco

                # Alcohol.
                ALCOHOL = :alcohol

                # Food and non-alcoholic beverages.
                FOOD = :food

                # Lottery tickets.
                LOTTERY = :lottery

                # Money orders.
                MONEY_ORDERS = :money_orders

                # Health and beauty care products.
                HEALTH_AND_BEAUTY = :health_and_beauty

                # General publications, such as newspapers and magazines.
                GENERAL_PUBLICATIONS = :general_publications

                # Prepaid cards and bill payments.
                PREPAID_AND_BILL_PAY = :prepaid_and_bill_pay

                # Cannabinoid products.
                CANNABINOIDS = :cannabinoids

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end

            class AllowedGasolineGrade < Increase::Internal::Type::BaseModel
              # @!attribute grade
              #   The grade of gasoline that is allowed.
              #
              #   @return [Symbol, Increase::Models::Card::CardProgram::Fleet::PurchaseRestrictions::AllowedGasolineGrade::Grade]
              required :grade,
                       enum: -> { Increase::Card::CardProgram::Fleet::PurchaseRestrictions::AllowedGasolineGrade::Grade }

              # @!method initialize(grade:)
              #   @param grade [Symbol, Increase::Models::Card::CardProgram::Fleet::PurchaseRestrictions::AllowedGasolineGrade::Grade]
              #     The grade of gasoline that is allowed.

              # The grade of gasoline that is allowed.
              #
              # @see Increase::Models::Card::CardProgram::Fleet::PurchaseRestrictions::AllowedGasolineGrade#grade
              module Grade
                extend Increase::Internal::Type::Enum

                # Regular gasoline, including blends.
                REGULAR = :regular

                # Mid-grade or plus gasoline, including blends.
                MID_OR_PLUS = :mid_or_plus

                # Premium or super gasoline, including blends.
                PREMIUM_OR_SUPER = :premium_or_super

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end
          end
        end

        # The type of card.
        #
        # @see Increase::Models::Card::CardProgram#program_type
        module ProgramType
          extend Increase::Internal::Type::Enum

          # A corporate credit card.
          CORPORATE_CREDIT = :corporate_credit

          # A corporate prepaid card.
          CORPORATE_PREPAID = :corporate_prepaid

          # A business credit card.
          BUSINESS_CREDIT = :business_credit

          # A business debit card.
          BUSINESS_DEBIT = :business_debit

          # A consumer credit card.
          CONSUMER_CREDIT = :consumer_credit

          # A consumer debit card.
          CONSUMER_DEBIT = :consumer_debit

          # A prepaid card for workplace benefits (FSA/HRA).
          WORKPLACE_BENEFITS_PREPAID = :workplace_benefits_prepaid

          # A fleet card for managing fuel and vehicle expenses.
          FLEET = :fleet

          # A virtual-only commercial card product for custom interchange agreements.
          COMMERCIAL_CHOICE_OMNI = :commercial_choice_omni

          # A prepaid card for employee benefits, such as a health savings account (HSA).
          EMPLOYEE_BENEFITS_PREPAID = :employee_benefits_prepaid

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end

      # @see Increase::Models::Card#cardholder_name
      class CardholderName < Increase::Internal::Type::BaseModel
        # @!attribute first
        #   The cardholder's first name.
        #
        #   @return [String]
        required :first, String

        # @!attribute last
        #   The cardholder's last name.
        #
        #   @return [String]
        required :last, String

        # @!attribute middle
        #   The cardholder's middle name.
        #
        #   @return [String, nil]
        required :middle, String, nil?: true

        # @!method initialize(first:, last:, middle:)
        #   The name of the cardholder. Used to respond to Account Name Inquiry requests
        #   from acquirers in Card Validations.
        #
        #   @param first [String] The cardholder's first name.
        #
        #   @param last [String] The cardholder's last name.
        #
        #   @param middle [String, nil] The cardholder's middle name.
      end

      # @see Increase::Models::Card#digital_wallet
      class DigitalWallet < Increase::Internal::Type::BaseModel
        # @!attribute digital_card_profile_id
        #   The digital card profile assigned to this digital card. Card profiles may also
        #   be assigned at the program level.
        #
        #   @return [String, nil]
        required :digital_card_profile_id, String, nil?: true

        # @!attribute email
        #   An email address that can be used to verify the cardholder via one-time passcode
        #   over email.
        #
        #   @return [String, nil]
        required :email, String, nil?: true

        # @!attribute phone
        #   A phone number that can be used to verify the cardholder via one-time passcode
        #   over SMS. Returned in [E.164](https://en.wikipedia.org/wiki/E.164) format, for
        #   example `+14155550123`.
        #
        #   @return [String, nil]
        required :phone, String, nil?: true

        # @!method initialize(digital_card_profile_id:, email:, phone:)
        #   The contact information used in the two-factor steps for digital wallet card
        #   creation. At least one field must be present to complete the digital wallet
        #   steps.
        #
        #   @param digital_card_profile_id [String, nil]
        #     The digital card profile assigned to this digital card. Card profiles may also
        #     be assigned at the program level.
        #
        #   @param email [String, nil]
        #     An email address that can be used to verify the cardholder via one-time passcode
        #     over email.
        #
        #   @param phone [String, nil]
        #     A phone number that can be used to verify the cardholder via one-time passcode
        #     over SMS. Returned in [E.164](https://en.wikipedia.org/wiki/E.164) format, for
        #     example `+14155550123`.
      end

      class Renewal < Increase::Internal::Type::BaseModel
        # @!attribute previous_expiration_month
        #   The month the Card expired in before this renewal, in M format (e.g., August is
        #   8).
        #
        #   @return [Integer]
        required :previous_expiration_month, Integer

        # @!attribute previous_expiration_year
        #   The year the Card expired in before this renewal, in YYYY format (e.g., 2025).
        #
        #   @return [Integer]
        required :previous_expiration_year, Integer

        # @!attribute renewed_at
        #   The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
        #   the Card was renewed.
        #
        #   @return [Time]
        required :renewed_at, Time

        # @!method initialize(previous_expiration_month:, previous_expiration_year:, renewed_at:)
        #   @param previous_expiration_month [Integer]
        #     The month the Card expired in before this renewal, in M format (e.g., August is
        #     8).
        #
        #   @param previous_expiration_year [Integer]
        #     The year the Card expired in before this renewal, in YYYY format (e.g., 2025).
        #
        #   @param renewed_at [Time]
        #     The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
        #     the Card was renewed.
      end

      # @see Increase::Models::Card#replacement_for
      class ReplacementFor < Increase::Internal::Type::BaseModel
        # @!attribute card_id
        #   The identifier of the replaced Card.
        #
        #   @return [String]
        required :card_id, String

        # @!attribute reason
        #   Why the Card was replaced. Only `expiring` notifies merchants that have the
        #   replaced Card on file of the new Card and moves Digital Wallet Tokens on the
        #   replaced Card that have not been deactivated to the new Card.
        #
        #   @return [Symbol, Increase::Models::Card::ReplacementFor::Reason]
        required :reason, enum: -> { Increase::Card::ReplacementFor::Reason }

        # @!method initialize(card_id:, reason:)
        #   Details about the Card this Card replaces, if it was created as a replacement.
        #
        #   @param card_id [String] The identifier of the replaced Card.
        #
        #   @param reason [Symbol, Increase::Models::Card::ReplacementFor::Reason]
        #     Why the Card was replaced. Only `expiring` notifies merchants that have the
        #     replaced Card on file of the new Card and moves Digital Wallet Tokens on the
        #     replaced Card that have not been deactivated to the new Card.

        # Why the Card was replaced. Only `expiring` notifies merchants that have the
        # replaced Card on file of the new Card and moves Digital Wallet Tokens on the
        # replaced Card that have not been deactivated to the new Card.
        #
        # @see Increase::Models::Card::ReplacementFor#reason
        module Reason
          extend Increase::Internal::Type::Enum

          # The replaced card is expiring. Merchants with the replaced card on file will be notified of the new card, and its digital wallet tokens that have not been deactivated will move to the new card.
          EXPIRING = :expiring

          # The replaced card was lost. Merchants will not be notified of the new card.
          LOST = :lost

          # The replaced card was stolen. Merchants will not be notified of the new card.
          STOLEN = :stolen

          # The replaced card was used fraudulently. Merchants will not be notified of the new card.
          FRAUD = :fraud

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end

      # This indicates if payments can be made with the card.
      #
      # @see Increase::Models::Card#status
      module Status
        extend Increase::Internal::Type::Enum

        # The card is active.
        ACTIVE = :active

        # The card is temporarily disabled.
        DISABLED = :disabled

        # The card is permanently canceled.
        CANCELED = :canceled

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # A constant representing the object's type. For this resource it will always be
      # `card`.
      #
      # @see Increase::Models::Card#type
      module Type
        extend Increase::Internal::Type::Enum

        CARD = :card

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
