# frozen_string_literal: true

module Increase
  module Models
    # @see Increase::Resources::Cards#create
    class CardCreateParams < Increase::Internal::Type::BaseModel
      extend Increase::Internal::Type::RequestParameters::Converter
      include Increase::Internal::Type::RequestParameters

      # @!attribute account_id
      #   The Account the card should belong to.
      #
      #   @return [String]
      required :account_id, String

      # @!attribute authorization_controls
      #   Controls that restrict how this card can be used.
      #
      #   @return [Increase::Models::CardCreateParams::AuthorizationControls, nil]
      optional :authorization_controls, -> { Increase::CardCreateParams::AuthorizationControls }

      # @!attribute billing_address
      #   The card's billing address. This is used in card authorizations to
      #   [validate the address provided by the acquirer](/documentation/address-verification-system-codes-and-overrides).
      #   If not provided, the address associated with the account's entity will be used.
      #
      #   @return [Increase::Models::CardCreateParams::BillingAddress, nil]
      optional :billing_address, -> { Increase::CardCreateParams::BillingAddress }

      # @!attribute card_program
      #   Details about the specific type of card program being created.
      #
      #   @return [Increase::Models::CardCreateParams::CardProgram, nil]
      optional :card_program, -> { Increase::CardCreateParams::CardProgram }

      # @!attribute cardholder_name
      #   The name of the cardholder. Used to respond to Account Name Inquiry requests
      #   from acquirers in Card Validations.
      #
      #   @return [Increase::Models::CardCreateParams::CardholderName, nil]
      optional :cardholder_name, -> { Increase::CardCreateParams::CardholderName }

      # @!attribute description
      #   The description you choose to give the card.
      #
      #   @return [String, nil]
      optional :description, String

      # @!attribute digital_wallet
      #   The contact information used in the two-factor steps for digital wallet card
      #   creation. To add the card to a digital wallet, you may supply an email or phone
      #   number with this request. Otherwise, subscribe and then action a Real Time
      #   Decision with the category `digital_wallet_token_requested` or
      #   `digital_wallet_authentication_requested`.
      #
      #   @return [Increase::Models::CardCreateParams::DigitalWallet, nil]
      optional :digital_wallet, -> { Increase::CardCreateParams::DigitalWallet }

      # @!attribute entity_id
      #   The Entity the card belongs to. You only need to supply this in rare situations
      #   when the card is not for the Account holder.
      #
      #   @return [String, nil]
      optional :entity_id, String

      # @!attribute replacement_for
      #   Details about the Card this Card replaces. Supply this when issuing a new Card
      #   to take over from an existing one. The replaced Card is not canceled.
      #
      #   @return [Increase::Models::CardCreateParams::ReplacementFor, nil]
      optional :replacement_for, -> { Increase::CardCreateParams::ReplacementFor }

      # @!method initialize(account_id:, authorization_controls: nil, billing_address: nil, card_program: nil, cardholder_name: nil, description: nil, digital_wallet: nil, entity_id: nil, replacement_for: nil, request_options: {})
      #   @param account_id [String] The Account the card should belong to.
      #
      #   @param authorization_controls [Increase::Models::CardCreateParams::AuthorizationControls]
      #     Controls that restrict how this card can be used.
      #
      #   @param billing_address [Increase::Models::CardCreateParams::BillingAddress]
      #     The card's billing address. This is used in card authorizations to
      #     [validate the address provided by the acquirer](/documentation/address-verification-system-codes-and-overrides).
      #     If not provided, the address associated with the account's entity will be used.
      #
      #   @param card_program [Increase::Models::CardCreateParams::CardProgram]
      #     Details about the specific type of card program being created.
      #
      #   @param cardholder_name [Increase::Models::CardCreateParams::CardholderName]
      #     The name of the cardholder. Used to respond to Account Name Inquiry requests
      #     from acquirers in Card Validations.
      #
      #   @param description [String] The description you choose to give the card.
      #
      #   @param digital_wallet [Increase::Models::CardCreateParams::DigitalWallet]
      #     The contact information used in the two-factor steps for digital wallet card
      #     creation. To add the card to a digital wallet, you may supply an email or phone
      #     number with this request. Otherwise, subscribe and then action a Real Time
      #     Decision with the category `digital_wallet_token_requested` or
      #     `digital_wallet_authentication_requested`.
      #
      #   @param entity_id [String]
      #     The Entity the card belongs to. You only need to supply this in rare situations
      #     when the card is not for the Account holder.
      #
      #   @param replacement_for [Increase::Models::CardCreateParams::ReplacementFor]
      #     Details about the Card this Card replaces. Supply this when issuing a new Card
      #     to take over from an existing one. The replaced Card is not canceled.
      #
      #   @param request_options [Increase::RequestOptions, Hash{Symbol=>Object}]

      class AuthorizationControls < Increase::Internal::Type::BaseModel
        # @!attribute merchant_acceptor_identifier
        #   Restricts which Merchant Acceptor IDs are allowed or blocked for authorizations
        #   on this card.
        #
        #   @return [Increase::Models::CardCreateParams::AuthorizationControls::MerchantAcceptorIdentifier, nil]
        optional :merchant_acceptor_identifier,
                 -> { Increase::CardCreateParams::AuthorizationControls::MerchantAcceptorIdentifier }

        # @!attribute merchant_category_code
        #   Restricts which Merchant Category Codes are allowed or blocked for
        #   authorizations on this card.
        #
        #   @return [Increase::Models::CardCreateParams::AuthorizationControls::MerchantCategoryCode, nil]
        optional :merchant_category_code,
                 -> { Increase::CardCreateParams::AuthorizationControls::MerchantCategoryCode }

        # @!attribute merchant_country
        #   Restricts which merchant countries are allowed or blocked for authorizations on
        #   this card.
        #
        #   @return [Increase::Models::CardCreateParams::AuthorizationControls::MerchantCountry, nil]
        optional :merchant_country, -> { Increase::CardCreateParams::AuthorizationControls::MerchantCountry }

        # @!attribute usage
        #   Controls how many times this card can be used.
        #
        #   @return [Increase::Models::CardCreateParams::AuthorizationControls::Usage, nil]
        optional :usage, -> { Increase::CardCreateParams::AuthorizationControls::Usage }

        # @!method initialize(merchant_acceptor_identifier: nil, merchant_category_code: nil, merchant_country: nil, usage: nil)
        #   Controls that restrict how this card can be used.
        #
        #   @param merchant_acceptor_identifier [Increase::Models::CardCreateParams::AuthorizationControls::MerchantAcceptorIdentifier]
        #     Restricts which Merchant Acceptor IDs are allowed or blocked for authorizations
        #     on this card.
        #
        #   @param merchant_category_code [Increase::Models::CardCreateParams::AuthorizationControls::MerchantCategoryCode]
        #     Restricts which Merchant Category Codes are allowed or blocked for
        #     authorizations on this card.
        #
        #   @param merchant_country [Increase::Models::CardCreateParams::AuthorizationControls::MerchantCountry]
        #     Restricts which merchant countries are allowed or blocked for authorizations on
        #     this card.
        #
        #   @param usage [Increase::Models::CardCreateParams::AuthorizationControls::Usage]
        #     Controls how many times this card can be used.

        # @see Increase::Models::CardCreateParams::AuthorizationControls#merchant_acceptor_identifier
        class MerchantAcceptorIdentifier < Increase::Internal::Type::BaseModel
          # @!attribute allowed
          #   The Merchant Acceptor IDs that are allowed for authorizations on this card.
          #   Authorizations with Merchant Acceptor IDs not in this list will be declined.
          #
          #   @return [Array<Increase::Models::CardCreateParams::AuthorizationControls::MerchantAcceptorIdentifier::Allowed>, nil]
          optional :allowed,
                   -> { Increase::Internal::Type::ArrayOf[Increase::CardCreateParams::AuthorizationControls::MerchantAcceptorIdentifier::Allowed] }

          # @!attribute blocked
          #   The Merchant Acceptor IDs that are blocked for authorizations on this card.
          #   Authorizations with Merchant Acceptor IDs in this list will be declined.
          #
          #   @return [Array<Increase::Models::CardCreateParams::AuthorizationControls::MerchantAcceptorIdentifier::Blocked>, nil]
          optional :blocked,
                   -> { Increase::Internal::Type::ArrayOf[Increase::CardCreateParams::AuthorizationControls::MerchantAcceptorIdentifier::Blocked] }

          # @!method initialize(allowed: nil, blocked: nil)
          #   Restricts which Merchant Acceptor IDs are allowed or blocked for authorizations
          #   on this card.
          #
          #   @param allowed [Array<Increase::Models::CardCreateParams::AuthorizationControls::MerchantAcceptorIdentifier::Allowed>]
          #     The Merchant Acceptor IDs that are allowed for authorizations on this card.
          #     Authorizations with Merchant Acceptor IDs not in this list will be declined.
          #
          #   @param blocked [Array<Increase::Models::CardCreateParams::AuthorizationControls::MerchantAcceptorIdentifier::Blocked>]
          #     The Merchant Acceptor IDs that are blocked for authorizations on this card.
          #     Authorizations with Merchant Acceptor IDs in this list will be declined.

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

        # @see Increase::Models::CardCreateParams::AuthorizationControls#merchant_category_code
        class MerchantCategoryCode < Increase::Internal::Type::BaseModel
          # @!attribute allowed
          #   The Merchant Category Codes that are allowed for authorizations on this card.
          #   Authorizations with Merchant Category Codes not in this list will be declined.
          #
          #   @return [Array<Increase::Models::CardCreateParams::AuthorizationControls::MerchantCategoryCode::Allowed>, nil]
          optional :allowed,
                   -> { Increase::Internal::Type::ArrayOf[Increase::CardCreateParams::AuthorizationControls::MerchantCategoryCode::Allowed] }

          # @!attribute blocked
          #   The Merchant Category Codes that are blocked for authorizations on this card.
          #   Authorizations with Merchant Category Codes in this list will be declined.
          #
          #   @return [Array<Increase::Models::CardCreateParams::AuthorizationControls::MerchantCategoryCode::Blocked>, nil]
          optional :blocked,
                   -> { Increase::Internal::Type::ArrayOf[Increase::CardCreateParams::AuthorizationControls::MerchantCategoryCode::Blocked] }

          # @!method initialize(allowed: nil, blocked: nil)
          #   Restricts which Merchant Category Codes are allowed or blocked for
          #   authorizations on this card.
          #
          #   @param allowed [Array<Increase::Models::CardCreateParams::AuthorizationControls::MerchantCategoryCode::Allowed>]
          #     The Merchant Category Codes that are allowed for authorizations on this card.
          #     Authorizations with Merchant Category Codes not in this list will be declined.
          #
          #   @param blocked [Array<Increase::Models::CardCreateParams::AuthorizationControls::MerchantCategoryCode::Blocked>]
          #     The Merchant Category Codes that are blocked for authorizations on this card.
          #     Authorizations with Merchant Category Codes in this list will be declined.

          class Allowed < Increase::Internal::Type::BaseModel
            # @!attribute code
            #   The Merchant Category Code.
            #
            #   @return [String]
            required :code, String

            # @!method initialize(code:)
            #   @param code [String] The Merchant Category Code.
          end

          class Blocked < Increase::Internal::Type::BaseModel
            # @!attribute code
            #   The Merchant Category Code.
            #
            #   @return [String]
            required :code, String

            # @!method initialize(code:)
            #   @param code [String] The Merchant Category Code.
          end
        end

        # @see Increase::Models::CardCreateParams::AuthorizationControls#merchant_country
        class MerchantCountry < Increase::Internal::Type::BaseModel
          # @!attribute allowed
          #   The merchant countries that are allowed for authorizations on this card.
          #   Authorizations with merchant countries not in this list will be declined.
          #
          #   @return [Array<Increase::Models::CardCreateParams::AuthorizationControls::MerchantCountry::Allowed>, nil]
          optional :allowed,
                   -> { Increase::Internal::Type::ArrayOf[Increase::CardCreateParams::AuthorizationControls::MerchantCountry::Allowed] }

          # @!attribute blocked
          #   The merchant countries that are blocked for authorizations on this card.
          #   Authorizations with merchant countries in this list will be declined.
          #
          #   @return [Array<Increase::Models::CardCreateParams::AuthorizationControls::MerchantCountry::Blocked>, nil]
          optional :blocked,
                   -> { Increase::Internal::Type::ArrayOf[Increase::CardCreateParams::AuthorizationControls::MerchantCountry::Blocked] }

          # @!method initialize(allowed: nil, blocked: nil)
          #   Restricts which merchant countries are allowed or blocked for authorizations on
          #   this card.
          #
          #   @param allowed [Array<Increase::Models::CardCreateParams::AuthorizationControls::MerchantCountry::Allowed>]
          #     The merchant countries that are allowed for authorizations on this card.
          #     Authorizations with merchant countries not in this list will be declined.
          #
          #   @param blocked [Array<Increase::Models::CardCreateParams::AuthorizationControls::MerchantCountry::Blocked>]
          #     The merchant countries that are blocked for authorizations on this card.
          #     Authorizations with merchant countries in this list will be declined.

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

        # @see Increase::Models::CardCreateParams::AuthorizationControls#usage
        class Usage < Increase::Internal::Type::BaseModel
          # @!attribute category
          #   Whether the card is for a single use or multiple uses.
          #
          #   @return [Symbol, Increase::Models::CardCreateParams::AuthorizationControls::Usage::Category]
          required :category, enum: -> { Increase::CardCreateParams::AuthorizationControls::Usage::Category }

          # @!attribute multi_use
          #   Controls for multi-use cards. Required if and only if `category` is `multi_use`.
          #
          #   @return [Increase::Models::CardCreateParams::AuthorizationControls::Usage::MultiUse, nil]
          optional :multi_use, -> { Increase::CardCreateParams::AuthorizationControls::Usage::MultiUse }

          # @!attribute single_use
          #   Controls for single-use cards. Required if and only if `category` is
          #   `single_use`.
          #
          #   @return [Increase::Models::CardCreateParams::AuthorizationControls::Usage::SingleUse, nil]
          optional :single_use, -> { Increase::CardCreateParams::AuthorizationControls::Usage::SingleUse }

          # @!method initialize(category:, multi_use: nil, single_use: nil)
          #   Controls how many times this card can be used.
          #
          #   @param category [Symbol, Increase::Models::CardCreateParams::AuthorizationControls::Usage::Category]
          #     Whether the card is for a single use or multiple uses.
          #
          #   @param multi_use [Increase::Models::CardCreateParams::AuthorizationControls::Usage::MultiUse]
          #     Controls for multi-use cards. Required if and only if `category` is `multi_use`.
          #
          #   @param single_use [Increase::Models::CardCreateParams::AuthorizationControls::Usage::SingleUse]
          #     Controls for single-use cards. Required if and only if `category` is
          #     `single_use`.

          # Whether the card is for a single use or multiple uses.
          #
          # @see Increase::Models::CardCreateParams::AuthorizationControls::Usage#category
          module Category
            extend Increase::Internal::Type::Enum

            # The card can only be used for a single authorization.
            SINGLE_USE = :single_use

            # The card can be used for multiple authorizations.
            MULTI_USE = :multi_use

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see Increase::Models::CardCreateParams::AuthorizationControls::Usage#multi_use
          class MultiUse < Increase::Internal::Type::BaseModel
            # @!attribute spending_limits
            #   Spending limits for this card. The most restrictive limit applies if multiple
            #   limits match.
            #
            #   @return [Array<Increase::Models::CardCreateParams::AuthorizationControls::Usage::MultiUse::SpendingLimit>, nil]
            optional :spending_limits,
                     -> { Increase::Internal::Type::ArrayOf[Increase::CardCreateParams::AuthorizationControls::Usage::MultiUse::SpendingLimit] }

            # @!method initialize(spending_limits: nil)
            #   Controls for multi-use cards. Required if and only if `category` is `multi_use`.
            #
            #   @param spending_limits [Array<Increase::Models::CardCreateParams::AuthorizationControls::Usage::MultiUse::SpendingLimit>]
            #     Spending limits for this card. The most restrictive limit applies if multiple
            #     limits match.

            class SpendingLimit < Increase::Internal::Type::BaseModel
              # @!attribute interval
              #   The interval at which the spending limit is enforced.
              #
              #   @return [Symbol, Increase::Models::CardCreateParams::AuthorizationControls::Usage::MultiUse::SpendingLimit::Interval]
              required :interval,
                       enum: -> { Increase::CardCreateParams::AuthorizationControls::Usage::MultiUse::SpendingLimit::Interval }

              # @!attribute settlement_amount
              #   The maximum settlement amount permitted in the given interval.
              #
              #   @return [Integer]
              required :settlement_amount, Integer

              # @!attribute merchant_category_codes
              #   The Merchant Category Codes this spending limit applies to. If not set, the
              #   limit applies to all transactions.
              #
              #   @return [Array<Increase::Models::CardCreateParams::AuthorizationControls::Usage::MultiUse::SpendingLimit::MerchantCategoryCode>, nil]
              optional :merchant_category_codes,
                       -> { Increase::Internal::Type::ArrayOf[Increase::CardCreateParams::AuthorizationControls::Usage::MultiUse::SpendingLimit::MerchantCategoryCode] }

              # @!method initialize(interval:, settlement_amount:, merchant_category_codes: nil)
              #   @param interval [Symbol, Increase::Models::CardCreateParams::AuthorizationControls::Usage::MultiUse::SpendingLimit::Interval]
              #     The interval at which the spending limit is enforced.
              #
              #   @param settlement_amount [Integer] The maximum settlement amount permitted in the given interval.
              #
              #   @param merchant_category_codes [Array<Increase::Models::CardCreateParams::AuthorizationControls::Usage::MultiUse::SpendingLimit::MerchantCategoryCode>]
              #     The Merchant Category Codes this spending limit applies to. If not set, the
              #     limit applies to all transactions.

              # The interval at which the spending limit is enforced.
              #
              # @see Increase::Models::CardCreateParams::AuthorizationControls::Usage::MultiUse::SpendingLimit#interval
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
                #   The Merchant Category Code.
                #
                #   @return [String]
                required :code, String

                # @!method initialize(code:)
                #   @param code [String] The Merchant Category Code.
              end
            end
          end

          # @see Increase::Models::CardCreateParams::AuthorizationControls::Usage#single_use
          class SingleUse < Increase::Internal::Type::BaseModel
            # @!attribute settlement_amount
            #   The settlement amount constraint for this single-use card.
            #
            #   @return [Increase::Models::CardCreateParams::AuthorizationControls::Usage::SingleUse::SettlementAmount]
            required :settlement_amount,
                     -> { Increase::CardCreateParams::AuthorizationControls::Usage::SingleUse::SettlementAmount }

            # @!method initialize(settlement_amount:)
            #   Controls for single-use cards. Required if and only if `category` is
            #   `single_use`.
            #
            #   @param settlement_amount [Increase::Models::CardCreateParams::AuthorizationControls::Usage::SingleUse::SettlementAmount]
            #     The settlement amount constraint for this single-use card.

            # @see Increase::Models::CardCreateParams::AuthorizationControls::Usage::SingleUse#settlement_amount
            class SettlementAmount < Increase::Internal::Type::BaseModel
              # @!attribute comparison
              #   The operator used to compare the settlement amount.
              #
              #   @return [Symbol, Increase::Models::CardCreateParams::AuthorizationControls::Usage::SingleUse::SettlementAmount::Comparison]
              required :comparison,
                       enum: -> { Increase::CardCreateParams::AuthorizationControls::Usage::SingleUse::SettlementAmount::Comparison }

              # @!attribute value
              #   The settlement amount value.
              #
              #   @return [Integer]
              required :value, Integer

              # @!method initialize(comparison:, value:)
              #   The settlement amount constraint for this single-use card.
              #
              #   @param comparison [Symbol, Increase::Models::CardCreateParams::AuthorizationControls::Usage::SingleUse::SettlementAmount::Comparison]
              #     The operator used to compare the settlement amount.
              #
              #   @param value [Integer] The settlement amount value.

              # The operator used to compare the settlement amount.
              #
              # @see Increase::Models::CardCreateParams::AuthorizationControls::Usage::SingleUse::SettlementAmount#comparison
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

      class BillingAddress < Increase::Internal::Type::BaseModel
        # @!attribute city
        #   The city of the billing address.
        #
        #   @return [String]
        required :city, String

        # @!attribute line1
        #   The first line of the billing address.
        #
        #   @return [String]
        required :line1, String

        # @!attribute postal_code
        #   The postal code of the billing address.
        #
        #   @return [String]
        required :postal_code, String

        # @!attribute state
        #   The US state of the billing address.
        #
        #   @return [String]
        required :state, String

        # @!attribute line2
        #   The second line of the billing address.
        #
        #   @return [String, nil]
        optional :line2, String

        # @!method initialize(city:, line1:, postal_code:, state:, line2: nil)
        #   The card's billing address. This is used in card authorizations to
        #   [validate the address provided by the acquirer](/documentation/address-verification-system-codes-and-overrides).
        #   If not provided, the address associated with the account's entity will be used.
        #
        #   @param city [String] The city of the billing address.
        #
        #   @param line1 [String] The first line of the billing address.
        #
        #   @param postal_code [String] The postal code of the billing address.
        #
        #   @param state [String] The US state of the billing address.
        #
        #   @param line2 [String] The second line of the billing address.
      end

      class CardProgram < Increase::Internal::Type::BaseModel
        # @!attribute program_type
        #   The type of card to create.
        #
        #   @return [Symbol, Increase::Models::CardCreateParams::CardProgram::ProgramType]
        required :program_type, enum: -> { Increase::CardCreateParams::CardProgram::ProgramType }

        # @!attribute commercial_choice_omni
        #   Details for a Commercial Choice Omni card. Required if `program_type` is equal
        #   to `commercial_choice_omni`.
        #
        #   @return [Increase::Models::CardCreateParams::CardProgram::CommercialChoiceOmni, nil]
        optional :commercial_choice_omni, -> { Increase::CardCreateParams::CardProgram::CommercialChoiceOmni }

        # @!attribute fleet
        #   Details for a fleet card. Required if `program_type` is equal to `fleet`.
        #
        #   @return [Increase::Models::CardCreateParams::CardProgram::Fleet, nil]
        optional :fleet, -> { Increase::CardCreateParams::CardProgram::Fleet }

        # @!method initialize(program_type:, commercial_choice_omni: nil, fleet: nil)
        #   Details about the specific type of card program being created.
        #
        #   @param program_type [Symbol, Increase::Models::CardCreateParams::CardProgram::ProgramType]
        #     The type of card to create.
        #
        #   @param commercial_choice_omni [Increase::Models::CardCreateParams::CardProgram::CommercialChoiceOmni]
        #     Details for a Commercial Choice Omni card. Required if `program_type` is equal
        #     to `commercial_choice_omni`.
        #
        #   @param fleet [Increase::Models::CardCreateParams::CardProgram::Fleet]
        #     Details for a fleet card. Required if `program_type` is equal to `fleet`.

        # The type of card to create.
        #
        # @see Increase::Models::CardCreateParams::CardProgram#program_type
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

        # @see Increase::Models::CardCreateParams::CardProgram#commercial_choice_omni
        class CommercialChoiceOmni < Increase::Internal::Type::BaseModel
          # @!attribute rate
          #   The interchange rate for the card as a string containing a decimal number. For
          #   example, 2.5% would be represented as "0.025". The rate must be one of the rates
          #   set up for your program, and is required if your program has more than one.
          #
          #   @return [String, nil]
          optional :rate, String

          # @!method initialize(rate: nil)
          #   Details for a Commercial Choice Omni card. Required if `program_type` is equal
          #   to `commercial_choice_omni`.
          #
          #   @param rate [String]
          #     The interchange rate for the card as a string containing a decimal number. For
          #     example, 2.5% would be represented as "0.025". The rate must be one of the rates
          #     set up for your program, and is required if your program has more than one.
        end

        # @see Increase::Models::CardCreateParams::CardProgram#fleet
        class Fleet < Increase::Internal::Type::BaseModel
          # @!attribute prompts
          #   The data the terminal prompts the cardholder for when the card is used, in
          #   order. The cardholder enters each value as digits and can skip a prompt. If not
          #   provided, the cardholder is not prompted.
          #
          #   @return [Array<Increase::Models::CardCreateParams::CardProgram::Fleet::Prompt>, nil]
          optional :prompts,
                   -> { Increase::Internal::Type::ArrayOf[Increase::CardCreateParams::CardProgram::Fleet::Prompt] }

          # @!attribute purchase_restrictions
          #   Restricts what the card can be used to purchase at fuel merchants. The
          #   restrictions are enforced by terminals that support Visa Fleet chip cards. If
          #   not provided, the card is not restricted.
          #
          #   @return [Increase::Models::CardCreateParams::CardProgram::Fleet::PurchaseRestrictions, nil]
          optional :purchase_restrictions,
                   -> { Increase::CardCreateParams::CardProgram::Fleet::PurchaseRestrictions }

          # @!method initialize(prompts: nil, purchase_restrictions: nil)
          #   Details for a fleet card. Required if `program_type` is equal to `fleet`.
          #
          #   @param prompts [Array<Increase::Models::CardCreateParams::CardProgram::Fleet::Prompt>]
          #     The data the terminal prompts the cardholder for when the card is used, in
          #     order. The cardholder enters each value as digits and can skip a prompt. If not
          #     provided, the cardholder is not prompted.
          #
          #   @param purchase_restrictions [Increase::Models::CardCreateParams::CardProgram::Fleet::PurchaseRestrictions]
          #     Restricts what the card can be used to purchase at fuel merchants. The
          #     restrictions are enforced by terminals that support Visa Fleet chip cards. If
          #     not provided, the card is not restricted.

          class Prompt < Increase::Internal::Type::BaseModel
            # @!attribute category
            #   The data to prompt for. Each category can only be prompted for once, and only
            #   one of `generic_identifier`, `vehicle_identifier`, and `driver_identifier` can
            #   be prompted for.
            #
            #   @return [Symbol, Increase::Models::CardCreateParams::CardProgram::Fleet::Prompt::Category]
            required :category, enum: -> { Increase::CardCreateParams::CardProgram::Fleet::Prompt::Category }

            # @!method initialize(category:)
            #   @param category [Symbol, Increase::Models::CardCreateParams::CardProgram::Fleet::Prompt::Category]
            #     The data to prompt for. Each category can only be prompted for once, and only
            #     one of `generic_identifier`, `vehicle_identifier`, and `driver_identifier` can
            #     be prompted for.

            # The data to prompt for. Each category can only be prompted for once, and only
            # one of `generic_identifier`, `vehicle_identifier`, and `driver_identifier` can
            # be prompted for.
            #
            # @see Increase::Models::CardCreateParams::CardProgram::Fleet::Prompt#category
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

          # @see Increase::Models::CardCreateParams::CardProgram::Fleet#purchase_restrictions
          class PurchaseRestrictions < Increase::Internal::Type::BaseModel
            # @!attribute allowed_categories
            #   The categories of products and services the card can be used to purchase.
            #   Purchases in every other category are restricted.
            #
            #   @return [Array<Increase::Models::CardCreateParams::CardProgram::Fleet::PurchaseRestrictions::AllowedCategory>]
            required :allowed_categories,
                     -> { Increase::Internal::Type::ArrayOf[Increase::CardCreateParams::CardProgram::Fleet::PurchaseRestrictions::AllowedCategory] }

            # @!attribute allowed_gasoline_grades
            #   The grades of gasoline the card can be used to purchase. Requires `gasoline` to
            #   be an allowed category. If not provided, every grade is allowed.
            #
            #   @return [Array<Increase::Models::CardCreateParams::CardProgram::Fleet::PurchaseRestrictions::AllowedGasolineGrade>, nil]
            optional :allowed_gasoline_grades,
                     -> { Increase::Internal::Type::ArrayOf[Increase::CardCreateParams::CardProgram::Fleet::PurchaseRestrictions::AllowedGasolineGrade] }

            # @!method initialize(allowed_categories:, allowed_gasoline_grades: nil)
            #   Restricts what the card can be used to purchase at fuel merchants. The
            #   restrictions are enforced by terminals that support Visa Fleet chip cards. If
            #   not provided, the card is not restricted.
            #
            #   @param allowed_categories [Array<Increase::Models::CardCreateParams::CardProgram::Fleet::PurchaseRestrictions::AllowedCategory>]
            #     The categories of products and services the card can be used to purchase.
            #     Purchases in every other category are restricted.
            #
            #   @param allowed_gasoline_grades [Array<Increase::Models::CardCreateParams::CardProgram::Fleet::PurchaseRestrictions::AllowedGasolineGrade>]
            #     The grades of gasoline the card can be used to purchase. Requires `gasoline` to
            #     be an allowed category. If not provided, every grade is allowed.

            class AllowedCategory < Increase::Internal::Type::BaseModel
              # @!attribute category
              #   The category that is allowed.
              #
              #   @return [Symbol, Increase::Models::CardCreateParams::CardProgram::Fleet::PurchaseRestrictions::AllowedCategory::Category]
              required :category,
                       enum: -> { Increase::CardCreateParams::CardProgram::Fleet::PurchaseRestrictions::AllowedCategory::Category }

              # @!method initialize(category:)
              #   @param category [Symbol, Increase::Models::CardCreateParams::CardProgram::Fleet::PurchaseRestrictions::AllowedCategory::Category]
              #     The category that is allowed.

              # The category that is allowed.
              #
              # @see Increase::Models::CardCreateParams::CardProgram::Fleet::PurchaseRestrictions::AllowedCategory#category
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
              #   @return [Symbol, Increase::Models::CardCreateParams::CardProgram::Fleet::PurchaseRestrictions::AllowedGasolineGrade::Grade]
              required :grade,
                       enum: -> { Increase::CardCreateParams::CardProgram::Fleet::PurchaseRestrictions::AllowedGasolineGrade::Grade }

              # @!method initialize(grade:)
              #   @param grade [Symbol, Increase::Models::CardCreateParams::CardProgram::Fleet::PurchaseRestrictions::AllowedGasolineGrade::Grade]
              #     The grade of gasoline that is allowed.

              # The grade of gasoline that is allowed.
              #
              # @see Increase::Models::CardCreateParams::CardProgram::Fleet::PurchaseRestrictions::AllowedGasolineGrade#grade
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
      end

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
        optional :middle, String

        # @!method initialize(first:, last:, middle: nil)
        #   The name of the cardholder. Used to respond to Account Name Inquiry requests
        #   from acquirers in Card Validations.
        #
        #   @param first [String] The cardholder's first name.
        #
        #   @param last [String] The cardholder's last name.
        #
        #   @param middle [String] The cardholder's middle name.
      end

      class DigitalWallet < Increase::Internal::Type::BaseModel
        # @!attribute digital_card_profile_id
        #   The digital card profile assigned to this digital card.
        #
        #   @return [String, nil]
        optional :digital_card_profile_id, String

        # @!attribute email
        #   An email address that can be used to contact and verify the cardholder via
        #   one-time passcode over email.
        #
        #   @return [String, nil]
        optional :email, String

        # @!attribute phone
        #   A phone number that can be used to contact and verify the cardholder via
        #   one-time passcode over SMS. Accepts formats like `+14155550123`, `4155550123`,
        #   `415-555-0123`, or `(415) 555-0123`.
        #
        #   @return [String, nil]
        optional :phone, String

        # @!method initialize(digital_card_profile_id: nil, email: nil, phone: nil)
        #   The contact information used in the two-factor steps for digital wallet card
        #   creation. To add the card to a digital wallet, you may supply an email or phone
        #   number with this request. Otherwise, subscribe and then action a Real Time
        #   Decision with the category `digital_wallet_token_requested` or
        #   `digital_wallet_authentication_requested`.
        #
        #   @param digital_card_profile_id [String] The digital card profile assigned to this digital card.
        #
        #   @param email [String]
        #     An email address that can be used to contact and verify the cardholder via
        #     one-time passcode over email.
        #
        #   @param phone [String]
        #     A phone number that can be used to contact and verify the cardholder via
        #     one-time passcode over SMS. Accepts formats like `+14155550123`, `4155550123`,
        #     `415-555-0123`, or `(415) 555-0123`.
      end

      class ReplacementFor < Increase::Internal::Type::BaseModel
        # @!attribute card_id
        #   The identifier of the Card being replaced.
        #
        #   @return [String]
        required :card_id, String

        # @!attribute reason
        #   Why the Card is being replaced. Only `expiring` notifies merchants that have the
        #   replaced Card on file of the new Card and moves Digital Wallet Tokens on the
        #   replaced Card that have not been deactivated to the new Card.
        #
        #   @return [Symbol, Increase::Models::CardCreateParams::ReplacementFor::Reason]
        required :reason, enum: -> { Increase::CardCreateParams::ReplacementFor::Reason }

        # @!method initialize(card_id:, reason:)
        #   Details about the Card this Card replaces. Supply this when issuing a new Card
        #   to take over from an existing one. The replaced Card is not canceled.
        #
        #   @param card_id [String] The identifier of the Card being replaced.
        #
        #   @param reason [Symbol, Increase::Models::CardCreateParams::ReplacementFor::Reason]
        #     Why the Card is being replaced. Only `expiring` notifies merchants that have the
        #     replaced Card on file of the new Card and moves Digital Wallet Tokens on the
        #     replaced Card that have not been deactivated to the new Card.

        # Why the Card is being replaced. Only `expiring` notifies merchants that have the
        # replaced Card on file of the new Card and moves Digital Wallet Tokens on the
        # replaced Card that have not been deactivated to the new Card.
        #
        # @see Increase::Models::CardCreateParams::ReplacementFor#reason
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
    end
  end
end
