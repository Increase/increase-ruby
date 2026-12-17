# frozen_string_literal: true

module Increase
  module Models
    # @see Increase::Resources::DeclinedTransactions#retrieve
    class DeclinedTransaction < Increase::Internal::Type::BaseModel
      # @!attribute id
      #   The Declined Transaction identifier.
      #
      #   @return [String]
      required :id, String

      # @!attribute account_id
      #   The identifier for the Account the Declined Transaction belongs to.
      #
      #   @return [String]
      required :account_id, String

      # @!attribute amount
      #   The Declined Transaction amount in the minor unit of its currency. For dollars,
      #   for example, this is cents.
      #
      #   @return [Integer]
      required :amount, Integer

      # @!attribute created_at
      #   The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date on which the
      #   Declined Transaction occurred.
      #
      #   @return [Time]
      required :created_at, Time

      # @!attribute currency
      #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the Declined
      #   Transaction's currency. This will match the currency on the Declined
      #   Transaction's Account.
      #
      #   @return [Symbol, Increase::Models::DeclinedTransaction::Currency]
      required :currency, enum: -> { Increase::DeclinedTransaction::Currency }

      # @!attribute description
      #   This is the description the vendor provides.
      #
      #   @return [String]
      required :description, String

      # @!attribute route_id
      #   The identifier for the route this Declined Transaction came through. Routes are
      #   things like cards and ACH details.
      #
      #   @return [String, nil]
      required :route_id, String, nil?: true

      # @!attribute route_type
      #   The type of the route this Declined Transaction came through.
      #
      #   @return [Symbol, Increase::Models::DeclinedTransaction::RouteType, nil]
      required :route_type, enum: -> { Increase::DeclinedTransaction::RouteType }, nil?: true

      # @!attribute source
      #   This is an object giving more details on the network-level event that caused the
      #   Declined Transaction. For example, for a card transaction this lists the
      #   merchant's industry and location. Note that for backwards compatibility reasons,
      #   additional undocumented keys may appear in this object. These should be treated
      #   as deprecated and will be removed in the future.
      #
      #   @return [Increase::Models::DeclinedTransaction::Source]
      required :source, -> { Increase::DeclinedTransaction::Source }

      # @!attribute type
      #   A constant representing the object's type. For this resource it will always be
      #   `declined_transaction`.
      #
      #   @return [Symbol, Increase::Models::DeclinedTransaction::Type]
      required :type, enum: -> { Increase::DeclinedTransaction::Type }

      # @!method initialize(id:, account_id:, amount:, created_at:, currency:, description:, route_id:, route_type:, source:, type:)
      #   Declined Transactions are refused additions and removals of money from your bank
      #   account. For example, Declined Transactions are caused when your Account has an
      #   insufficient balance or your Limits are triggered.
      #
      #   @param id [String] The Declined Transaction identifier.
      #
      #   @param account_id [String] The identifier for the Account the Declined Transaction belongs to.
      #
      #   @param amount [Integer]
      #     The Declined Transaction amount in the minor unit of its currency. For dollars,
      #     for example, this is cents.
      #
      #   @param created_at [Time]
      #     The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date on which the
      #     Declined Transaction occurred.
      #
      #   @param currency [Symbol, Increase::Models::DeclinedTransaction::Currency]
      #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the Declined
      #     Transaction's currency. This will match the currency on the Declined
      #     Transaction's Account.
      #
      #   @param description [String] This is the description the vendor provides.
      #
      #   @param route_id [String, nil]
      #     The identifier for the route this Declined Transaction came through. Routes are
      #     things like cards and ACH details.
      #
      #   @param route_type [Symbol, Increase::Models::DeclinedTransaction::RouteType, nil]
      #     The type of the route this Declined Transaction came through.
      #
      #   @param source [Increase::Models::DeclinedTransaction::Source]
      #     This is an object giving more details on the network-level event that caused the
      #     Declined Transaction. For example, for a card transaction this lists the
      #     merchant's industry and location. Note that for backwards compatibility reasons,
      #     additional undocumented keys may appear in this object. These should be treated
      #     as deprecated and will be removed in the future.
      #
      #   @param type [Symbol, Increase::Models::DeclinedTransaction::Type]
      #     A constant representing the object's type. For this resource it will always be
      #     `declined_transaction`.

      # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the Declined
      # Transaction's currency. This will match the currency on the Declined
      # Transaction's Account.
      #
      # @see Increase::Models::DeclinedTransaction#currency
      module Currency
        extend Increase::Internal::Type::Enum

        # US Dollar (USD)
        USD = :USD

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # The type of the route this Declined Transaction came through.
      #
      # @see Increase::Models::DeclinedTransaction#route_type
      module RouteType
        extend Increase::Internal::Type::Enum

        # An Account Number.
        ACCOUNT_NUMBER = :account_number

        # A Card.
        CARD = :card

        # A Lockbox.
        LOCKBOX = :lockbox

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # @see Increase::Models::DeclinedTransaction#source
      class Source < Increase::Internal::Type::BaseModel
        # @!attribute category
        #   The type of the resource. We may add additional possible values for this enum
        #   over time; your application should be able to handle such additions gracefully.
        #
        #   @return [Symbol, Increase::Models::DeclinedTransaction::Source::Category]
        required :category, enum: -> { Increase::DeclinedTransaction::Source::Category }

        # @!attribute ach_decline
        #   An ACH Decline object. This field will be present in the JSON response if and
        #   only if `category` is equal to `ach_decline`.
        #
        #   @return [Increase::Models::DeclinedTransaction::Source::ACHDecline, nil]
        optional :ach_decline, -> { Increase::DeclinedTransaction::Source::ACHDecline }, nil?: true

        # @!attribute card_decline
        #   A Card Decline object. This field will be present in the JSON response if and
        #   only if `category` is equal to `card_decline`.
        #
        #   @return [Increase::Models::DeclinedTransaction::Source::CardDecline, nil]
        optional :card_decline, -> { Increase::DeclinedTransaction::Source::CardDecline }, nil?: true

        # @!attribute check_decline
        #   A Check Decline object. This field will be present in the JSON response if and
        #   only if `category` is equal to `check_decline`.
        #
        #   @return [Increase::Models::DeclinedTransaction::Source::CheckDecline, nil]
        optional :check_decline, -> { Increase::DeclinedTransaction::Source::CheckDecline }, nil?: true

        # @!attribute check_deposit_rejection
        #   A Check Deposit Rejection object. This field will be present in the JSON
        #   response if and only if `category` is equal to `check_deposit_rejection`.
        #
        #   @return [Increase::Models::DeclinedTransaction::Source::CheckDepositRejection, nil]
        optional :check_deposit_rejection,
                 -> { Increase::DeclinedTransaction::Source::CheckDepositRejection },
                 nil?: true

        # @!attribute inbound_fednow_transfer_decline
        #   An Inbound FedNow Transfer Decline object. This field will be present in the
        #   JSON response if and only if `category` is equal to
        #   `inbound_fednow_transfer_decline`.
        #
        #   @return [Increase::Models::DeclinedTransaction::Source::InboundFednowTransferDecline, nil]
        optional :inbound_fednow_transfer_decline,
                 -> { Increase::DeclinedTransaction::Source::InboundFednowTransferDecline },
                 nil?: true

        # @!attribute inbound_real_time_payments_transfer_decline
        #   An Inbound Real-Time Payments Transfer Decline object. This field will be
        #   present in the JSON response if and only if `category` is equal to
        #   `inbound_real_time_payments_transfer_decline`.
        #
        #   @return [Increase::Models::DeclinedTransaction::Source::InboundRealTimePaymentsTransferDecline, nil]
        optional :inbound_real_time_payments_transfer_decline,
                 -> { Increase::DeclinedTransaction::Source::InboundRealTimePaymentsTransferDecline },
                 nil?: true

        # @!attribute other
        #   If the category of this object is equal to `other`, this field will contain an
        #   empty object, otherwise it will contain null.
        #
        #   @return [Increase::Models::DeclinedTransaction::Source::Other, nil]
        optional :other, -> { Increase::DeclinedTransaction::Source::Other }, nil?: true

        # @!attribute wire_decline
        #   A Wire Decline object. This field will be present in the JSON response if and
        #   only if `category` is equal to `wire_decline`.
        #
        #   @return [Increase::Models::DeclinedTransaction::Source::WireDecline, nil]
        optional :wire_decline, -> { Increase::DeclinedTransaction::Source::WireDecline }, nil?: true

        # @!method initialize(category:, ach_decline: nil, card_decline: nil, check_decline: nil, check_deposit_rejection: nil, inbound_fednow_transfer_decline: nil, inbound_real_time_payments_transfer_decline: nil, other: nil, wire_decline: nil)
        #   This is an object giving more details on the network-level event that caused the
        #   Declined Transaction. For example, for a card transaction this lists the
        #   merchant's industry and location. Note that for backwards compatibility reasons,
        #   additional undocumented keys may appear in this object. These should be treated
        #   as deprecated and will be removed in the future.
        #
        #   @param category [Symbol, Increase::Models::DeclinedTransaction::Source::Category]
        #     The type of the resource. We may add additional possible values for this enum
        #     over time; your application should be able to handle such additions gracefully.
        #
        #   @param ach_decline [Increase::Models::DeclinedTransaction::Source::ACHDecline, nil]
        #     An ACH Decline object. This field will be present in the JSON response if and
        #     only if `category` is equal to `ach_decline`.
        #
        #   @param card_decline [Increase::Models::DeclinedTransaction::Source::CardDecline, nil]
        #     A Card Decline object. This field will be present in the JSON response if and
        #     only if `category` is equal to `card_decline`.
        #
        #   @param check_decline [Increase::Models::DeclinedTransaction::Source::CheckDecline, nil]
        #     A Check Decline object. This field will be present in the JSON response if and
        #     only if `category` is equal to `check_decline`.
        #
        #   @param check_deposit_rejection [Increase::Models::DeclinedTransaction::Source::CheckDepositRejection, nil]
        #     A Check Deposit Rejection object. This field will be present in the JSON
        #     response if and only if `category` is equal to `check_deposit_rejection`.
        #
        #   @param inbound_fednow_transfer_decline [Increase::Models::DeclinedTransaction::Source::InboundFednowTransferDecline, nil]
        #     An Inbound FedNow Transfer Decline object. This field will be present in the
        #     JSON response if and only if `category` is equal to
        #     `inbound_fednow_transfer_decline`.
        #
        #   @param inbound_real_time_payments_transfer_decline [Increase::Models::DeclinedTransaction::Source::InboundRealTimePaymentsTransferDecline, nil]
        #     An Inbound Real-Time Payments Transfer Decline object. This field will be
        #     present in the JSON response if and only if `category` is equal to
        #     `inbound_real_time_payments_transfer_decline`.
        #
        #   @param other [Increase::Models::DeclinedTransaction::Source::Other, nil]
        #     If the category of this object is equal to `other`, this field will contain an
        #     empty object, otherwise it will contain null.
        #
        #   @param wire_decline [Increase::Models::DeclinedTransaction::Source::WireDecline, nil]
        #     A Wire Decline object. This field will be present in the JSON response if and
        #     only if `category` is equal to `wire_decline`.

        # The type of the resource. We may add additional possible values for this enum
        # over time; your application should be able to handle such additions gracefully.
        #
        # @see Increase::Models::DeclinedTransaction::Source#category
        module Category
          extend Increase::Internal::Type::Enum

          # ACH Decline: details will be under the `ach_decline` object.
          ACH_DECLINE = :ach_decline

          # Card Decline: details will be under the `card_decline` object.
          CARD_DECLINE = :card_decline

          # Check Decline: details will be under the `check_decline` object.
          CHECK_DECLINE = :check_decline

          # Inbound Real-Time Payments Transfer Decline: details will be under the `inbound_real_time_payments_transfer_decline` object.
          INBOUND_REAL_TIME_PAYMENTS_TRANSFER_DECLINE = :inbound_real_time_payments_transfer_decline

          # Inbound FedNow Transfer Decline: details will be under the `inbound_fednow_transfer_decline` object.
          INBOUND_FEDNOW_TRANSFER_DECLINE = :inbound_fednow_transfer_decline

          # Wire Decline: details will be under the `wire_decline` object.
          WIRE_DECLINE = :wire_decline

          # Check Deposit Rejection: details will be under the `check_deposit_rejection` object.
          CHECK_DEPOSIT_REJECTION = :check_deposit_rejection

          # The Declined Transaction was made for an undocumented or deprecated reason.
          OTHER = :other

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see Increase::Models::DeclinedTransaction::Source#ach_decline
        class ACHDecline < Increase::Internal::Type::BaseModel
          # @!attribute id
          #   The ACH Decline's identifier.
          #
          #   @return [String]
          required :id, String

          # @!attribute amount
          #   The declined amount in USD cents.
          #
          #   @return [Integer]
          required :amount, Integer

          # @!attribute inbound_ach_transfer_id
          #   The identifier of the Inbound ACH Transfer object associated with this decline.
          #
          #   @return [String]
          required :inbound_ach_transfer_id, String

          # @!attribute originator_company_descriptive_date
          #   The descriptive date of the transfer.
          #
          #   @return [String, nil]
          required :originator_company_descriptive_date, String, nil?: true

          # @!attribute originator_company_discretionary_data
          #   The additional information included with the transfer.
          #
          #   @return [String, nil]
          required :originator_company_discretionary_data, String, nil?: true

          # @!attribute originator_company_id
          #   The identifier of the company that initiated the transfer.
          #
          #   @return [String]
          required :originator_company_id, String

          # @!attribute originator_company_name
          #   The name of the company that initiated the transfer.
          #
          #   @return [String]
          required :originator_company_name, String

          # @!attribute reason
          #   Why the ACH transfer was declined.
          #
          #   @return [Symbol, Increase::Models::DeclinedTransaction::Source::ACHDecline::Reason]
          required :reason, enum: -> { Increase::DeclinedTransaction::Source::ACHDecline::Reason }

          # @!attribute receiver_id_number
          #   The id of the receiver of the transfer.
          #
          #   @return [String, nil]
          required :receiver_id_number, String, nil?: true

          # @!attribute receiver_name
          #   The name of the receiver of the transfer.
          #
          #   @return [String, nil]
          required :receiver_name, String, nil?: true

          # @!attribute trace_number
          #   The trace number of the transfer.
          #
          #   @return [String]
          required :trace_number, String

          # @!attribute type
          #   A constant representing the object's type. For this resource it will always be
          #   `ach_decline`.
          #
          #   @return [Symbol, Increase::Models::DeclinedTransaction::Source::ACHDecline::Type]
          required :type, enum: -> { Increase::DeclinedTransaction::Source::ACHDecline::Type }

          # @!method initialize(id:, amount:, inbound_ach_transfer_id:, originator_company_descriptive_date:, originator_company_discretionary_data:, originator_company_id:, originator_company_name:, reason:, receiver_id_number:, receiver_name:, trace_number:, type:)
          #   An ACH Decline object. This field will be present in the JSON response if and
          #   only if `category` is equal to `ach_decline`.
          #
          #   @param id [String] The ACH Decline's identifier.
          #
          #   @param amount [Integer] The declined amount in USD cents.
          #
          #   @param inbound_ach_transfer_id [String]
          #     The identifier of the Inbound ACH Transfer object associated with this decline.
          #
          #   @param originator_company_descriptive_date [String, nil] The descriptive date of the transfer.
          #
          #   @param originator_company_discretionary_data [String, nil]
          #     The additional information included with the transfer.
          #
          #   @param originator_company_id [String] The identifier of the company that initiated the transfer.
          #
          #   @param originator_company_name [String] The name of the company that initiated the transfer.
          #
          #   @param reason [Symbol, Increase::Models::DeclinedTransaction::Source::ACHDecline::Reason]
          #     Why the ACH transfer was declined.
          #
          #   @param receiver_id_number [String, nil] The id of the receiver of the transfer.
          #
          #   @param receiver_name [String, nil] The name of the receiver of the transfer.
          #
          #   @param trace_number [String] The trace number of the transfer.
          #
          #   @param type [Symbol, Increase::Models::DeclinedTransaction::Source::ACHDecline::Type]
          #     A constant representing the object's type. For this resource it will always be
          #     `ach_decline`.

          # Why the ACH transfer was declined.
          #
          # @see Increase::Models::DeclinedTransaction::Source::ACHDecline#reason
          module Reason
            extend Increase::Internal::Type::Enum

            # The account number is canceled.
            ACH_ROUTE_CANCELED = :ach_route_canceled

            # The account number is disabled.
            ACH_ROUTE_DISABLED = :ach_route_disabled

            # The transaction would cause an Increase limit to be exceeded.
            BREACHES_LIMIT = :breaches_limit

            # The account's entity is not active.
            ENTITY_NOT_ACTIVE = :entity_not_active

            # Your account is inactive.
            GROUP_LOCKED = :group_locked

            # The transaction is not allowed per Increase's terms.
            TRANSACTION_NOT_ALLOWED = :transaction_not_allowed

            # The originating financial institution asked for this transfer to be returned. The receiving bank is complying with the request.
            RETURNED_PER_ODFI_REQUEST = :returned_per_odfi_request

            # Your integration declined this transfer via the API.
            USER_INITIATED = :user_initiated

            # Your account contains insufficient funds.
            INSUFFICIENT_FUNDS = :insufficient_funds

            # The customer no longer authorizes this transaction.
            AUTHORIZATION_REVOKED_BY_CUSTOMER = :authorization_revoked_by_customer

            # The customer asked for the payment to be stopped.
            PAYMENT_STOPPED = :payment_stopped

            # The customer advises that the debit was unauthorized.
            CUSTOMER_ADVISED_UNAUTHORIZED_IMPROPER_INELIGIBLE_OR_INCOMPLETE =
              :customer_advised_unauthorized_improper_ineligible_or_incomplete

            # The payee is deceased.
            REPRESENTATIVE_PAYEE_DECEASED_OR_UNABLE_TO_CONTINUE_IN_THAT_CAPACITY =
              :representative_payee_deceased_or_unable_to_continue_in_that_capacity

            # The account holder is deceased.
            BENEFICIARY_OR_ACCOUNT_HOLDER_DECEASED = :beneficiary_or_account_holder_deceased

            # The customer refused a credit entry.
            CREDIT_ENTRY_REFUSED_BY_RECEIVER = :credit_entry_refused_by_receiver

            # The account holder identified this transaction as a duplicate.
            DUPLICATE_ENTRY = :duplicate_entry

            # The corporate customer no longer authorizes this transaction.
            CORPORATE_CUSTOMER_ADVISED_NOT_AUTHORIZED = :corporate_customer_advised_not_authorized

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # A constant representing the object's type. For this resource it will always be
          # `ach_decline`.
          #
          # @see Increase::Models::DeclinedTransaction::Source::ACHDecline#type
          module Type
            extend Increase::Internal::Type::Enum

            ACH_DECLINE = :ach_decline

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # @see Increase::Models::DeclinedTransaction::Source#card_decline
        class CardDecline < Increase::Internal::Type::BaseModel
          # @!attribute id
          #   The Card Decline identifier.
          #
          #   @return [String]
          required :id, String

          # @!attribute actioner
          #   Whether this authorization was approved by Increase, the card network through
          #   stand-in processing, or the user through a real-time decision.
          #
          #   @return [Symbol, Increase::Models::DeclinedTransaction::Source::CardDecline::Actioner]
          required :actioner, enum: -> { Increase::DeclinedTransaction::Source::CardDecline::Actioner }

          # @!attribute additional_amounts
          #   Additional amounts associated with the card authorization, such as ATM surcharge
          #   fees. These are usually a subset of the `amount` field and are used to provide
          #   more detailed information about the transaction.
          #
          #   @return [Increase::Models::DeclinedTransaction::Source::CardDecline::AdditionalAmounts]
          required :additional_amounts, -> { Increase::DeclinedTransaction::Source::CardDecline::AdditionalAmounts }

          # @!attribute amount
          #   The declined amount in the minor unit of the destination account currency. For
          #   dollars, for example, this is cents.
          #
          #   @return [Integer]
          required :amount, Integer

          # @!attribute card_payment_id
          #   The ID of the Card Payment this transaction belongs to.
          #
          #   @return [String]
          required :card_payment_id, String

          # @!attribute currency
          #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the destination
          #   account currency.
          #
          #   @return [Symbol, Increase::Models::DeclinedTransaction::Source::CardDecline::Currency]
          required :currency, enum: -> { Increase::DeclinedTransaction::Source::CardDecline::Currency }

          # @!attribute declined_transaction_id
          #   The identifier of the declined transaction created for this Card Decline.
          #
          #   @return [String]
          required :declined_transaction_id, String

          # @!attribute digital_wallet_token_id
          #   If the authorization was made via a Digital Wallet Token (such as an Apple Pay
          #   purchase), the identifier of the token that was used.
          #
          #   @return [String, nil]
          required :digital_wallet_token_id, String, nil?: true

          # @!attribute direction
          #   The direction describes the direction the funds will move, either from the
          #   cardholder to the merchant or from the merchant to the cardholder.
          #
          #   @return [Symbol, Increase::Models::DeclinedTransaction::Source::CardDecline::Direction]
          required :direction, enum: -> { Increase::DeclinedTransaction::Source::CardDecline::Direction }

          # @!attribute incremented_card_authorization_id
          #   The identifier of the card authorization this request attempted to incrementally
          #   authorize.
          #
          #   @return [String, nil]
          required :incremented_card_authorization_id, String, nil?: true

          # @!attribute merchant_acceptor_id
          #   The merchant identifier (commonly abbreviated as MID) of the merchant the card
          #   is transacting with.
          #
          #   @return [String]
          required :merchant_acceptor_id, String

          # @!attribute merchant_category_code
          #   The Merchant Category Code (commonly abbreviated as MCC) of the merchant the
          #   card is transacting with.
          #
          #   @return [String]
          required :merchant_category_code, String

          # @!attribute merchant_city
          #   The city the merchant resides in.
          #
          #   @return [String, nil]
          required :merchant_city, String, nil?: true

          # @!attribute merchant_country
          #   The country the merchant resides in.
          #
          #   @return [String]
          required :merchant_country, String

          # @!attribute merchant_descriptor
          #   The merchant descriptor of the merchant the card is transacting with.
          #
          #   @return [String]
          required :merchant_descriptor, String

          # @!attribute merchant_postal_code
          #   The merchant's postal code. For US merchants this is either a 5-digit or 9-digit
          #   ZIP code, where the first 5 and last 4 are separated by a dash.
          #
          #   @return [String, nil]
          required :merchant_postal_code, String, nil?: true

          # @!attribute merchant_state
          #   The state the merchant resides in.
          #
          #   @return [String, nil]
          required :merchant_state, String, nil?: true

          # @!attribute network_details
          #   Fields specific to the `network`.
          #
          #   @return [Increase::Models::DeclinedTransaction::Source::CardDecline::NetworkDetails]
          required :network_details, -> { Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails }

          # @!attribute network_identifiers
          #   Network-specific identifiers for a specific request or transaction.
          #
          #   @return [Increase::Models::DeclinedTransaction::Source::CardDecline::NetworkIdentifiers]
          required :network_identifiers,
                   -> { Increase::DeclinedTransaction::Source::CardDecline::NetworkIdentifiers }

          # @!attribute network_risk_score
          #   The risk score generated by the card network. For Visa this is the Visa Advanced
          #   Authorization risk score, from 0 to 99, where 99 is the riskiest. For Pulse the
          #   score is from 0 to 999, where 999 is the riskiest.
          #
          #   @return [Integer, nil]
          required :network_risk_score, Integer, nil?: true

          # @!attribute physical_card_id
          #   If the authorization was made in-person with a physical card, the Physical Card
          #   that was used.
          #
          #   @return [String, nil]
          required :physical_card_id, String, nil?: true

          # @!attribute presentment_amount
          #   The declined amount in the minor unit of the transaction's presentment currency.
          #
          #   @return [Integer]
          required :presentment_amount, Integer

          # @!attribute presentment_currency
          #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
          #   transaction's presentment currency.
          #
          #   @return [String]
          required :presentment_currency, String

          # @!attribute processing_category
          #   The processing category describes the intent behind the authorization, such as
          #   whether it was used for bill payments or an automatic fuel dispenser.
          #
          #   @return [Symbol, Increase::Models::DeclinedTransaction::Source::CardDecline::ProcessingCategory]
          required :processing_category,
                   enum: -> { Increase::DeclinedTransaction::Source::CardDecline::ProcessingCategory }

          # @!attribute real_time_decision_id
          #   The identifier of the Real-Time Decision sent to approve or decline this
          #   transaction.
          #
          #   @return [String, nil]
          required :real_time_decision_id, String, nil?: true

          # @!attribute real_time_decision_reason
          #   This is present if a specific decline reason was given in the real-time
          #   decision.
          #
          #   @return [Symbol, Increase::Models::DeclinedTransaction::Source::CardDecline::RealTimeDecisionReason, nil]
          required :real_time_decision_reason,
                   enum: -> { Increase::DeclinedTransaction::Source::CardDecline::RealTimeDecisionReason },
                   nil?: true

          # @!attribute reason
          #   Why the transaction was declined.
          #
          #   @return [Symbol, Increase::Models::DeclinedTransaction::Source::CardDecline::Reason]
          required :reason, enum: -> { Increase::DeclinedTransaction::Source::CardDecline::Reason }

          # @!attribute scheme_fees
          #   The scheme fees associated with this card decline.
          #
          #   @return [Array<Increase::Models::DeclinedTransaction::Source::CardDecline::SchemeFee>]
          required :scheme_fees,
                   -> { Increase::Internal::Type::ArrayOf[Increase::DeclinedTransaction::Source::CardDecline::SchemeFee] }

          # @!attribute terminal_id
          #   The terminal identifier (commonly abbreviated as TID) of the terminal the card
          #   is transacting with.
          #
          #   @return [String, nil]
          required :terminal_id, String, nil?: true

          # @!attribute verification
          #   Fields related to verification of cardholder-provided values.
          #
          #   @return [Increase::Models::DeclinedTransaction::Source::CardDecline::Verification]
          required :verification, -> { Increase::DeclinedTransaction::Source::CardDecline::Verification }

          # @!method initialize(id:, actioner:, additional_amounts:, amount:, card_payment_id:, currency:, declined_transaction_id:, digital_wallet_token_id:, direction:, incremented_card_authorization_id:, merchant_acceptor_id:, merchant_category_code:, merchant_city:, merchant_country:, merchant_descriptor:, merchant_postal_code:, merchant_state:, network_details:, network_identifiers:, network_risk_score:, physical_card_id:, presentment_amount:, presentment_currency:, processing_category:, real_time_decision_id:, real_time_decision_reason:, reason:, scheme_fees:, terminal_id:, verification:)
          #   A Card Decline object. This field will be present in the JSON response if and
          #   only if `category` is equal to `card_decline`.
          #
          #   @param id [String] The Card Decline identifier.
          #
          #   @param actioner [Symbol, Increase::Models::DeclinedTransaction::Source::CardDecline::Actioner]
          #     Whether this authorization was approved by Increase, the card network through
          #     stand-in processing, or the user through a real-time decision.
          #
          #   @param additional_amounts [Increase::Models::DeclinedTransaction::Source::CardDecline::AdditionalAmounts]
          #     Additional amounts associated with the card authorization, such as ATM surcharge
          #     fees. These are usually a subset of the `amount` field and are used to provide
          #     more detailed information about the transaction.
          #
          #   @param amount [Integer]
          #     The declined amount in the minor unit of the destination account currency. For
          #     dollars, for example, this is cents.
          #
          #   @param card_payment_id [String] The ID of the Card Payment this transaction belongs to.
          #
          #   @param currency [Symbol, Increase::Models::DeclinedTransaction::Source::CardDecline::Currency]
          #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the destination
          #     account currency.
          #
          #   @param declined_transaction_id [String]
          #     The identifier of the declined transaction created for this Card Decline.
          #
          #   @param digital_wallet_token_id [String, nil]
          #     If the authorization was made via a Digital Wallet Token (such as an Apple Pay
          #     purchase), the identifier of the token that was used.
          #
          #   @param direction [Symbol, Increase::Models::DeclinedTransaction::Source::CardDecline::Direction]
          #     The direction describes the direction the funds will move, either from the
          #     cardholder to the merchant or from the merchant to the cardholder.
          #
          #   @param incremented_card_authorization_id [String, nil]
          #     The identifier of the card authorization this request attempted to incrementally
          #     authorize.
          #
          #   @param merchant_acceptor_id [String]
          #     The merchant identifier (commonly abbreviated as MID) of the merchant the card
          #     is transacting with.
          #
          #   @param merchant_category_code [String]
          #     The Merchant Category Code (commonly abbreviated as MCC) of the merchant the
          #     card is transacting with.
          #
          #   @param merchant_city [String, nil] The city the merchant resides in.
          #
          #   @param merchant_country [String] The country the merchant resides in.
          #
          #   @param merchant_descriptor [String] The merchant descriptor of the merchant the card is transacting with.
          #
          #   @param merchant_postal_code [String, nil]
          #     The merchant's postal code. For US merchants this is either a 5-digit or 9-digit
          #     ZIP code, where the first 5 and last 4 are separated by a dash.
          #
          #   @param merchant_state [String, nil] The state the merchant resides in.
          #
          #   @param network_details [Increase::Models::DeclinedTransaction::Source::CardDecline::NetworkDetails]
          #     Fields specific to the `network`.
          #
          #   @param network_identifiers [Increase::Models::DeclinedTransaction::Source::CardDecline::NetworkIdentifiers]
          #     Network-specific identifiers for a specific request or transaction.
          #
          #   @param network_risk_score [Integer, nil]
          #     The risk score generated by the card network. For Visa this is the Visa Advanced
          #     Authorization risk score, from 0 to 99, where 99 is the riskiest. For Pulse the
          #     score is from 0 to 999, where 999 is the riskiest.
          #
          #   @param physical_card_id [String, nil]
          #     If the authorization was made in-person with a physical card, the Physical Card
          #     that was used.
          #
          #   @param presentment_amount [Integer]
          #     The declined amount in the minor unit of the transaction's presentment currency.
          #
          #   @param presentment_currency [String]
          #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
          #     transaction's presentment currency.
          #
          #   @param processing_category [Symbol, Increase::Models::DeclinedTransaction::Source::CardDecline::ProcessingCategory]
          #     The processing category describes the intent behind the authorization, such as
          #     whether it was used for bill payments or an automatic fuel dispenser.
          #
          #   @param real_time_decision_id [String, nil]
          #     The identifier of the Real-Time Decision sent to approve or decline this
          #     transaction.
          #
          #   @param real_time_decision_reason [Symbol, Increase::Models::DeclinedTransaction::Source::CardDecline::RealTimeDecisionReason, nil]
          #     This is present if a specific decline reason was given in the real-time
          #     decision.
          #
          #   @param reason [Symbol, Increase::Models::DeclinedTransaction::Source::CardDecline::Reason]
          #     Why the transaction was declined.
          #
          #   @param scheme_fees [Array<Increase::Models::DeclinedTransaction::Source::CardDecline::SchemeFee>]
          #     The scheme fees associated with this card decline.
          #
          #   @param terminal_id [String, nil]
          #     The terminal identifier (commonly abbreviated as TID) of the terminal the card
          #     is transacting with.
          #
          #   @param verification [Increase::Models::DeclinedTransaction::Source::CardDecline::Verification]
          #     Fields related to verification of cardholder-provided values.

          # Whether this authorization was approved by Increase, the card network through
          # stand-in processing, or the user through a real-time decision.
          #
          # @see Increase::Models::DeclinedTransaction::Source::CardDecline#actioner
          module Actioner
            extend Increase::Internal::Type::Enum

            # This object was actioned by the user through a real-time decision.
            USER = :user

            # This object was actioned by Increase without user intervention.
            INCREASE = :increase

            # This object was actioned by the network, through stand-in processing.
            NETWORK = :network

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see Increase::Models::DeclinedTransaction::Source::CardDecline#additional_amounts
          class AdditionalAmounts < Increase::Internal::Type::BaseModel
            # @!attribute clinic
            #   The part of this transaction amount that was for clinic-related services.
            #
            #   @return [Increase::Models::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::Clinic, nil]
            required :clinic,
                     -> { Increase::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::Clinic },
                     nil?: true

            # @!attribute dental
            #   The part of this transaction amount that was for dental-related services.
            #
            #   @return [Increase::Models::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::Dental, nil]
            required :dental,
                     -> { Increase::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::Dental },
                     nil?: true

            # @!attribute original
            #   The original pre-authorized amount.
            #
            #   @return [Increase::Models::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::Original, nil]
            required :original,
                     -> { Increase::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::Original },
                     nil?: true

            # @!attribute prescription
            #   The part of this transaction amount that was for healthcare prescriptions.
            #
            #   @return [Increase::Models::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::Prescription, nil]
            required :prescription,
                     -> {
                       Increase::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::Prescription
                     },
                     nil?: true

            # @!attribute surcharge
            #   The surcharge amount charged for this transaction by the merchant.
            #
            #   @return [Increase::Models::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::Surcharge, nil]
            required :surcharge,
                     -> { Increase::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::Surcharge },
                     nil?: true

            # @!attribute total_cumulative
            #   The total amount of a series of incremental authorizations, optionally provided.
            #
            #   @return [Increase::Models::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::TotalCumulative, nil]
            required :total_cumulative,
                     -> {
                       Increase::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::TotalCumulative
                     },
                     nil?: true

            # @!attribute total_healthcare
            #   The total amount of healthcare-related additional amounts.
            #
            #   @return [Increase::Models::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::TotalHealthcare, nil]
            required :total_healthcare,
                     -> {
                       Increase::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::TotalHealthcare
                     },
                     nil?: true

            # @!attribute transit
            #   The part of this transaction amount that was for transit-related services.
            #
            #   @return [Increase::Models::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::Transit, nil]
            required :transit,
                     -> { Increase::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::Transit },
                     nil?: true

            # @!attribute unknown
            #   An unknown additional amount.
            #
            #   @return [Increase::Models::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::Unknown, nil]
            required :unknown,
                     -> { Increase::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::Unknown },
                     nil?: true

            # @!attribute vision
            #   The part of this transaction amount that was for vision-related services.
            #
            #   @return [Increase::Models::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::Vision, nil]
            required :vision,
                     -> { Increase::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::Vision },
                     nil?: true

            # @!method initialize(clinic:, dental:, original:, prescription:, surcharge:, total_cumulative:, total_healthcare:, transit:, unknown:, vision:)
            #   Additional amounts associated with the card authorization, such as ATM surcharge
            #   fees. These are usually a subset of the `amount` field and are used to provide
            #   more detailed information about the transaction.
            #
            #   @param clinic [Increase::Models::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::Clinic, nil]
            #     The part of this transaction amount that was for clinic-related services.
            #
            #   @param dental [Increase::Models::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::Dental, nil]
            #     The part of this transaction amount that was for dental-related services.
            #
            #   @param original [Increase::Models::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::Original, nil]
            #     The original pre-authorized amount.
            #
            #   @param prescription [Increase::Models::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::Prescription, nil]
            #     The part of this transaction amount that was for healthcare prescriptions.
            #
            #   @param surcharge [Increase::Models::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::Surcharge, nil]
            #     The surcharge amount charged for this transaction by the merchant.
            #
            #   @param total_cumulative [Increase::Models::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::TotalCumulative, nil]
            #     The total amount of a series of incremental authorizations, optionally provided.
            #
            #   @param total_healthcare [Increase::Models::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::TotalHealthcare, nil]
            #     The total amount of healthcare-related additional amounts.
            #
            #   @param transit [Increase::Models::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::Transit, nil]
            #     The part of this transaction amount that was for transit-related services.
            #
            #   @param unknown [Increase::Models::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::Unknown, nil]
            #     An unknown additional amount.
            #
            #   @param vision [Increase::Models::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::Vision, nil]
            #     The part of this transaction amount that was for vision-related services.

            # @see Increase::Models::DeclinedTransaction::Source::CardDecline::AdditionalAmounts#clinic
            class Clinic < Increase::Internal::Type::BaseModel
              # @!attribute amount
              #   The amount in minor units of the `currency` field. The amount is positive if it
              #   is added to the amount (such as an ATM surcharge fee) and negative if it is
              #   subtracted from the amount (such as a discount).
              #
              #   @return [Integer]
              required :amount, Integer

              # @!attribute currency
              #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
              #   amount's currency.
              #
              #   @return [String]
              required :currency, String

              # @!method initialize(amount:, currency:)
              #   The part of this transaction amount that was for clinic-related services.
              #
              #   @param amount [Integer]
              #     The amount in minor units of the `currency` field. The amount is positive if it
              #     is added to the amount (such as an ATM surcharge fee) and negative if it is
              #     subtracted from the amount (such as a discount).
              #
              #   @param currency [String]
              #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
              #     amount's currency.
            end

            # @see Increase::Models::DeclinedTransaction::Source::CardDecline::AdditionalAmounts#dental
            class Dental < Increase::Internal::Type::BaseModel
              # @!attribute amount
              #   The amount in minor units of the `currency` field. The amount is positive if it
              #   is added to the amount (such as an ATM surcharge fee) and negative if it is
              #   subtracted from the amount (such as a discount).
              #
              #   @return [Integer]
              required :amount, Integer

              # @!attribute currency
              #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
              #   amount's currency.
              #
              #   @return [String]
              required :currency, String

              # @!method initialize(amount:, currency:)
              #   The part of this transaction amount that was for dental-related services.
              #
              #   @param amount [Integer]
              #     The amount in minor units of the `currency` field. The amount is positive if it
              #     is added to the amount (such as an ATM surcharge fee) and negative if it is
              #     subtracted from the amount (such as a discount).
              #
              #   @param currency [String]
              #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
              #     amount's currency.
            end

            # @see Increase::Models::DeclinedTransaction::Source::CardDecline::AdditionalAmounts#original
            class Original < Increase::Internal::Type::BaseModel
              # @!attribute amount
              #   The amount in minor units of the `currency` field. The amount is positive if it
              #   is added to the amount (such as an ATM surcharge fee) and negative if it is
              #   subtracted from the amount (such as a discount).
              #
              #   @return [Integer]
              required :amount, Integer

              # @!attribute currency
              #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
              #   amount's currency.
              #
              #   @return [String]
              required :currency, String

              # @!method initialize(amount:, currency:)
              #   The original pre-authorized amount.
              #
              #   @param amount [Integer]
              #     The amount in minor units of the `currency` field. The amount is positive if it
              #     is added to the amount (such as an ATM surcharge fee) and negative if it is
              #     subtracted from the amount (such as a discount).
              #
              #   @param currency [String]
              #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
              #     amount's currency.
            end

            # @see Increase::Models::DeclinedTransaction::Source::CardDecline::AdditionalAmounts#prescription
            class Prescription < Increase::Internal::Type::BaseModel
              # @!attribute amount
              #   The amount in minor units of the `currency` field. The amount is positive if it
              #   is added to the amount (such as an ATM surcharge fee) and negative if it is
              #   subtracted from the amount (such as a discount).
              #
              #   @return [Integer]
              required :amount, Integer

              # @!attribute currency
              #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
              #   amount's currency.
              #
              #   @return [String]
              required :currency, String

              # @!method initialize(amount:, currency:)
              #   The part of this transaction amount that was for healthcare prescriptions.
              #
              #   @param amount [Integer]
              #     The amount in minor units of the `currency` field. The amount is positive if it
              #     is added to the amount (such as an ATM surcharge fee) and negative if it is
              #     subtracted from the amount (such as a discount).
              #
              #   @param currency [String]
              #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
              #     amount's currency.
            end

            # @see Increase::Models::DeclinedTransaction::Source::CardDecline::AdditionalAmounts#surcharge
            class Surcharge < Increase::Internal::Type::BaseModel
              # @!attribute amount
              #   The amount in minor units of the `currency` field. The amount is positive if it
              #   is added to the amount (such as an ATM surcharge fee) and negative if it is
              #   subtracted from the amount (such as a discount).
              #
              #   @return [Integer]
              required :amount, Integer

              # @!attribute currency
              #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
              #   amount's currency.
              #
              #   @return [String]
              required :currency, String

              # @!method initialize(amount:, currency:)
              #   The surcharge amount charged for this transaction by the merchant.
              #
              #   @param amount [Integer]
              #     The amount in minor units of the `currency` field. The amount is positive if it
              #     is added to the amount (such as an ATM surcharge fee) and negative if it is
              #     subtracted from the amount (such as a discount).
              #
              #   @param currency [String]
              #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
              #     amount's currency.
            end

            # @see Increase::Models::DeclinedTransaction::Source::CardDecline::AdditionalAmounts#total_cumulative
            class TotalCumulative < Increase::Internal::Type::BaseModel
              # @!attribute amount
              #   The amount in minor units of the `currency` field. The amount is positive if it
              #   is added to the amount (such as an ATM surcharge fee) and negative if it is
              #   subtracted from the amount (such as a discount).
              #
              #   @return [Integer]
              required :amount, Integer

              # @!attribute currency
              #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
              #   amount's currency.
              #
              #   @return [String]
              required :currency, String

              # @!method initialize(amount:, currency:)
              #   The total amount of a series of incremental authorizations, optionally provided.
              #
              #   @param amount [Integer]
              #     The amount in minor units of the `currency` field. The amount is positive if it
              #     is added to the amount (such as an ATM surcharge fee) and negative if it is
              #     subtracted from the amount (such as a discount).
              #
              #   @param currency [String]
              #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
              #     amount's currency.
            end

            # @see Increase::Models::DeclinedTransaction::Source::CardDecline::AdditionalAmounts#total_healthcare
            class TotalHealthcare < Increase::Internal::Type::BaseModel
              # @!attribute amount
              #   The amount in minor units of the `currency` field. The amount is positive if it
              #   is added to the amount (such as an ATM surcharge fee) and negative if it is
              #   subtracted from the amount (such as a discount).
              #
              #   @return [Integer]
              required :amount, Integer

              # @!attribute currency
              #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
              #   amount's currency.
              #
              #   @return [String]
              required :currency, String

              # @!method initialize(amount:, currency:)
              #   The total amount of healthcare-related additional amounts.
              #
              #   @param amount [Integer]
              #     The amount in minor units of the `currency` field. The amount is positive if it
              #     is added to the amount (such as an ATM surcharge fee) and negative if it is
              #     subtracted from the amount (such as a discount).
              #
              #   @param currency [String]
              #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
              #     amount's currency.
            end

            # @see Increase::Models::DeclinedTransaction::Source::CardDecline::AdditionalAmounts#transit
            class Transit < Increase::Internal::Type::BaseModel
              # @!attribute amount
              #   The amount in minor units of the `currency` field. The amount is positive if it
              #   is added to the amount (such as an ATM surcharge fee) and negative if it is
              #   subtracted from the amount (such as a discount).
              #
              #   @return [Integer]
              required :amount, Integer

              # @!attribute currency
              #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
              #   amount's currency.
              #
              #   @return [String]
              required :currency, String

              # @!method initialize(amount:, currency:)
              #   The part of this transaction amount that was for transit-related services.
              #
              #   @param amount [Integer]
              #     The amount in minor units of the `currency` field. The amount is positive if it
              #     is added to the amount (such as an ATM surcharge fee) and negative if it is
              #     subtracted from the amount (such as a discount).
              #
              #   @param currency [String]
              #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
              #     amount's currency.
            end

            # @see Increase::Models::DeclinedTransaction::Source::CardDecline::AdditionalAmounts#unknown
            class Unknown < Increase::Internal::Type::BaseModel
              # @!attribute amount
              #   The amount in minor units of the `currency` field. The amount is positive if it
              #   is added to the amount (such as an ATM surcharge fee) and negative if it is
              #   subtracted from the amount (such as a discount).
              #
              #   @return [Integer]
              required :amount, Integer

              # @!attribute currency
              #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
              #   amount's currency.
              #
              #   @return [String]
              required :currency, String

              # @!method initialize(amount:, currency:)
              #   An unknown additional amount.
              #
              #   @param amount [Integer]
              #     The amount in minor units of the `currency` field. The amount is positive if it
              #     is added to the amount (such as an ATM surcharge fee) and negative if it is
              #     subtracted from the amount (such as a discount).
              #
              #   @param currency [String]
              #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
              #     amount's currency.
            end

            # @see Increase::Models::DeclinedTransaction::Source::CardDecline::AdditionalAmounts#vision
            class Vision < Increase::Internal::Type::BaseModel
              # @!attribute amount
              #   The amount in minor units of the `currency` field. The amount is positive if it
              #   is added to the amount (such as an ATM surcharge fee) and negative if it is
              #   subtracted from the amount (such as a discount).
              #
              #   @return [Integer]
              required :amount, Integer

              # @!attribute currency
              #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
              #   amount's currency.
              #
              #   @return [String]
              required :currency, String

              # @!method initialize(amount:, currency:)
              #   The part of this transaction amount that was for vision-related services.
              #
              #   @param amount [Integer]
              #     The amount in minor units of the `currency` field. The amount is positive if it
              #     is added to the amount (such as an ATM surcharge fee) and negative if it is
              #     subtracted from the amount (such as a discount).
              #
              #   @param currency [String]
              #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
              #     amount's currency.
            end
          end

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the destination
          # account currency.
          #
          # @see Increase::Models::DeclinedTransaction::Source::CardDecline#currency
          module Currency
            extend Increase::Internal::Type::Enum

            # US Dollar (USD)
            USD = :USD

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # The direction describes the direction the funds will move, either from the
          # cardholder to the merchant or from the merchant to the cardholder.
          #
          # @see Increase::Models::DeclinedTransaction::Source::CardDecline#direction
          module Direction
            extend Increase::Internal::Type::Enum

            # A regular card authorization where funds are debited from the cardholder.
            SETTLEMENT = :settlement

            # A refund card authorization, sometimes referred to as a credit voucher authorization, where funds are credited to the cardholder.
            REFUND = :refund

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see Increase::Models::DeclinedTransaction::Source::CardDecline#network_details
          class NetworkDetails < Increase::Internal::Type::BaseModel
            # @!attribute category
            #   The payment network used to process this card authorization.
            #
            #   @return [Symbol, Increase::Models::DeclinedTransaction::Source::CardDecline::NetworkDetails::Category]
            required :category,
                     enum: -> { Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Category }

            # @!attribute pulse
            #   Fields specific to the `pulse` network.
            #
            #   @return [Increase::Models::DeclinedTransaction::Source::CardDecline::NetworkDetails::Pulse, nil]
            required :pulse,
                     -> { Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Pulse },
                     nil?: true

            # @!attribute visa
            #   Fields specific to the `visa` network.
            #
            #   @return [Increase::Models::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa, nil]
            required :visa,
                     -> { Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa },
                     nil?: true

            # @!method initialize(category:, pulse:, visa:)
            #   Fields specific to the `network`.
            #
            #   @param category [Symbol, Increase::Models::DeclinedTransaction::Source::CardDecline::NetworkDetails::Category]
            #     The payment network used to process this card authorization.
            #
            #   @param pulse [Increase::Models::DeclinedTransaction::Source::CardDecline::NetworkDetails::Pulse, nil]
            #     Fields specific to the `pulse` network.
            #
            #   @param visa [Increase::Models::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa, nil]
            #     Fields specific to the `visa` network.

            # The payment network used to process this card authorization.
            #
            # @see Increase::Models::DeclinedTransaction::Source::CardDecline::NetworkDetails#category
            module Category
              extend Increase::Internal::Type::Enum

              # Visa
              VISA = :visa

              # Pulse
              PULSE = :pulse

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # @see Increase::Models::DeclinedTransaction::Source::CardDecline::NetworkDetails#pulse
            class Pulse < Increase::Internal::Type::BaseModel
              # @!method initialize
              #   Fields specific to the `pulse` network.
            end

            # @see Increase::Models::DeclinedTransaction::Source::CardDecline::NetworkDetails#visa
            class Visa < Increase::Internal::Type::BaseModel
              # @!attribute electronic_commerce_indicator
              #   For electronic commerce transactions, this identifies the level of security used
              #   in obtaining the customer's payment credential. For mail or telephone order
              #   transactions, identifies the type of mail or telephone order.
              #
              #   @return [Symbol, Increase::Models::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::ElectronicCommerceIndicator, nil]
              required :electronic_commerce_indicator,
                       enum: -> {
                         Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::ElectronicCommerceIndicator
                       },
                       nil?: true

              # @!attribute fleet
              #   Fleet details reported by the merchant with the authorization request. The
              #   quantity and type of fuel are not known until fueling completes and are reported
              #   on the Card Fuel Confirmation and Card Settlement.
              #
              #   @return [Increase::Models::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet, nil]
              required :fleet,
                       -> { Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet },
                       nil?: true

              # @!attribute point_of_service_entry_mode
              #   The method used to enter the cardholder's primary account number and card
              #   expiration date.
              #
              #   @return [Symbol, Increase::Models::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::PointOfServiceEntryMode, nil]
              required :point_of_service_entry_mode,
                       enum: -> {
                         Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::PointOfServiceEntryMode
                       },
                       nil?: true

              # @!attribute stand_in_processing_reason
              #   Only present when `actioner: network`. Describes why a card authorization was
              #   approved or declined by Visa through stand-in processing.
              #
              #   @return [Symbol, Increase::Models::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::StandInProcessingReason, nil]
              required :stand_in_processing_reason,
                       enum: -> {
                         Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::StandInProcessingReason
                       },
                       nil?: true

              # @!attribute terminal_entry_capability
              #   The capability of the terminal being used to read the card. Shows whether a
              #   terminal can e.g., accept chip cards or if it only supports magnetic stripe
              #   reads. This reflects the highest capability of the terminal — for example, a
              #   terminal that supports both chip and magnetic stripe will be identified as
              #   chip-capable.
              #
              #   @return [Symbol, Increase::Models::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::TerminalEntryCapability, nil]
              required :terminal_entry_capability,
                       enum: -> {
                         Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::TerminalEntryCapability
                       },
                       nil?: true

              # @!method initialize(electronic_commerce_indicator:, fleet:, point_of_service_entry_mode:, stand_in_processing_reason:, terminal_entry_capability:)
              #   Fields specific to the `visa` network.
              #
              #   @param electronic_commerce_indicator [Symbol, Increase::Models::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::ElectronicCommerceIndicator, nil]
              #     For electronic commerce transactions, this identifies the level of security used
              #     in obtaining the customer's payment credential. For mail or telephone order
              #     transactions, identifies the type of mail or telephone order.
              #
              #   @param fleet [Increase::Models::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet, nil]
              #     Fleet details reported by the merchant with the authorization request. The
              #     quantity and type of fuel are not known until fueling completes and are reported
              #     on the Card Fuel Confirmation and Card Settlement.
              #
              #   @param point_of_service_entry_mode [Symbol, Increase::Models::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::PointOfServiceEntryMode, nil]
              #     The method used to enter the cardholder's primary account number and card
              #     expiration date.
              #
              #   @param stand_in_processing_reason [Symbol, Increase::Models::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::StandInProcessingReason, nil]
              #     Only present when `actioner: network`. Describes why a card authorization was
              #     approved or declined by Visa through stand-in processing.
              #
              #   @param terminal_entry_capability [Symbol, Increase::Models::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::TerminalEntryCapability, nil]
              #     The capability of the terminal being used to read the card. Shows whether a
              #     terminal can e.g., accept chip cards or if it only supports magnetic stripe
              #     reads. This reflects the highest capability of the terminal — for example, a
              #     terminal that supports both chip and magnetic stripe will be identified as
              #     chip-capable.

              # For electronic commerce transactions, this identifies the level of security used
              # in obtaining the customer's payment credential. For mail or telephone order
              # transactions, identifies the type of mail or telephone order.
              #
              # @see Increase::Models::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa#electronic_commerce_indicator
              module ElectronicCommerceIndicator
                extend Increase::Internal::Type::Enum

                # Single transaction of a mail/phone order: Use to indicate that the transaction is a mail/phone order purchase, not a recurring transaction or installment payment. For domestic transactions in the US region, this value may also indicate one bill payment transaction in the card-present or card-absent environments.
                MAIL_PHONE_ORDER = :mail_phone_order

                # Recurring transaction: Payment indicator used to indicate a recurring transaction that originates from an acquirer in the US region.
                RECURRING = :recurring

                # Installment payment: Payment indicator used to indicate one purchase of goods or services that is billed to the account in multiple charges over a period of time agreed upon by the cardholder and merchant from transactions that originate from an acquirer in the US region.
                INSTALLMENT = :installment

                # Unknown classification: other mail order: Use to indicate that the type of mail/telephone order is unknown.
                UNKNOWN_MAIL_PHONE_ORDER = :unknown_mail_phone_order

                # Secure electronic commerce transaction: Use to indicate that the electronic commerce transaction has been authenticated using e.g., 3-D Secure
                SECURE_ELECTRONIC_COMMERCE = :secure_electronic_commerce

                # Non-authenticated security transaction at a 3-D Secure-capable merchant, and merchant attempted to authenticate the cardholder using 3-D Secure: Use to identify an electronic commerce transaction where the merchant attempted to authenticate the cardholder using 3-D Secure, but was unable to complete the authentication because the issuer or cardholder does not participate in the 3-D Secure program.
                NON_AUTHENTICATED_SECURITY_TRANSACTION_AT_3DS_CAPABLE_MERCHANT =
                  :non_authenticated_security_transaction_at_3ds_capable_merchant

                # Non-authenticated security transaction: Use to identify an electronic commerce transaction that uses data encryption for security however, cardholder authentication is not performed using 3-D Secure.
                NON_AUTHENTICATED_SECURITY_TRANSACTION = :non_authenticated_security_transaction

                # Non-secure transaction: Use to identify an electronic commerce transaction that has no data protection.
                NON_SECURE_TRANSACTION = :non_secure_transaction

                # @!method self.values
                #   @return [Array<Symbol>]
              end

              # @see Increase::Models::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa#fleet
              class Fleet < Increase::Internal::Type::BaseModel
                # @!attribute driver_or_vehicle_identifier
                #   The driver or vehicle identifier entered at the terminal.
                #
                #   @return [String, nil]
                required :driver_or_vehicle_identifier, String, nil?: true

                # @!attribute non_fuel_product_codes
                #   The non-fuel products and services in the purchase, as reported by the merchant.
                #
                #   @return [Array<Symbol, Increase::Models::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode>, nil]
                required :non_fuel_product_codes,
                         -> {
                           Increase::Internal::Type::ArrayOf[enum: Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode]
                         },
                         nil?: true

                # @!attribute odometer_reading
                #   The odometer reading entered at the terminal.
                #
                #   @return [Integer, nil]
                required :odometer_reading, Integer, nil?: true

                # @!method initialize(driver_or_vehicle_identifier:, non_fuel_product_codes:, odometer_reading:)
                #   Fleet details reported by the merchant with the authorization request. The
                #   quantity and type of fuel are not known until fueling completes and are reported
                #   on the Card Fuel Confirmation and Card Settlement.
                #
                #   @param driver_or_vehicle_identifier [String, nil]
                #     The driver or vehicle identifier entered at the terminal.
                #
                #   @param non_fuel_product_codes [Array<Symbol, Increase::Models::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode>, nil]
                #     The non-fuel products and services in the purchase, as reported by the merchant.
                #
                #   @param odometer_reading [Integer, nil] The odometer reading entered at the terminal.

                module NonFuelProductCode
                  extend Increase::Internal::Type::Enum

                  # Motor oil
                  MOTOR_OIL = :motor_oil

                  # Oil change
                  OIL_CHANGE = :oil_change

                  # Engine service
                  ENGINE_SERVICE = :engine_service

                  # Transmission service
                  TRANSMISSION_SERVICE = :transmission_service

                  # Brake service
                  BRAKE_SERVICE = :brake_service

                  # Repairs
                  REPAIRS = :repairs

                  # Tires, batteries, and accessories
                  TIRES_BATTERIES_AND_ACCESSORIES = :tires_batteries_and_accessories

                  # Tires
                  TIRES = :tires

                  # Batteries
                  BATTERIES = :batteries

                  # Vehicle accessories
                  VEHICLE_ACCESSORIES = :vehicle_accessories

                  # Vehicle glass
                  VEHICLE_GLASS = :vehicle_glass

                  # Car wash
                  CAR_WASH = :car_wash

                  # De-icing
                  DE_ICING = :de_icing

                  # Auxiliary power unit or aircraft jump seat
                  AUXILIARY_POWER_UNIT_OR_AIRCRAFT_JUMP_SEAT = :auxiliary_power_unit_or_aircraft_jump_seat

                  # Hangar fee
                  HANGAR_FEE = :hangar_fee

                  # Landing fee
                  LANDING_FEE = :landing_fee

                  # Ramp fees
                  RAMP_FEES = :ramp_fees

                  # Call out fee
                  CALL_OUT_FEE = :call_out_fee

                  # Aircraft rental
                  AIRCRAFT_RENTAL = :aircraft_rental

                  # Instruction fee
                  INSTRUCTION_FEE = :instruction_fee

                  # Miscellaneous aviation products and services
                  MISCELLANEOUS_AVIATION_PRODUCTS_SERVICES = :miscellaneous_aviation_products_services

                  # Flight planning fees
                  FLIGHT_PLANNING_FEES = :flight_planning_fees

                  # Weather fees
                  WEATHER_FEES = :weather_fees

                  # Charter fee
                  CHARTER_FEE = :charter_fee

                  # Aircraft ground hauling
                  AIRCRAFT_GROUND_HAULING = :aircraft_ground_hauling

                  # Communication fee
                  COMMUNICATION_FEE = :communication_fee

                  # Aircraft cleaning
                  AIRCRAFT_CLEANING = :aircraft_cleaning

                  # Cargo handling
                  CARGO_HANDLING = :cargo_handling

                  # Aircraft accessories
                  AIRCRAFT_ACCESSORIES = :aircraft_accessories

                  # Avionics
                  AVIONICS = :avionics

                  # Aircraft maintenance
                  AIRCRAFT_MAINTENANCE = :aircraft_maintenance

                  # Aircraft fuel additive
                  AIRCRAFT_FUEL_ADDITIVE = :aircraft_fuel_additive

                  # Catering
                  CATERING = :catering

                  # General health and beauty care
                  GENERAL_HEALTH_BEAUTY_CARE = :general_health_beauty_care

                  # General grocery
                  GENERAL_GROCERY = :general_grocery

                  # Soda
                  SODA = :soda

                  # Alcoholic beer
                  BEER_ALCOHOLIC = :beer_alcoholic

                  # General dairy
                  GENERAL_DAIRY = :general_dairy

                  # Miscellaneous
                  MISCELLANEOUS = :miscellaneous

                  # Sales tax
                  SALES_TAX = :sales_tax

                  # Storage
                  STORAGE = :storage

                  # Aircraft ground power unit
                  AIRCRAFT_GROUND_POWER_UNIT = :aircraft_ground_power_unit

                  # Aircraft labor
                  AIRCRAFT_LABOR = :aircraft_labor

                  # Aircraft work order
                  AIRCRAFT_WORK_ORDER = :aircraft_work_order

                  # Aircraft service
                  AIRCRAFT_SERVICE = :aircraft_service

                  # Transportation
                  TRANSPORTATION = :transportation

                  # Flight plans and weather brief
                  FLIGHT_PLANS_WEATHER_BRIEF = :flight_plans_weather_brief

                  # Pilot supplies
                  PILOT_SUPPLIES = :pilot_supplies

                  # Aircraft parking fees
                  AIRCRAFT_PARKING_FEES = :aircraft_parking_fees

                  # Aircraft tie down fees
                  AIRCRAFT_TIE_DOWN_FEES = :aircraft_tie_down_fees

                  # Aircraft sanitation fees
                  AIRCRAFT_SANITATION_FEES = :aircraft_sanitation_fees

                  # Aircraft parts
                  AIRCRAFT_PARTS = :aircraft_parts

                  # Oxygen
                  OXYGEN = :oxygen

                  # De-fuel
                  DE_FUEL = :de_fuel

                  # Re-service
                  RE_SERVICE = :re_service

                  # Static dissipater additive
                  STATIC_DISSIPATER_ADDITIVE = :static_dissipater_additive

                  # Corrosion inhibitor
                  CORROSION_INHIBITOR = :corrosion_inhibitor

                  # Airport fees
                  AIRPORT_FEES = :airport_fees

                  # Overtime fees
                  OVERTIME_FEES = :overtime_fees

                  # IT bladder
                  IT_BLADDER = :it_bladder

                  # Ground equipment service fees
                  GROUND_EQUIPMENT_SERVICE_FEES = :ground_equipment_service_fees

                  # Secure fees
                  SECURE_FEES = :secure_fees

                  # Flow fee
                  FLOW_FEE = :flow_fee

                  # General automotive merchandise
                  GENERAL_AUTOMOTIVE_MERCHANDISE = :general_automotive_merchandise

                  # Oil filter
                  OIL_FILTER = :oil_filter

                  # Work order
                  WORK_ORDER = :work_order

                  # Antifreeze
                  ANTI_FREEZE = :anti_freeze

                  # Washer fluid
                  WASHER_FLUID = :washer_fluid

                  # Brake fluid
                  BRAKE_FLUID = :brake_fluid

                  # Federal excise tax on tires
                  FEDERAL_EXCISE_TAX_TIRES = :federal_excise_tax_tires

                  # Tire rotation
                  TIRE_ROTATION = :tire_rotation

                  # Lube
                  LUBE = :lube

                  # Inspection
                  INSPECTION = :inspection

                  # Labor
                  LABOR = :labor

                  # Towing
                  TOWING = :towing

                  # Road service
                  ROAD_SERVICE = :road_service

                  # Vehicle parts
                  VEHICLE_PARTS = :vehicle_parts

                  # Preventative maintenance
                  PREVENTATIVE_MAINTENANCE = :preventative_maintenance

                  # Air conditioning service
                  AIR_CONDITIONING_SERVICE = :air_conditioning_service

                  # Exhaust service
                  EXHAUST_SERVICE = :exhaust_service

                  # Body work
                  BODY_WORK = :body_work

                  # Synthetic oil
                  SYNTHETIC_OIL = :synthetic_oil

                  # Lamps
                  LAMPS = :lamps

                  # Wipers
                  WIPERS = :wipers

                  # Hoses
                  HOSES = :hoses

                  # Tire-related services, such as wheel balancing and valve stems
                  TIRE_RELATED_WHEEL_BALANCE_VALVE_STEM = :tire_related_wheel_balance_valve_stem

                  # Service package
                  SERVICE_PACKAGE = :service_package

                  # Vehicle parking
                  VEHICLE_PARKING = :vehicle_parking

                  # Truck tank cleaning
                  TRUCK_TANK_CLEANING = :truck_tank_cleaning

                  # Other lubricants
                  OTHER_LUBRICANTS = :other_lubricants

                  # Injected vehicle fuel additives or treatment
                  VEHICLE_FUEL_ADDITIVES_TREATMENT_INJECTED = :vehicle_fuel_additives_treatment_injected

                  # Vehicle rental
                  VEHICLE_RENTAL = :vehicle_rental

                  # Air filter
                  AIR_FILTER = :air_filter

                  # Vehicle preparation
                  VEHICLE_PREPARATION = :vehicle_preparation

                  # Fuel system
                  FUEL_SYSTEM = :fuel_system

                  # Miscellaneous vehicle products and services
                  MISCELLANEOUS_VEHICLE_PRODUCTS_SERVICES = :miscellaneous_vehicle_products_services

                  # General dispensed beverage
                  GENERAL_DISPENSED_BEVERAGE = :general_dispensed_beverage

                  # Hot dispensed beverages
                  HOT_DISPENSED_BEVERAGES = :hot_dispensed_beverages

                  # Cold dispensed beverages
                  COLD_DISPENSED_BEVERAGES = :cold_dispensed_beverages

                  # Frozen dispensed beverages
                  FROZEN_DISPENSED_BEVERAGES = :frozen_dispensed_beverages

                  # Other dispensed beverages
                  OTHER_DISPENSED_BEVERAGES = :other_dispensed_beverages

                  # General snacks
                  GENERAL_SNACKS = :general_snacks

                  # Salty snacks
                  SALTY_SNACKS = :salty_snacks

                  # Alternative snacks
                  ALTERNATIVE_SNACKS = :alternative_snacks

                  # Packaged sweet snacks
                  SWEET_SNACKS_PACKAGED = :sweet_snacks_packaged

                  # General candy
                  GENERAL_CANDY = :general_candy

                  # Fluid milk products
                  FLUID_MILK_PRODUCTS = :fluid_milk_products

                  # Packaged ice cream and novelties
                  PACKAGED_ICE_CREAM_NOVELTIES = :packaged_ice_cream_novelties

                  # Other dairy
                  OTHER_DAIRY = :other_dairy

                  # Edible groceries
                  GROCERIES_EDIBLE = :groceries_edible

                  # Non-edible groceries
                  GROCERIES_NON_EDIBLE = :groceries_non_edible

                  # Perishable groceries
                  GROCERIES_PERISHABLE = :groceries_perishable

                  # Packaged bread
                  BREAD_PACKAGED = :bread_packaged

                  # Frozen foods
                  FROZEN_FOODS = :frozen_foods

                  # General alcohol
                  GENERAL_ALCOHOL = :general_alcohol

                  # Non-alcoholic beer
                  BEER_NON_ALCOHOLIC = :beer_non_alcoholic

                  # Wine
                  WINE = :wine

                  # Liquor
                  LIQUOR = :liquor

                  # General deli
                  GENERAL_DELI = :general_deli

                  # Packaged sandwiches and deli products
                  PACKAGED_SANDWICHES_DELI_PRODUCTS = :packaged_sandwiches_deli_products

                  # Prepared foods
                  PREPARED_FOODS = :prepared_foods

                  # Deli items
                  DELI_ITEMS = :deli_items

                  # General food service
                  GENERAL_FOODSERVICE = :general_foodservice

                  # General lottery
                  GENERAL_LOTTERY = :general_lottery

                  # Instant lottery
                  LOTTERY_INSTANT = :lottery_instant

                  # Online lottery
                  LOTTERY_ONLINE = :lottery_online

                  # Other lottery
                  LOTTERY_OTHER = :lottery_other

                  # General money order
                  GENERAL_MONEY_ORDER = :general_money_order

                  # Vendor payment money order
                  MONEY_ORDER_VENDOR_PAYMENT = :money_order_vendor_payment

                  # Payroll check money order
                  MONEY_ORDER_PAYROLL_CHECK = :money_order_payroll_check

                  # Gift certificate money order
                  MONEY_ORDER_GIFT_CERTIFICATE = :money_order_gift_certificate

                  # Refund check money order
                  MONEY_ORDER_REFUND_CHECK = :money_order_refund_check

                  # Official check money order
                  MONEY_ORDER_OFFICIAL_CHECK = :money_order_official_check

                  # Rebate check money order
                  MONEY_ORDER_REBATE_CHECK = :money_order_rebate_check

                  # Dividend check money order
                  MONEY_ORDER_DIVIDEND_CHECK = :money_order_dividend_check

                  # Utility check money order
                  MONEY_ORDER_UTILITY_CHECK = :money_order_utility_check

                  # General store service
                  GENERAL_STORE_SERVICE = :general_store_service

                  # Home delivery
                  HOME_DELIVERY = :home_delivery

                  # Prepaid card purchase
                  PREPAID_CARDS_PURCHASE = :prepaid_cards_purchase

                  # Prepaid card activation or recharge
                  PREPAID_CARDS_ACTIVATION_RECHARGE = :prepaid_cards_activation_recharge

                  # Membership or loyalty
                  MEMBERSHIP_LOYALTY = :membership_loyalty

                  # General publications
                  GENERAL_PUBLICATIONS = :general_publications

                  # PIN activation of a prepaid card
                  PIN_ACTIVATE_PREPAID_CARD = :pin_activate_prepaid_card

                  # PIN return of a prepaid card
                  PIN_RETURN_PREPAID_CARD = :pin_return_prepaid_card

                  # Enable device or handset unlock
                  ENABLE_DEVICE_HANDSET_UNLOCK = :enable_device_handset_unlock

                  # Disable device or handset lock
                  DISABLE_DEVICE_HANDSET_LOCK = :disable_device_handset_lock

                  # Third-party prepaid card activation
                  THIRD_PARTY_PREPAID_CARD_ACTIVATE = :third_party_prepaid_card_activate

                  # Third-party prepaid card reload
                  THIRD_PARTY_PREPAID_CARD_RELOAD = :third_party_prepaid_card_reload

                  # Financial prepaid card activation
                  FINANCIAL_PREPAID_CARD_ACTIVATE = :financial_prepaid_card_activate

                  # Financial prepaid card reload
                  FINANCIAL_PREPAID_CARD_RELOAD = :financial_prepaid_card_reload

                  # Proprietary prepaid card activation
                  PROPRIETARY_PREPAID_CARD_ACTIVATE = :proprietary_prepaid_card_activate

                  # Proprietary prepaid card reload
                  PROPRIETARY_PREPAID_CARD_RELOAD = :proprietary_prepaid_card_reload

                  # General purpose card activation
                  GENERAL_PURPOSE_ACTIVATE = :general_purpose_activate

                  # General purpose card reload
                  GENERAL_PURPOSE_RELOAD = :general_purpose_reload

                  # Real-time recharge
                  REAL_TIME_RECHARGE = :real_time_recharge

                  # Wireless real-time recharge
                  WIRELESS_REAL_TIME_RECHARGE = :wireless_real_time_recharge

                  # Single payee bill pay
                  SINGLE_PAYEE_BILL_PAY = :single_payee_bill_pay

                  # Multiple payee bill pay
                  MULTIPLE_PAYEE_BILL_PAY = :multiple_payee_bill_pay

                  # Packaged diesel exhaust fluid
                  PACKAGED_DIESEL_EXHAUST_FLUID = :packaged_diesel_exhaust_fluid

                  # Packaged B99 biodiesel
                  PACKAGED_B99 = :packaged_b99

                  # Packaged B100 biodiesel
                  PACKAGED_B100 = :packaged_b100

                  # Packaged additive
                  PACKAGED_ADDITIVE = :packaged_additive

                  # Packaged kerosene
                  PACKAGED_KEROSENE = :packaged_kerosene

                  # Packaged propane
                  PACKAGED_PROPANE = :packaged_propane

                  # Miscellaneous packaged fuels
                  MISCELLANEOUS_PACKAGED_FUELS = :miscellaneous_packaged_fuels

                  # Marine service
                  MARINE_SERVICE = :marine_service

                  # Marine labor
                  MARINE_LABOR = :marine_labor

                  # Marine work order
                  MARINE_WORK_ORDER = :marine_work_order

                  # Launch fee
                  LAUNCH_FEE = :launch_fee

                  # Slip rental
                  SLIP_RENTAL = :slip_rental

                  # Miscellaneous marine products and services
                  MISCELLANEOUS_MARINE_PRODUCTS_SERVICES = :miscellaneous_marine_products_services

                  # Scales
                  SCALES = :scales

                  # Shower
                  SHOWER = :shower

                  # Tire repair
                  TIRE_REPAIR = :tire_repair

                  # Lodging
                  LODGING = :lodging

                  # Wash out
                  WASH_OUT = :wash_out

                  # Trailer wash
                  TRAILER_WASH = :trailer_wash

                  # Recreational vehicle dump fee
                  RECREATIONAL_VEHICLE_DUMP_FEE = :recreational_vehicle_dump_fee

                  # Electric vehicle charging fee
                  ELECTRIC_VEHICLE_CHARGING_FEE = :electric_vehicle_charging_fee

                  # Electric vehicle battery exchanges
                  ELECTRIC_VEHICLE_BATTERY_EXCHANGES = :electric_vehicle_battery_exchanges

                  # Toll payments
                  TOLL_PAYMENTS = :toll_payments

                  # Self service car wash
                  SELF_SERVICE_CAR_WASH = :self_service_car_wash

                  # Car care and detailing
                  CAR_CARE_DETAILING = :car_care_detailing

                  # Cannabidiol
                  CANNABIDIOL = :cannabidiol

                  # Discount
                  DISCOUNT = :discount

                  # Coupon
                  COUPON = :coupon

                  # Instant lottery pay out
                  LOTTERY_PAY_OUT_INSTANT = :lottery_pay_out_instant

                  # Online lottery pay out
                  LOTTERY_PAY_OUT_ONLINE = :lottery_pay_out_online

                  # Other lottery pay out
                  LOTTERY_PAY_OUT_OTHER = :lottery_pay_out_other

                  # Split tender
                  SPLIT_TENDER = :split_tender

                  # Tax discount or forgiven tax
                  TAX_DISCOUNT_FORGIVEN = :tax_discount_forgiven

                  # Local discount
                  LOCAL_DISCOUNT = :local_discount

                  # Point-of-sale loyalty reserved discount
                  POINT_OF_SALE_LOYALTY_RESERVED_DISCOUNT = :point_of_sale_loyalty_reserved_discount

                  # Bottle deposit refund
                  BOTTLE_DEPOSIT_REFUND = :bottle_deposit_refund

                  # Miscellaneous negative administrative item
                  MISCELLANEOUS_NEGATIVE_ADMINISTRATIVE = :miscellaneous_negative_administrative

                  # Tax
                  TAX = :tax

                  # Cash back
                  CASH_BACK = :cash_back

                  # Cash back fee
                  CASH_BACK_FEE = :cash_back_fee

                  # Fee
                  FEE = :fee

                  # Miscellaneous aviation tax
                  MISCELLANEOUS_AVIATION_TAX = :miscellaneous_aviation_tax

                  # Canadian Goods and Services Tax, Harmonized Sales Tax, or value-added tax
                  CANADIAN_GOODS_AND_SERVICES_TAX_OR_HARMONIZED_SALES_TAX_OR_VALUE_ADDED_TAX =
                    :canadian_goods_and_services_tax_or_harmonized_sales_tax_or_value_added_tax

                  # Canadian Provincial Sales Tax, Quebec Sales Tax, or value-added tax
                  CANADIAN_PROVINCIAL_SALES_TAX_OR_QUEBEC_SALES_TAX_OR_VALUE_ADDED_TAX =
                    :canadian_provincial_sales_tax_or_quebec_sales_tax_or_value_added_tax

                  # Canadian SWT rate
                  SWT_RATE_CANADIAN = :swt_rate_canadian

                  # Jet fuel federal excise tax
                  JET_FEDERAL_EXCISE_TAX = :jet_federal_excise_tax

                  # Aviation gasoline federal excise tax
                  AVIATION_GASOLINE_FEDERAL_EXCISE_TAX = :aviation_gasoline_federal_excise_tax

                  # Charity
                  CHARITY = :charity

                  # Gratuity
                  GRATUITY = :gratuity

                  # Bottle deposit
                  BOTTLE_DEPOSIT = :bottle_deposit

                  # Miscellaneous administrative item
                  MISCELLANEOUS_ADMINISTRATIVE = :miscellaneous_administrative

                  # General merchandise
                  GENERAL_MERCHANDISE = :general_merchandise

                  # General ice
                  GENERAL_ICE = :general_ice

                  # General tobacco
                  GENERAL_TOBACCO = :general_tobacco

                  # Cigarettes
                  CIGARETTES = :cigarettes

                  # Other tobacco
                  TOBACCO_OTHER = :tobacco_other

                  # General packaged beverage
                  GENERAL_PACKAGED_BEVERAGE = :general_packaged_beverage

                  # Non-alcoholic packaged beverages
                  PACKAGED_BEVERAGES_NON_ALCOHOLIC = :packaged_beverages_non_alcoholic

                  # Packaged juice
                  PACKAGED_JUICE = :packaged_juice

                  # Other packaged beverages
                  OTHER_PACKAGED_BEVERAGES = :other_packaged_beverages

                  # Unknown
                  UNKNOWN = :unknown

                  # @!method self.values
                  #   @return [Array<Symbol>]
                end
              end

              # The method used to enter the cardholder's primary account number and card
              # expiration date.
              #
              # @see Increase::Models::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa#point_of_service_entry_mode
              module PointOfServiceEntryMode
                extend Increase::Internal::Type::Enum

                # Unknown
                UNKNOWN = :unknown

                # Manual key entry
                MANUAL = :manual

                # Magnetic stripe read, without card verification value
                MAGNETIC_STRIPE_NO_CVV = :magnetic_stripe_no_cvv

                # Optical code
                OPTICAL_CODE = :optical_code

                # Contact chip card
                INTEGRATED_CIRCUIT_CARD = :integrated_circuit_card

                # Contactless read of chip card
                CONTACTLESS = :contactless

                # Transaction initiated using a credential that has previously been stored on file
                CREDENTIAL_ON_FILE = :credential_on_file

                # Magnetic stripe read
                MAGNETIC_STRIPE = :magnetic_stripe

                # Contactless read of magnetic stripe data
                CONTACTLESS_MAGNETIC_STRIPE = :contactless_magnetic_stripe

                # Contact chip card, without card verification value
                INTEGRATED_CIRCUIT_CARD_NO_CVV = :integrated_circuit_card_no_cvv

                # @!method self.values
                #   @return [Array<Symbol>]
              end

              # Only present when `actioner: network`. Describes why a card authorization was
              # approved or declined by Visa through stand-in processing.
              #
              # @see Increase::Models::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa#stand_in_processing_reason
              module StandInProcessingReason
                extend Increase::Internal::Type::Enum

                # Increase failed to process the authorization in a timely manner.
                ISSUER_ERROR = :issuer_error

                # The physical card read had an invalid CVV or dCVV.
                INVALID_PHYSICAL_CARD = :invalid_physical_card

                # The card's authorization request cryptogram was invalid. The cryptogram can be from a physical card or a Digital Wallet Token purchase.
                INVALID_CRYPTOGRAM = :invalid_cryptogram

                # The 3DS cardholder authentication verification value was invalid.
                INVALID_CARDHOLDER_AUTHENTICATION_VERIFICATION_VALUE =
                  :invalid_cardholder_authentication_verification_value

                # An internal Visa error occurred. Visa uses this reason code for certain expected occurrences as well, such as Application Transaction Counter (ATC) replays.
                INTERNAL_VISA_ERROR = :internal_visa_error

                # The merchant has enabled Visa's Transaction Advisory Service and requires further authentication to perform the transaction. In practice this is often utilized at fuel pumps to tell the cardholder to see the cashier.
                MERCHANT_TRANSACTION_ADVISORY_SERVICE_AUTHENTICATION_REQUIRED =
                  :merchant_transaction_advisory_service_authentication_required

                # The transaction was blocked by Visa's Payment Fraud Disruption service due to fraudulent Acquirer behavior, such as card testing.
                PAYMENT_FRAUD_DISRUPTION_ACQUIRER_BLOCK = :payment_fraud_disruption_acquirer_block

                # An unspecific reason for stand-in processing.
                OTHER = :other

                # @!method self.values
                #   @return [Array<Symbol>]
              end

              # The capability of the terminal being used to read the card. Shows whether a
              # terminal can e.g., accept chip cards or if it only supports magnetic stripe
              # reads. This reflects the highest capability of the terminal — for example, a
              # terminal that supports both chip and magnetic stripe will be identified as
              # chip-capable.
              #
              # @see Increase::Models::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa#terminal_entry_capability
              module TerminalEntryCapability
                extend Increase::Internal::Type::Enum

                # Unknown
                UNKNOWN = :unknown

                # No terminal was used for this transaction.
                TERMINAL_NOT_USED = :terminal_not_used

                # The terminal can only read magnetic stripes and does not have chip or contactless reading capability.
                MAGNETIC_STRIPE = :magnetic_stripe

                # The terminal can only read barcodes.
                BARCODE = :barcode

                # The terminal can only read cards via Optical Character Recognition.
                OPTICAL_CHARACTER_RECOGNITION = :optical_character_recognition

                # The terminal supports contact chip cards and can also read the magnetic stripe. If contact chip is supported, this value is used regardless of whether contactless is also supported.
                CHIP_OR_CONTACTLESS = :chip_or_contactless

                # The terminal supports contactless reads but does not support contact chip. Only used when the terminal lacks contact chip capability.
                CONTACTLESS_ONLY = :contactless_only

                # The terminal has no card reading capability.
                NO_CAPABILITY = :no_capability

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end
          end

          # @see Increase::Models::DeclinedTransaction::Source::CardDecline#network_identifiers
          class NetworkIdentifiers < Increase::Internal::Type::BaseModel
            # @!attribute authorization_identification_response
            #   The randomly generated 6-character Authorization Identification Response code
            #   sent back to the acquirer in an approved response.
            #
            #   @return [String, nil]
            required :authorization_identification_response, String, nil?: true

            # @!attribute retrieval_reference_number
            #   A life-cycle identifier used across e.g., an authorization and a reversal.
            #   Expected to be unique per acquirer within a window of time. For some card
            #   networks the retrieval reference number includes the trace counter.
            #
            #   @return [String, nil]
            required :retrieval_reference_number, String, nil?: true

            # @!attribute trace_number
            #   A counter used to verify an individual authorization. Expected to be unique per
            #   acquirer within a window of time.
            #
            #   @return [String, nil]
            required :trace_number, String, nil?: true

            # @!attribute transaction_id
            #   A globally unique transaction identifier provided by the card network, used
            #   across multiple life-cycle requests.
            #
            #   @return [String, nil]
            required :transaction_id, String, nil?: true

            # @!method initialize(authorization_identification_response:, retrieval_reference_number:, trace_number:, transaction_id:)
            #   Network-specific identifiers for a specific request or transaction.
            #
            #   @param authorization_identification_response [String, nil]
            #     The randomly generated 6-character Authorization Identification Response code
            #     sent back to the acquirer in an approved response.
            #
            #   @param retrieval_reference_number [String, nil]
            #     A life-cycle identifier used across e.g., an authorization and a reversal.
            #     Expected to be unique per acquirer within a window of time. For some card
            #     networks the retrieval reference number includes the trace counter.
            #
            #   @param trace_number [String, nil]
            #     A counter used to verify an individual authorization. Expected to be unique per
            #     acquirer within a window of time.
            #
            #   @param transaction_id [String, nil]
            #     A globally unique transaction identifier provided by the card network, used
            #     across multiple life-cycle requests.
          end

          # The processing category describes the intent behind the authorization, such as
          # whether it was used for bill payments or an automatic fuel dispenser.
          #
          # @see Increase::Models::DeclinedTransaction::Source::CardDecline#processing_category
          module ProcessingCategory
            extend Increase::Internal::Type::Enum

            # Account funding transactions are transactions used to e.g., fund an account or transfer funds between accounts.
            ACCOUNT_FUNDING = :account_funding

            # Automatic fuel dispenser authorizations occur when a card is used at a gas pump, prior to the actual transaction amount being known. They are followed by an advice message that updates the amount of the pending transaction.
            AUTOMATIC_FUEL_DISPENSER = :automatic_fuel_dispenser

            # A transaction used to pay a bill.
            BILL_PAYMENT = :bill_payment

            # Original credit transactions are used to send money to a cardholder.
            ORIGINAL_CREDIT = :original_credit

            # A regular purchase.
            PURCHASE = :purchase

            # Quasi-cash transactions represent purchases of items which may be convertible to cash.
            QUASI_CASH = :quasi_cash

            # A refund card authorization, sometimes referred to as a credit voucher authorization, where funds are credited to the cardholder.
            REFUND = :refund

            # Cash disbursement transactions are used to withdraw cash from an ATM or a point of sale.
            CASH_DISBURSEMENT = :cash_disbursement

            # Cash deposit transactions are used to deposit cash at an ATM or a point of sale.
            CASH_DEPOSIT = :cash_deposit

            # A balance inquiry transaction is used to check the balance of an account associated with a card.
            BALANCE_INQUIRY = :balance_inquiry

            # The processing category is unknown.
            UNKNOWN = :unknown

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # This is present if a specific decline reason was given in the real-time
          # decision.
          #
          # @see Increase::Models::DeclinedTransaction::Source::CardDecline#real_time_decision_reason
          module RealTimeDecisionReason
            extend Increase::Internal::Type::Enum

            # The cardholder does not have sufficient funds to cover the transaction. The merchant may attempt to process the transaction again.
            INSUFFICIENT_FUNDS = :insufficient_funds

            # This type of transaction is not allowed for this card. This transaction should not be retried.
            TRANSACTION_NEVER_ALLOWED = :transaction_never_allowed

            # The transaction amount exceeds the cardholder's approval limit. The merchant may attempt to process the transaction again.
            EXCEEDS_APPROVAL_LIMIT = :exceeds_approval_limit

            # The card has been temporarily disabled or not yet activated. The merchant may attempt to process the transaction again.
            CARD_TEMPORARILY_DISABLED = :card_temporarily_disabled

            # The transaction is suspected to be fraudulent. The merchant may attempt to process the transaction again.
            SUSPECTED_FRAUD = :suspected_fraud

            # Additional customer authentication is required to complete the transaction, such as 3DS.
            ADDITIONAL_CUSTOMER_AUTHENTICATION_REQUIRED = :additional_customer_authentication_required

            # The transaction was declined for another reason. The merchant may attempt to process the transaction again. This should be used sparingly.
            OTHER = :other

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # Why the transaction was declined.
          #
          # @see Increase::Models::DeclinedTransaction::Source::CardDecline#reason
          module Reason
            extend Increase::Internal::Type::Enum

            # The account has been closed.
            ACCOUNT_CLOSED = :account_closed

            # The Card was not active.
            CARD_NOT_ACTIVE = :card_not_active

            # The Card has been canceled.
            CARD_CANCELED = :card_canceled

            # The Physical Card was not active.
            PHYSICAL_CARD_NOT_ACTIVE = :physical_card_not_active

            # The account's entity was not active.
            ENTITY_NOT_ACTIVE = :entity_not_active

            # The account was inactive.
            GROUP_LOCKED = :group_locked

            # The Card's Account did not have a sufficient available balance.
            INSUFFICIENT_FUNDS = :insufficient_funds

            # The given CVV2 did not match the card's value.
            CVV2_MISMATCH = :cvv2_mismatch

            # The given PIN did not match the card's value.
            PIN_MISMATCH = :pin_mismatch

            # The given expiration date did not match the card's value. Only applies when a CVV2 is present.
            CARD_EXPIRATION_MISMATCH = :card_expiration_mismatch

            # The attempted card transaction is not allowed per Increase's terms.
            TRANSACTION_NOT_ALLOWED = :transaction_not_allowed

            # The transaction was blocked by a limit or an authorization control.
            BREACHES_LIMIT = :breaches_limit

            # Your application declined the transaction via webhook.
            WEBHOOK_DECLINED = :webhook_declined

            # Your application webhook did not respond without the required timeout.
            WEBHOOK_TIMED_OUT = :webhook_timed_out

            # Declined by stand-in processing.
            DECLINED_BY_STAND_IN_PROCESSING = :declined_by_stand_in_processing

            # The card read had an invalid CVV or dCVV.
            INVALID_PHYSICAL_CARD = :invalid_physical_card

            # The original card authorization for this incremental authorization does not exist.
            MISSING_ORIGINAL_AUTHORIZATION = :missing_original_authorization

            # The card's authorization request cryptogram was invalid. The cryptogram can be from a physical card or a Digital Wallet Token purchase.
            INVALID_CRYPTOGRAM = :invalid_cryptogram

            # The transaction was declined because the 3DS authentication failed.
            FAILED_3DS_AUTHENTICATION = :failed_3ds_authentication

            # The transaction was suspected to be used by a card tester to test for valid card numbers.
            SUSPECTED_CARD_TESTING = :suspected_card_testing

            # The transaction was suspected to be fraudulent. Please reach out to support@increase.com for more information.
            SUSPECTED_FRAUD = :suspected_fraud

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          class SchemeFee < Increase::Internal::Type::BaseModel
            # @!attribute amount
            #   The fee amount given as a string containing a decimal number.
            #
            #   @return [String]
            required :amount, String

            # @!attribute created_at
            #   The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) time at which the fee was
            #   created.
            #
            #   @return [Time]
            required :created_at, Time

            # @!attribute currency
            #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the fee's
            #   currency.
            #
            #   @return [Symbol, Increase::Models::DeclinedTransaction::Source::CardDecline::SchemeFee::Currency]
            required :currency, enum: -> { Increase::DeclinedTransaction::Source::CardDecline::SchemeFee::Currency }

            # @!attribute fee_type
            #   The type of fee being assessed.
            #
            #   @return [Symbol, Increase::Models::DeclinedTransaction::Source::CardDecline::SchemeFee::FeeType]
            required :fee_type, enum: -> { Increase::DeclinedTransaction::Source::CardDecline::SchemeFee::FeeType }

            # @!attribute fixed_component
            #   The fixed component of the fee, if applicable, given in major units of the fee
            #   amount.
            #
            #   @return [String, nil]
            required :fixed_component, String, nil?: true

            # @!attribute variable_rate
            #   The variable rate component of the fee, if applicable, given as a decimal (e.g.,
            #   0.015 for 1.5%).
            #
            #   @return [String, nil]
            required :variable_rate, String, nil?: true

            # @!method initialize(amount:, created_at:, currency:, fee_type:, fixed_component:, variable_rate:)
            #   @param amount [String] The fee amount given as a string containing a decimal number.
            #
            #   @param created_at [Time]
            #     The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) time at which the fee was
            #     created.
            #
            #   @param currency [Symbol, Increase::Models::DeclinedTransaction::Source::CardDecline::SchemeFee::Currency]
            #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the fee's
            #     currency.
            #
            #   @param fee_type [Symbol, Increase::Models::DeclinedTransaction::Source::CardDecline::SchemeFee::FeeType]
            #     The type of fee being assessed.
            #
            #   @param fixed_component [String, nil]
            #     The fixed component of the fee, if applicable, given in major units of the fee
            #     amount.
            #
            #   @param variable_rate [String, nil]
            #     The variable rate component of the fee, if applicable, given as a decimal (e.g.,
            #     0.015 for 1.5%).

            # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the fee's
            # currency.
            #
            # @see Increase::Models::DeclinedTransaction::Source::CardDecline::SchemeFee#currency
            module Currency
              extend Increase::Internal::Type::Enum

              # US Dollar (USD)
              USD = :USD

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # The type of fee being assessed.
            #
            # @see Increase::Models::DeclinedTransaction::Source::CardDecline::SchemeFee#fee_type
            module FeeType
              extend Increase::Internal::Type::Enum

              # International Service Assessment (ISA) single-currency is a fee assessed by the card network for cross-border transactions presented and settled in the same currency.
              VISA_INTERNATIONAL_SERVICE_ASSESSMENT_SINGLE_CURRENCY =
                :visa_international_service_assessment_single_currency

              # International Service Assessment (ISA) cross-currency is a fee assessed by the card network for cross-border transactions presented and settled in different currencies.
              VISA_INTERNATIONAL_SERVICE_ASSESSMENT_CROSS_CURRENCY =
                :visa_international_service_assessment_cross_currency

              # Activity and charges for Visa Settlement System processing for POS (Point-Of-Sale) authorization transactions. Authorization is the process of approving or declining the transaction amount specified. The fee is assessed to the Issuer.
              VISA_AUTHORIZATION_DOMESTIC_POINT_OF_SALE = :visa_authorization_domestic_point_of_sale

              # Activity and charges for Visa Settlement System processing for POS (Point-Of-Sale) International authorization transactions. Authorization is the process of approving or declining the transaction amount specified. The fee is assessed to the Issuer.
              VISA_AUTHORIZATION_INTERNATIONAL_POINT_OF_SALE = :visa_authorization_international_point_of_sale

              # Activity and charges for Visa Settlement System processing for Canada Region POS (Point-of-Sale) authorization transactions. Authorization is the process of approving or declining the transaction amount specified.
              VISA_AUTHORIZATION_CANADA_POINT_OF_SALE = :visa_authorization_canada_point_of_sale

              # Activity only for Visa Settlement System authorization processing of POS (Point-Of-Sale) reversal transactions. Authorization reversal represents a VSS message that undoes the complete or partial actions of a previous authorization request.
              VISA_AUTHORIZATION_REVERSAL_POINT_OF_SALE = :visa_authorization_reversal_point_of_sale

              # Activity only for Visa Settlement System authorization processing of POS (Point-Of-Sale) International reversal transactions. Authorization reversal represents a VSS message that undoes the complete or partial actions of a previous authorization request.
              VISA_AUTHORIZATION_REVERSAL_INTERNATIONAL_POINT_OF_SALE =
                :visa_authorization_reversal_international_point_of_sale

              # A per Address Verification Service (AVS) result fee. Applies to all usable AVS result codes.
              VISA_AUTHORIZATION_ADDRESS_VERIFICATION_SERVICE = :visa_authorization_address_verification_service

              # Advanced Authorization is a fraud detection tool that monitors and risk evaluates 100 percent of US VisaNet authorizations in real-time. Activity related to Purchase (includes Signature Authenticated Visa and PIN Authenticated Visa Debit (PAVD) transactions) and ATM transactions.
              VISA_ADVANCED_AUTHORIZATION = :visa_advanced_authorization

              # Issuer Transactions Visa represents a charge based on total actual monthly processing (Visa transactions only) through a VisaNet Access Point (VAP). Charges are assessed to the processor for each VisaNet Access Point.
              VISA_MESSAGE_TRANSMISSION = :visa_message_transmission

              # Activity, per inquiry, related to the domestic Issuer for Account Number Verification.
              VISA_ACCOUNT_VERIFICATION_DOMESTIC = :visa_account_verification_domestic

              # Activity, per inquiry, related to the international Issuer for Account Number Verification.
              VISA_ACCOUNT_VERIFICATION_INTERNATIONAL = :visa_account_verification_international

              # Activity, per inquiry, related to the US-Canada Issuer for Account Number Verification.
              VISA_ACCOUNT_VERIFICATION_CANADA = :visa_account_verification_canada

              # The Corporate Acceptance Fee is charged to issuers and is based on the monthly sales volume on Commercial and Government Debit, Prepaid, Credit, Charge, or Deferred Debit card transactions.
              VISA_CORPORATE_ACCEPTANCE_FEE = :visa_corporate_acceptance_fee

              # The Consumer Debit Acceptance Fee is charged to issuers and is based on the monthly sales volume of Consumer Debit or Prepaid card transactions. The cashback portion of a Debit and Prepaid card transaction is excluded from the sales volume calculation.
              VISA_CONSUMER_DEBIT_ACCEPTANCE_FEE = :visa_consumer_debit_acceptance_fee

              # The Business Acceptance Fee is charged to issuers and is based on the monthly sales volume on Business Debit, Prepaid, Credit, Charge, or Deferred Debit card transactions. The cashback portion is included in the sales volume calculation with the exception of a Debit and Prepaid card transactions.
              VISA_BUSINESS_DEBIT_ACCEPTANCE_FEE = :visa_business_debit_acceptance_fee

              # The Business Credit Acceptance Fee is charged to issuers and is based on the monthly sales volume on Business Credit card transactions.
              VISA_BUSINESS_CREDIT_ACCEPTANCE_FEE = :visa_business_credit_acceptance_fee

              # The Purchasing Card Acceptance Fee is charged to issuers and is based on the monthly sales volume on Commercial and Government Debit, Prepaid, Credit, Charge, or Deferred Debit card transactions.
              VISA_PURCHASING_ACCEPTANCE_FEE = :visa_purchasing_acceptance_fee

              # Activity and fees for the processing of a sales draft original for a purchase transaction.
              VISA_PURCHASE_DOMESTIC = :visa_purchase_domestic

              # Activity and fees for the processing of an international sales draft original for a purchase transaction.
              VISA_PURCHASE_INTERNATIONAL = :visa_purchase_international

              # Apple Pay Credit Product Token Purchase Original Transactions. This fee is billed by Visa on behalf of Apple Inc. for Apple Pay transactions.
              VISA_CREDIT_PURCHASE_TOKEN = :visa_credit_purchase_token

              # Apple Pay Debit Product Token Purchase Original Transactions. This fee is billed by Visa on behalf of Apple Inc. for Apple Pay transactions.
              VISA_DEBIT_PURCHASE_TOKEN = :visa_debit_purchase_token

              # A per transaction fee assessed for Base II financial draft - Issuer.
              VISA_CLEARING_TRANSMISSION = :visa_clearing_transmission

              # Issuer charge for Non-Financial OCT/AFT Authorization 0100 and Declined Financial OCT/AFT 0200 transactions.
              VISA_DIRECT_AUTHORIZATION = :visa_direct_authorization

              # Data processing charge for Visa Direct OCTs for all business application identifiers (BAIs) other than money transfer-bank initiated (BI). BASE II transactions.
              VISA_DIRECT_TRANSACTION_DOMESTIC = :visa_direct_transaction_domestic

              # Issuer card service fee for Commercial Credit cards.
              VISA_SERVICE_COMMERCIAL_CREDIT = :visa_service_commercial_credit

              # Issuer Advertising Service Fee for Commercial Credit cards.
              VISA_ADVERTISING_SERVICE_COMMERCIAL_CREDIT = :visa_advertising_service_commercial_credit

              # Issuer Community Growth Acceleration Program Fee.
              VISA_COMMUNITY_GROWTH_ACCELERATION_PROGRAM = :visa_community_growth_acceleration_program

              # Issuer Processing Guarantee for Commercial Credit cards.
              VISA_PROCESSING_GUARANTEE_COMMERCIAL_CREDIT = :visa_processing_guarantee_commercial_credit

              # Activity and fees for the processing of an original cash withdrawal at a domestic ATM.
              VISA_ATM_CASH_WITHDRAWAL_DOMESTIC = :visa_atm_cash_withdrawal_domestic

              # Activity and fees for the processing of an original cash withdrawal at an international ATM.
              VISA_ATM_CASH_WITHDRAWAL_INTERNATIONAL = :visa_atm_cash_withdrawal_international

              # Activity and fees for the processing of an original deposit at a domestic ATM.
              VISA_ATM_CASH_DEPOSIT_DOMESTIC = :visa_atm_cash_deposit_domestic

              # Pulse Switch Fee is a fee charged by the Pulse network for processing transactions on its network.
              PULSE_SWITCH_FEE = :pulse_switch_fee

              # Pulse Switch Fee Credit is a credit of the Pulse Switch Fee charged for an authorization that was subsequently reversed in full.
              PULSE_SWITCH_FEE_CREDIT = :pulse_switch_fee_credit

              # Pulse Tokenization Fee is a fee charged by the Pulse network for processing tokenized transactions on its network.
              PULSE_TOKENIZATION_FEE = :pulse_tokenization_fee

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # @see Increase::Models::DeclinedTransaction::Source::CardDecline#verification
          class Verification < Increase::Internal::Type::BaseModel
            # @!attribute card_verification_code
            #   Fields related to verification of the Card Verification Code, a 3-digit code on
            #   the back of the card.
            #
            #   @return [Increase::Models::DeclinedTransaction::Source::CardDecline::Verification::CardVerificationCode]
            required :card_verification_code,
                     -> { Increase::DeclinedTransaction::Source::CardDecline::Verification::CardVerificationCode }

            # @!attribute cardholder_address
            #   Cardholder address provided in the authorization request and the address on file
            #   we verified it against.
            #
            #   @return [Increase::Models::DeclinedTransaction::Source::CardDecline::Verification::CardholderAddress]
            required :cardholder_address,
                     -> { Increase::DeclinedTransaction::Source::CardDecline::Verification::CardholderAddress }

            # @!attribute cardholder_name
            #   Cardholder name provided in the authorization request.
            #
            #   @return [Increase::Models::DeclinedTransaction::Source::CardDecline::Verification::CardholderName, nil]
            required :cardholder_name,
                     -> { Increase::DeclinedTransaction::Source::CardDecline::Verification::CardholderName },
                     nil?: true

            # @!method initialize(card_verification_code:, cardholder_address:, cardholder_name:)
            #   Fields related to verification of cardholder-provided values.
            #
            #   @param card_verification_code [Increase::Models::DeclinedTransaction::Source::CardDecline::Verification::CardVerificationCode]
            #     Fields related to verification of the Card Verification Code, a 3-digit code on
            #     the back of the card.
            #
            #   @param cardholder_address [Increase::Models::DeclinedTransaction::Source::CardDecline::Verification::CardholderAddress]
            #     Cardholder address provided in the authorization request and the address on file
            #     we verified it against.
            #
            #   @param cardholder_name [Increase::Models::DeclinedTransaction::Source::CardDecline::Verification::CardholderName, nil]
            #     Cardholder name provided in the authorization request.

            # @see Increase::Models::DeclinedTransaction::Source::CardDecline::Verification#card_verification_code
            class CardVerificationCode < Increase::Internal::Type::BaseModel
              # @!attribute result
              #   The result of verifying the Card Verification Code.
              #
              #   @return [Symbol, Increase::Models::DeclinedTransaction::Source::CardDecline::Verification::CardVerificationCode::Result]
              required :result,
                       enum: -> { Increase::DeclinedTransaction::Source::CardDecline::Verification::CardVerificationCode::Result }

              # @!method initialize(result:)
              #   Fields related to verification of the Card Verification Code, a 3-digit code on
              #   the back of the card.
              #
              #   @param result [Symbol, Increase::Models::DeclinedTransaction::Source::CardDecline::Verification::CardVerificationCode::Result]
              #     The result of verifying the Card Verification Code.

              # The result of verifying the Card Verification Code.
              #
              # @see Increase::Models::DeclinedTransaction::Source::CardDecline::Verification::CardVerificationCode#result
              module Result
                extend Increase::Internal::Type::Enum

                # No card verification code was provided in the authorization request.
                NOT_CHECKED = :not_checked

                # The card verification code matched the one on file.
                MATCH = :match

                # The card verification code did not match the one on file.
                NO_MATCH = :no_match

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end

            # @see Increase::Models::DeclinedTransaction::Source::CardDecline::Verification#cardholder_address
            class CardholderAddress < Increase::Internal::Type::BaseModel
              # @!attribute actual_line1
              #   Line 1 of the address on file for the cardholder.
              #
              #   @return [String, nil]
              required :actual_line1, String, nil?: true

              # @!attribute actual_postal_code
              #   The postal code of the address on file for the cardholder.
              #
              #   @return [String, nil]
              required :actual_postal_code, String, nil?: true

              # @!attribute provided_line1
              #   The cardholder address line 1 provided for verification in the authorization
              #   request.
              #
              #   @return [String, nil]
              required :provided_line1, String, nil?: true

              # @!attribute provided_postal_code
              #   The postal code provided for verification in the authorization request.
              #
              #   @return [String, nil]
              required :provided_postal_code, String, nil?: true

              # @!attribute result
              #   The address verification result returned to the card network.
              #
              #   @return [Symbol, Increase::Models::DeclinedTransaction::Source::CardDecline::Verification::CardholderAddress::Result]
              required :result,
                       enum: -> { Increase::DeclinedTransaction::Source::CardDecline::Verification::CardholderAddress::Result }

              # @!method initialize(actual_line1:, actual_postal_code:, provided_line1:, provided_postal_code:, result:)
              #   Cardholder address provided in the authorization request and the address on file
              #   we verified it against.
              #
              #   @param actual_line1 [String, nil] Line 1 of the address on file for the cardholder.
              #
              #   @param actual_postal_code [String, nil] The postal code of the address on file for the cardholder.
              #
              #   @param provided_line1 [String, nil]
              #     The cardholder address line 1 provided for verification in the authorization
              #     request.
              #
              #   @param provided_postal_code [String, nil]
              #     The postal code provided for verification in the authorization request.
              #
              #   @param result [Symbol, Increase::Models::DeclinedTransaction::Source::CardDecline::Verification::CardholderAddress::Result]
              #     The address verification result returned to the card network.

              # The address verification result returned to the card network.
              #
              # @see Increase::Models::DeclinedTransaction::Source::CardDecline::Verification::CardholderAddress#result
              module Result
                extend Increase::Internal::Type::Enum

                # No address information was provided in the authorization request.
                NOT_CHECKED = :not_checked

                # Postal code matches, but the street address does not match or was not provided.
                POSTAL_CODE_MATCH_ADDRESS_NO_MATCH = :postal_code_match_address_no_match

                # Postal code does not match, but the street address matches or was not provided.
                POSTAL_CODE_NO_MATCH_ADDRESS_MATCH = :postal_code_no_match_address_match

                # Postal code and street address match.
                MATCH = :match

                # Postal code and street address do not match.
                NO_MATCH = :no_match

                # Postal code matches, but the street address was not verified. (deprecated)
                POSTAL_CODE_MATCH_ADDRESS_NOT_CHECKED = :postal_code_match_address_not_checked

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end

            # @see Increase::Models::DeclinedTransaction::Source::CardDecline::Verification#cardholder_name
            class CardholderName < Increase::Internal::Type::BaseModel
              # @!attribute provided_first_name
              #   The first name provided for verification in the authorization request.
              #
              #   @return [String, nil]
              required :provided_first_name, String, nil?: true

              # @!attribute provided_last_name
              #   The last name provided for verification in the authorization request.
              #
              #   @return [String, nil]
              required :provided_last_name, String, nil?: true

              # @!attribute provided_middle_name
              #   The middle name provided for verification in the authorization request.
              #
              #   @return [String, nil]
              required :provided_middle_name, String, nil?: true

              # @!method initialize(provided_first_name:, provided_last_name:, provided_middle_name:)
              #   Cardholder name provided in the authorization request.
              #
              #   @param provided_first_name [String, nil]
              #     The first name provided for verification in the authorization request.
              #
              #   @param provided_last_name [String, nil]
              #     The last name provided for verification in the authorization request.
              #
              #   @param provided_middle_name [String, nil]
              #     The middle name provided for verification in the authorization request.
            end
          end
        end

        # @see Increase::Models::DeclinedTransaction::Source#check_decline
        class CheckDecline < Increase::Internal::Type::BaseModel
          # @!attribute amount
          #   The declined amount in USD cents.
          #
          #   @return [Integer]
          required :amount, Integer

          # @!attribute auxiliary_on_us
          #   A computer-readable number printed on the MICR line of business checks, usually
          #   the check number. This is useful for positive pay checks, but can be unreliably
          #   transmitted by the bank of first deposit.
          #
          #   @return [String, nil]
          required :auxiliary_on_us, String, nil?: true

          # @!attribute back_image_file_id
          #   The identifier of the API File object containing an image of the back of the
          #   declined check.
          #
          #   @return [String, nil]
          required :back_image_file_id, String, nil?: true

          # @!attribute check_transfer_id
          #   The identifier of the Check Transfer object associated with this decline.
          #
          #   @return [String, nil]
          required :check_transfer_id, String, nil?: true

          # @!attribute checkbook_check_id
          #   The identifier of the Checkbook Check object associated with this decline.
          #
          #   @return [String, nil]
          required :checkbook_check_id, String, nil?: true

          # @!attribute front_image_file_id
          #   The identifier of the API File object containing an image of the front of the
          #   declined check.
          #
          #   @return [String, nil]
          required :front_image_file_id, String, nil?: true

          # @!attribute inbound_check_deposit_id
          #   The identifier of the Inbound Check Deposit object associated with this decline.
          #
          #   @return [String, nil]
          required :inbound_check_deposit_id, String, nil?: true

          # @!attribute reason
          #   Why the check was declined.
          #
          #   @return [Symbol, Increase::Models::DeclinedTransaction::Source::CheckDecline::Reason]
          required :reason, enum: -> { Increase::DeclinedTransaction::Source::CheckDecline::Reason }

          # @!method initialize(amount:, auxiliary_on_us:, back_image_file_id:, check_transfer_id:, checkbook_check_id:, front_image_file_id:, inbound_check_deposit_id:, reason:)
          #   A Check Decline object. This field will be present in the JSON response if and
          #   only if `category` is equal to `check_decline`.
          #
          #   @param amount [Integer] The declined amount in USD cents.
          #
          #   @param auxiliary_on_us [String, nil]
          #     A computer-readable number printed on the MICR line of business checks, usually
          #     the check number. This is useful for positive pay checks, but can be unreliably
          #     transmitted by the bank of first deposit.
          #
          #   @param back_image_file_id [String, nil]
          #     The identifier of the API File object containing an image of the back of the
          #     declined check.
          #
          #   @param check_transfer_id [String, nil]
          #     The identifier of the Check Transfer object associated with this decline.
          #
          #   @param checkbook_check_id [String, nil]
          #     The identifier of the Checkbook Check object associated with this decline.
          #
          #   @param front_image_file_id [String, nil]
          #     The identifier of the API File object containing an image of the front of the
          #     declined check.
          #
          #   @param inbound_check_deposit_id [String, nil]
          #     The identifier of the Inbound Check Deposit object associated with this decline.
          #
          #   @param reason [Symbol, Increase::Models::DeclinedTransaction::Source::CheckDecline::Reason]
          #     Why the check was declined.

          # Why the check was declined.
          #
          # @see Increase::Models::DeclinedTransaction::Source::CheckDecline#reason
          module Reason
            extend Increase::Internal::Type::Enum

            # The account number is disabled.
            ACH_ROUTE_DISABLED = :ach_route_disabled

            # The account number is canceled.
            ACH_ROUTE_CANCELED = :ach_route_canceled

            # The deposited check was altered or fictitious.
            ALTERED_OR_FICTITIOUS = :altered_or_fictitious

            # The transaction would cause a limit to be exceeded.
            BREACHES_LIMIT = :breaches_limit

            # The check was not endorsed by the payee.
            ENDORSEMENT_IRREGULAR = :endorsement_irregular

            # The account's entity is not active.
            ENTITY_NOT_ACTIVE = :entity_not_active

            # Your account is inactive.
            GROUP_LOCKED = :group_locked

            # Your account contains insufficient funds.
            INSUFFICIENT_FUNDS = :insufficient_funds

            # Stop payment requested for this check.
            STOP_PAYMENT_REQUESTED = :stop_payment_requested

            # The check was a duplicate deposit.
            DUPLICATE_PRESENTMENT = :duplicate_presentment

            # The check was not authorized.
            NOT_AUTHORIZED = :not_authorized

            # The amount the receiving bank is attempting to deposit does not match the amount on the check.
            AMOUNT_MISMATCH = :amount_mismatch

            # The check attempting to be deposited does not belong to Increase.
            NOT_OUR_ITEM = :not_our_item

            # The account number on the check does not exist at Increase.
            NO_ACCOUNT_NUMBER_FOUND = :no_account_number_found

            # The check is not readable. Please refer to the image.
            REFER_TO_IMAGE = :refer_to_image

            # The check cannot be processed. This is rare: please contact support.
            UNABLE_TO_PROCESS = :unable_to_process

            # The check image is unusable.
            UNUSABLE_IMAGE = :unusable_image

            # Your integration declined this check via the API.
            USER_INITIATED = :user_initiated

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # @see Increase::Models::DeclinedTransaction::Source#check_deposit_rejection
        class CheckDepositRejection < Increase::Internal::Type::BaseModel
          # @!attribute amount
          #   The rejected amount in the minor unit of check's currency. For dollars, for
          #   example, this is cents.
          #
          #   @return [Integer]
          required :amount, Integer

          # @!attribute check_deposit_id
          #   The identifier of the Check Deposit that was rejected.
          #
          #   @return [String]
          required :check_deposit_id, String

          # @!attribute currency
          #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the check's
          #   currency.
          #
          #   @return [Symbol, Increase::Models::DeclinedTransaction::Source::CheckDepositRejection::Currency]
          required :currency, enum: -> { Increase::DeclinedTransaction::Source::CheckDepositRejection::Currency }

          # @!attribute declined_transaction_id
          #   The identifier of the associated declined transaction.
          #
          #   @return [String]
          required :declined_transaction_id, String

          # @!attribute reason
          #   Why the check deposit was rejected.
          #
          #   @return [Symbol, Increase::Models::DeclinedTransaction::Source::CheckDepositRejection::Reason]
          required :reason, enum: -> { Increase::DeclinedTransaction::Source::CheckDepositRejection::Reason }

          # @!attribute rejected_at
          #   The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
          #   the check deposit was rejected.
          #
          #   @return [Time]
          required :rejected_at, Time

          # @!method initialize(amount:, check_deposit_id:, currency:, declined_transaction_id:, reason:, rejected_at:)
          #   A Check Deposit Rejection object. This field will be present in the JSON
          #   response if and only if `category` is equal to `check_deposit_rejection`.
          #
          #   @param amount [Integer]
          #     The rejected amount in the minor unit of check's currency. For dollars, for
          #     example, this is cents.
          #
          #   @param check_deposit_id [String] The identifier of the Check Deposit that was rejected.
          #
          #   @param currency [Symbol, Increase::Models::DeclinedTransaction::Source::CheckDepositRejection::Currency]
          #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the check's
          #     currency.
          #
          #   @param declined_transaction_id [String] The identifier of the associated declined transaction.
          #
          #   @param reason [Symbol, Increase::Models::DeclinedTransaction::Source::CheckDepositRejection::Reason]
          #     Why the check deposit was rejected.
          #
          #   @param rejected_at [Time]
          #     The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
          #     the check deposit was rejected.

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the check's
          # currency.
          #
          # @see Increase::Models::DeclinedTransaction::Source::CheckDepositRejection#currency
          module Currency
            extend Increase::Internal::Type::Enum

            # US Dollar (USD)
            USD = :USD

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # Why the check deposit was rejected.
          #
          # @see Increase::Models::DeclinedTransaction::Source::CheckDepositRejection#reason
          module Reason
            extend Increase::Internal::Type::Enum

            # The check's image is incomplete.
            INCOMPLETE_IMAGE = :incomplete_image

            # This is a duplicate check submission.
            DUPLICATE = :duplicate

            # This check has poor image quality.
            POOR_IMAGE_QUALITY = :poor_image_quality

            # The check was deposited with the incorrect amount.
            INCORRECT_AMOUNT = :incorrect_amount

            # The check is made out to someone other than the account holder.
            INCORRECT_RECIPIENT = :incorrect_recipient

            # This check was not eligible for mobile deposit.
            NOT_ELIGIBLE_FOR_MOBILE_DEPOSIT = :not_eligible_for_mobile_deposit

            # This check is missing at least one required field.
            MISSING_REQUIRED_DATA_ELEMENTS = :missing_required_data_elements

            # This check is suspected to be fraudulent.
            SUSPECTED_FRAUD = :suspected_fraud

            # This check's deposit window has expired.
            DEPOSIT_WINDOW_EXPIRED = :deposit_window_expired

            # The check was rejected at the user's request.
            REQUESTED_BY_USER = :requested_by_user

            # The check is not a U.S. domestic check and cannot be processed.
            INTERNATIONAL = :international

            # The check was rejected for an unknown reason.
            UNKNOWN = :unknown

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # @see Increase::Models::DeclinedTransaction::Source#inbound_fednow_transfer_decline
        class InboundFednowTransferDecline < Increase::Internal::Type::BaseModel
          # @!attribute reason
          #   Why the transfer was declined.
          #
          #   @return [Symbol, Increase::Models::DeclinedTransaction::Source::InboundFednowTransferDecline::Reason]
          required :reason, enum: -> { Increase::DeclinedTransaction::Source::InboundFednowTransferDecline::Reason }

          # @!attribute transfer_id
          #   The identifier of the FedNow Transfer that led to this declined transaction.
          #
          #   @return [String]
          required :transfer_id, String

          # @!method initialize(reason:, transfer_id:)
          #   An Inbound FedNow Transfer Decline object. This field will be present in the
          #   JSON response if and only if `category` is equal to
          #   `inbound_fednow_transfer_decline`.
          #
          #   @param reason [Symbol, Increase::Models::DeclinedTransaction::Source::InboundFednowTransferDecline::Reason]
          #     Why the transfer was declined.
          #
          #   @param transfer_id [String] The identifier of the FedNow Transfer that led to this declined transaction.

          # Why the transfer was declined.
          #
          # @see Increase::Models::DeclinedTransaction::Source::InboundFednowTransferDecline#reason
          module Reason
            extend Increase::Internal::Type::Enum

            # The account number is canceled.
            ACCOUNT_NUMBER_CANCELED = :account_number_canceled

            # The account number is disabled.
            ACCOUNT_NUMBER_DISABLED = :account_number_disabled

            # Your account is restricted.
            ACCOUNT_RESTRICTED = :account_restricted

            # Your account is inactive.
            GROUP_LOCKED = :group_locked

            # The account's entity is not active.
            ENTITY_NOT_ACTIVE = :entity_not_active

            # Your account is not enabled to receive FedNow transfers.
            FEDNOW_NOT_ENABLED = :fednow_not_enabled

            # The transaction is not allowed per Increase's terms.
            TRANSACTION_NOT_ALLOWED = :transaction_not_allowed

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # @see Increase::Models::DeclinedTransaction::Source#inbound_real_time_payments_transfer_decline
        class InboundRealTimePaymentsTransferDecline < Increase::Internal::Type::BaseModel
          # @!attribute amount
          #   The declined amount in the minor unit of the destination account currency. For
          #   dollars, for example, this is cents.
          #
          #   @return [Integer]
          required :amount, Integer

          # @!attribute creditor_name
          #   The name the sender of the transfer specified as the recipient of the transfer.
          #
          #   @return [String]
          required :creditor_name, String

          # @!attribute currency
          #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code of the declined
          #   transfer's currency. This will always be "USD" for a Real-Time Payments
          #   transfer.
          #
          #   @return [Symbol, Increase::Models::DeclinedTransaction::Source::InboundRealTimePaymentsTransferDecline::Currency]
          required :currency,
                   enum: -> { Increase::DeclinedTransaction::Source::InboundRealTimePaymentsTransferDecline::Currency }

          # @!attribute debtor_account_number
          #   The account number of the account that sent the transfer.
          #
          #   @return [String]
          required :debtor_account_number, String

          # @!attribute debtor_name
          #   The name provided by the sender of the transfer.
          #
          #   @return [String]
          required :debtor_name, String

          # @!attribute debtor_routing_number
          #   The routing number of the account that sent the transfer.
          #
          #   @return [String]
          required :debtor_routing_number, String

          # @!attribute reason
          #   Why the transfer was declined.
          #
          #   @return [Symbol, Increase::Models::DeclinedTransaction::Source::InboundRealTimePaymentsTransferDecline::Reason]
          required :reason,
                   enum: -> { Increase::DeclinedTransaction::Source::InboundRealTimePaymentsTransferDecline::Reason }

          # @!attribute transaction_identification
          #   The Real-Time Payments network identification of the declined transfer.
          #
          #   @return [String]
          required :transaction_identification, String

          # @!attribute transfer_id
          #   The identifier of the Real-Time Payments Transfer that led to this Transaction.
          #
          #   @return [String]
          required :transfer_id, String

          # @!attribute unstructured_remittance_information
          #   Additional information included with the transfer.
          #
          #   @return [String, nil]
          required :unstructured_remittance_information, String, nil?: true

          # @!method initialize(amount:, creditor_name:, currency:, debtor_account_number:, debtor_name:, debtor_routing_number:, reason:, transaction_identification:, transfer_id:, unstructured_remittance_information:)
          #   An Inbound Real-Time Payments Transfer Decline object. This field will be
          #   present in the JSON response if and only if `category` is equal to
          #   `inbound_real_time_payments_transfer_decline`.
          #
          #   @param amount [Integer]
          #     The declined amount in the minor unit of the destination account currency. For
          #     dollars, for example, this is cents.
          #
          #   @param creditor_name [String]
          #     The name the sender of the transfer specified as the recipient of the transfer.
          #
          #   @param currency [Symbol, Increase::Models::DeclinedTransaction::Source::InboundRealTimePaymentsTransferDecline::Currency]
          #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code of the declined
          #     transfer's currency. This will always be "USD" for a Real-Time Payments
          #     transfer.
          #
          #   @param debtor_account_number [String] The account number of the account that sent the transfer.
          #
          #   @param debtor_name [String] The name provided by the sender of the transfer.
          #
          #   @param debtor_routing_number [String] The routing number of the account that sent the transfer.
          #
          #   @param reason [Symbol, Increase::Models::DeclinedTransaction::Source::InboundRealTimePaymentsTransferDecline::Reason]
          #     Why the transfer was declined.
          #
          #   @param transaction_identification [String]
          #     The Real-Time Payments network identification of the declined transfer.
          #
          #   @param transfer_id [String]
          #     The identifier of the Real-Time Payments Transfer that led to this Transaction.
          #
          #   @param unstructured_remittance_information [String, nil]
          #     Additional information included with the transfer.

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code of the declined
          # transfer's currency. This will always be "USD" for a Real-Time Payments
          # transfer.
          #
          # @see Increase::Models::DeclinedTransaction::Source::InboundRealTimePaymentsTransferDecline#currency
          module Currency
            extend Increase::Internal::Type::Enum

            # US Dollar (USD)
            USD = :USD

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # Why the transfer was declined.
          #
          # @see Increase::Models::DeclinedTransaction::Source::InboundRealTimePaymentsTransferDecline#reason
          module Reason
            extend Increase::Internal::Type::Enum

            # The account number is canceled.
            ACCOUNT_NUMBER_CANCELED = :account_number_canceled

            # The account number is disabled.
            ACCOUNT_NUMBER_DISABLED = :account_number_disabled

            # Your account is restricted.
            ACCOUNT_RESTRICTED = :account_restricted

            # Your account is inactive.
            GROUP_LOCKED = :group_locked

            # The account's entity is not active.
            ENTITY_NOT_ACTIVE = :entity_not_active

            # Your account is not enabled to receive Real-Time Payments transfers.
            REAL_TIME_PAYMENTS_NOT_ENABLED = :real_time_payments_not_enabled

            # The transaction is not allowed per Increase's terms.
            TRANSACTION_NOT_ALLOWED = :transaction_not_allowed

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # @see Increase::Models::DeclinedTransaction::Source#other
        class Other < Increase::Internal::Type::BaseModel
          # @!method initialize
          #   If the category of this object is equal to `other`, this field will contain an
          #   empty object, otherwise it will contain null.
        end

        # @see Increase::Models::DeclinedTransaction::Source#wire_decline
        class WireDecline < Increase::Internal::Type::BaseModel
          # @!attribute inbound_wire_transfer_id
          #   The identifier of the Inbound Wire Transfer that was declined.
          #
          #   @return [String]
          required :inbound_wire_transfer_id, String

          # @!attribute reason
          #   Why the wire transfer was declined.
          #
          #   @return [Symbol, Increase::Models::DeclinedTransaction::Source::WireDecline::Reason]
          required :reason, enum: -> { Increase::DeclinedTransaction::Source::WireDecline::Reason }

          # @!method initialize(inbound_wire_transfer_id:, reason:)
          #   A Wire Decline object. This field will be present in the JSON response if and
          #   only if `category` is equal to `wire_decline`.
          #
          #   @param inbound_wire_transfer_id [String] The identifier of the Inbound Wire Transfer that was declined.
          #
          #   @param reason [Symbol, Increase::Models::DeclinedTransaction::Source::WireDecline::Reason]
          #     Why the wire transfer was declined.

          # Why the wire transfer was declined.
          #
          # @see Increase::Models::DeclinedTransaction::Source::WireDecline#reason
          module Reason
            extend Increase::Internal::Type::Enum

            # The account number is canceled.
            ACCOUNT_NUMBER_CANCELED = :account_number_canceled

            # The account number is disabled.
            ACCOUNT_NUMBER_DISABLED = :account_number_disabled

            # The account's entity is not active.
            ENTITY_NOT_ACTIVE = :entity_not_active

            # Your account is inactive.
            GROUP_LOCKED = :group_locked

            # The beneficiary account number does not exist.
            NO_ACCOUNT_NUMBER = :no_account_number

            # The transaction is not allowed per Increase's terms.
            TRANSACTION_NOT_ALLOWED = :transaction_not_allowed

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end
      end

      # A constant representing the object's type. For this resource it will always be
      # `declined_transaction`.
      #
      # @see Increase::Models::DeclinedTransaction#type
      module Type
        extend Increase::Internal::Type::Enum

        DECLINED_TRANSACTION = :declined_transaction

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
