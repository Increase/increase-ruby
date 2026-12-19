# frozen_string_literal: true

module Increase
  module Models
    # @see Increase::Resources::PendingTransactions#create
    class PendingTransaction < Increase::Internal::Type::BaseModel
      # @!attribute id
      #   The Pending Transaction identifier.
      #
      #   @return [String]
      required :id, String

      # @!attribute account_id
      #   The identifier for the account this Pending Transaction belongs to.
      #
      #   @return [String]
      required :account_id, String

      # @!attribute amount
      #   The Pending Transaction amount in the minor unit of its currency. For dollars,
      #   for example, this is cents. For a card authorization this is the amount still
      #   held: it decreases when the merchant reverses or partially settles the
      #   authorization. The amount that settled is available on the resulting Transaction
      #   and on the Card Payment's `state.settled_amount`.
      #
      #   @return [Integer]
      required :amount, Integer

      # @!attribute completed_at
      #   The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date on which the Pending
      #   Transaction was completed.
      #
      #   @return [Time, nil]
      required :completed_at, Time, nil?: true

      # @!attribute created_at
      #   The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date on which the Pending
      #   Transaction occurred.
      #
      #   @return [Time]
      required :created_at, Time

      # @!attribute currency
      #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the Pending
      #   Transaction's currency. This will match the currency on the Pending
      #   Transaction's Account.
      #
      #   @return [Symbol, Increase::Models::PendingTransaction::Currency]
      required :currency, enum: -> { Increase::PendingTransaction::Currency }

      # @!attribute description
      #   For a Pending Transaction related to a transfer, this is the description you
      #   provide. For a Pending Transaction related to a payment, this is the description
      #   the vendor provides.
      #
      #   @return [String]
      required :description, String

      # @!attribute held_amount
      #   The amount that this Pending Transaction decrements the available balance of its
      #   Account. This is usually the same as `amount`, but will differ if the amount is
      #   positive.
      #
      #   @return [Integer]
      required :held_amount, Integer

      # @!attribute route_id
      #   The identifier for the route this Pending Transaction came through. Routes are
      #   things like cards and ACH details.
      #
      #   @return [String, nil]
      required :route_id, String, nil?: true

      # @!attribute route_type
      #   The type of the route this Pending Transaction came through.
      #
      #   @return [Symbol, Increase::Models::PendingTransaction::RouteType, nil]
      required :route_type, enum: -> { Increase::PendingTransaction::RouteType }, nil?: true

      # @!attribute source
      #   This is an object giving more details on the network-level event that caused the
      #   Pending Transaction. For example, for a card transaction this lists the
      #   merchant's industry and location.
      #
      #   @return [Increase::Models::PendingTransaction::Source]
      required :source, -> { Increase::PendingTransaction::Source }

      # @!attribute status
      #   Whether the Pending Transaction has been confirmed and has an associated
      #   Transaction.
      #
      #   @return [Symbol, Increase::Models::PendingTransaction::Status]
      required :status, enum: -> { Increase::PendingTransaction::Status }

      # @!attribute type
      #   A constant representing the object's type. For this resource it will always be
      #   `pending_transaction`.
      #
      #   @return [Symbol, Increase::Models::PendingTransaction::Type]
      required :type, enum: -> { Increase::PendingTransaction::Type }

      # @!method initialize(id:, account_id:, amount:, completed_at:, created_at:, currency:, description:, held_amount:, route_id:, route_type:, source:, status:, type:)
      #   Pending Transactions are potential future additions and removals of money from
      #   your bank account. They impact your available balance, but not your current
      #   balance. To learn more, see
      #   [Transactions and Transfers](/documentation/transactions-transfers).
      #
      #   @param id [String] The Pending Transaction identifier.
      #
      #   @param account_id [String] The identifier for the account this Pending Transaction belongs to.
      #
      #   @param amount [Integer]
      #     The Pending Transaction amount in the minor unit of its currency. For dollars,
      #     for example, this is cents. For a card authorization this is the amount still
      #     held: it decreases when the merchant reverses or partially settles the
      #     authorization. The amount that settled is available on the resulting Transaction
      #     and on the Card Payment's `state.settled_amount`.
      #
      #   @param completed_at [Time, nil]
      #     The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date on which the Pending
      #     Transaction was completed.
      #
      #   @param created_at [Time]
      #     The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date on which the Pending
      #     Transaction occurred.
      #
      #   @param currency [Symbol, Increase::Models::PendingTransaction::Currency]
      #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the Pending
      #     Transaction's currency. This will match the currency on the Pending
      #     Transaction's Account.
      #
      #   @param description [String]
      #     For a Pending Transaction related to a transfer, this is the description you
      #     provide. For a Pending Transaction related to a payment, this is the description
      #     the vendor provides.
      #
      #   @param held_amount [Integer]
      #     The amount that this Pending Transaction decrements the available balance of its
      #     Account. This is usually the same as `amount`, but will differ if the amount is
      #     positive.
      #
      #   @param route_id [String, nil]
      #     The identifier for the route this Pending Transaction came through. Routes are
      #     things like cards and ACH details.
      #
      #   @param route_type [Symbol, Increase::Models::PendingTransaction::RouteType, nil]
      #     The type of the route this Pending Transaction came through.
      #
      #   @param source [Increase::Models::PendingTransaction::Source]
      #     This is an object giving more details on the network-level event that caused the
      #     Pending Transaction. For example, for a card transaction this lists the
      #     merchant's industry and location.
      #
      #   @param status [Symbol, Increase::Models::PendingTransaction::Status]
      #     Whether the Pending Transaction has been confirmed and has an associated
      #     Transaction.
      #
      #   @param type [Symbol, Increase::Models::PendingTransaction::Type]
      #     A constant representing the object's type. For this resource it will always be
      #     `pending_transaction`.

      # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the Pending
      # Transaction's currency. This will match the currency on the Pending
      # Transaction's Account.
      #
      # @see Increase::Models::PendingTransaction#currency
      module Currency
        extend Increase::Internal::Type::Enum

        # US Dollar (USD)
        USD = :USD

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # The type of the route this Pending Transaction came through.
      #
      # @see Increase::Models::PendingTransaction#route_type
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

      # @see Increase::Models::PendingTransaction#source
      class Source < Increase::Internal::Type::BaseModel
        # @!attribute category
        #   The type of the resource. We may add additional possible values for this enum
        #   over time; your application should be able to handle such additions gracefully.
        #
        #   @return [Symbol, Increase::Models::PendingTransaction::Source::Category]
        required :category, enum: -> { Increase::PendingTransaction::Source::Category }

        # @!attribute account_transfer_instruction
        #   An Account Transfer Instruction object. This field will be present in the JSON
        #   response if and only if `category` is equal to `account_transfer_instruction`.
        #
        #   @return [Increase::Models::PendingTransaction::Source::AccountTransferInstruction, nil]
        optional :account_transfer_instruction,
                 -> { Increase::PendingTransaction::Source::AccountTransferInstruction },
                 nil?: true

        # @!attribute ach_transfer_instruction
        #   An ACH Transfer Instruction object. This field will be present in the JSON
        #   response if and only if `category` is equal to `ach_transfer_instruction`.
        #
        #   @return [Increase::Models::PendingTransaction::Source::ACHTransferInstruction, nil]
        optional :ach_transfer_instruction,
                 -> { Increase::PendingTransaction::Source::ACHTransferInstruction },
                 nil?: true

        # @!attribute blockchain_offramp_transfer
        #   A Blockchain Off-Ramp Transfer object. This field will be present in the JSON
        #   response if and only if `category` is equal to `blockchain_offramp_transfer`.
        #   Blockchain Off-Ramp Transfers move funds from a Blockchain Address to an
        #   Account. They're automatically created when funds land in a Blockchain Address.
        #
        #   @return [Increase::Models::PendingTransaction::Source::BlockchainOfframpTransfer, nil]
        optional :blockchain_offramp_transfer,
                 -> { Increase::PendingTransaction::Source::BlockchainOfframpTransfer },
                 nil?: true

        # @!attribute blockchain_onramp_transfer_instruction
        #   A Blockchain On-Ramp Transfer Instruction object. This field will be present in
        #   the JSON response if and only if `category` is equal to
        #   `blockchain_onramp_transfer_instruction`.
        #
        #   @return [Increase::Models::PendingTransaction::Source::BlockchainOnrampTransferInstruction, nil]
        optional :blockchain_onramp_transfer_instruction,
                 -> { Increase::PendingTransaction::Source::BlockchainOnrampTransferInstruction },
                 nil?: true

        # @!attribute card_authorization
        #   A Card Authorization object. This field will be present in the JSON response if
        #   and only if `category` is equal to `card_authorization`. Card Authorizations are
        #   temporary holds placed on a customer's funds with the intent to later clear a
        #   transaction.
        #
        #   @return [Increase::Models::PendingTransaction::Source::CardAuthorization, nil]
        optional :card_authorization,
                 -> {
                   Increase::PendingTransaction::Source::CardAuthorization
                 },
                 nil?: true

        # @!attribute card_push_transfer_instruction
        #   A Card Push Transfer Instruction object. This field will be present in the JSON
        #   response if and only if `category` is equal to `card_push_transfer_instruction`.
        #
        #   @return [Increase::Models::PendingTransaction::Source::CardPushTransferInstruction, nil]
        optional :card_push_transfer_instruction,
                 -> { Increase::PendingTransaction::Source::CardPushTransferInstruction },
                 nil?: true

        # @!attribute check_deposit_instruction
        #   A Check Deposit Instruction object. This field will be present in the JSON
        #   response if and only if `category` is equal to `check_deposit_instruction`.
        #
        #   @return [Increase::Models::PendingTransaction::Source::CheckDepositInstruction, nil]
        optional :check_deposit_instruction,
                 -> { Increase::PendingTransaction::Source::CheckDepositInstruction },
                 nil?: true

        # @!attribute check_transfer_instruction
        #   A Check Transfer Instruction object. This field will be present in the JSON
        #   response if and only if `category` is equal to `check_transfer_instruction`.
        #
        #   @return [Increase::Models::PendingTransaction::Source::CheckTransferInstruction, nil]
        optional :check_transfer_instruction,
                 -> { Increase::PendingTransaction::Source::CheckTransferInstruction },
                 nil?: true

        # @!attribute fednow_transfer_instruction
        #   A FedNow Transfer Instruction object. This field will be present in the JSON
        #   response if and only if `category` is equal to `fednow_transfer_instruction`.
        #
        #   @return [Increase::Models::PendingTransaction::Source::FednowTransferInstruction, nil]
        optional :fednow_transfer_instruction,
                 -> { Increase::PendingTransaction::Source::FednowTransferInstruction },
                 nil?: true

        # @!attribute inbound_fednow_transfer_return
        #   An Inbound FedNow Transfer Return object. This field will be present in the JSON
        #   response if and only if `category` is equal to `inbound_fednow_transfer_return`.
        #   An Inbound FedNow Transfer Return is created when Increase has received a FedNow
        #   transfer and the User requests that it be returned.
        #
        #   @return [Increase::Models::PendingTransaction::Source::InboundFednowTransferReturn, nil]
        optional :inbound_fednow_transfer_return,
                 -> { Increase::PendingTransaction::Source::InboundFednowTransferReturn },
                 nil?: true

        # @!attribute inbound_funds_hold
        #   An Inbound Funds Hold object. This field will be present in the JSON response if
        #   and only if `category` is equal to `inbound_funds_hold`. We hold funds for
        #   certain transaction types to account for return windows where funds might still
        #   be clawed back by the sending institution.
        #
        #   @return [Increase::Models::PendingTransaction::Source::InboundFundsHold, nil]
        optional :inbound_funds_hold,
                 -> {
                   Increase::PendingTransaction::Source::InboundFundsHold
                 },
                 nil?: true

        # @!attribute inbound_wire_transfer_reversal
        #   An Inbound Wire Transfer Reversal object. This field will be present in the JSON
        #   response if and only if `category` is equal to `inbound_wire_transfer_reversal`.
        #   An Inbound Wire Transfer Reversal is created when Increase has received a wire
        #   and the User requests that it be reversed.
        #
        #   @return [Increase::Models::PendingTransaction::Source::InboundWireTransferReversal, nil]
        optional :inbound_wire_transfer_reversal,
                 -> { Increase::PendingTransaction::Source::InboundWireTransferReversal },
                 nil?: true

        # @!attribute other
        #   If the category of this object is equal to `other`, this field will contain an
        #   empty object, otherwise it will contain null.
        #
        #   @return [Increase::Models::PendingTransaction::Source::Other, nil]
        optional :other, -> { Increase::PendingTransaction::Source::Other }, nil?: true

        # @!attribute real_time_payments_transfer_instruction
        #   A Real-Time Payments Transfer Instruction object. This field will be present in
        #   the JSON response if and only if `category` is equal to
        #   `real_time_payments_transfer_instruction`.
        #
        #   @return [Increase::Models::PendingTransaction::Source::RealTimePaymentsTransferInstruction, nil]
        optional :real_time_payments_transfer_instruction,
                 -> { Increase::PendingTransaction::Source::RealTimePaymentsTransferInstruction },
                 nil?: true

        # @!attribute sepa_instant_transfer_instruction
        #   A SEPA Instant Transfer Instruction object. This field will be present in the
        #   JSON response if and only if `category` is equal to
        #   `sepa_instant_transfer_instruction`.
        #
        #   @return [Increase::Models::PendingTransaction::Source::SepaInstantTransferInstruction, nil]
        optional :sepa_instant_transfer_instruction,
                 -> { Increase::PendingTransaction::Source::SepaInstantTransferInstruction },
                 nil?: true

        # @!attribute swift_transfer_instruction
        #   A Swift Transfer Instruction object. This field will be present in the JSON
        #   response if and only if `category` is equal to `swift_transfer_instruction`.
        #
        #   @return [Increase::Models::PendingTransaction::Source::SwiftTransferInstruction, nil]
        optional :swift_transfer_instruction,
                 -> { Increase::PendingTransaction::Source::SwiftTransferInstruction },
                 nil?: true

        # @!attribute uk_faster_payment_system_transfer_instruction
        #   An UK Faster Payment System Transfer Instruction object. This field will be
        #   present in the JSON response if and only if `category` is equal to
        #   `uk_faster_payment_system_transfer_instruction`.
        #
        #   @return [Increase::Models::PendingTransaction::Source::UkFasterPaymentSystemTransferInstruction, nil]
        optional :uk_faster_payment_system_transfer_instruction,
                 -> { Increase::PendingTransaction::Source::UkFasterPaymentSystemTransferInstruction },
                 nil?: true

        # @!attribute user_initiated_hold
        #   An User Initiated Hold object. This field will be present in the JSON response
        #   if and only if `category` is equal to `user_initiated_hold`. Created when a user
        #   initiates a hold on funds in their account.
        #
        #   @return [Hash{Symbol=>Object}, nil]
        optional :user_initiated_hold,
                 Increase::Internal::Type::HashOf[Increase::Internal::Type::Unknown],
                 nil?: true

        # @!attribute wire_transfer_instruction
        #   A Wire Transfer Instruction object. This field will be present in the JSON
        #   response if and only if `category` is equal to `wire_transfer_instruction`.
        #
        #   @return [Increase::Models::PendingTransaction::Source::WireTransferInstruction, nil]
        optional :wire_transfer_instruction,
                 -> { Increase::PendingTransaction::Source::WireTransferInstruction },
                 nil?: true

        # @!method initialize(category:, account_transfer_instruction: nil, ach_transfer_instruction: nil, blockchain_offramp_transfer: nil, blockchain_onramp_transfer_instruction: nil, card_authorization: nil, card_push_transfer_instruction: nil, check_deposit_instruction: nil, check_transfer_instruction: nil, fednow_transfer_instruction: nil, inbound_fednow_transfer_return: nil, inbound_funds_hold: nil, inbound_wire_transfer_reversal: nil, other: nil, real_time_payments_transfer_instruction: nil, sepa_instant_transfer_instruction: nil, swift_transfer_instruction: nil, uk_faster_payment_system_transfer_instruction: nil, user_initiated_hold: nil, wire_transfer_instruction: nil)
        #   This is an object giving more details on the network-level event that caused the
        #   Pending Transaction. For example, for a card transaction this lists the
        #   merchant's industry and location.
        #
        #   @param category [Symbol, Increase::Models::PendingTransaction::Source::Category]
        #     The type of the resource. We may add additional possible values for this enum
        #     over time; your application should be able to handle such additions gracefully.
        #
        #   @param account_transfer_instruction [Increase::Models::PendingTransaction::Source::AccountTransferInstruction, nil]
        #     An Account Transfer Instruction object. This field will be present in the JSON
        #     response if and only if `category` is equal to `account_transfer_instruction`.
        #
        #   @param ach_transfer_instruction [Increase::Models::PendingTransaction::Source::ACHTransferInstruction, nil]
        #     An ACH Transfer Instruction object. This field will be present in the JSON
        #     response if and only if `category` is equal to `ach_transfer_instruction`.
        #
        #   @param blockchain_offramp_transfer [Increase::Models::PendingTransaction::Source::BlockchainOfframpTransfer, nil]
        #     A Blockchain Off-Ramp Transfer object. This field will be present in the JSON
        #     response if and only if `category` is equal to `blockchain_offramp_transfer`.
        #     Blockchain Off-Ramp Transfers move funds from a Blockchain Address to an
        #     Account. They're automatically created when funds land in a Blockchain Address.
        #
        #   @param blockchain_onramp_transfer_instruction [Increase::Models::PendingTransaction::Source::BlockchainOnrampTransferInstruction, nil]
        #     A Blockchain On-Ramp Transfer Instruction object. This field will be present in
        #     the JSON response if and only if `category` is equal to
        #     `blockchain_onramp_transfer_instruction`.
        #
        #   @param card_authorization [Increase::Models::PendingTransaction::Source::CardAuthorization, nil]
        #     A Card Authorization object. This field will be present in the JSON response if
        #     and only if `category` is equal to `card_authorization`. Card Authorizations are
        #     temporary holds placed on a customer's funds with the intent to later clear a
        #     transaction.
        #
        #   @param card_push_transfer_instruction [Increase::Models::PendingTransaction::Source::CardPushTransferInstruction, nil]
        #     A Card Push Transfer Instruction object. This field will be present in the JSON
        #     response if and only if `category` is equal to `card_push_transfer_instruction`.
        #
        #   @param check_deposit_instruction [Increase::Models::PendingTransaction::Source::CheckDepositInstruction, nil]
        #     A Check Deposit Instruction object. This field will be present in the JSON
        #     response if and only if `category` is equal to `check_deposit_instruction`.
        #
        #   @param check_transfer_instruction [Increase::Models::PendingTransaction::Source::CheckTransferInstruction, nil]
        #     A Check Transfer Instruction object. This field will be present in the JSON
        #     response if and only if `category` is equal to `check_transfer_instruction`.
        #
        #   @param fednow_transfer_instruction [Increase::Models::PendingTransaction::Source::FednowTransferInstruction, nil]
        #     A FedNow Transfer Instruction object. This field will be present in the JSON
        #     response if and only if `category` is equal to `fednow_transfer_instruction`.
        #
        #   @param inbound_fednow_transfer_return [Increase::Models::PendingTransaction::Source::InboundFednowTransferReturn, nil]
        #     An Inbound FedNow Transfer Return object. This field will be present in the JSON
        #     response if and only if `category` is equal to `inbound_fednow_transfer_return`.
        #     An Inbound FedNow Transfer Return is created when Increase has received a FedNow
        #     transfer and the User requests that it be returned.
        #
        #   @param inbound_funds_hold [Increase::Models::PendingTransaction::Source::InboundFundsHold, nil]
        #     An Inbound Funds Hold object. This field will be present in the JSON response if
        #     and only if `category` is equal to `inbound_funds_hold`. We hold funds for
        #     certain transaction types to account for return windows where funds might still
        #     be clawed back by the sending institution.
        #
        #   @param inbound_wire_transfer_reversal [Increase::Models::PendingTransaction::Source::InboundWireTransferReversal, nil]
        #     An Inbound Wire Transfer Reversal object. This field will be present in the JSON
        #     response if and only if `category` is equal to `inbound_wire_transfer_reversal`.
        #     An Inbound Wire Transfer Reversal is created when Increase has received a wire
        #     and the User requests that it be reversed.
        #
        #   @param other [Increase::Models::PendingTransaction::Source::Other, nil]
        #     If the category of this object is equal to `other`, this field will contain an
        #     empty object, otherwise it will contain null.
        #
        #   @param real_time_payments_transfer_instruction [Increase::Models::PendingTransaction::Source::RealTimePaymentsTransferInstruction, nil]
        #     A Real-Time Payments Transfer Instruction object. This field will be present in
        #     the JSON response if and only if `category` is equal to
        #     `real_time_payments_transfer_instruction`.
        #
        #   @param sepa_instant_transfer_instruction [Increase::Models::PendingTransaction::Source::SepaInstantTransferInstruction, nil]
        #     A SEPA Instant Transfer Instruction object. This field will be present in the
        #     JSON response if and only if `category` is equal to
        #     `sepa_instant_transfer_instruction`.
        #
        #   @param swift_transfer_instruction [Increase::Models::PendingTransaction::Source::SwiftTransferInstruction, nil]
        #     A Swift Transfer Instruction object. This field will be present in the JSON
        #     response if and only if `category` is equal to `swift_transfer_instruction`.
        #
        #   @param uk_faster_payment_system_transfer_instruction [Increase::Models::PendingTransaction::Source::UkFasterPaymentSystemTransferInstruction, nil]
        #     An UK Faster Payment System Transfer Instruction object. This field will be
        #     present in the JSON response if and only if `category` is equal to
        #     `uk_faster_payment_system_transfer_instruction`.
        #
        #   @param user_initiated_hold [Hash{Symbol=>Object}, nil]
        #     An User Initiated Hold object. This field will be present in the JSON response
        #     if and only if `category` is equal to `user_initiated_hold`. Created when a user
        #     initiates a hold on funds in their account.
        #
        #   @param wire_transfer_instruction [Increase::Models::PendingTransaction::Source::WireTransferInstruction, nil]
        #     A Wire Transfer Instruction object. This field will be present in the JSON
        #     response if and only if `category` is equal to `wire_transfer_instruction`.

        # The type of the resource. We may add additional possible values for this enum
        # over time; your application should be able to handle such additions gracefully.
        #
        # @see Increase::Models::PendingTransaction::Source#category
        module Category
          extend Increase::Internal::Type::Enum

          # Account Transfer Instruction: details will be under the `account_transfer_instruction` object.
          ACCOUNT_TRANSFER_INSTRUCTION = :account_transfer_instruction

          # ACH Transfer Instruction: details will be under the `ach_transfer_instruction` object.
          ACH_TRANSFER_INSTRUCTION = :ach_transfer_instruction

          # Card Authorization: details will be under the `card_authorization` object.
          CARD_AUTHORIZATION = :card_authorization

          # Check Deposit Instruction: details will be under the `check_deposit_instruction` object.
          CHECK_DEPOSIT_INSTRUCTION = :check_deposit_instruction

          # Check Transfer Instruction: details will be under the `check_transfer_instruction` object.
          CHECK_TRANSFER_INSTRUCTION = :check_transfer_instruction

          # FedNow Transfer Instruction: details will be under the `fednow_transfer_instruction` object.
          FEDNOW_TRANSFER_INSTRUCTION = :fednow_transfer_instruction

          # Inbound FedNow Transfer Return: details will be under the `inbound_fednow_transfer_return` object.
          INBOUND_FEDNOW_TRANSFER_RETURN = :inbound_fednow_transfer_return

          # Inbound Funds Hold: details will be under the `inbound_funds_hold` object.
          INBOUND_FUNDS_HOLD = :inbound_funds_hold

          # User Initiated Hold: details will be under the `user_initiated_hold` object.
          USER_INITIATED_HOLD = :user_initiated_hold

          # Real-Time Payments Transfer Instruction: details will be under the `real_time_payments_transfer_instruction` object.
          REAL_TIME_PAYMENTS_TRANSFER_INSTRUCTION = :real_time_payments_transfer_instruction

          # Wire Transfer Instruction: details will be under the `wire_transfer_instruction` object.
          WIRE_TRANSFER_INSTRUCTION = :wire_transfer_instruction

          # Inbound Wire Transfer Reversal: details will be under the `inbound_wire_transfer_reversal` object.
          INBOUND_WIRE_TRANSFER_REVERSAL = :inbound_wire_transfer_reversal

          # Swift Transfer Instruction: details will be under the `swift_transfer_instruction` object.
          SWIFT_TRANSFER_INSTRUCTION = :swift_transfer_instruction

          # Card Push Transfer Instruction: details will be under the `card_push_transfer_instruction` object.
          CARD_PUSH_TRANSFER_INSTRUCTION = :card_push_transfer_instruction

          # Blockchain On-Ramp Transfer Instruction: details will be under the `blockchain_onramp_transfer_instruction` object.
          BLOCKCHAIN_ONRAMP_TRANSFER_INSTRUCTION = :blockchain_onramp_transfer_instruction

          # Blockchain Off-Ramp Transfer: details will be under the `blockchain_offramp_transfer` object.
          BLOCKCHAIN_OFFRAMP_TRANSFER = :blockchain_offramp_transfer

          # UK Faster Payment System Transfer Instruction: details will be under the `uk_faster_payment_system_transfer_instruction` object.
          UK_FASTER_PAYMENT_SYSTEM_TRANSFER_INSTRUCTION = :uk_faster_payment_system_transfer_instruction

          # SEPA Instant Transfer Instruction: details will be under the `sepa_instant_transfer_instruction` object.
          SEPA_INSTANT_TRANSFER_INSTRUCTION = :sepa_instant_transfer_instruction

          # The Pending Transaction was made for an undocumented or deprecated reason.
          OTHER = :other

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see Increase::Models::PendingTransaction::Source#account_transfer_instruction
        class AccountTransferInstruction < Increase::Internal::Type::BaseModel
          # @!attribute amount
          #   The pending amount in the minor unit of the transaction's currency. For dollars,
          #   for example, this is cents.
          #
          #   @return [Integer]
          required :amount, Integer

          # @!attribute currency
          #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the destination
          #   account currency.
          #
          #   @return [Symbol, Increase::Models::PendingTransaction::Source::AccountTransferInstruction::Currency]
          required :currency,
                   enum: -> { Increase::PendingTransaction::Source::AccountTransferInstruction::Currency }

          # @!attribute transfer_id
          #   The identifier of the Account Transfer that led to this Pending Transaction.
          #
          #   @return [String]
          required :transfer_id, String

          # @!method initialize(amount:, currency:, transfer_id:)
          #   An Account Transfer Instruction object. This field will be present in the JSON
          #   response if and only if `category` is equal to `account_transfer_instruction`.
          #
          #   @param amount [Integer]
          #     The pending amount in the minor unit of the transaction's currency. For dollars,
          #     for example, this is cents.
          #
          #   @param currency [Symbol, Increase::Models::PendingTransaction::Source::AccountTransferInstruction::Currency]
          #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the destination
          #     account currency.
          #
          #   @param transfer_id [String] The identifier of the Account Transfer that led to this Pending Transaction.

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the destination
          # account currency.
          #
          # @see Increase::Models::PendingTransaction::Source::AccountTransferInstruction#currency
          module Currency
            extend Increase::Internal::Type::Enum

            # US Dollar (USD)
            USD = :USD

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # @see Increase::Models::PendingTransaction::Source#ach_transfer_instruction
        class ACHTransferInstruction < Increase::Internal::Type::BaseModel
          # @!attribute amount
          #   The pending amount in USD cents.
          #
          #   @return [Integer]
          required :amount, Integer

          # @!attribute transfer_id
          #   The identifier of the ACH Transfer that led to this Pending Transaction.
          #
          #   @return [String]
          required :transfer_id, String

          # @!method initialize(amount:, transfer_id:)
          #   An ACH Transfer Instruction object. This field will be present in the JSON
          #   response if and only if `category` is equal to `ach_transfer_instruction`.
          #
          #   @param amount [Integer] The pending amount in USD cents.
          #
          #   @param transfer_id [String] The identifier of the ACH Transfer that led to this Pending Transaction.
        end

        # @see Increase::Models::PendingTransaction::Source#blockchain_offramp_transfer
        class BlockchainOfframpTransfer < Increase::Internal::Type::BaseModel
          # @!attribute id
          #   The Blockchain Off-Ramp Transfer's identifier.
          #
          #   @return [String]
          required :id, String

          # @!attribute token
          #   The token that was received.
          #
          #   @return [Symbol, Increase::Models::PendingTransaction::Source::BlockchainOfframpTransfer::Token]
          required :token, enum: -> { Increase::PendingTransaction::Source::BlockchainOfframpTransfer::Token }

          # @!attribute amount
          #   The transfer amount in USD cents.
          #
          #   @return [Integer]
          required :amount, Integer

          # @!attribute created_at
          #   The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
          #   the transfer was created.
          #
          #   @return [Time]
          required :created_at, Time

          # @!attribute destination_account_id
          #   The Account the funds were transferred into.
          #
          #   @return [String]
          required :destination_account_id, String

          # @!attribute initiating_transaction_hash
          #   The transaction hash of the blockchain transaction that initiated this transfer.
          #
          #   @return [String]
          required :initiating_transaction_hash, String

          # @!attribute source_blockchain_address_id
          #   The Blockchain Address from which the transfer originated.
          #
          #   @return [String]
          required :source_blockchain_address_id, String

          # @!attribute status
          #   The lifecycle status of the transfer.
          #
          #   @return [Symbol, Increase::Models::PendingTransaction::Source::BlockchainOfframpTransfer::Status]
          required :status, enum: -> { Increase::PendingTransaction::Source::BlockchainOfframpTransfer::Status }

          # @!attribute transaction_id
          #   The Transaction crediting the Account once the transfer is settled.
          #
          #   @return [String, nil]
          required :transaction_id, String, nil?: true

          # @!attribute type
          #   A constant representing the object's type. For this resource it will always be
          #   `blockchain_offramp_transfer`.
          #
          #   @return [Symbol, Increase::Models::PendingTransaction::Source::BlockchainOfframpTransfer::Type]
          required :type, enum: -> { Increase::PendingTransaction::Source::BlockchainOfframpTransfer::Type }

          # @!method initialize(id:, token:, amount:, created_at:, destination_account_id:, initiating_transaction_hash:, source_blockchain_address_id:, status:, transaction_id:, type:)
          #   A Blockchain Off-Ramp Transfer object. This field will be present in the JSON
          #   response if and only if `category` is equal to `blockchain_offramp_transfer`.
          #   Blockchain Off-Ramp Transfers move funds from a Blockchain Address to an
          #   Account. They're automatically created when funds land in a Blockchain Address.
          #
          #   @param id [String] The Blockchain Off-Ramp Transfer's identifier.
          #
          #   @param token [Symbol, Increase::Models::PendingTransaction::Source::BlockchainOfframpTransfer::Token]
          #     The token that was received.
          #
          #   @param amount [Integer] The transfer amount in USD cents.
          #
          #   @param created_at [Time]
          #     The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
          #     the transfer was created.
          #
          #   @param destination_account_id [String] The Account the funds were transferred into.
          #
          #   @param initiating_transaction_hash [String]
          #     The transaction hash of the blockchain transaction that initiated this transfer.
          #
          #   @param source_blockchain_address_id [String] The Blockchain Address from which the transfer originated.
          #
          #   @param status [Symbol, Increase::Models::PendingTransaction::Source::BlockchainOfframpTransfer::Status]
          #     The lifecycle status of the transfer.
          #
          #   @param transaction_id [String, nil] The Transaction crediting the Account once the transfer is settled.
          #
          #   @param type [Symbol, Increase::Models::PendingTransaction::Source::BlockchainOfframpTransfer::Type]
          #     A constant representing the object's type. For this resource it will always be
          #     `blockchain_offramp_transfer`.

          # The token that was received.
          #
          # @see Increase::Models::PendingTransaction::Source::BlockchainOfframpTransfer#token
          module Token
            extend Increase::Internal::Type::Enum

            # A USD stablecoin issued by Circle.
            USDC = :usdc

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # The lifecycle status of the transfer.
          #
          # @see Increase::Models::PendingTransaction::Source::BlockchainOfframpTransfer#status
          module Status
            extend Increase::Internal::Type::Enum

            # The transfer is pending settlement at Increase.
            PENDING_SETTLEMENT = :pending_settlement

            # The transfer has been settled and funds have been credited.
            SETTLED = :settled

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # A constant representing the object's type. For this resource it will always be
          # `blockchain_offramp_transfer`.
          #
          # @see Increase::Models::PendingTransaction::Source::BlockchainOfframpTransfer#type
          module Type
            extend Increase::Internal::Type::Enum

            BLOCKCHAIN_OFFRAMP_TRANSFER = :blockchain_offramp_transfer

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # @see Increase::Models::PendingTransaction::Source#blockchain_onramp_transfer_instruction
        class BlockchainOnrampTransferInstruction < Increase::Internal::Type::BaseModel
          # @!attribute amount
          #   The transfer amount in USD cents.
          #
          #   @return [Integer]
          required :amount, Integer

          # @!attribute destination_blockchain_address
          #   The blockchain address the funds are being sent to.
          #
          #   @return [String]
          required :destination_blockchain_address, String

          # @!attribute transfer_id
          #   The identifier of the Blockchain On-Ramp Transfer that led to this Pending
          #   Transaction.
          #
          #   @return [String]
          required :transfer_id, String

          # @!method initialize(amount:, destination_blockchain_address:, transfer_id:)
          #   A Blockchain On-Ramp Transfer Instruction object. This field will be present in
          #   the JSON response if and only if `category` is equal to
          #   `blockchain_onramp_transfer_instruction`.
          #
          #   @param amount [Integer] The transfer amount in USD cents.
          #
          #   @param destination_blockchain_address [String] The blockchain address the funds are being sent to.
          #
          #   @param transfer_id [String]
          #     The identifier of the Blockchain On-Ramp Transfer that led to this Pending
          #     Transaction.
        end

        # @see Increase::Models::PendingTransaction::Source#card_authorization
        class CardAuthorization < Increase::Internal::Type::BaseModel
          # @!attribute id
          #   The Card Authorization identifier.
          #
          #   @return [String]
          required :id, String

          # @!attribute actioner
          #   Whether this authorization was approved by Increase, the card network through
          #   stand-in processing, or the user through a real-time decision.
          #
          #   @return [Symbol, Increase::Models::PendingTransaction::Source::CardAuthorization::Actioner]
          required :actioner, enum: -> { Increase::PendingTransaction::Source::CardAuthorization::Actioner }

          # @!attribute additional_amounts
          #   Additional amounts associated with the card authorization, such as ATM surcharge
          #   fees. These are usually a subset of the `amount` field and are used to provide
          #   more detailed information about the transaction.
          #
          #   @return [Increase::Models::PendingTransaction::Source::CardAuthorization::AdditionalAmounts]
          required :additional_amounts,
                   -> { Increase::PendingTransaction::Source::CardAuthorization::AdditionalAmounts }

          # @!attribute amount
          #   The pending amount in the minor unit of the transaction's currency. For dollars,
          #   for example, this is cents.
          #
          #   @return [Integer]
          required :amount, Integer

          # @!attribute card_payment_id
          #   The ID of the Card Payment this transaction belongs to.
          #
          #   @return [String]
          required :card_payment_id, String

          # @!attribute currency
          #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
          #   transaction's currency.
          #
          #   @return [Symbol, Increase::Models::PendingTransaction::Source::CardAuthorization::Currency]
          required :currency, enum: -> { Increase::PendingTransaction::Source::CardAuthorization::Currency }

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
          #   @return [Symbol, Increase::Models::PendingTransaction::Source::CardAuthorization::Direction]
          required :direction, enum: -> { Increase::PendingTransaction::Source::CardAuthorization::Direction }

          # @!attribute expires_at
          #   The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) time at which this
          #   authorization will expire and the pending transaction will be released.
          #
          #   @return [Time]
          required :expires_at, Time

          # @!attribute healthcare
          #   The healthcare-related fields for this authorization. Only present for specific
          #   programs.
          #
          #   @return [Increase::Models::PendingTransaction::Source::CardAuthorization::Healthcare, nil]
          required :healthcare,
                   -> { Increase::PendingTransaction::Source::CardAuthorization::Healthcare },
                   nil?: true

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
          #   @return [Increase::Models::PendingTransaction::Source::CardAuthorization::NetworkDetails]
          required :network_details, -> { Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails }

          # @!attribute network_identifiers
          #   Network-specific identifiers for a specific request or transaction.
          #
          #   @return [Increase::Models::PendingTransaction::Source::CardAuthorization::NetworkIdentifiers]
          required :network_identifiers,
                   -> { Increase::PendingTransaction::Source::CardAuthorization::NetworkIdentifiers }

          # @!attribute network_risk_score
          #   The risk score generated by the card network. For Visa this is the Visa Advanced
          #   Authorization risk score, from 0 to 99, where 99 is the riskiest. For Pulse the
          #   score is from 0 to 999, where 999 is the riskiest.
          #
          #   @return [Integer, nil]
          required :network_risk_score, Integer, nil?: true

          # @!attribute original_card_payment_id
          #   The ID of the Card Payment containing the original authorization or card
          #   validation this transaction references. For a merchant-initiated transaction,
          #   this is the Card Payment from when the card was first stored, which is typically
          #   where the CVV2 was verified. The reference this is derived from is supplied by
          #   the merchant or their acquirer, so it is not guaranteed to be present.
          #
          #   @return [String, nil]
          required :original_card_payment_id, String, nil?: true

          # @!attribute pending_transaction_id
          #   The identifier of the Pending Transaction associated with this Transaction.
          #
          #   @return [String, nil]
          required :pending_transaction_id, String, nil?: true

          # @!attribute physical_card_id
          #   If the authorization was made in-person with a physical card, the Physical Card
          #   that was used.
          #
          #   @return [String, nil]
          required :physical_card_id, String, nil?: true

          # @!attribute presentment_amount
          #   The pending amount in the minor unit of the transaction's presentment currency.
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
          #   @return [Symbol, Increase::Models::PendingTransaction::Source::CardAuthorization::ProcessingCategory]
          required :processing_category,
                   enum: -> { Increase::PendingTransaction::Source::CardAuthorization::ProcessingCategory }

          # @!attribute real_time_decision_id
          #   The identifier of the Real-Time Decision sent to approve or decline this
          #   transaction.
          #
          #   @return [String, nil]
          required :real_time_decision_id, String, nil?: true

          # @!attribute scheme_fees
          #   The scheme fees associated with this card authorization.
          #
          #   @return [Array<Increase::Models::PendingTransaction::Source::CardAuthorization::SchemeFee>]
          required :scheme_fees,
                   -> { Increase::Internal::Type::ArrayOf[Increase::PendingTransaction::Source::CardAuthorization::SchemeFee] }

          # @!attribute terminal_id
          #   The terminal identifier (commonly abbreviated as TID) of the terminal the card
          #   is transacting with.
          #
          #   @return [String, nil]
          required :terminal_id, String, nil?: true

          # @!attribute type
          #   A constant representing the object's type. For this resource it will always be
          #   `card_authorization`.
          #
          #   @return [Symbol, Increase::Models::PendingTransaction::Source::CardAuthorization::Type]
          required :type, enum: -> { Increase::PendingTransaction::Source::CardAuthorization::Type }

          # @!attribute verification
          #   Fields related to verification of cardholder-provided values.
          #
          #   @return [Increase::Models::PendingTransaction::Source::CardAuthorization::Verification]
          required :verification, -> { Increase::PendingTransaction::Source::CardAuthorization::Verification }

          # @!method initialize(id:, actioner:, additional_amounts:, amount:, card_payment_id:, currency:, digital_wallet_token_id:, direction:, expires_at:, healthcare:, merchant_acceptor_id:, merchant_category_code:, merchant_city:, merchant_country:, merchant_descriptor:, merchant_postal_code:, merchant_state:, network_details:, network_identifiers:, network_risk_score:, original_card_payment_id:, pending_transaction_id:, physical_card_id:, presentment_amount:, presentment_currency:, processing_category:, real_time_decision_id:, scheme_fees:, terminal_id:, type:, verification:)
          #   A Card Authorization object. This field will be present in the JSON response if
          #   and only if `category` is equal to `card_authorization`. Card Authorizations are
          #   temporary holds placed on a customer's funds with the intent to later clear a
          #   transaction.
          #
          #   @param id [String] The Card Authorization identifier.
          #
          #   @param actioner [Symbol, Increase::Models::PendingTransaction::Source::CardAuthorization::Actioner]
          #     Whether this authorization was approved by Increase, the card network through
          #     stand-in processing, or the user through a real-time decision.
          #
          #   @param additional_amounts [Increase::Models::PendingTransaction::Source::CardAuthorization::AdditionalAmounts]
          #     Additional amounts associated with the card authorization, such as ATM surcharge
          #     fees. These are usually a subset of the `amount` field and are used to provide
          #     more detailed information about the transaction.
          #
          #   @param amount [Integer]
          #     The pending amount in the minor unit of the transaction's currency. For dollars,
          #     for example, this is cents.
          #
          #   @param card_payment_id [String] The ID of the Card Payment this transaction belongs to.
          #
          #   @param currency [Symbol, Increase::Models::PendingTransaction::Source::CardAuthorization::Currency]
          #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
          #     transaction's currency.
          #
          #   @param digital_wallet_token_id [String, nil]
          #     If the authorization was made via a Digital Wallet Token (such as an Apple Pay
          #     purchase), the identifier of the token that was used.
          #
          #   @param direction [Symbol, Increase::Models::PendingTransaction::Source::CardAuthorization::Direction]
          #     The direction describes the direction the funds will move, either from the
          #     cardholder to the merchant or from the merchant to the cardholder.
          #
          #   @param expires_at [Time]
          #     The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) time at which this
          #     authorization will expire and the pending transaction will be released.
          #
          #   @param healthcare [Increase::Models::PendingTransaction::Source::CardAuthorization::Healthcare, nil]
          #     The healthcare-related fields for this authorization. Only present for specific
          #     programs.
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
          #   @param network_details [Increase::Models::PendingTransaction::Source::CardAuthorization::NetworkDetails]
          #     Fields specific to the `network`.
          #
          #   @param network_identifiers [Increase::Models::PendingTransaction::Source::CardAuthorization::NetworkIdentifiers]
          #     Network-specific identifiers for a specific request or transaction.
          #
          #   @param network_risk_score [Integer, nil]
          #     The risk score generated by the card network. For Visa this is the Visa Advanced
          #     Authorization risk score, from 0 to 99, where 99 is the riskiest. For Pulse the
          #     score is from 0 to 999, where 999 is the riskiest.
          #
          #   @param original_card_payment_id [String, nil]
          #     The ID of the Card Payment containing the original authorization or card
          #     validation this transaction references. For a merchant-initiated transaction,
          #     this is the Card Payment from when the card was first stored, which is typically
          #     where the CVV2 was verified. The reference this is derived from is supplied by
          #     the merchant or their acquirer, so it is not guaranteed to be present.
          #
          #   @param pending_transaction_id [String, nil]
          #     The identifier of the Pending Transaction associated with this Transaction.
          #
          #   @param physical_card_id [String, nil]
          #     If the authorization was made in-person with a physical card, the Physical Card
          #     that was used.
          #
          #   @param presentment_amount [Integer]
          #     The pending amount in the minor unit of the transaction's presentment currency.
          #
          #   @param presentment_currency [String]
          #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
          #     transaction's presentment currency.
          #
          #   @param processing_category [Symbol, Increase::Models::PendingTransaction::Source::CardAuthorization::ProcessingCategory]
          #     The processing category describes the intent behind the authorization, such as
          #     whether it was used for bill payments or an automatic fuel dispenser.
          #
          #   @param real_time_decision_id [String, nil]
          #     The identifier of the Real-Time Decision sent to approve or decline this
          #     transaction.
          #
          #   @param scheme_fees [Array<Increase::Models::PendingTransaction::Source::CardAuthorization::SchemeFee>]
          #     The scheme fees associated with this card authorization.
          #
          #   @param terminal_id [String, nil]
          #     The terminal identifier (commonly abbreviated as TID) of the terminal the card
          #     is transacting with.
          #
          #   @param type [Symbol, Increase::Models::PendingTransaction::Source::CardAuthorization::Type]
          #     A constant representing the object's type. For this resource it will always be
          #     `card_authorization`.
          #
          #   @param verification [Increase::Models::PendingTransaction::Source::CardAuthorization::Verification]
          #     Fields related to verification of cardholder-provided values.

          # Whether this authorization was approved by Increase, the card network through
          # stand-in processing, or the user through a real-time decision.
          #
          # @see Increase::Models::PendingTransaction::Source::CardAuthorization#actioner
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

          # @see Increase::Models::PendingTransaction::Source::CardAuthorization#additional_amounts
          class AdditionalAmounts < Increase::Internal::Type::BaseModel
            # @!attribute clinic
            #   The part of this transaction amount that was for clinic-related services.
            #
            #   @return [Increase::Models::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::Clinic, nil]
            required :clinic,
                     -> {
                       Increase::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::Clinic
                     },
                     nil?: true

            # @!attribute dental
            #   The part of this transaction amount that was for dental-related services.
            #
            #   @return [Increase::Models::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::Dental, nil]
            required :dental,
                     -> {
                       Increase::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::Dental
                     },
                     nil?: true

            # @!attribute original
            #   The original pre-authorized amount.
            #
            #   @return [Increase::Models::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::Original, nil]
            required :original,
                     -> {
                       Increase::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::Original
                     },
                     nil?: true

            # @!attribute prescription
            #   The part of this transaction amount that was for healthcare prescriptions.
            #
            #   @return [Increase::Models::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::Prescription, nil]
            required :prescription,
                     -> {
                       Increase::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::Prescription
                     },
                     nil?: true

            # @!attribute surcharge
            #   The surcharge amount charged for this transaction by the merchant.
            #
            #   @return [Increase::Models::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::Surcharge, nil]
            required :surcharge,
                     -> {
                       Increase::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::Surcharge
                     },
                     nil?: true

            # @!attribute total_cumulative
            #   The total amount of a series of incremental authorizations, optionally provided.
            #
            #   @return [Increase::Models::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::TotalCumulative, nil]
            required :total_cumulative,
                     -> {
                       Increase::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::TotalCumulative
                     },
                     nil?: true

            # @!attribute total_healthcare
            #   The total amount of healthcare-related additional amounts.
            #
            #   @return [Increase::Models::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::TotalHealthcare, nil]
            required :total_healthcare,
                     -> {
                       Increase::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::TotalHealthcare
                     },
                     nil?: true

            # @!attribute transit
            #   The part of this transaction amount that was for transit-related services.
            #
            #   @return [Increase::Models::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::Transit, nil]
            required :transit,
                     -> {
                       Increase::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::Transit
                     },
                     nil?: true

            # @!attribute unknown
            #   An unknown additional amount.
            #
            #   @return [Increase::Models::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::Unknown, nil]
            required :unknown,
                     -> {
                       Increase::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::Unknown
                     },
                     nil?: true

            # @!attribute vision
            #   The part of this transaction amount that was for vision-related services.
            #
            #   @return [Increase::Models::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::Vision, nil]
            required :vision,
                     -> {
                       Increase::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::Vision
                     },
                     nil?: true

            # @!method initialize(clinic:, dental:, original:, prescription:, surcharge:, total_cumulative:, total_healthcare:, transit:, unknown:, vision:)
            #   Additional amounts associated with the card authorization, such as ATM surcharge
            #   fees. These are usually a subset of the `amount` field and are used to provide
            #   more detailed information about the transaction.
            #
            #   @param clinic [Increase::Models::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::Clinic, nil]
            #     The part of this transaction amount that was for clinic-related services.
            #
            #   @param dental [Increase::Models::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::Dental, nil]
            #     The part of this transaction amount that was for dental-related services.
            #
            #   @param original [Increase::Models::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::Original, nil]
            #     The original pre-authorized amount.
            #
            #   @param prescription [Increase::Models::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::Prescription, nil]
            #     The part of this transaction amount that was for healthcare prescriptions.
            #
            #   @param surcharge [Increase::Models::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::Surcharge, nil]
            #     The surcharge amount charged for this transaction by the merchant.
            #
            #   @param total_cumulative [Increase::Models::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::TotalCumulative, nil]
            #     The total amount of a series of incremental authorizations, optionally provided.
            #
            #   @param total_healthcare [Increase::Models::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::TotalHealthcare, nil]
            #     The total amount of healthcare-related additional amounts.
            #
            #   @param transit [Increase::Models::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::Transit, nil]
            #     The part of this transaction amount that was for transit-related services.
            #
            #   @param unknown [Increase::Models::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::Unknown, nil]
            #     An unknown additional amount.
            #
            #   @param vision [Increase::Models::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::Vision, nil]
            #     The part of this transaction amount that was for vision-related services.

            # @see Increase::Models::PendingTransaction::Source::CardAuthorization::AdditionalAmounts#clinic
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

            # @see Increase::Models::PendingTransaction::Source::CardAuthorization::AdditionalAmounts#dental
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

            # @see Increase::Models::PendingTransaction::Source::CardAuthorization::AdditionalAmounts#original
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

            # @see Increase::Models::PendingTransaction::Source::CardAuthorization::AdditionalAmounts#prescription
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

            # @see Increase::Models::PendingTransaction::Source::CardAuthorization::AdditionalAmounts#surcharge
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

            # @see Increase::Models::PendingTransaction::Source::CardAuthorization::AdditionalAmounts#total_cumulative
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

            # @see Increase::Models::PendingTransaction::Source::CardAuthorization::AdditionalAmounts#total_healthcare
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

            # @see Increase::Models::PendingTransaction::Source::CardAuthorization::AdditionalAmounts#transit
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

            # @see Increase::Models::PendingTransaction::Source::CardAuthorization::AdditionalAmounts#unknown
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

            # @see Increase::Models::PendingTransaction::Source::CardAuthorization::AdditionalAmounts#vision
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

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
          # transaction's currency.
          #
          # @see Increase::Models::PendingTransaction::Source::CardAuthorization#currency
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
          # @see Increase::Models::PendingTransaction::Source::CardAuthorization#direction
          module Direction
            extend Increase::Internal::Type::Enum

            # A regular card authorization where funds are debited from the cardholder.
            SETTLEMENT = :settlement

            # A refund card authorization, sometimes referred to as a credit voucher authorization, where funds are credited to the cardholder.
            REFUND = :refund

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see Increase::Models::PendingTransaction::Source::CardAuthorization#healthcare
          class Healthcare < Increase::Internal::Type::BaseModel
            # @!attribute merchant_ninety_percent_eligibility
            #   The merchant's eligibility under the Internal Revenue Service's 90% Rule for
            #   Flexible Spending Account (FSA) and Health Savings Account (HSA) eligible
            #   products. The eligibility is determined based on the list of merchants
            #   maintained by the Special Interest Group for IIAS Standards (SIGIS).
            #
            #   @return [Symbol, Increase::Models::PendingTransaction::Source::CardAuthorization::Healthcare::MerchantNinetyPercentEligibility]
            required :merchant_ninety_percent_eligibility,
                     enum: -> { Increase::PendingTransaction::Source::CardAuthorization::Healthcare::MerchantNinetyPercentEligibility }

            # @!method initialize(merchant_ninety_percent_eligibility:)
            #   The healthcare-related fields for this authorization. Only present for specific
            #   programs.
            #
            #   @param merchant_ninety_percent_eligibility [Symbol, Increase::Models::PendingTransaction::Source::CardAuthorization::Healthcare::MerchantNinetyPercentEligibility]
            #     The merchant's eligibility under the Internal Revenue Service's 90% Rule for
            #     Flexible Spending Account (FSA) and Health Savings Account (HSA) eligible
            #     products. The eligibility is determined based on the list of merchants
            #     maintained by the Special Interest Group for IIAS Standards (SIGIS).

            # The merchant's eligibility under the Internal Revenue Service's 90% Rule for
            # Flexible Spending Account (FSA) and Health Savings Account (HSA) eligible
            # products. The eligibility is determined based on the list of merchants
            # maintained by the Special Interest Group for IIAS Standards (SIGIS).
            #
            # @see Increase::Models::PendingTransaction::Source::CardAuthorization::Healthcare#merchant_ninety_percent_eligibility
            module MerchantNinetyPercentEligibility
              extend Increase::Internal::Type::Enum

              # The merchant is eligible for treatment under the 90% rule.
              ELIGIBLE = :eligible

              # The merchant is not eligible for treatment under the 90% rule.
              NOT_ELIGIBLE = :not_eligible

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # @see Increase::Models::PendingTransaction::Source::CardAuthorization#network_details
          class NetworkDetails < Increase::Internal::Type::BaseModel
            # @!attribute category
            #   The payment network used to process this card authorization.
            #
            #   @return [Symbol, Increase::Models::PendingTransaction::Source::CardAuthorization::NetworkDetails::Category]
            required :category,
                     enum: -> { Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Category }

            # @!attribute pulse
            #   Fields specific to the `pulse` network.
            #
            #   @return [Increase::Models::PendingTransaction::Source::CardAuthorization::NetworkDetails::Pulse, nil]
            required :pulse,
                     -> { Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Pulse },
                     nil?: true

            # @!attribute visa
            #   Fields specific to the `visa` network.
            #
            #   @return [Increase::Models::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa, nil]
            required :visa,
                     -> { Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa },
                     nil?: true

            # @!method initialize(category:, pulse:, visa:)
            #   Fields specific to the `network`.
            #
            #   @param category [Symbol, Increase::Models::PendingTransaction::Source::CardAuthorization::NetworkDetails::Category]
            #     The payment network used to process this card authorization.
            #
            #   @param pulse [Increase::Models::PendingTransaction::Source::CardAuthorization::NetworkDetails::Pulse, nil]
            #     Fields specific to the `pulse` network.
            #
            #   @param visa [Increase::Models::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa, nil]
            #     Fields specific to the `visa` network.

            # The payment network used to process this card authorization.
            #
            # @see Increase::Models::PendingTransaction::Source::CardAuthorization::NetworkDetails#category
            module Category
              extend Increase::Internal::Type::Enum

              # Visa
              VISA = :visa

              # Pulse
              PULSE = :pulse

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # @see Increase::Models::PendingTransaction::Source::CardAuthorization::NetworkDetails#pulse
            class Pulse < Increase::Internal::Type::BaseModel
              # @!method initialize
              #   Fields specific to the `pulse` network.
            end

            # @see Increase::Models::PendingTransaction::Source::CardAuthorization::NetworkDetails#visa
            class Visa < Increase::Internal::Type::BaseModel
              # @!attribute electronic_commerce_indicator
              #   For electronic commerce transactions, this identifies the level of security used
              #   in obtaining the customer's payment credential. For mail or telephone order
              #   transactions, identifies the type of mail or telephone order.
              #
              #   @return [Symbol, Increase::Models::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::ElectronicCommerceIndicator, nil]
              required :electronic_commerce_indicator,
                       enum: -> {
                         Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::ElectronicCommerceIndicator
                       },
                       nil?: true

              # @!attribute fleet
              #   Fleet details reported by the merchant with the authorization request. The
              #   quantity and type of fuel are not known until fueling completes and are reported
              #   on the Card Fuel Confirmation and Card Settlement.
              #
              #   @return [Increase::Models::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet, nil]
              required :fleet,
                       -> {
                         Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet
                       },
                       nil?: true

              # @!attribute point_of_service_entry_mode
              #   The method used to enter the cardholder's primary account number and card
              #   expiration date.
              #
              #   @return [Symbol, Increase::Models::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::PointOfServiceEntryMode, nil]
              required :point_of_service_entry_mode,
                       enum: -> {
                         Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::PointOfServiceEntryMode
                       },
                       nil?: true

              # @!attribute stand_in_processing_reason
              #   Only present when `actioner: network`. Describes why a card authorization was
              #   approved or declined by Visa through stand-in processing.
              #
              #   @return [Symbol, Increase::Models::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::StandInProcessingReason, nil]
              required :stand_in_processing_reason,
                       enum: -> {
                         Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::StandInProcessingReason
                       },
                       nil?: true

              # @!attribute terminal_entry_capability
              #   The capability of the terminal being used to read the card. Shows whether a
              #   terminal can e.g., accept chip cards or if it only supports magnetic stripe
              #   reads. This reflects the highest capability of the terminal — for example, a
              #   terminal that supports both chip and magnetic stripe will be identified as
              #   chip-capable.
              #
              #   @return [Symbol, Increase::Models::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::TerminalEntryCapability, nil]
              required :terminal_entry_capability,
                       enum: -> {
                         Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::TerminalEntryCapability
                       },
                       nil?: true

              # @!method initialize(electronic_commerce_indicator:, fleet:, point_of_service_entry_mode:, stand_in_processing_reason:, terminal_entry_capability:)
              #   Fields specific to the `visa` network.
              #
              #   @param electronic_commerce_indicator [Symbol, Increase::Models::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::ElectronicCommerceIndicator, nil]
              #     For electronic commerce transactions, this identifies the level of security used
              #     in obtaining the customer's payment credential. For mail or telephone order
              #     transactions, identifies the type of mail or telephone order.
              #
              #   @param fleet [Increase::Models::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet, nil]
              #     Fleet details reported by the merchant with the authorization request. The
              #     quantity and type of fuel are not known until fueling completes and are reported
              #     on the Card Fuel Confirmation and Card Settlement.
              #
              #   @param point_of_service_entry_mode [Symbol, Increase::Models::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::PointOfServiceEntryMode, nil]
              #     The method used to enter the cardholder's primary account number and card
              #     expiration date.
              #
              #   @param stand_in_processing_reason [Symbol, Increase::Models::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::StandInProcessingReason, nil]
              #     Only present when `actioner: network`. Describes why a card authorization was
              #     approved or declined by Visa through stand-in processing.
              #
              #   @param terminal_entry_capability [Symbol, Increase::Models::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::TerminalEntryCapability, nil]
              #     The capability of the terminal being used to read the card. Shows whether a
              #     terminal can e.g., accept chip cards or if it only supports magnetic stripe
              #     reads. This reflects the highest capability of the terminal — for example, a
              #     terminal that supports both chip and magnetic stripe will be identified as
              #     chip-capable.

              # For electronic commerce transactions, this identifies the level of security used
              # in obtaining the customer's payment credential. For mail or telephone order
              # transactions, identifies the type of mail or telephone order.
              #
              # @see Increase::Models::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa#electronic_commerce_indicator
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

              # @see Increase::Models::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa#fleet
              class Fleet < Increase::Internal::Type::BaseModel
                # @!attribute driver_or_vehicle_identifier
                #   The driver or vehicle identifier entered at the terminal.
                #
                #   @return [String, nil]
                required :driver_or_vehicle_identifier, String, nil?: true

                # @!attribute non_fuel_product_codes
                #   The non-fuel products and services in the purchase, as reported by the merchant.
                #
                #   @return [Array<Symbol, Increase::Models::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode>, nil]
                required :non_fuel_product_codes,
                         -> do
                           Increase::Internal::Type::ArrayOf[
                             enum: Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode
                           ]
                         end,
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
                #   @param non_fuel_product_codes [Array<Symbol, Increase::Models::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode>, nil]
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
              # @see Increase::Models::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa#point_of_service_entry_mode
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
              # @see Increase::Models::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa#stand_in_processing_reason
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
              # @see Increase::Models::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa#terminal_entry_capability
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

          # @see Increase::Models::PendingTransaction::Source::CardAuthorization#network_identifiers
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
          # @see Increase::Models::PendingTransaction::Source::CardAuthorization#processing_category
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
            #   @return [Symbol, Increase::Models::PendingTransaction::Source::CardAuthorization::SchemeFee::Currency]
            required :currency,
                     enum: -> { Increase::PendingTransaction::Source::CardAuthorization::SchemeFee::Currency }

            # @!attribute fee_type
            #   The type of fee being assessed.
            #
            #   @return [Symbol, Increase::Models::PendingTransaction::Source::CardAuthorization::SchemeFee::FeeType]
            required :fee_type,
                     enum: -> { Increase::PendingTransaction::Source::CardAuthorization::SchemeFee::FeeType }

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
            #   @param currency [Symbol, Increase::Models::PendingTransaction::Source::CardAuthorization::SchemeFee::Currency]
            #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the fee's
            #     currency.
            #
            #   @param fee_type [Symbol, Increase::Models::PendingTransaction::Source::CardAuthorization::SchemeFee::FeeType]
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
            # @see Increase::Models::PendingTransaction::Source::CardAuthorization::SchemeFee#currency
            module Currency
              extend Increase::Internal::Type::Enum

              # US Dollar (USD)
              USD = :USD

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # The type of fee being assessed.
            #
            # @see Increase::Models::PendingTransaction::Source::CardAuthorization::SchemeFee#fee_type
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

          # A constant representing the object's type. For this resource it will always be
          # `card_authorization`.
          #
          # @see Increase::Models::PendingTransaction::Source::CardAuthorization#type
          module Type
            extend Increase::Internal::Type::Enum

            CARD_AUTHORIZATION = :card_authorization

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see Increase::Models::PendingTransaction::Source::CardAuthorization#verification
          class Verification < Increase::Internal::Type::BaseModel
            # @!attribute card_verification_code
            #   Fields related to verification of the Card Verification Code, a 3-digit code on
            #   the back of the card.
            #
            #   @return [Increase::Models::PendingTransaction::Source::CardAuthorization::Verification::CardVerificationCode]
            required :card_verification_code,
                     -> { Increase::PendingTransaction::Source::CardAuthorization::Verification::CardVerificationCode }

            # @!attribute cardholder_address
            #   Cardholder address provided in the authorization request and the address on file
            #   we verified it against.
            #
            #   @return [Increase::Models::PendingTransaction::Source::CardAuthorization::Verification::CardholderAddress]
            required :cardholder_address,
                     -> { Increase::PendingTransaction::Source::CardAuthorization::Verification::CardholderAddress }

            # @!attribute cardholder_name
            #   Cardholder name provided in the authorization request.
            #
            #   @return [Increase::Models::PendingTransaction::Source::CardAuthorization::Verification::CardholderName, nil]
            required :cardholder_name,
                     -> {
                       Increase::PendingTransaction::Source::CardAuthorization::Verification::CardholderName
                     },
                     nil?: true

            # @!method initialize(card_verification_code:, cardholder_address:, cardholder_name:)
            #   Fields related to verification of cardholder-provided values.
            #
            #   @param card_verification_code [Increase::Models::PendingTransaction::Source::CardAuthorization::Verification::CardVerificationCode]
            #     Fields related to verification of the Card Verification Code, a 3-digit code on
            #     the back of the card.
            #
            #   @param cardholder_address [Increase::Models::PendingTransaction::Source::CardAuthorization::Verification::CardholderAddress]
            #     Cardholder address provided in the authorization request and the address on file
            #     we verified it against.
            #
            #   @param cardholder_name [Increase::Models::PendingTransaction::Source::CardAuthorization::Verification::CardholderName, nil]
            #     Cardholder name provided in the authorization request.

            # @see Increase::Models::PendingTransaction::Source::CardAuthorization::Verification#card_verification_code
            class CardVerificationCode < Increase::Internal::Type::BaseModel
              # @!attribute result
              #   The result of verifying the Card Verification Code.
              #
              #   @return [Symbol, Increase::Models::PendingTransaction::Source::CardAuthorization::Verification::CardVerificationCode::Result]
              required :result,
                       enum: -> { Increase::PendingTransaction::Source::CardAuthorization::Verification::CardVerificationCode::Result }

              # @!method initialize(result:)
              #   Fields related to verification of the Card Verification Code, a 3-digit code on
              #   the back of the card.
              #
              #   @param result [Symbol, Increase::Models::PendingTransaction::Source::CardAuthorization::Verification::CardVerificationCode::Result]
              #     The result of verifying the Card Verification Code.

              # The result of verifying the Card Verification Code.
              #
              # @see Increase::Models::PendingTransaction::Source::CardAuthorization::Verification::CardVerificationCode#result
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

            # @see Increase::Models::PendingTransaction::Source::CardAuthorization::Verification#cardholder_address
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
              #   @return [Symbol, Increase::Models::PendingTransaction::Source::CardAuthorization::Verification::CardholderAddress::Result]
              required :result,
                       enum: -> { Increase::PendingTransaction::Source::CardAuthorization::Verification::CardholderAddress::Result }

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
              #   @param result [Symbol, Increase::Models::PendingTransaction::Source::CardAuthorization::Verification::CardholderAddress::Result]
              #     The address verification result returned to the card network.

              # The address verification result returned to the card network.
              #
              # @see Increase::Models::PendingTransaction::Source::CardAuthorization::Verification::CardholderAddress#result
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

            # @see Increase::Models::PendingTransaction::Source::CardAuthorization::Verification#cardholder_name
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

        # @see Increase::Models::PendingTransaction::Source#card_push_transfer_instruction
        class CardPushTransferInstruction < Increase::Internal::Type::BaseModel
          # @!attribute amount
          #   The transfer amount in USD cents.
          #
          #   @return [Integer]
          required :amount, Integer

          # @!attribute transfer_id
          #   The identifier of the Card Push Transfer that led to this Pending Transaction.
          #
          #   @return [String]
          required :transfer_id, String

          # @!method initialize(amount:, transfer_id:)
          #   A Card Push Transfer Instruction object. This field will be present in the JSON
          #   response if and only if `category` is equal to `card_push_transfer_instruction`.
          #
          #   @param amount [Integer] The transfer amount in USD cents.
          #
          #   @param transfer_id [String] The identifier of the Card Push Transfer that led to this Pending Transaction.
        end

        # @see Increase::Models::PendingTransaction::Source#check_deposit_instruction
        class CheckDepositInstruction < Increase::Internal::Type::BaseModel
          # @!attribute amount
          #   The pending amount in USD cents.
          #
          #   @return [Integer]
          required :amount, Integer

          # @!attribute back_image_file_id
          #   The identifier of the File containing the image of the back of the check that
          #   was deposited.
          #
          #   @return [String, nil]
          required :back_image_file_id, String, nil?: true

          # @!attribute check_deposit_id
          #   The identifier of the Check Deposit.
          #
          #   @return [String, nil]
          required :check_deposit_id, String, nil?: true

          # @!attribute currency
          #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
          #   transaction's currency.
          #
          #   @return [Symbol, Increase::Models::PendingTransaction::Source::CheckDepositInstruction::Currency]
          required :currency, enum: -> { Increase::PendingTransaction::Source::CheckDepositInstruction::Currency }

          # @!attribute front_image_file_id
          #   The identifier of the File containing the image of the front of the check that
          #   was deposited.
          #
          #   @return [String]
          required :front_image_file_id, String

          # @!method initialize(amount:, back_image_file_id:, check_deposit_id:, currency:, front_image_file_id:)
          #   A Check Deposit Instruction object. This field will be present in the JSON
          #   response if and only if `category` is equal to `check_deposit_instruction`.
          #
          #   @param amount [Integer] The pending amount in USD cents.
          #
          #   @param back_image_file_id [String, nil]
          #     The identifier of the File containing the image of the back of the check that
          #     was deposited.
          #
          #   @param check_deposit_id [String, nil] The identifier of the Check Deposit.
          #
          #   @param currency [Symbol, Increase::Models::PendingTransaction::Source::CheckDepositInstruction::Currency]
          #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
          #     transaction's currency.
          #
          #   @param front_image_file_id [String]
          #     The identifier of the File containing the image of the front of the check that
          #     was deposited.

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
          # transaction's currency.
          #
          # @see Increase::Models::PendingTransaction::Source::CheckDepositInstruction#currency
          module Currency
            extend Increase::Internal::Type::Enum

            # US Dollar (USD)
            USD = :USD

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # @see Increase::Models::PendingTransaction::Source#check_transfer_instruction
        class CheckTransferInstruction < Increase::Internal::Type::BaseModel
          # @!attribute amount
          #   The transfer amount in USD cents.
          #
          #   @return [Integer]
          required :amount, Integer

          # @!attribute currency
          #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the check's
          #   currency.
          #
          #   @return [Symbol, Increase::Models::PendingTransaction::Source::CheckTransferInstruction::Currency]
          required :currency, enum: -> { Increase::PendingTransaction::Source::CheckTransferInstruction::Currency }

          # @!attribute transfer_id
          #   The identifier of the Check Transfer that led to this Pending Transaction.
          #
          #   @return [String]
          required :transfer_id, String

          # @!method initialize(amount:, currency:, transfer_id:)
          #   A Check Transfer Instruction object. This field will be present in the JSON
          #   response if and only if `category` is equal to `check_transfer_instruction`.
          #
          #   @param amount [Integer] The transfer amount in USD cents.
          #
          #   @param currency [Symbol, Increase::Models::PendingTransaction::Source::CheckTransferInstruction::Currency]
          #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the check's
          #     currency.
          #
          #   @param transfer_id [String] The identifier of the Check Transfer that led to this Pending Transaction.

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the check's
          # currency.
          #
          # @see Increase::Models::PendingTransaction::Source::CheckTransferInstruction#currency
          module Currency
            extend Increase::Internal::Type::Enum

            # US Dollar (USD)
            USD = :USD

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # @see Increase::Models::PendingTransaction::Source#fednow_transfer_instruction
        class FednowTransferInstruction < Increase::Internal::Type::BaseModel
          # @!attribute transfer_id
          #   The identifier of the FedNow Transfer that led to this Pending Transaction.
          #
          #   @return [String]
          required :transfer_id, String

          # @!method initialize(transfer_id:)
          #   A FedNow Transfer Instruction object. This field will be present in the JSON
          #   response if and only if `category` is equal to `fednow_transfer_instruction`.
          #
          #   @param transfer_id [String] The identifier of the FedNow Transfer that led to this Pending Transaction.
        end

        # @see Increase::Models::PendingTransaction::Source#inbound_fednow_transfer_return
        class InboundFednowTransferReturn < Increase::Internal::Type::BaseModel
          # @!attribute inbound_fednow_transfer_id
          #   The identifier of the Inbound FedNow Transfer that is being returned.
          #
          #   @return [String]
          required :inbound_fednow_transfer_id, String

          # @!attribute reason
          #   The reason for the return.
          #
          #   @return [Symbol, Increase::Models::PendingTransaction::Source::InboundFednowTransferReturn::Reason]
          required :reason, enum: -> { Increase::PendingTransaction::Source::InboundFednowTransferReturn::Reason }

          # @!method initialize(inbound_fednow_transfer_id:, reason:)
          #   An Inbound FedNow Transfer Return object. This field will be present in the JSON
          #   response if and only if `category` is equal to `inbound_fednow_transfer_return`.
          #   An Inbound FedNow Transfer Return is created when Increase has received a FedNow
          #   transfer and the User requests that it be returned.
          #
          #   @param inbound_fednow_transfer_id [String]
          #     The identifier of the Inbound FedNow Transfer that is being returned.
          #
          #   @param reason [Symbol, Increase::Models::PendingTransaction::Source::InboundFednowTransferReturn::Reason]
          #     The reason for the return.

          # The reason for the return.
          #
          # @see Increase::Models::PendingTransaction::Source::InboundFednowTransferReturn#reason
          module Reason
            extend Increase::Internal::Type::Enum

            # The inbound FedNow transfer was a duplicate. Corresponds to the FedNow reason code `DUPL`.
            DUPLICATE = :duplicate

            # The recipient of the inbound FedNow transfer requested the funds be returned to the sender. Corresponds to the FedNow reason code `CUST`.
            CREDITOR_REQUEST = :creditor_request

            # The inbound FedNow transfer was for the wrong amount. Corresponds to the FedNow reason code `AM09`.
            WRONG_AMOUNT = :wrong_amount

            # The recipient of the inbound FedNow transfer was not owed the funds. Corresponds to the FedNow reason code `UPAY`.
            UNDUE_PAYMENT = :undue_payment

            # The inbound FedNow transfer was determined to be fraudulent. Corresponds to the FedNow reason code `FR01`, and reports the fraud to the Federal Reserve and the sending bank.
            FRAUD = :fraud

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # @see Increase::Models::PendingTransaction::Source#inbound_funds_hold
        class InboundFundsHold < Increase::Internal::Type::BaseModel
          # @!attribute amount
          #   The held amount in the minor unit of the account's currency. For dollars, for
          #   example, this is cents.
          #
          #   @return [Integer]
          required :amount, Integer

          # @!attribute automatically_releases_at
          #   When the hold will be released automatically. Certain conditions may cause it to
          #   be released before this time.
          #
          #   @return [Time]
          required :automatically_releases_at, Time

          # @!attribute created_at
          #   The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) time at which the hold
          #   was created.
          #
          #   @return [Time]
          required :created_at, Time

          # @!attribute currency
          #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the hold's
          #   currency.
          #
          #   @return [Symbol, Increase::Models::PendingTransaction::Source::InboundFundsHold::Currency]
          required :currency, enum: -> { Increase::PendingTransaction::Source::InboundFundsHold::Currency }

          # @!attribute held_transaction_id
          #   The ID of the Transaction for which funds were held.
          #
          #   @return [String, nil]
          required :held_transaction_id, String, nil?: true

          # @!attribute pending_transaction_id
          #   The ID of the Pending Transaction representing the held funds.
          #
          #   @return [String, nil]
          required :pending_transaction_id, String, nil?: true

          # @!attribute released_at
          #   When the hold was released (if it has been released).
          #
          #   @return [Time, nil]
          required :released_at, Time, nil?: true

          # @!attribute status
          #   The status of the hold.
          #
          #   @return [Symbol, Increase::Models::PendingTransaction::Source::InboundFundsHold::Status]
          required :status, enum: -> { Increase::PendingTransaction::Source::InboundFundsHold::Status }

          # @!attribute type
          #   A constant representing the object's type. For this resource it will always be
          #   `inbound_funds_hold`.
          #
          #   @return [Symbol, Increase::Models::PendingTransaction::Source::InboundFundsHold::Type]
          required :type, enum: -> { Increase::PendingTransaction::Source::InboundFundsHold::Type }

          # @!method initialize(amount:, automatically_releases_at:, created_at:, currency:, held_transaction_id:, pending_transaction_id:, released_at:, status:, type:)
          #   An Inbound Funds Hold object. This field will be present in the JSON response if
          #   and only if `category` is equal to `inbound_funds_hold`. We hold funds for
          #   certain transaction types to account for return windows where funds might still
          #   be clawed back by the sending institution.
          #
          #   @param amount [Integer]
          #     The held amount in the minor unit of the account's currency. For dollars, for
          #     example, this is cents.
          #
          #   @param automatically_releases_at [Time]
          #     When the hold will be released automatically. Certain conditions may cause it to
          #     be released before this time.
          #
          #   @param created_at [Time]
          #     The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) time at which the hold
          #     was created.
          #
          #   @param currency [Symbol, Increase::Models::PendingTransaction::Source::InboundFundsHold::Currency]
          #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the hold's
          #     currency.
          #
          #   @param held_transaction_id [String, nil] The ID of the Transaction for which funds were held.
          #
          #   @param pending_transaction_id [String, nil] The ID of the Pending Transaction representing the held funds.
          #
          #   @param released_at [Time, nil] When the hold was released (if it has been released).
          #
          #   @param status [Symbol, Increase::Models::PendingTransaction::Source::InboundFundsHold::Status]
          #     The status of the hold.
          #
          #   @param type [Symbol, Increase::Models::PendingTransaction::Source::InboundFundsHold::Type]
          #     A constant representing the object's type. For this resource it will always be
          #     `inbound_funds_hold`.

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the hold's
          # currency.
          #
          # @see Increase::Models::PendingTransaction::Source::InboundFundsHold#currency
          module Currency
            extend Increase::Internal::Type::Enum

            # US Dollar (USD)
            USD = :USD

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # The status of the hold.
          #
          # @see Increase::Models::PendingTransaction::Source::InboundFundsHold#status
          module Status
            extend Increase::Internal::Type::Enum

            # Funds are still being held.
            HELD = :held

            # Funds have been released.
            COMPLETE = :complete

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # A constant representing the object's type. For this resource it will always be
          # `inbound_funds_hold`.
          #
          # @see Increase::Models::PendingTransaction::Source::InboundFundsHold#type
          module Type
            extend Increase::Internal::Type::Enum

            INBOUND_FUNDS_HOLD = :inbound_funds_hold

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # @see Increase::Models::PendingTransaction::Source#inbound_wire_transfer_reversal
        class InboundWireTransferReversal < Increase::Internal::Type::BaseModel
          # @!attribute inbound_wire_transfer_id
          #   The ID of the Inbound Wire Transfer that is being reversed.
          #
          #   @return [String]
          required :inbound_wire_transfer_id, String

          # @!method initialize(inbound_wire_transfer_id:)
          #   An Inbound Wire Transfer Reversal object. This field will be present in the JSON
          #   response if and only if `category` is equal to `inbound_wire_transfer_reversal`.
          #   An Inbound Wire Transfer Reversal is created when Increase has received a wire
          #   and the User requests that it be reversed.
          #
          #   @param inbound_wire_transfer_id [String] The ID of the Inbound Wire Transfer that is being reversed.
        end

        # @see Increase::Models::PendingTransaction::Source#other
        class Other < Increase::Internal::Type::BaseModel
          # @!method initialize
          #   If the category of this object is equal to `other`, this field will contain an
          #   empty object, otherwise it will contain null.
        end

        # @see Increase::Models::PendingTransaction::Source#real_time_payments_transfer_instruction
        class RealTimePaymentsTransferInstruction < Increase::Internal::Type::BaseModel
          # @!attribute amount
          #   The transfer amount in USD cents.
          #
          #   @return [Integer]
          required :amount, Integer

          # @!attribute transfer_id
          #   The identifier of the Real-Time Payments Transfer that led to this Pending
          #   Transaction.
          #
          #   @return [String]
          required :transfer_id, String

          # @!method initialize(amount:, transfer_id:)
          #   A Real-Time Payments Transfer Instruction object. This field will be present in
          #   the JSON response if and only if `category` is equal to
          #   `real_time_payments_transfer_instruction`.
          #
          #   @param amount [Integer] The transfer amount in USD cents.
          #
          #   @param transfer_id [String]
          #     The identifier of the Real-Time Payments Transfer that led to this Pending
          #     Transaction.
        end

        # @see Increase::Models::PendingTransaction::Source#sepa_instant_transfer_instruction
        class SepaInstantTransferInstruction < Increase::Internal::Type::BaseModel
          # @!attribute amount
          #   The transfer amount in EUR cents.
          #
          #   @return [Integer]
          required :amount, Integer

          # @!attribute currency
          #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) currency code for the
          #   transfer's currency. This is always `EUR`.
          #
          #   @return [Symbol, Increase::Models::PendingTransaction::Source::SepaInstantTransferInstruction::Currency]
          required :currency,
                   enum: -> { Increase::PendingTransaction::Source::SepaInstantTransferInstruction::Currency }

          # @!method initialize(amount:, currency:)
          #   A SEPA Instant Transfer Instruction object. This field will be present in the
          #   JSON response if and only if `category` is equal to
          #   `sepa_instant_transfer_instruction`.
          #
          #   @param amount [Integer] The transfer amount in EUR cents.
          #
          #   @param currency [Symbol, Increase::Models::PendingTransaction::Source::SepaInstantTransferInstruction::Currency]
          #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) currency code for the
          #     transfer's currency. This is always `EUR`.

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) currency code for the
          # transfer's currency. This is always `EUR`.
          #
          # @see Increase::Models::PendingTransaction::Source::SepaInstantTransferInstruction#currency
          module Currency
            extend Increase::Internal::Type::Enum

            # EUR
            EUR = :EUR

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # @see Increase::Models::PendingTransaction::Source#swift_transfer_instruction
        class SwiftTransferInstruction < Increase::Internal::Type::BaseModel
          # @!attribute transfer_id
          #   The identifier of the Swift Transfer that led to this Pending Transaction.
          #
          #   @return [String]
          required :transfer_id, String

          # @!method initialize(transfer_id:)
          #   A Swift Transfer Instruction object. This field will be present in the JSON
          #   response if and only if `category` is equal to `swift_transfer_instruction`.
          #
          #   @param transfer_id [String] The identifier of the Swift Transfer that led to this Pending Transaction.
        end

        # @see Increase::Models::PendingTransaction::Source#uk_faster_payment_system_transfer_instruction
        class UkFasterPaymentSystemTransferInstruction < Increase::Internal::Type::BaseModel
          # @!attribute amount
          #   The transfer amount in GBP pence.
          #
          #   @return [Integer]
          required :amount, Integer

          # @!attribute currency
          #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) currency code for the
          #   transfer's currency. This is always `GBP`.
          #
          #   @return [Symbol, Increase::Models::PendingTransaction::Source::UkFasterPaymentSystemTransferInstruction::Currency]
          required :currency,
                   enum: -> { Increase::PendingTransaction::Source::UkFasterPaymentSystemTransferInstruction::Currency }

          # @!method initialize(amount:, currency:)
          #   An UK Faster Payment System Transfer Instruction object. This field will be
          #   present in the JSON response if and only if `category` is equal to
          #   `uk_faster_payment_system_transfer_instruction`.
          #
          #   @param amount [Integer] The transfer amount in GBP pence.
          #
          #   @param currency [Symbol, Increase::Models::PendingTransaction::Source::UkFasterPaymentSystemTransferInstruction::Currency]
          #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) currency code for the
          #     transfer's currency. This is always `GBP`.

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) currency code for the
          # transfer's currency. This is always `GBP`.
          #
          # @see Increase::Models::PendingTransaction::Source::UkFasterPaymentSystemTransferInstruction#currency
          module Currency
            extend Increase::Internal::Type::Enum

            # GBP
            GBP = :GBP

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # @see Increase::Models::PendingTransaction::Source#wire_transfer_instruction
        class WireTransferInstruction < Increase::Internal::Type::BaseModel
          # @!attribute account_number
          #   The account number for the destination account.
          #
          #   @return [String]
          required :account_number, String

          # @!attribute amount
          #   The transfer amount in USD cents.
          #
          #   @return [Integer]
          required :amount, Integer

          # @!attribute message_to_recipient
          #   The message that will show on the recipient's bank statement.
          #
          #   @return [String]
          required :message_to_recipient, String

          # @!attribute routing_number
          #   The American Bankers' Association (ABA) Routing Transit Number (RTN) for the
          #   destination account.
          #
          #   @return [String]
          required :routing_number, String

          # @!attribute transfer_id
          #   The identifier of the Wire Transfer that led to this Pending Transaction.
          #
          #   @return [String]
          required :transfer_id, String

          # @!method initialize(account_number:, amount:, message_to_recipient:, routing_number:, transfer_id:)
          #   A Wire Transfer Instruction object. This field will be present in the JSON
          #   response if and only if `category` is equal to `wire_transfer_instruction`.
          #
          #   @param account_number [String] The account number for the destination account.
          #
          #   @param amount [Integer] The transfer amount in USD cents.
          #
          #   @param message_to_recipient [String] The message that will show on the recipient's bank statement.
          #
          #   @param routing_number [String]
          #     The American Bankers' Association (ABA) Routing Transit Number (RTN) for the
          #     destination account.
          #
          #   @param transfer_id [String] The identifier of the Wire Transfer that led to this Pending Transaction.
        end
      end

      # Whether the Pending Transaction has been confirmed and has an associated
      # Transaction.
      #
      # @see Increase::Models::PendingTransaction#status
      module Status
        extend Increase::Internal::Type::Enum

        # The Pending Transaction is still awaiting confirmation.
        PENDING = :pending

        # The Pending Transaction is confirmed. An associated Transaction exists for this object. The Pending Transaction will no longer count against your balance and can generally be hidden from UIs, etc. The Pending Transaction's `amount` is the amount that was still held when it completed, which can differ from the amount of the associated Transaction.
        COMPLETE = :complete

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # A constant representing the object's type. For this resource it will always be
      # `pending_transaction`.
      #
      # @see Increase::Models::PendingTransaction#type
      module Type
        extend Increase::Internal::Type::Enum

        PENDING_TRANSACTION = :pending_transaction

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
