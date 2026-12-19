# typed: strong

module Increase
  module Models
    class PendingTransaction < Increase::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Increase::PendingTransaction, Increase::Internal::AnyHash)
        end

      # The Pending Transaction identifier.
      sig { returns(String) }
      attr_accessor :id

      # The identifier for the account this Pending Transaction belongs to.
      sig { returns(String) }
      attr_accessor :account_id

      # The Pending Transaction amount in the minor unit of its currency. For dollars,
      # for example, this is cents. For a card authorization this is the amount still
      # held: it decreases when the merchant reverses or partially settles the
      # authorization. The amount that settled is available on the resulting Transaction
      # and on the Card Payment's `state.settled_amount`.
      sig { returns(Integer) }
      attr_accessor :amount

      # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date on which the Pending
      # Transaction was completed.
      sig { returns(T.nilable(Time)) }
      attr_accessor :completed_at

      # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date on which the Pending
      # Transaction occurred.
      sig { returns(Time) }
      attr_accessor :created_at

      # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the Pending
      # Transaction's currency. This will match the currency on the Pending
      # Transaction's Account.
      sig { returns(Increase::PendingTransaction::Currency::TaggedSymbol) }
      attr_accessor :currency

      # For a Pending Transaction related to a transfer, this is the description you
      # provide. For a Pending Transaction related to a payment, this is the description
      # the vendor provides.
      sig { returns(String) }
      attr_accessor :description

      # The amount that this Pending Transaction decrements the available balance of its
      # Account. This is usually the same as `amount`, but will differ if the amount is
      # positive.
      sig { returns(Integer) }
      attr_accessor :held_amount

      # The identifier for the route this Pending Transaction came through. Routes are
      # things like cards and ACH details.
      sig { returns(T.nilable(String)) }
      attr_accessor :route_id

      # The type of the route this Pending Transaction came through.
      sig do
        returns(
          T.nilable(Increase::PendingTransaction::RouteType::TaggedSymbol)
        )
      end
      attr_accessor :route_type

      # This is an object giving more details on the network-level event that caused the
      # Pending Transaction. For example, for a card transaction this lists the
      # merchant's industry and location.
      sig { returns(Increase::PendingTransaction::Source) }
      attr_reader :source

      sig { params(source: Increase::PendingTransaction::Source::OrHash).void }
      attr_writer :source

      # Whether the Pending Transaction has been confirmed and has an associated
      # Transaction.
      sig { returns(Increase::PendingTransaction::Status::TaggedSymbol) }
      attr_accessor :status

      # A constant representing the object's type. For this resource it will always be
      # `pending_transaction`.
      sig { returns(Increase::PendingTransaction::Type::TaggedSymbol) }
      attr_accessor :type

      # Pending Transactions are potential future additions and removals of money from
      # your bank account. They impact your available balance, but not your current
      # balance. To learn more, see
      # [Transactions and Transfers](/documentation/transactions-transfers).
      sig do
        params(
          id: String,
          account_id: String,
          amount: Integer,
          completed_at: T.nilable(Time),
          created_at: Time,
          currency: Increase::PendingTransaction::Currency::OrSymbol,
          description: String,
          held_amount: Integer,
          route_id: T.nilable(String),
          route_type:
            T.nilable(Increase::PendingTransaction::RouteType::OrSymbol),
          source: Increase::PendingTransaction::Source::OrHash,
          status: Increase::PendingTransaction::Status::OrSymbol,
          type: Increase::PendingTransaction::Type::OrSymbol
        ).returns(T.attached_class)
      end
      def self.new(
        # The Pending Transaction identifier.
        id:,
        # The identifier for the account this Pending Transaction belongs to.
        account_id:,
        # The Pending Transaction amount in the minor unit of its currency. For dollars,
        # for example, this is cents. For a card authorization this is the amount still
        # held: it decreases when the merchant reverses or partially settles the
        # authorization. The amount that settled is available on the resulting Transaction
        # and on the Card Payment's `state.settled_amount`.
        amount:,
        # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date on which the Pending
        # Transaction was completed.
        completed_at:,
        # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date on which the Pending
        # Transaction occurred.
        created_at:,
        # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the Pending
        # Transaction's currency. This will match the currency on the Pending
        # Transaction's Account.
        currency:,
        # For a Pending Transaction related to a transfer, this is the description you
        # provide. For a Pending Transaction related to a payment, this is the description
        # the vendor provides.
        description:,
        # The amount that this Pending Transaction decrements the available balance of its
        # Account. This is usually the same as `amount`, but will differ if the amount is
        # positive.
        held_amount:,
        # The identifier for the route this Pending Transaction came through. Routes are
        # things like cards and ACH details.
        route_id:,
        # The type of the route this Pending Transaction came through.
        route_type:,
        # This is an object giving more details on the network-level event that caused the
        # Pending Transaction. For example, for a card transaction this lists the
        # merchant's industry and location.
        source:,
        # Whether the Pending Transaction has been confirmed and has an associated
        # Transaction.
        status:,
        # A constant representing the object's type. For this resource it will always be
        # `pending_transaction`.
        type:
      )
      end

      sig do
        override.returns(
          {
            id: String,
            account_id: String,
            amount: Integer,
            completed_at: T.nilable(Time),
            created_at: Time,
            currency: Increase::PendingTransaction::Currency::TaggedSymbol,
            description: String,
            held_amount: Integer,
            route_id: T.nilable(String),
            route_type:
              T.nilable(Increase::PendingTransaction::RouteType::TaggedSymbol),
            source: Increase::PendingTransaction::Source,
            status: Increase::PendingTransaction::Status::TaggedSymbol,
            type: Increase::PendingTransaction::Type::TaggedSymbol
          }
        )
      end
      def to_hash
      end

      # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the Pending
      # Transaction's currency. This will match the currency on the Pending
      # Transaction's Account.
      module Currency
        extend Increase::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias { T.all(Symbol, Increase::PendingTransaction::Currency) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        # US Dollar (USD)
        USD = T.let(:USD, Increase::PendingTransaction::Currency::TaggedSymbol)

        sig do
          override.returns(
            T::Array[Increase::PendingTransaction::Currency::TaggedSymbol]
          )
        end
        def self.values
        end
      end

      # The type of the route this Pending Transaction came through.
      module RouteType
        extend Increase::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, Increase::PendingTransaction::RouteType)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        # An Account Number.
        ACCOUNT_NUMBER =
          T.let(
            :account_number,
            Increase::PendingTransaction::RouteType::TaggedSymbol
          )

        # A Card.
        CARD =
          T.let(:card, Increase::PendingTransaction::RouteType::TaggedSymbol)

        # A Lockbox.
        LOCKBOX =
          T.let(:lockbox, Increase::PendingTransaction::RouteType::TaggedSymbol)

        sig do
          override.returns(
            T::Array[Increase::PendingTransaction::RouteType::TaggedSymbol]
          )
        end
        def self.values
        end
      end

      class Source < Increase::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Increase::PendingTransaction::Source,
              Increase::Internal::AnyHash
            )
          end

        # The type of the resource. We may add additional possible values for this enum
        # over time; your application should be able to handle such additions gracefully.
        sig do
          returns(Increase::PendingTransaction::Source::Category::TaggedSymbol)
        end
        attr_accessor :category

        # An Account Transfer Instruction object. This field will be present in the JSON
        # response if and only if `category` is equal to `account_transfer_instruction`.
        sig do
          returns(
            T.nilable(
              Increase::PendingTransaction::Source::AccountTransferInstruction
            )
          )
        end
        attr_reader :account_transfer_instruction

        sig do
          params(
            account_transfer_instruction:
              T.nilable(
                Increase::PendingTransaction::Source::AccountTransferInstruction::OrHash
              )
          ).void
        end
        attr_writer :account_transfer_instruction

        # An ACH Transfer Instruction object. This field will be present in the JSON
        # response if and only if `category` is equal to `ach_transfer_instruction`.
        sig do
          returns(
            T.nilable(
              Increase::PendingTransaction::Source::ACHTransferInstruction
            )
          )
        end
        attr_reader :ach_transfer_instruction

        sig do
          params(
            ach_transfer_instruction:
              T.nilable(
                Increase::PendingTransaction::Source::ACHTransferInstruction::OrHash
              )
          ).void
        end
        attr_writer :ach_transfer_instruction

        # A Blockchain Off-Ramp Transfer object. This field will be present in the JSON
        # response if and only if `category` is equal to `blockchain_offramp_transfer`.
        # Blockchain Off-Ramp Transfers move funds from a Blockchain Address to an
        # Account. They're automatically created when funds land in a Blockchain Address.
        sig do
          returns(
            T.nilable(
              Increase::PendingTransaction::Source::BlockchainOfframpTransfer
            )
          )
        end
        attr_reader :blockchain_offramp_transfer

        sig do
          params(
            blockchain_offramp_transfer:
              T.nilable(
                Increase::PendingTransaction::Source::BlockchainOfframpTransfer::OrHash
              )
          ).void
        end
        attr_writer :blockchain_offramp_transfer

        # A Blockchain On-Ramp Transfer Instruction object. This field will be present in
        # the JSON response if and only if `category` is equal to
        # `blockchain_onramp_transfer_instruction`.
        sig do
          returns(
            T.nilable(
              Increase::PendingTransaction::Source::BlockchainOnrampTransferInstruction
            )
          )
        end
        attr_reader :blockchain_onramp_transfer_instruction

        sig do
          params(
            blockchain_onramp_transfer_instruction:
              T.nilable(
                Increase::PendingTransaction::Source::BlockchainOnrampTransferInstruction::OrHash
              )
          ).void
        end
        attr_writer :blockchain_onramp_transfer_instruction

        # A Card Authorization object. This field will be present in the JSON response if
        # and only if `category` is equal to `card_authorization`. Card Authorizations are
        # temporary holds placed on a customer's funds with the intent to later clear a
        # transaction.
        sig do
          returns(
            T.nilable(Increase::PendingTransaction::Source::CardAuthorization)
          )
        end
        attr_reader :card_authorization

        sig do
          params(
            card_authorization:
              T.nilable(
                Increase::PendingTransaction::Source::CardAuthorization::OrHash
              )
          ).void
        end
        attr_writer :card_authorization

        # A Card Push Transfer Instruction object. This field will be present in the JSON
        # response if and only if `category` is equal to `card_push_transfer_instruction`.
        sig do
          returns(
            T.nilable(
              Increase::PendingTransaction::Source::CardPushTransferInstruction
            )
          )
        end
        attr_reader :card_push_transfer_instruction

        sig do
          params(
            card_push_transfer_instruction:
              T.nilable(
                Increase::PendingTransaction::Source::CardPushTransferInstruction::OrHash
              )
          ).void
        end
        attr_writer :card_push_transfer_instruction

        # A Check Deposit Instruction object. This field will be present in the JSON
        # response if and only if `category` is equal to `check_deposit_instruction`.
        sig do
          returns(
            T.nilable(
              Increase::PendingTransaction::Source::CheckDepositInstruction
            )
          )
        end
        attr_reader :check_deposit_instruction

        sig do
          params(
            check_deposit_instruction:
              T.nilable(
                Increase::PendingTransaction::Source::CheckDepositInstruction::OrHash
              )
          ).void
        end
        attr_writer :check_deposit_instruction

        # A Check Transfer Instruction object. This field will be present in the JSON
        # response if and only if `category` is equal to `check_transfer_instruction`.
        sig do
          returns(
            T.nilable(
              Increase::PendingTransaction::Source::CheckTransferInstruction
            )
          )
        end
        attr_reader :check_transfer_instruction

        sig do
          params(
            check_transfer_instruction:
              T.nilable(
                Increase::PendingTransaction::Source::CheckTransferInstruction::OrHash
              )
          ).void
        end
        attr_writer :check_transfer_instruction

        # A FedNow Transfer Instruction object. This field will be present in the JSON
        # response if and only if `category` is equal to `fednow_transfer_instruction`.
        sig do
          returns(
            T.nilable(
              Increase::PendingTransaction::Source::FednowTransferInstruction
            )
          )
        end
        attr_reader :fednow_transfer_instruction

        sig do
          params(
            fednow_transfer_instruction:
              T.nilable(
                Increase::PendingTransaction::Source::FednowTransferInstruction::OrHash
              )
          ).void
        end
        attr_writer :fednow_transfer_instruction

        # An Inbound FedNow Transfer Return object. This field will be present in the JSON
        # response if and only if `category` is equal to `inbound_fednow_transfer_return`.
        # An Inbound FedNow Transfer Return is created when Increase has received a FedNow
        # transfer and the User requests that it be returned.
        sig do
          returns(
            T.nilable(
              Increase::PendingTransaction::Source::InboundFednowTransferReturn
            )
          )
        end
        attr_reader :inbound_fednow_transfer_return

        sig do
          params(
            inbound_fednow_transfer_return:
              T.nilable(
                Increase::PendingTransaction::Source::InboundFednowTransferReturn::OrHash
              )
          ).void
        end
        attr_writer :inbound_fednow_transfer_return

        # An Inbound Funds Hold object. This field will be present in the JSON response if
        # and only if `category` is equal to `inbound_funds_hold`. We hold funds for
        # certain transaction types to account for return windows where funds might still
        # be clawed back by the sending institution.
        sig do
          returns(
            T.nilable(Increase::PendingTransaction::Source::InboundFundsHold)
          )
        end
        attr_reader :inbound_funds_hold

        sig do
          params(
            inbound_funds_hold:
              T.nilable(
                Increase::PendingTransaction::Source::InboundFundsHold::OrHash
              )
          ).void
        end
        attr_writer :inbound_funds_hold

        # An Inbound Wire Transfer Reversal object. This field will be present in the JSON
        # response if and only if `category` is equal to `inbound_wire_transfer_reversal`.
        # An Inbound Wire Transfer Reversal is created when Increase has received a wire
        # and the User requests that it be reversed.
        sig do
          returns(
            T.nilable(
              Increase::PendingTransaction::Source::InboundWireTransferReversal
            )
          )
        end
        attr_reader :inbound_wire_transfer_reversal

        sig do
          params(
            inbound_wire_transfer_reversal:
              T.nilable(
                Increase::PendingTransaction::Source::InboundWireTransferReversal::OrHash
              )
          ).void
        end
        attr_writer :inbound_wire_transfer_reversal

        # If the category of this object is equal to `other`, this field will contain an
        # empty object, otherwise it will contain null.
        sig { returns(T.nilable(Increase::PendingTransaction::Source::Other)) }
        attr_reader :other

        sig do
          params(
            other:
              T.nilable(Increase::PendingTransaction::Source::Other::OrHash)
          ).void
        end
        attr_writer :other

        # A Real-Time Payments Transfer Instruction object. This field will be present in
        # the JSON response if and only if `category` is equal to
        # `real_time_payments_transfer_instruction`.
        sig do
          returns(
            T.nilable(
              Increase::PendingTransaction::Source::RealTimePaymentsTransferInstruction
            )
          )
        end
        attr_reader :real_time_payments_transfer_instruction

        sig do
          params(
            real_time_payments_transfer_instruction:
              T.nilable(
                Increase::PendingTransaction::Source::RealTimePaymentsTransferInstruction::OrHash
              )
          ).void
        end
        attr_writer :real_time_payments_transfer_instruction

        # A SEPA Instant Transfer Instruction object. This field will be present in the
        # JSON response if and only if `category` is equal to
        # `sepa_instant_transfer_instruction`.
        sig do
          returns(
            T.nilable(
              Increase::PendingTransaction::Source::SepaInstantTransferInstruction
            )
          )
        end
        attr_reader :sepa_instant_transfer_instruction

        sig do
          params(
            sepa_instant_transfer_instruction:
              T.nilable(
                Increase::PendingTransaction::Source::SepaInstantTransferInstruction::OrHash
              )
          ).void
        end
        attr_writer :sepa_instant_transfer_instruction

        # A Swift Transfer Instruction object. This field will be present in the JSON
        # response if and only if `category` is equal to `swift_transfer_instruction`.
        sig do
          returns(
            T.nilable(
              Increase::PendingTransaction::Source::SwiftTransferInstruction
            )
          )
        end
        attr_reader :swift_transfer_instruction

        sig do
          params(
            swift_transfer_instruction:
              T.nilable(
                Increase::PendingTransaction::Source::SwiftTransferInstruction::OrHash
              )
          ).void
        end
        attr_writer :swift_transfer_instruction

        # An UK Faster Payment System Transfer Instruction object. This field will be
        # present in the JSON response if and only if `category` is equal to
        # `uk_faster_payment_system_transfer_instruction`.
        sig do
          returns(
            T.nilable(
              Increase::PendingTransaction::Source::UkFasterPaymentSystemTransferInstruction
            )
          )
        end
        attr_reader :uk_faster_payment_system_transfer_instruction

        sig do
          params(
            uk_faster_payment_system_transfer_instruction:
              T.nilable(
                Increase::PendingTransaction::Source::UkFasterPaymentSystemTransferInstruction::OrHash
              )
          ).void
        end
        attr_writer :uk_faster_payment_system_transfer_instruction

        # An User Initiated Hold object. This field will be present in the JSON response
        # if and only if `category` is equal to `user_initiated_hold`. Created when a user
        # initiates a hold on funds in their account.
        sig { returns(T.nilable(T::Hash[Symbol, T.anything])) }
        attr_accessor :user_initiated_hold

        # A Wire Transfer Instruction object. This field will be present in the JSON
        # response if and only if `category` is equal to `wire_transfer_instruction`.
        sig do
          returns(
            T.nilable(
              Increase::PendingTransaction::Source::WireTransferInstruction
            )
          )
        end
        attr_reader :wire_transfer_instruction

        sig do
          params(
            wire_transfer_instruction:
              T.nilable(
                Increase::PendingTransaction::Source::WireTransferInstruction::OrHash
              )
          ).void
        end
        attr_writer :wire_transfer_instruction

        # This is an object giving more details on the network-level event that caused the
        # Pending Transaction. For example, for a card transaction this lists the
        # merchant's industry and location.
        sig do
          params(
            category: Increase::PendingTransaction::Source::Category::OrSymbol,
            account_transfer_instruction:
              T.nilable(
                Increase::PendingTransaction::Source::AccountTransferInstruction::OrHash
              ),
            ach_transfer_instruction:
              T.nilable(
                Increase::PendingTransaction::Source::ACHTransferInstruction::OrHash
              ),
            blockchain_offramp_transfer:
              T.nilable(
                Increase::PendingTransaction::Source::BlockchainOfframpTransfer::OrHash
              ),
            blockchain_onramp_transfer_instruction:
              T.nilable(
                Increase::PendingTransaction::Source::BlockchainOnrampTransferInstruction::OrHash
              ),
            card_authorization:
              T.nilable(
                Increase::PendingTransaction::Source::CardAuthorization::OrHash
              ),
            card_push_transfer_instruction:
              T.nilable(
                Increase::PendingTransaction::Source::CardPushTransferInstruction::OrHash
              ),
            check_deposit_instruction:
              T.nilable(
                Increase::PendingTransaction::Source::CheckDepositInstruction::OrHash
              ),
            check_transfer_instruction:
              T.nilable(
                Increase::PendingTransaction::Source::CheckTransferInstruction::OrHash
              ),
            fednow_transfer_instruction:
              T.nilable(
                Increase::PendingTransaction::Source::FednowTransferInstruction::OrHash
              ),
            inbound_fednow_transfer_return:
              T.nilable(
                Increase::PendingTransaction::Source::InboundFednowTransferReturn::OrHash
              ),
            inbound_funds_hold:
              T.nilable(
                Increase::PendingTransaction::Source::InboundFundsHold::OrHash
              ),
            inbound_wire_transfer_reversal:
              T.nilable(
                Increase::PendingTransaction::Source::InboundWireTransferReversal::OrHash
              ),
            other:
              T.nilable(Increase::PendingTransaction::Source::Other::OrHash),
            real_time_payments_transfer_instruction:
              T.nilable(
                Increase::PendingTransaction::Source::RealTimePaymentsTransferInstruction::OrHash
              ),
            sepa_instant_transfer_instruction:
              T.nilable(
                Increase::PendingTransaction::Source::SepaInstantTransferInstruction::OrHash
              ),
            swift_transfer_instruction:
              T.nilable(
                Increase::PendingTransaction::Source::SwiftTransferInstruction::OrHash
              ),
            uk_faster_payment_system_transfer_instruction:
              T.nilable(
                Increase::PendingTransaction::Source::UkFasterPaymentSystemTransferInstruction::OrHash
              ),
            user_initiated_hold: T.nilable(T::Hash[Symbol, T.anything]),
            wire_transfer_instruction:
              T.nilable(
                Increase::PendingTransaction::Source::WireTransferInstruction::OrHash
              )
          ).returns(T.attached_class)
        end
        def self.new(
          # The type of the resource. We may add additional possible values for this enum
          # over time; your application should be able to handle such additions gracefully.
          category:,
          # An Account Transfer Instruction object. This field will be present in the JSON
          # response if and only if `category` is equal to `account_transfer_instruction`.
          account_transfer_instruction: nil,
          # An ACH Transfer Instruction object. This field will be present in the JSON
          # response if and only if `category` is equal to `ach_transfer_instruction`.
          ach_transfer_instruction: nil,
          # A Blockchain Off-Ramp Transfer object. This field will be present in the JSON
          # response if and only if `category` is equal to `blockchain_offramp_transfer`.
          # Blockchain Off-Ramp Transfers move funds from a Blockchain Address to an
          # Account. They're automatically created when funds land in a Blockchain Address.
          blockchain_offramp_transfer: nil,
          # A Blockchain On-Ramp Transfer Instruction object. This field will be present in
          # the JSON response if and only if `category` is equal to
          # `blockchain_onramp_transfer_instruction`.
          blockchain_onramp_transfer_instruction: nil,
          # A Card Authorization object. This field will be present in the JSON response if
          # and only if `category` is equal to `card_authorization`. Card Authorizations are
          # temporary holds placed on a customer's funds with the intent to later clear a
          # transaction.
          card_authorization: nil,
          # A Card Push Transfer Instruction object. This field will be present in the JSON
          # response if and only if `category` is equal to `card_push_transfer_instruction`.
          card_push_transfer_instruction: nil,
          # A Check Deposit Instruction object. This field will be present in the JSON
          # response if and only if `category` is equal to `check_deposit_instruction`.
          check_deposit_instruction: nil,
          # A Check Transfer Instruction object. This field will be present in the JSON
          # response if and only if `category` is equal to `check_transfer_instruction`.
          check_transfer_instruction: nil,
          # A FedNow Transfer Instruction object. This field will be present in the JSON
          # response if and only if `category` is equal to `fednow_transfer_instruction`.
          fednow_transfer_instruction: nil,
          # An Inbound FedNow Transfer Return object. This field will be present in the JSON
          # response if and only if `category` is equal to `inbound_fednow_transfer_return`.
          # An Inbound FedNow Transfer Return is created when Increase has received a FedNow
          # transfer and the User requests that it be returned.
          inbound_fednow_transfer_return: nil,
          # An Inbound Funds Hold object. This field will be present in the JSON response if
          # and only if `category` is equal to `inbound_funds_hold`. We hold funds for
          # certain transaction types to account for return windows where funds might still
          # be clawed back by the sending institution.
          inbound_funds_hold: nil,
          # An Inbound Wire Transfer Reversal object. This field will be present in the JSON
          # response if and only if `category` is equal to `inbound_wire_transfer_reversal`.
          # An Inbound Wire Transfer Reversal is created when Increase has received a wire
          # and the User requests that it be reversed.
          inbound_wire_transfer_reversal: nil,
          # If the category of this object is equal to `other`, this field will contain an
          # empty object, otherwise it will contain null.
          other: nil,
          # A Real-Time Payments Transfer Instruction object. This field will be present in
          # the JSON response if and only if `category` is equal to
          # `real_time_payments_transfer_instruction`.
          real_time_payments_transfer_instruction: nil,
          # A SEPA Instant Transfer Instruction object. This field will be present in the
          # JSON response if and only if `category` is equal to
          # `sepa_instant_transfer_instruction`.
          sepa_instant_transfer_instruction: nil,
          # A Swift Transfer Instruction object. This field will be present in the JSON
          # response if and only if `category` is equal to `swift_transfer_instruction`.
          swift_transfer_instruction: nil,
          # An UK Faster Payment System Transfer Instruction object. This field will be
          # present in the JSON response if and only if `category` is equal to
          # `uk_faster_payment_system_transfer_instruction`.
          uk_faster_payment_system_transfer_instruction: nil,
          # An User Initiated Hold object. This field will be present in the JSON response
          # if and only if `category` is equal to `user_initiated_hold`. Created when a user
          # initiates a hold on funds in their account.
          user_initiated_hold: nil,
          # A Wire Transfer Instruction object. This field will be present in the JSON
          # response if and only if `category` is equal to `wire_transfer_instruction`.
          wire_transfer_instruction: nil
        )
        end

        sig do
          override.returns(
            {
              category:
                Increase::PendingTransaction::Source::Category::TaggedSymbol,
              account_transfer_instruction:
                T.nilable(
                  Increase::PendingTransaction::Source::AccountTransferInstruction
                ),
              ach_transfer_instruction:
                T.nilable(
                  Increase::PendingTransaction::Source::ACHTransferInstruction
                ),
              blockchain_offramp_transfer:
                T.nilable(
                  Increase::PendingTransaction::Source::BlockchainOfframpTransfer
                ),
              blockchain_onramp_transfer_instruction:
                T.nilable(
                  Increase::PendingTransaction::Source::BlockchainOnrampTransferInstruction
                ),
              card_authorization:
                T.nilable(
                  Increase::PendingTransaction::Source::CardAuthorization
                ),
              card_push_transfer_instruction:
                T.nilable(
                  Increase::PendingTransaction::Source::CardPushTransferInstruction
                ),
              check_deposit_instruction:
                T.nilable(
                  Increase::PendingTransaction::Source::CheckDepositInstruction
                ),
              check_transfer_instruction:
                T.nilable(
                  Increase::PendingTransaction::Source::CheckTransferInstruction
                ),
              fednow_transfer_instruction:
                T.nilable(
                  Increase::PendingTransaction::Source::FednowTransferInstruction
                ),
              inbound_fednow_transfer_return:
                T.nilable(
                  Increase::PendingTransaction::Source::InboundFednowTransferReturn
                ),
              inbound_funds_hold:
                T.nilable(
                  Increase::PendingTransaction::Source::InboundFundsHold
                ),
              inbound_wire_transfer_reversal:
                T.nilable(
                  Increase::PendingTransaction::Source::InboundWireTransferReversal
                ),
              other: T.nilable(Increase::PendingTransaction::Source::Other),
              real_time_payments_transfer_instruction:
                T.nilable(
                  Increase::PendingTransaction::Source::RealTimePaymentsTransferInstruction
                ),
              sepa_instant_transfer_instruction:
                T.nilable(
                  Increase::PendingTransaction::Source::SepaInstantTransferInstruction
                ),
              swift_transfer_instruction:
                T.nilable(
                  Increase::PendingTransaction::Source::SwiftTransferInstruction
                ),
              uk_faster_payment_system_transfer_instruction:
                T.nilable(
                  Increase::PendingTransaction::Source::UkFasterPaymentSystemTransferInstruction
                ),
              user_initiated_hold: T.nilable(T::Hash[Symbol, T.anything]),
              wire_transfer_instruction:
                T.nilable(
                  Increase::PendingTransaction::Source::WireTransferInstruction
                )
            }
          )
        end
        def to_hash
        end

        # The type of the resource. We may add additional possible values for this enum
        # over time; your application should be able to handle such additions gracefully.
        module Category
          extend Increase::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, Increase::PendingTransaction::Source::Category)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          # Account Transfer Instruction: details will be under the `account_transfer_instruction` object.
          ACCOUNT_TRANSFER_INSTRUCTION =
            T.let(
              :account_transfer_instruction,
              Increase::PendingTransaction::Source::Category::TaggedSymbol
            )

          # ACH Transfer Instruction: details will be under the `ach_transfer_instruction` object.
          ACH_TRANSFER_INSTRUCTION =
            T.let(
              :ach_transfer_instruction,
              Increase::PendingTransaction::Source::Category::TaggedSymbol
            )

          # Card Authorization: details will be under the `card_authorization` object.
          CARD_AUTHORIZATION =
            T.let(
              :card_authorization,
              Increase::PendingTransaction::Source::Category::TaggedSymbol
            )

          # Check Deposit Instruction: details will be under the `check_deposit_instruction` object.
          CHECK_DEPOSIT_INSTRUCTION =
            T.let(
              :check_deposit_instruction,
              Increase::PendingTransaction::Source::Category::TaggedSymbol
            )

          # Check Transfer Instruction: details will be under the `check_transfer_instruction` object.
          CHECK_TRANSFER_INSTRUCTION =
            T.let(
              :check_transfer_instruction,
              Increase::PendingTransaction::Source::Category::TaggedSymbol
            )

          # FedNow Transfer Instruction: details will be under the `fednow_transfer_instruction` object.
          FEDNOW_TRANSFER_INSTRUCTION =
            T.let(
              :fednow_transfer_instruction,
              Increase::PendingTransaction::Source::Category::TaggedSymbol
            )

          # Inbound FedNow Transfer Return: details will be under the `inbound_fednow_transfer_return` object.
          INBOUND_FEDNOW_TRANSFER_RETURN =
            T.let(
              :inbound_fednow_transfer_return,
              Increase::PendingTransaction::Source::Category::TaggedSymbol
            )

          # Inbound Funds Hold: details will be under the `inbound_funds_hold` object.
          INBOUND_FUNDS_HOLD =
            T.let(
              :inbound_funds_hold,
              Increase::PendingTransaction::Source::Category::TaggedSymbol
            )

          # User Initiated Hold: details will be under the `user_initiated_hold` object.
          USER_INITIATED_HOLD =
            T.let(
              :user_initiated_hold,
              Increase::PendingTransaction::Source::Category::TaggedSymbol
            )

          # Real-Time Payments Transfer Instruction: details will be under the `real_time_payments_transfer_instruction` object.
          REAL_TIME_PAYMENTS_TRANSFER_INSTRUCTION =
            T.let(
              :real_time_payments_transfer_instruction,
              Increase::PendingTransaction::Source::Category::TaggedSymbol
            )

          # Wire Transfer Instruction: details will be under the `wire_transfer_instruction` object.
          WIRE_TRANSFER_INSTRUCTION =
            T.let(
              :wire_transfer_instruction,
              Increase::PendingTransaction::Source::Category::TaggedSymbol
            )

          # Inbound Wire Transfer Reversal: details will be under the `inbound_wire_transfer_reversal` object.
          INBOUND_WIRE_TRANSFER_REVERSAL =
            T.let(
              :inbound_wire_transfer_reversal,
              Increase::PendingTransaction::Source::Category::TaggedSymbol
            )

          # Swift Transfer Instruction: details will be under the `swift_transfer_instruction` object.
          SWIFT_TRANSFER_INSTRUCTION =
            T.let(
              :swift_transfer_instruction,
              Increase::PendingTransaction::Source::Category::TaggedSymbol
            )

          # Card Push Transfer Instruction: details will be under the `card_push_transfer_instruction` object.
          CARD_PUSH_TRANSFER_INSTRUCTION =
            T.let(
              :card_push_transfer_instruction,
              Increase::PendingTransaction::Source::Category::TaggedSymbol
            )

          # Blockchain On-Ramp Transfer Instruction: details will be under the `blockchain_onramp_transfer_instruction` object.
          BLOCKCHAIN_ONRAMP_TRANSFER_INSTRUCTION =
            T.let(
              :blockchain_onramp_transfer_instruction,
              Increase::PendingTransaction::Source::Category::TaggedSymbol
            )

          # Blockchain Off-Ramp Transfer: details will be under the `blockchain_offramp_transfer` object.
          BLOCKCHAIN_OFFRAMP_TRANSFER =
            T.let(
              :blockchain_offramp_transfer,
              Increase::PendingTransaction::Source::Category::TaggedSymbol
            )

          # UK Faster Payment System Transfer Instruction: details will be under the `uk_faster_payment_system_transfer_instruction` object.
          UK_FASTER_PAYMENT_SYSTEM_TRANSFER_INSTRUCTION =
            T.let(
              :uk_faster_payment_system_transfer_instruction,
              Increase::PendingTransaction::Source::Category::TaggedSymbol
            )

          # SEPA Instant Transfer Instruction: details will be under the `sepa_instant_transfer_instruction` object.
          SEPA_INSTANT_TRANSFER_INSTRUCTION =
            T.let(
              :sepa_instant_transfer_instruction,
              Increase::PendingTransaction::Source::Category::TaggedSymbol
            )

          # The Pending Transaction was made for an undocumented or deprecated reason.
          OTHER =
            T.let(
              :other,
              Increase::PendingTransaction::Source::Category::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Increase::PendingTransaction::Source::Category::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        class AccountTransferInstruction < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::PendingTransaction::Source::AccountTransferInstruction,
                Increase::Internal::AnyHash
              )
            end

          # The pending amount in the minor unit of the transaction's currency. For dollars,
          # for example, this is cents.
          sig { returns(Integer) }
          attr_accessor :amount

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the destination
          # account currency.
          sig do
            returns(
              Increase::PendingTransaction::Source::AccountTransferInstruction::Currency::TaggedSymbol
            )
          end
          attr_accessor :currency

          # The identifier of the Account Transfer that led to this Pending Transaction.
          sig { returns(String) }
          attr_accessor :transfer_id

          # An Account Transfer Instruction object. This field will be present in the JSON
          # response if and only if `category` is equal to `account_transfer_instruction`.
          sig do
            params(
              amount: Integer,
              currency:
                Increase::PendingTransaction::Source::AccountTransferInstruction::Currency::OrSymbol,
              transfer_id: String
            ).returns(T.attached_class)
          end
          def self.new(
            # The pending amount in the minor unit of the transaction's currency. For dollars,
            # for example, this is cents.
            amount:,
            # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the destination
            # account currency.
            currency:,
            # The identifier of the Account Transfer that led to this Pending Transaction.
            transfer_id:
          )
          end

          sig do
            override.returns(
              {
                amount: Integer,
                currency:
                  Increase::PendingTransaction::Source::AccountTransferInstruction::Currency::TaggedSymbol,
                transfer_id: String
              }
            )
          end
          def to_hash
          end

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the destination
          # account currency.
          module Currency
            extend Increase::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Increase::PendingTransaction::Source::AccountTransferInstruction::Currency
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            # US Dollar (USD)
            USD =
              T.let(
                :USD,
                Increase::PendingTransaction::Source::AccountTransferInstruction::Currency::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::PendingTransaction::Source::AccountTransferInstruction::Currency::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class ACHTransferInstruction < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::PendingTransaction::Source::ACHTransferInstruction,
                Increase::Internal::AnyHash
              )
            end

          # The pending amount in USD cents.
          sig { returns(Integer) }
          attr_accessor :amount

          # The identifier of the ACH Transfer that led to this Pending Transaction.
          sig { returns(String) }
          attr_accessor :transfer_id

          # An ACH Transfer Instruction object. This field will be present in the JSON
          # response if and only if `category` is equal to `ach_transfer_instruction`.
          sig do
            params(amount: Integer, transfer_id: String).returns(
              T.attached_class
            )
          end
          def self.new(
            # The pending amount in USD cents.
            amount:,
            # The identifier of the ACH Transfer that led to this Pending Transaction.
            transfer_id:
          )
          end

          sig { override.returns({ amount: Integer, transfer_id: String }) }
          def to_hash
          end
        end

        class BlockchainOfframpTransfer < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::PendingTransaction::Source::BlockchainOfframpTransfer,
                Increase::Internal::AnyHash
              )
            end

          # The Blockchain Off-Ramp Transfer's identifier.
          sig { returns(String) }
          attr_accessor :id

          # The token that was received.
          sig do
            returns(
              Increase::PendingTransaction::Source::BlockchainOfframpTransfer::Token::TaggedSymbol
            )
          end
          attr_accessor :token

          # The transfer amount in USD cents.
          sig { returns(Integer) }
          attr_accessor :amount

          # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
          # the transfer was created.
          sig { returns(Time) }
          attr_accessor :created_at

          # The Account the funds were transferred into.
          sig { returns(String) }
          attr_accessor :destination_account_id

          # The transaction hash of the blockchain transaction that initiated this transfer.
          sig { returns(String) }
          attr_accessor :initiating_transaction_hash

          # The Blockchain Address from which the transfer originated.
          sig { returns(String) }
          attr_accessor :source_blockchain_address_id

          # The lifecycle status of the transfer.
          sig do
            returns(
              Increase::PendingTransaction::Source::BlockchainOfframpTransfer::Status::TaggedSymbol
            )
          end
          attr_accessor :status

          # The Transaction crediting the Account once the transfer is settled.
          sig { returns(T.nilable(String)) }
          attr_accessor :transaction_id

          # A constant representing the object's type. For this resource it will always be
          # `blockchain_offramp_transfer`.
          sig do
            returns(
              Increase::PendingTransaction::Source::BlockchainOfframpTransfer::Type::TaggedSymbol
            )
          end
          attr_accessor :type

          # A Blockchain Off-Ramp Transfer object. This field will be present in the JSON
          # response if and only if `category` is equal to `blockchain_offramp_transfer`.
          # Blockchain Off-Ramp Transfers move funds from a Blockchain Address to an
          # Account. They're automatically created when funds land in a Blockchain Address.
          sig do
            params(
              id: String,
              token:
                Increase::PendingTransaction::Source::BlockchainOfframpTransfer::Token::OrSymbol,
              amount: Integer,
              created_at: Time,
              destination_account_id: String,
              initiating_transaction_hash: String,
              source_blockchain_address_id: String,
              status:
                Increase::PendingTransaction::Source::BlockchainOfframpTransfer::Status::OrSymbol,
              transaction_id: T.nilable(String),
              type:
                Increase::PendingTransaction::Source::BlockchainOfframpTransfer::Type::OrSymbol
            ).returns(T.attached_class)
          end
          def self.new(
            # The Blockchain Off-Ramp Transfer's identifier.
            id:,
            # The token that was received.
            token:,
            # The transfer amount in USD cents.
            amount:,
            # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
            # the transfer was created.
            created_at:,
            # The Account the funds were transferred into.
            destination_account_id:,
            # The transaction hash of the blockchain transaction that initiated this transfer.
            initiating_transaction_hash:,
            # The Blockchain Address from which the transfer originated.
            source_blockchain_address_id:,
            # The lifecycle status of the transfer.
            status:,
            # The Transaction crediting the Account once the transfer is settled.
            transaction_id:,
            # A constant representing the object's type. For this resource it will always be
            # `blockchain_offramp_transfer`.
            type:
          )
          end

          sig do
            override.returns(
              {
                id: String,
                token:
                  Increase::PendingTransaction::Source::BlockchainOfframpTransfer::Token::TaggedSymbol,
                amount: Integer,
                created_at: Time,
                destination_account_id: String,
                initiating_transaction_hash: String,
                source_blockchain_address_id: String,
                status:
                  Increase::PendingTransaction::Source::BlockchainOfframpTransfer::Status::TaggedSymbol,
                transaction_id: T.nilable(String),
                type:
                  Increase::PendingTransaction::Source::BlockchainOfframpTransfer::Type::TaggedSymbol
              }
            )
          end
          def to_hash
          end

          # The token that was received.
          module Token
            extend Increase::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Increase::PendingTransaction::Source::BlockchainOfframpTransfer::Token
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            # A USD stablecoin issued by Circle.
            USDC =
              T.let(
                :usdc,
                Increase::PendingTransaction::Source::BlockchainOfframpTransfer::Token::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::PendingTransaction::Source::BlockchainOfframpTransfer::Token::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          # The lifecycle status of the transfer.
          module Status
            extend Increase::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Increase::PendingTransaction::Source::BlockchainOfframpTransfer::Status
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            # The transfer is pending settlement at Increase.
            PENDING_SETTLEMENT =
              T.let(
                :pending_settlement,
                Increase::PendingTransaction::Source::BlockchainOfframpTransfer::Status::TaggedSymbol
              )

            # The transfer has been settled and funds have been credited.
            SETTLED =
              T.let(
                :settled,
                Increase::PendingTransaction::Source::BlockchainOfframpTransfer::Status::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::PendingTransaction::Source::BlockchainOfframpTransfer::Status::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          # A constant representing the object's type. For this resource it will always be
          # `blockchain_offramp_transfer`.
          module Type
            extend Increase::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Increase::PendingTransaction::Source::BlockchainOfframpTransfer::Type
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            BLOCKCHAIN_OFFRAMP_TRANSFER =
              T.let(
                :blockchain_offramp_transfer,
                Increase::PendingTransaction::Source::BlockchainOfframpTransfer::Type::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::PendingTransaction::Source::BlockchainOfframpTransfer::Type::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class BlockchainOnrampTransferInstruction < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::PendingTransaction::Source::BlockchainOnrampTransferInstruction,
                Increase::Internal::AnyHash
              )
            end

          # The transfer amount in USD cents.
          sig { returns(Integer) }
          attr_accessor :amount

          # The blockchain address the funds are being sent to.
          sig { returns(String) }
          attr_accessor :destination_blockchain_address

          # The identifier of the Blockchain On-Ramp Transfer that led to this Pending
          # Transaction.
          sig { returns(String) }
          attr_accessor :transfer_id

          # A Blockchain On-Ramp Transfer Instruction object. This field will be present in
          # the JSON response if and only if `category` is equal to
          # `blockchain_onramp_transfer_instruction`.
          sig do
            params(
              amount: Integer,
              destination_blockchain_address: String,
              transfer_id: String
            ).returns(T.attached_class)
          end
          def self.new(
            # The transfer amount in USD cents.
            amount:,
            # The blockchain address the funds are being sent to.
            destination_blockchain_address:,
            # The identifier of the Blockchain On-Ramp Transfer that led to this Pending
            # Transaction.
            transfer_id:
          )
          end

          sig do
            override.returns(
              {
                amount: Integer,
                destination_blockchain_address: String,
                transfer_id: String
              }
            )
          end
          def to_hash
          end
        end

        class CardAuthorization < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::PendingTransaction::Source::CardAuthorization,
                Increase::Internal::AnyHash
              )
            end

          # The Card Authorization identifier.
          sig { returns(String) }
          attr_accessor :id

          # Whether this authorization was approved by Increase, the card network through
          # stand-in processing, or the user through a real-time decision.
          sig do
            returns(
              Increase::PendingTransaction::Source::CardAuthorization::Actioner::TaggedSymbol
            )
          end
          attr_accessor :actioner

          # Additional amounts associated with the card authorization, such as ATM surcharge
          # fees. These are usually a subset of the `amount` field and are used to provide
          # more detailed information about the transaction.
          sig do
            returns(
              Increase::PendingTransaction::Source::CardAuthorization::AdditionalAmounts
            )
          end
          attr_reader :additional_amounts

          sig do
            params(
              additional_amounts:
                Increase::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::OrHash
            ).void
          end
          attr_writer :additional_amounts

          # The pending amount in the minor unit of the transaction's currency. For dollars,
          # for example, this is cents.
          sig { returns(Integer) }
          attr_accessor :amount

          # The ID of the Card Payment this transaction belongs to.
          sig { returns(String) }
          attr_accessor :card_payment_id

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
          # transaction's currency.
          sig do
            returns(
              Increase::PendingTransaction::Source::CardAuthorization::Currency::TaggedSymbol
            )
          end
          attr_accessor :currency

          # If the authorization was made via a Digital Wallet Token (such as an Apple Pay
          # purchase), the identifier of the token that was used.
          sig { returns(T.nilable(String)) }
          attr_accessor :digital_wallet_token_id

          # The direction describes the direction the funds will move, either from the
          # cardholder to the merchant or from the merchant to the cardholder.
          sig do
            returns(
              Increase::PendingTransaction::Source::CardAuthorization::Direction::TaggedSymbol
            )
          end
          attr_accessor :direction

          # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) time at which this
          # authorization will expire and the pending transaction will be released.
          sig { returns(Time) }
          attr_accessor :expires_at

          # The healthcare-related fields for this authorization. Only present for specific
          # programs.
          sig do
            returns(
              T.nilable(
                Increase::PendingTransaction::Source::CardAuthorization::Healthcare
              )
            )
          end
          attr_reader :healthcare

          sig do
            params(
              healthcare:
                T.nilable(
                  Increase::PendingTransaction::Source::CardAuthorization::Healthcare::OrHash
                )
            ).void
          end
          attr_writer :healthcare

          # The merchant identifier (commonly abbreviated as MID) of the merchant the card
          # is transacting with.
          sig { returns(String) }
          attr_accessor :merchant_acceptor_id

          # The Merchant Category Code (commonly abbreviated as MCC) of the merchant the
          # card is transacting with.
          sig { returns(String) }
          attr_accessor :merchant_category_code

          # The city the merchant resides in.
          sig { returns(T.nilable(String)) }
          attr_accessor :merchant_city

          # The country the merchant resides in.
          sig { returns(String) }
          attr_accessor :merchant_country

          # The merchant descriptor of the merchant the card is transacting with.
          sig { returns(String) }
          attr_accessor :merchant_descriptor

          # The merchant's postal code. For US merchants this is either a 5-digit or 9-digit
          # ZIP code, where the first 5 and last 4 are separated by a dash.
          sig { returns(T.nilable(String)) }
          attr_accessor :merchant_postal_code

          # The state the merchant resides in.
          sig { returns(T.nilable(String)) }
          attr_accessor :merchant_state

          # Fields specific to the `network`.
          sig do
            returns(
              Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails
            )
          end
          attr_reader :network_details

          sig do
            params(
              network_details:
                Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::OrHash
            ).void
          end
          attr_writer :network_details

          # Network-specific identifiers for a specific request or transaction.
          sig do
            returns(
              Increase::PendingTransaction::Source::CardAuthorization::NetworkIdentifiers
            )
          end
          attr_reader :network_identifiers

          sig do
            params(
              network_identifiers:
                Increase::PendingTransaction::Source::CardAuthorization::NetworkIdentifiers::OrHash
            ).void
          end
          attr_writer :network_identifiers

          # The risk score generated by the card network. For Visa this is the Visa Advanced
          # Authorization risk score, from 0 to 99, where 99 is the riskiest. For Pulse the
          # score is from 0 to 999, where 999 is the riskiest.
          sig { returns(T.nilable(Integer)) }
          attr_accessor :network_risk_score

          # The ID of the Card Payment containing the original authorization or card
          # validation this transaction references. For a merchant-initiated transaction,
          # this is the Card Payment from when the card was first stored, which is typically
          # where the CVV2 was verified. The reference this is derived from is supplied by
          # the merchant or their acquirer, so it is not guaranteed to be present.
          sig { returns(T.nilable(String)) }
          attr_accessor :original_card_payment_id

          # The identifier of the Pending Transaction associated with this Transaction.
          sig { returns(T.nilable(String)) }
          attr_accessor :pending_transaction_id

          # If the authorization was made in-person with a physical card, the Physical Card
          # that was used.
          sig { returns(T.nilable(String)) }
          attr_accessor :physical_card_id

          # The pending amount in the minor unit of the transaction's presentment currency.
          sig { returns(Integer) }
          attr_accessor :presentment_amount

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
          # transaction's presentment currency.
          sig { returns(String) }
          attr_accessor :presentment_currency

          # The processing category describes the intent behind the authorization, such as
          # whether it was used for bill payments or an automatic fuel dispenser.
          sig do
            returns(
              Increase::PendingTransaction::Source::CardAuthorization::ProcessingCategory::TaggedSymbol
            )
          end
          attr_accessor :processing_category

          # The identifier of the Real-Time Decision sent to approve or decline this
          # transaction.
          sig { returns(T.nilable(String)) }
          attr_accessor :real_time_decision_id

          # The scheme fees associated with this card authorization.
          sig do
            returns(
              T::Array[
                Increase::PendingTransaction::Source::CardAuthorization::SchemeFee
              ]
            )
          end
          attr_accessor :scheme_fees

          # The terminal identifier (commonly abbreviated as TID) of the terminal the card
          # is transacting with.
          sig { returns(T.nilable(String)) }
          attr_accessor :terminal_id

          # A constant representing the object's type. For this resource it will always be
          # `card_authorization`.
          sig do
            returns(
              Increase::PendingTransaction::Source::CardAuthorization::Type::TaggedSymbol
            )
          end
          attr_accessor :type

          # Fields related to verification of cardholder-provided values.
          sig do
            returns(
              Increase::PendingTransaction::Source::CardAuthorization::Verification
            )
          end
          attr_reader :verification

          sig do
            params(
              verification:
                Increase::PendingTransaction::Source::CardAuthorization::Verification::OrHash
            ).void
          end
          attr_writer :verification

          # A Card Authorization object. This field will be present in the JSON response if
          # and only if `category` is equal to `card_authorization`. Card Authorizations are
          # temporary holds placed on a customer's funds with the intent to later clear a
          # transaction.
          sig do
            params(
              id: String,
              actioner:
                Increase::PendingTransaction::Source::CardAuthorization::Actioner::OrSymbol,
              additional_amounts:
                Increase::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::OrHash,
              amount: Integer,
              card_payment_id: String,
              currency:
                Increase::PendingTransaction::Source::CardAuthorization::Currency::OrSymbol,
              digital_wallet_token_id: T.nilable(String),
              direction:
                Increase::PendingTransaction::Source::CardAuthorization::Direction::OrSymbol,
              expires_at: Time,
              healthcare:
                T.nilable(
                  Increase::PendingTransaction::Source::CardAuthorization::Healthcare::OrHash
                ),
              merchant_acceptor_id: String,
              merchant_category_code: String,
              merchant_city: T.nilable(String),
              merchant_country: String,
              merchant_descriptor: String,
              merchant_postal_code: T.nilable(String),
              merchant_state: T.nilable(String),
              network_details:
                Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::OrHash,
              network_identifiers:
                Increase::PendingTransaction::Source::CardAuthorization::NetworkIdentifiers::OrHash,
              network_risk_score: T.nilable(Integer),
              original_card_payment_id: T.nilable(String),
              pending_transaction_id: T.nilable(String),
              physical_card_id: T.nilable(String),
              presentment_amount: Integer,
              presentment_currency: String,
              processing_category:
                Increase::PendingTransaction::Source::CardAuthorization::ProcessingCategory::OrSymbol,
              real_time_decision_id: T.nilable(String),
              scheme_fees:
                T::Array[
                  Increase::PendingTransaction::Source::CardAuthorization::SchemeFee::OrHash
                ],
              terminal_id: T.nilable(String),
              type:
                Increase::PendingTransaction::Source::CardAuthorization::Type::OrSymbol,
              verification:
                Increase::PendingTransaction::Source::CardAuthorization::Verification::OrHash
            ).returns(T.attached_class)
          end
          def self.new(
            # The Card Authorization identifier.
            id:,
            # Whether this authorization was approved by Increase, the card network through
            # stand-in processing, or the user through a real-time decision.
            actioner:,
            # Additional amounts associated with the card authorization, such as ATM surcharge
            # fees. These are usually a subset of the `amount` field and are used to provide
            # more detailed information about the transaction.
            additional_amounts:,
            # The pending amount in the minor unit of the transaction's currency. For dollars,
            # for example, this is cents.
            amount:,
            # The ID of the Card Payment this transaction belongs to.
            card_payment_id:,
            # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
            # transaction's currency.
            currency:,
            # If the authorization was made via a Digital Wallet Token (such as an Apple Pay
            # purchase), the identifier of the token that was used.
            digital_wallet_token_id:,
            # The direction describes the direction the funds will move, either from the
            # cardholder to the merchant or from the merchant to the cardholder.
            direction:,
            # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) time at which this
            # authorization will expire and the pending transaction will be released.
            expires_at:,
            # The healthcare-related fields for this authorization. Only present for specific
            # programs.
            healthcare:,
            # The merchant identifier (commonly abbreviated as MID) of the merchant the card
            # is transacting with.
            merchant_acceptor_id:,
            # The Merchant Category Code (commonly abbreviated as MCC) of the merchant the
            # card is transacting with.
            merchant_category_code:,
            # The city the merchant resides in.
            merchant_city:,
            # The country the merchant resides in.
            merchant_country:,
            # The merchant descriptor of the merchant the card is transacting with.
            merchant_descriptor:,
            # The merchant's postal code. For US merchants this is either a 5-digit or 9-digit
            # ZIP code, where the first 5 and last 4 are separated by a dash.
            merchant_postal_code:,
            # The state the merchant resides in.
            merchant_state:,
            # Fields specific to the `network`.
            network_details:,
            # Network-specific identifiers for a specific request or transaction.
            network_identifiers:,
            # The risk score generated by the card network. For Visa this is the Visa Advanced
            # Authorization risk score, from 0 to 99, where 99 is the riskiest. For Pulse the
            # score is from 0 to 999, where 999 is the riskiest.
            network_risk_score:,
            # The ID of the Card Payment containing the original authorization or card
            # validation this transaction references. For a merchant-initiated transaction,
            # this is the Card Payment from when the card was first stored, which is typically
            # where the CVV2 was verified. The reference this is derived from is supplied by
            # the merchant or their acquirer, so it is not guaranteed to be present.
            original_card_payment_id:,
            # The identifier of the Pending Transaction associated with this Transaction.
            pending_transaction_id:,
            # If the authorization was made in-person with a physical card, the Physical Card
            # that was used.
            physical_card_id:,
            # The pending amount in the minor unit of the transaction's presentment currency.
            presentment_amount:,
            # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
            # transaction's presentment currency.
            presentment_currency:,
            # The processing category describes the intent behind the authorization, such as
            # whether it was used for bill payments or an automatic fuel dispenser.
            processing_category:,
            # The identifier of the Real-Time Decision sent to approve or decline this
            # transaction.
            real_time_decision_id:,
            # The scheme fees associated with this card authorization.
            scheme_fees:,
            # The terminal identifier (commonly abbreviated as TID) of the terminal the card
            # is transacting with.
            terminal_id:,
            # A constant representing the object's type. For this resource it will always be
            # `card_authorization`.
            type:,
            # Fields related to verification of cardholder-provided values.
            verification:
          )
          end

          sig do
            override.returns(
              {
                id: String,
                actioner:
                  Increase::PendingTransaction::Source::CardAuthorization::Actioner::TaggedSymbol,
                additional_amounts:
                  Increase::PendingTransaction::Source::CardAuthorization::AdditionalAmounts,
                amount: Integer,
                card_payment_id: String,
                currency:
                  Increase::PendingTransaction::Source::CardAuthorization::Currency::TaggedSymbol,
                digital_wallet_token_id: T.nilable(String),
                direction:
                  Increase::PendingTransaction::Source::CardAuthorization::Direction::TaggedSymbol,
                expires_at: Time,
                healthcare:
                  T.nilable(
                    Increase::PendingTransaction::Source::CardAuthorization::Healthcare
                  ),
                merchant_acceptor_id: String,
                merchant_category_code: String,
                merchant_city: T.nilable(String),
                merchant_country: String,
                merchant_descriptor: String,
                merchant_postal_code: T.nilable(String),
                merchant_state: T.nilable(String),
                network_details:
                  Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails,
                network_identifiers:
                  Increase::PendingTransaction::Source::CardAuthorization::NetworkIdentifiers,
                network_risk_score: T.nilable(Integer),
                original_card_payment_id: T.nilable(String),
                pending_transaction_id: T.nilable(String),
                physical_card_id: T.nilable(String),
                presentment_amount: Integer,
                presentment_currency: String,
                processing_category:
                  Increase::PendingTransaction::Source::CardAuthorization::ProcessingCategory::TaggedSymbol,
                real_time_decision_id: T.nilable(String),
                scheme_fees:
                  T::Array[
                    Increase::PendingTransaction::Source::CardAuthorization::SchemeFee
                  ],
                terminal_id: T.nilable(String),
                type:
                  Increase::PendingTransaction::Source::CardAuthorization::Type::TaggedSymbol,
                verification:
                  Increase::PendingTransaction::Source::CardAuthorization::Verification
              }
            )
          end
          def to_hash
          end

          # Whether this authorization was approved by Increase, the card network through
          # stand-in processing, or the user through a real-time decision.
          module Actioner
            extend Increase::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Increase::PendingTransaction::Source::CardAuthorization::Actioner
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            # This object was actioned by the user through a real-time decision.
            USER =
              T.let(
                :user,
                Increase::PendingTransaction::Source::CardAuthorization::Actioner::TaggedSymbol
              )

            # This object was actioned by Increase without user intervention.
            INCREASE =
              T.let(
                :increase,
                Increase::PendingTransaction::Source::CardAuthorization::Actioner::TaggedSymbol
              )

            # This object was actioned by the network, through stand-in processing.
            NETWORK =
              T.let(
                :network,
                Increase::PendingTransaction::Source::CardAuthorization::Actioner::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::PendingTransaction::Source::CardAuthorization::Actioner::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          class AdditionalAmounts < Increase::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Increase::PendingTransaction::Source::CardAuthorization::AdditionalAmounts,
                  Increase::Internal::AnyHash
                )
              end

            # The part of this transaction amount that was for clinic-related services.
            sig do
              returns(
                T.nilable(
                  Increase::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::Clinic
                )
              )
            end
            attr_reader :clinic

            sig do
              params(
                clinic:
                  T.nilable(
                    Increase::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::Clinic::OrHash
                  )
              ).void
            end
            attr_writer :clinic

            # The part of this transaction amount that was for dental-related services.
            sig do
              returns(
                T.nilable(
                  Increase::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::Dental
                )
              )
            end
            attr_reader :dental

            sig do
              params(
                dental:
                  T.nilable(
                    Increase::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::Dental::OrHash
                  )
              ).void
            end
            attr_writer :dental

            # The original pre-authorized amount.
            sig do
              returns(
                T.nilable(
                  Increase::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::Original
                )
              )
            end
            attr_reader :original

            sig do
              params(
                original:
                  T.nilable(
                    Increase::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::Original::OrHash
                  )
              ).void
            end
            attr_writer :original

            # The part of this transaction amount that was for healthcare prescriptions.
            sig do
              returns(
                T.nilable(
                  Increase::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::Prescription
                )
              )
            end
            attr_reader :prescription

            sig do
              params(
                prescription:
                  T.nilable(
                    Increase::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::Prescription::OrHash
                  )
              ).void
            end
            attr_writer :prescription

            # The surcharge amount charged for this transaction by the merchant.
            sig do
              returns(
                T.nilable(
                  Increase::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::Surcharge
                )
              )
            end
            attr_reader :surcharge

            sig do
              params(
                surcharge:
                  T.nilable(
                    Increase::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::Surcharge::OrHash
                  )
              ).void
            end
            attr_writer :surcharge

            # The total amount of a series of incremental authorizations, optionally provided.
            sig do
              returns(
                T.nilable(
                  Increase::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::TotalCumulative
                )
              )
            end
            attr_reader :total_cumulative

            sig do
              params(
                total_cumulative:
                  T.nilable(
                    Increase::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::TotalCumulative::OrHash
                  )
              ).void
            end
            attr_writer :total_cumulative

            # The total amount of healthcare-related additional amounts.
            sig do
              returns(
                T.nilable(
                  Increase::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::TotalHealthcare
                )
              )
            end
            attr_reader :total_healthcare

            sig do
              params(
                total_healthcare:
                  T.nilable(
                    Increase::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::TotalHealthcare::OrHash
                  )
              ).void
            end
            attr_writer :total_healthcare

            # The part of this transaction amount that was for transit-related services.
            sig do
              returns(
                T.nilable(
                  Increase::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::Transit
                )
              )
            end
            attr_reader :transit

            sig do
              params(
                transit:
                  T.nilable(
                    Increase::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::Transit::OrHash
                  )
              ).void
            end
            attr_writer :transit

            # An unknown additional amount.
            sig do
              returns(
                T.nilable(
                  Increase::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::Unknown
                )
              )
            end
            attr_reader :unknown

            sig do
              params(
                unknown:
                  T.nilable(
                    Increase::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::Unknown::OrHash
                  )
              ).void
            end
            attr_writer :unknown

            # The part of this transaction amount that was for vision-related services.
            sig do
              returns(
                T.nilable(
                  Increase::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::Vision
                )
              )
            end
            attr_reader :vision

            sig do
              params(
                vision:
                  T.nilable(
                    Increase::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::Vision::OrHash
                  )
              ).void
            end
            attr_writer :vision

            # Additional amounts associated with the card authorization, such as ATM surcharge
            # fees. These are usually a subset of the `amount` field and are used to provide
            # more detailed information about the transaction.
            sig do
              params(
                clinic:
                  T.nilable(
                    Increase::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::Clinic::OrHash
                  ),
                dental:
                  T.nilable(
                    Increase::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::Dental::OrHash
                  ),
                original:
                  T.nilable(
                    Increase::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::Original::OrHash
                  ),
                prescription:
                  T.nilable(
                    Increase::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::Prescription::OrHash
                  ),
                surcharge:
                  T.nilable(
                    Increase::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::Surcharge::OrHash
                  ),
                total_cumulative:
                  T.nilable(
                    Increase::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::TotalCumulative::OrHash
                  ),
                total_healthcare:
                  T.nilable(
                    Increase::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::TotalHealthcare::OrHash
                  ),
                transit:
                  T.nilable(
                    Increase::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::Transit::OrHash
                  ),
                unknown:
                  T.nilable(
                    Increase::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::Unknown::OrHash
                  ),
                vision:
                  T.nilable(
                    Increase::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::Vision::OrHash
                  )
              ).returns(T.attached_class)
            end
            def self.new(
              # The part of this transaction amount that was for clinic-related services.
              clinic:,
              # The part of this transaction amount that was for dental-related services.
              dental:,
              # The original pre-authorized amount.
              original:,
              # The part of this transaction amount that was for healthcare prescriptions.
              prescription:,
              # The surcharge amount charged for this transaction by the merchant.
              surcharge:,
              # The total amount of a series of incremental authorizations, optionally provided.
              total_cumulative:,
              # The total amount of healthcare-related additional amounts.
              total_healthcare:,
              # The part of this transaction amount that was for transit-related services.
              transit:,
              # An unknown additional amount.
              unknown:,
              # The part of this transaction amount that was for vision-related services.
              vision:
            )
            end

            sig do
              override.returns(
                {
                  clinic:
                    T.nilable(
                      Increase::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::Clinic
                    ),
                  dental:
                    T.nilable(
                      Increase::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::Dental
                    ),
                  original:
                    T.nilable(
                      Increase::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::Original
                    ),
                  prescription:
                    T.nilable(
                      Increase::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::Prescription
                    ),
                  surcharge:
                    T.nilable(
                      Increase::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::Surcharge
                    ),
                  total_cumulative:
                    T.nilable(
                      Increase::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::TotalCumulative
                    ),
                  total_healthcare:
                    T.nilable(
                      Increase::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::TotalHealthcare
                    ),
                  transit:
                    T.nilable(
                      Increase::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::Transit
                    ),
                  unknown:
                    T.nilable(
                      Increase::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::Unknown
                    ),
                  vision:
                    T.nilable(
                      Increase::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::Vision
                    )
                }
              )
            end
            def to_hash
            end

            class Clinic < Increase::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Increase::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::Clinic,
                    Increase::Internal::AnyHash
                  )
                end

              # The amount in minor units of the `currency` field. The amount is positive if it
              # is added to the amount (such as an ATM surcharge fee) and negative if it is
              # subtracted from the amount (such as a discount).
              sig { returns(Integer) }
              attr_accessor :amount

              # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
              # amount's currency.
              sig { returns(String) }
              attr_accessor :currency

              # The part of this transaction amount that was for clinic-related services.
              sig do
                params(amount: Integer, currency: String).returns(
                  T.attached_class
                )
              end
              def self.new(
                # The amount in minor units of the `currency` field. The amount is positive if it
                # is added to the amount (such as an ATM surcharge fee) and negative if it is
                # subtracted from the amount (such as a discount).
                amount:,
                # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
                # amount's currency.
                currency:
              )
              end

              sig { override.returns({ amount: Integer, currency: String }) }
              def to_hash
              end
            end

            class Dental < Increase::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Increase::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::Dental,
                    Increase::Internal::AnyHash
                  )
                end

              # The amount in minor units of the `currency` field. The amount is positive if it
              # is added to the amount (such as an ATM surcharge fee) and negative if it is
              # subtracted from the amount (such as a discount).
              sig { returns(Integer) }
              attr_accessor :amount

              # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
              # amount's currency.
              sig { returns(String) }
              attr_accessor :currency

              # The part of this transaction amount that was for dental-related services.
              sig do
                params(amount: Integer, currency: String).returns(
                  T.attached_class
                )
              end
              def self.new(
                # The amount in minor units of the `currency` field. The amount is positive if it
                # is added to the amount (such as an ATM surcharge fee) and negative if it is
                # subtracted from the amount (such as a discount).
                amount:,
                # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
                # amount's currency.
                currency:
              )
              end

              sig { override.returns({ amount: Integer, currency: String }) }
              def to_hash
              end
            end

            class Original < Increase::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Increase::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::Original,
                    Increase::Internal::AnyHash
                  )
                end

              # The amount in minor units of the `currency` field. The amount is positive if it
              # is added to the amount (such as an ATM surcharge fee) and negative if it is
              # subtracted from the amount (such as a discount).
              sig { returns(Integer) }
              attr_accessor :amount

              # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
              # amount's currency.
              sig { returns(String) }
              attr_accessor :currency

              # The original pre-authorized amount.
              sig do
                params(amount: Integer, currency: String).returns(
                  T.attached_class
                )
              end
              def self.new(
                # The amount in minor units of the `currency` field. The amount is positive if it
                # is added to the amount (such as an ATM surcharge fee) and negative if it is
                # subtracted from the amount (such as a discount).
                amount:,
                # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
                # amount's currency.
                currency:
              )
              end

              sig { override.returns({ amount: Integer, currency: String }) }
              def to_hash
              end
            end

            class Prescription < Increase::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Increase::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::Prescription,
                    Increase::Internal::AnyHash
                  )
                end

              # The amount in minor units of the `currency` field. The amount is positive if it
              # is added to the amount (such as an ATM surcharge fee) and negative if it is
              # subtracted from the amount (such as a discount).
              sig { returns(Integer) }
              attr_accessor :amount

              # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
              # amount's currency.
              sig { returns(String) }
              attr_accessor :currency

              # The part of this transaction amount that was for healthcare prescriptions.
              sig do
                params(amount: Integer, currency: String).returns(
                  T.attached_class
                )
              end
              def self.new(
                # The amount in minor units of the `currency` field. The amount is positive if it
                # is added to the amount (such as an ATM surcharge fee) and negative if it is
                # subtracted from the amount (such as a discount).
                amount:,
                # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
                # amount's currency.
                currency:
              )
              end

              sig { override.returns({ amount: Integer, currency: String }) }
              def to_hash
              end
            end

            class Surcharge < Increase::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Increase::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::Surcharge,
                    Increase::Internal::AnyHash
                  )
                end

              # The amount in minor units of the `currency` field. The amount is positive if it
              # is added to the amount (such as an ATM surcharge fee) and negative if it is
              # subtracted from the amount (such as a discount).
              sig { returns(Integer) }
              attr_accessor :amount

              # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
              # amount's currency.
              sig { returns(String) }
              attr_accessor :currency

              # The surcharge amount charged for this transaction by the merchant.
              sig do
                params(amount: Integer, currency: String).returns(
                  T.attached_class
                )
              end
              def self.new(
                # The amount in minor units of the `currency` field. The amount is positive if it
                # is added to the amount (such as an ATM surcharge fee) and negative if it is
                # subtracted from the amount (such as a discount).
                amount:,
                # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
                # amount's currency.
                currency:
              )
              end

              sig { override.returns({ amount: Integer, currency: String }) }
              def to_hash
              end
            end

            class TotalCumulative < Increase::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Increase::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::TotalCumulative,
                    Increase::Internal::AnyHash
                  )
                end

              # The amount in minor units of the `currency` field. The amount is positive if it
              # is added to the amount (such as an ATM surcharge fee) and negative if it is
              # subtracted from the amount (such as a discount).
              sig { returns(Integer) }
              attr_accessor :amount

              # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
              # amount's currency.
              sig { returns(String) }
              attr_accessor :currency

              # The total amount of a series of incremental authorizations, optionally provided.
              sig do
                params(amount: Integer, currency: String).returns(
                  T.attached_class
                )
              end
              def self.new(
                # The amount in minor units of the `currency` field. The amount is positive if it
                # is added to the amount (such as an ATM surcharge fee) and negative if it is
                # subtracted from the amount (such as a discount).
                amount:,
                # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
                # amount's currency.
                currency:
              )
              end

              sig { override.returns({ amount: Integer, currency: String }) }
              def to_hash
              end
            end

            class TotalHealthcare < Increase::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Increase::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::TotalHealthcare,
                    Increase::Internal::AnyHash
                  )
                end

              # The amount in minor units of the `currency` field. The amount is positive if it
              # is added to the amount (such as an ATM surcharge fee) and negative if it is
              # subtracted from the amount (such as a discount).
              sig { returns(Integer) }
              attr_accessor :amount

              # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
              # amount's currency.
              sig { returns(String) }
              attr_accessor :currency

              # The total amount of healthcare-related additional amounts.
              sig do
                params(amount: Integer, currency: String).returns(
                  T.attached_class
                )
              end
              def self.new(
                # The amount in minor units of the `currency` field. The amount is positive if it
                # is added to the amount (such as an ATM surcharge fee) and negative if it is
                # subtracted from the amount (such as a discount).
                amount:,
                # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
                # amount's currency.
                currency:
              )
              end

              sig { override.returns({ amount: Integer, currency: String }) }
              def to_hash
              end
            end

            class Transit < Increase::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Increase::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::Transit,
                    Increase::Internal::AnyHash
                  )
                end

              # The amount in minor units of the `currency` field. The amount is positive if it
              # is added to the amount (such as an ATM surcharge fee) and negative if it is
              # subtracted from the amount (such as a discount).
              sig { returns(Integer) }
              attr_accessor :amount

              # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
              # amount's currency.
              sig { returns(String) }
              attr_accessor :currency

              # The part of this transaction amount that was for transit-related services.
              sig do
                params(amount: Integer, currency: String).returns(
                  T.attached_class
                )
              end
              def self.new(
                # The amount in minor units of the `currency` field. The amount is positive if it
                # is added to the amount (such as an ATM surcharge fee) and negative if it is
                # subtracted from the amount (such as a discount).
                amount:,
                # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
                # amount's currency.
                currency:
              )
              end

              sig { override.returns({ amount: Integer, currency: String }) }
              def to_hash
              end
            end

            class Unknown < Increase::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Increase::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::Unknown,
                    Increase::Internal::AnyHash
                  )
                end

              # The amount in minor units of the `currency` field. The amount is positive if it
              # is added to the amount (such as an ATM surcharge fee) and negative if it is
              # subtracted from the amount (such as a discount).
              sig { returns(Integer) }
              attr_accessor :amount

              # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
              # amount's currency.
              sig { returns(String) }
              attr_accessor :currency

              # An unknown additional amount.
              sig do
                params(amount: Integer, currency: String).returns(
                  T.attached_class
                )
              end
              def self.new(
                # The amount in minor units of the `currency` field. The amount is positive if it
                # is added to the amount (such as an ATM surcharge fee) and negative if it is
                # subtracted from the amount (such as a discount).
                amount:,
                # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
                # amount's currency.
                currency:
              )
              end

              sig { override.returns({ amount: Integer, currency: String }) }
              def to_hash
              end
            end

            class Vision < Increase::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Increase::PendingTransaction::Source::CardAuthorization::AdditionalAmounts::Vision,
                    Increase::Internal::AnyHash
                  )
                end

              # The amount in minor units of the `currency` field. The amount is positive if it
              # is added to the amount (such as an ATM surcharge fee) and negative if it is
              # subtracted from the amount (such as a discount).
              sig { returns(Integer) }
              attr_accessor :amount

              # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
              # amount's currency.
              sig { returns(String) }
              attr_accessor :currency

              # The part of this transaction amount that was for vision-related services.
              sig do
                params(amount: Integer, currency: String).returns(
                  T.attached_class
                )
              end
              def self.new(
                # The amount in minor units of the `currency` field. The amount is positive if it
                # is added to the amount (such as an ATM surcharge fee) and negative if it is
                # subtracted from the amount (such as a discount).
                amount:,
                # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
                # amount's currency.
                currency:
              )
              end

              sig { override.returns({ amount: Integer, currency: String }) }
              def to_hash
              end
            end
          end

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
          # transaction's currency.
          module Currency
            extend Increase::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Increase::PendingTransaction::Source::CardAuthorization::Currency
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            # US Dollar (USD)
            USD =
              T.let(
                :USD,
                Increase::PendingTransaction::Source::CardAuthorization::Currency::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::PendingTransaction::Source::CardAuthorization::Currency::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          # The direction describes the direction the funds will move, either from the
          # cardholder to the merchant or from the merchant to the cardholder.
          module Direction
            extend Increase::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Increase::PendingTransaction::Source::CardAuthorization::Direction
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            # A regular card authorization where funds are debited from the cardholder.
            SETTLEMENT =
              T.let(
                :settlement,
                Increase::PendingTransaction::Source::CardAuthorization::Direction::TaggedSymbol
              )

            # A refund card authorization, sometimes referred to as a credit voucher authorization, where funds are credited to the cardholder.
            REFUND =
              T.let(
                :refund,
                Increase::PendingTransaction::Source::CardAuthorization::Direction::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::PendingTransaction::Source::CardAuthorization::Direction::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          class Healthcare < Increase::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Increase::PendingTransaction::Source::CardAuthorization::Healthcare,
                  Increase::Internal::AnyHash
                )
              end

            # The merchant's eligibility under the Internal Revenue Service's 90% Rule for
            # Flexible Spending Account (FSA) and Health Savings Account (HSA) eligible
            # products. The eligibility is determined based on the list of merchants
            # maintained by the Special Interest Group for IIAS Standards (SIGIS).
            sig do
              returns(
                Increase::PendingTransaction::Source::CardAuthorization::Healthcare::MerchantNinetyPercentEligibility::TaggedSymbol
              )
            end
            attr_accessor :merchant_ninety_percent_eligibility

            # The healthcare-related fields for this authorization. Only present for specific
            # programs.
            sig do
              params(
                merchant_ninety_percent_eligibility:
                  Increase::PendingTransaction::Source::CardAuthorization::Healthcare::MerchantNinetyPercentEligibility::OrSymbol
              ).returns(T.attached_class)
            end
            def self.new(
              # The merchant's eligibility under the Internal Revenue Service's 90% Rule for
              # Flexible Spending Account (FSA) and Health Savings Account (HSA) eligible
              # products. The eligibility is determined based on the list of merchants
              # maintained by the Special Interest Group for IIAS Standards (SIGIS).
              merchant_ninety_percent_eligibility:
            )
            end

            sig do
              override.returns(
                {
                  merchant_ninety_percent_eligibility:
                    Increase::PendingTransaction::Source::CardAuthorization::Healthcare::MerchantNinetyPercentEligibility::TaggedSymbol
                }
              )
            end
            def to_hash
            end

            # The merchant's eligibility under the Internal Revenue Service's 90% Rule for
            # Flexible Spending Account (FSA) and Health Savings Account (HSA) eligible
            # products. The eligibility is determined based on the list of merchants
            # maintained by the Special Interest Group for IIAS Standards (SIGIS).
            module MerchantNinetyPercentEligibility
              extend Increase::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    Increase::PendingTransaction::Source::CardAuthorization::Healthcare::MerchantNinetyPercentEligibility
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              # The merchant is eligible for treatment under the 90% rule.
              ELIGIBLE =
                T.let(
                  :eligible,
                  Increase::PendingTransaction::Source::CardAuthorization::Healthcare::MerchantNinetyPercentEligibility::TaggedSymbol
                )

              # The merchant is not eligible for treatment under the 90% rule.
              NOT_ELIGIBLE =
                T.let(
                  :not_eligible,
                  Increase::PendingTransaction::Source::CardAuthorization::Healthcare::MerchantNinetyPercentEligibility::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Increase::PendingTransaction::Source::CardAuthorization::Healthcare::MerchantNinetyPercentEligibility::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          class NetworkDetails < Increase::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails,
                  Increase::Internal::AnyHash
                )
              end

            # The payment network used to process this card authorization.
            sig do
              returns(
                Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Category::TaggedSymbol
              )
            end
            attr_accessor :category

            # Fields specific to the `pulse` network.
            sig do
              returns(
                T.nilable(
                  Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Pulse
                )
              )
            end
            attr_reader :pulse

            sig do
              params(
                pulse:
                  T.nilable(
                    Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Pulse::OrHash
                  )
              ).void
            end
            attr_writer :pulse

            # Fields specific to the `visa` network.
            sig do
              returns(
                T.nilable(
                  Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa
                )
              )
            end
            attr_reader :visa

            sig do
              params(
                visa:
                  T.nilable(
                    Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::OrHash
                  )
              ).void
            end
            attr_writer :visa

            # Fields specific to the `network`.
            sig do
              params(
                category:
                  Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Category::OrSymbol,
                pulse:
                  T.nilable(
                    Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Pulse::OrHash
                  ),
                visa:
                  T.nilable(
                    Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::OrHash
                  )
              ).returns(T.attached_class)
            end
            def self.new(
              # The payment network used to process this card authorization.
              category:,
              # Fields specific to the `pulse` network.
              pulse:,
              # Fields specific to the `visa` network.
              visa:
            )
            end

            sig do
              override.returns(
                {
                  category:
                    Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Category::TaggedSymbol,
                  pulse:
                    T.nilable(
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Pulse
                    ),
                  visa:
                    T.nilable(
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa
                    )
                }
              )
            end
            def to_hash
            end

            # The payment network used to process this card authorization.
            module Category
              extend Increase::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Category
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              # Visa
              VISA =
                T.let(
                  :visa,
                  Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Category::TaggedSymbol
                )

              # Pulse
              PULSE =
                T.let(
                  :pulse,
                  Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Category::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Category::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end

            class Pulse < Increase::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Pulse,
                    Increase::Internal::AnyHash
                  )
                end

              # Fields specific to the `pulse` network.
              sig { returns(T.attached_class) }
              def self.new
              end

              sig { override.returns({}) }
              def to_hash
              end
            end

            class Visa < Increase::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa,
                    Increase::Internal::AnyHash
                  )
                end

              # For electronic commerce transactions, this identifies the level of security used
              # in obtaining the customer's payment credential. For mail or telephone order
              # transactions, identifies the type of mail or telephone order.
              sig do
                returns(
                  T.nilable(
                    Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::ElectronicCommerceIndicator::TaggedSymbol
                  )
                )
              end
              attr_accessor :electronic_commerce_indicator

              # Fleet details reported by the merchant with the authorization request. The
              # quantity and type of fuel are not known until fueling completes and are reported
              # on the Card Fuel Confirmation and Card Settlement.
              sig do
                returns(
                  T.nilable(
                    Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet
                  )
                )
              end
              attr_reader :fleet

              sig do
                params(
                  fleet:
                    T.nilable(
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::OrHash
                    )
                ).void
              end
              attr_writer :fleet

              # The method used to enter the cardholder's primary account number and card
              # expiration date.
              sig do
                returns(
                  T.nilable(
                    Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::PointOfServiceEntryMode::TaggedSymbol
                  )
                )
              end
              attr_accessor :point_of_service_entry_mode

              # Only present when `actioner: network`. Describes why a card authorization was
              # approved or declined by Visa through stand-in processing.
              sig do
                returns(
                  T.nilable(
                    Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::StandInProcessingReason::TaggedSymbol
                  )
                )
              end
              attr_accessor :stand_in_processing_reason

              # The capability of the terminal being used to read the card. Shows whether a
              # terminal can e.g., accept chip cards or if it only supports magnetic stripe
              # reads. This reflects the highest capability of the terminal — for example, a
              # terminal that supports both chip and magnetic stripe will be identified as
              # chip-capable.
              sig do
                returns(
                  T.nilable(
                    Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::TerminalEntryCapability::TaggedSymbol
                  )
                )
              end
              attr_accessor :terminal_entry_capability

              # Fields specific to the `visa` network.
              sig do
                params(
                  electronic_commerce_indicator:
                    T.nilable(
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::ElectronicCommerceIndicator::OrSymbol
                    ),
                  fleet:
                    T.nilable(
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::OrHash
                    ),
                  point_of_service_entry_mode:
                    T.nilable(
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::PointOfServiceEntryMode::OrSymbol
                    ),
                  stand_in_processing_reason:
                    T.nilable(
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::StandInProcessingReason::OrSymbol
                    ),
                  terminal_entry_capability:
                    T.nilable(
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::TerminalEntryCapability::OrSymbol
                    )
                ).returns(T.attached_class)
              end
              def self.new(
                # For electronic commerce transactions, this identifies the level of security used
                # in obtaining the customer's payment credential. For mail or telephone order
                # transactions, identifies the type of mail or telephone order.
                electronic_commerce_indicator:,
                # Fleet details reported by the merchant with the authorization request. The
                # quantity and type of fuel are not known until fueling completes and are reported
                # on the Card Fuel Confirmation and Card Settlement.
                fleet:,
                # The method used to enter the cardholder's primary account number and card
                # expiration date.
                point_of_service_entry_mode:,
                # Only present when `actioner: network`. Describes why a card authorization was
                # approved or declined by Visa through stand-in processing.
                stand_in_processing_reason:,
                # The capability of the terminal being used to read the card. Shows whether a
                # terminal can e.g., accept chip cards or if it only supports magnetic stripe
                # reads. This reflects the highest capability of the terminal — for example, a
                # terminal that supports both chip and magnetic stripe will be identified as
                # chip-capable.
                terminal_entry_capability:
              )
              end

              sig do
                override.returns(
                  {
                    electronic_commerce_indicator:
                      T.nilable(
                        Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::ElectronicCommerceIndicator::TaggedSymbol
                      ),
                    fleet:
                      T.nilable(
                        Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet
                      ),
                    point_of_service_entry_mode:
                      T.nilable(
                        Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::PointOfServiceEntryMode::TaggedSymbol
                      ),
                    stand_in_processing_reason:
                      T.nilable(
                        Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::StandInProcessingReason::TaggedSymbol
                      ),
                    terminal_entry_capability:
                      T.nilable(
                        Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::TerminalEntryCapability::TaggedSymbol
                      )
                  }
                )
              end
              def to_hash
              end

              # For electronic commerce transactions, this identifies the level of security used
              # in obtaining the customer's payment credential. For mail or telephone order
              # transactions, identifies the type of mail or telephone order.
              module ElectronicCommerceIndicator
                extend Increase::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::ElectronicCommerceIndicator
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                # Single transaction of a mail/phone order: Use to indicate that the transaction is a mail/phone order purchase, not a recurring transaction or installment payment. For domestic transactions in the US region, this value may also indicate one bill payment transaction in the card-present or card-absent environments.
                MAIL_PHONE_ORDER =
                  T.let(
                    :mail_phone_order,
                    Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::ElectronicCommerceIndicator::TaggedSymbol
                  )

                # Recurring transaction: Payment indicator used to indicate a recurring transaction that originates from an acquirer in the US region.
                RECURRING =
                  T.let(
                    :recurring,
                    Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::ElectronicCommerceIndicator::TaggedSymbol
                  )

                # Installment payment: Payment indicator used to indicate one purchase of goods or services that is billed to the account in multiple charges over a period of time agreed upon by the cardholder and merchant from transactions that originate from an acquirer in the US region.
                INSTALLMENT =
                  T.let(
                    :installment,
                    Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::ElectronicCommerceIndicator::TaggedSymbol
                  )

                # Unknown classification: other mail order: Use to indicate that the type of mail/telephone order is unknown.
                UNKNOWN_MAIL_PHONE_ORDER =
                  T.let(
                    :unknown_mail_phone_order,
                    Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::ElectronicCommerceIndicator::TaggedSymbol
                  )

                # Secure electronic commerce transaction: Use to indicate that the electronic commerce transaction has been authenticated using e.g., 3-D Secure
                SECURE_ELECTRONIC_COMMERCE =
                  T.let(
                    :secure_electronic_commerce,
                    Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::ElectronicCommerceIndicator::TaggedSymbol
                  )

                # Non-authenticated security transaction at a 3-D Secure-capable merchant, and merchant attempted to authenticate the cardholder using 3-D Secure: Use to identify an electronic commerce transaction where the merchant attempted to authenticate the cardholder using 3-D Secure, but was unable to complete the authentication because the issuer or cardholder does not participate in the 3-D Secure program.
                NON_AUTHENTICATED_SECURITY_TRANSACTION_AT_3DS_CAPABLE_MERCHANT =
                  T.let(
                    :non_authenticated_security_transaction_at_3ds_capable_merchant,
                    Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::ElectronicCommerceIndicator::TaggedSymbol
                  )

                # Non-authenticated security transaction: Use to identify an electronic commerce transaction that uses data encryption for security however, cardholder authentication is not performed using 3-D Secure.
                NON_AUTHENTICATED_SECURITY_TRANSACTION =
                  T.let(
                    :non_authenticated_security_transaction,
                    Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::ElectronicCommerceIndicator::TaggedSymbol
                  )

                # Non-secure transaction: Use to identify an electronic commerce transaction that has no data protection.
                NON_SECURE_TRANSACTION =
                  T.let(
                    :non_secure_transaction,
                    Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::ElectronicCommerceIndicator::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::ElectronicCommerceIndicator::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              class Fleet < Increase::Internal::Type::BaseModel
                OrHash =
                  T.type_alias do
                    T.any(
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet,
                      Increase::Internal::AnyHash
                    )
                  end

                # The driver or vehicle identifier entered at the terminal.
                sig { returns(T.nilable(String)) }
                attr_accessor :driver_or_vehicle_identifier

                # The non-fuel products and services in the purchase, as reported by the merchant.
                sig do
                  returns(
                    T.nilable(
                      T::Array[
                        Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                      ]
                    )
                  )
                end
                attr_accessor :non_fuel_product_codes

                # The odometer reading entered at the terminal.
                sig { returns(T.nilable(Integer)) }
                attr_accessor :odometer_reading

                # Fleet details reported by the merchant with the authorization request. The
                # quantity and type of fuel are not known until fueling completes and are reported
                # on the Card Fuel Confirmation and Card Settlement.
                sig do
                  params(
                    driver_or_vehicle_identifier: T.nilable(String),
                    non_fuel_product_codes:
                      T.nilable(
                        T::Array[
                          Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::OrSymbol
                        ]
                      ),
                    odometer_reading: T.nilable(Integer)
                  ).returns(T.attached_class)
                end
                def self.new(
                  # The driver or vehicle identifier entered at the terminal.
                  driver_or_vehicle_identifier:,
                  # The non-fuel products and services in the purchase, as reported by the merchant.
                  non_fuel_product_codes:,
                  # The odometer reading entered at the terminal.
                  odometer_reading:
                )
                end

                sig do
                  override.returns(
                    {
                      driver_or_vehicle_identifier: T.nilable(String),
                      non_fuel_product_codes:
                        T.nilable(
                          T::Array[
                            Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                          ]
                        ),
                      odometer_reading: T.nilable(Integer)
                    }
                  )
                end
                def to_hash
                end

                module NonFuelProductCode
                  extend Increase::Internal::Type::Enum

                  TaggedSymbol =
                    T.type_alias do
                      T.all(
                        Symbol,
                        Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode
                      )
                    end
                  OrSymbol = T.type_alias { T.any(Symbol, String) }

                  # Motor oil
                  MOTOR_OIL =
                    T.let(
                      :motor_oil,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Oil change
                  OIL_CHANGE =
                    T.let(
                      :oil_change,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Engine service
                  ENGINE_SERVICE =
                    T.let(
                      :engine_service,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Transmission service
                  TRANSMISSION_SERVICE =
                    T.let(
                      :transmission_service,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Brake service
                  BRAKE_SERVICE =
                    T.let(
                      :brake_service,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Repairs
                  REPAIRS =
                    T.let(
                      :repairs,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Tires, batteries, and accessories
                  TIRES_BATTERIES_AND_ACCESSORIES =
                    T.let(
                      :tires_batteries_and_accessories,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Tires
                  TIRES =
                    T.let(
                      :tires,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Batteries
                  BATTERIES =
                    T.let(
                      :batteries,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Vehicle accessories
                  VEHICLE_ACCESSORIES =
                    T.let(
                      :vehicle_accessories,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Vehicle glass
                  VEHICLE_GLASS =
                    T.let(
                      :vehicle_glass,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Car wash
                  CAR_WASH =
                    T.let(
                      :car_wash,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # De-icing
                  DE_ICING =
                    T.let(
                      :de_icing,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Auxiliary power unit or aircraft jump seat
                  AUXILIARY_POWER_UNIT_OR_AIRCRAFT_JUMP_SEAT =
                    T.let(
                      :auxiliary_power_unit_or_aircraft_jump_seat,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Hangar fee
                  HANGAR_FEE =
                    T.let(
                      :hangar_fee,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Landing fee
                  LANDING_FEE =
                    T.let(
                      :landing_fee,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Ramp fees
                  RAMP_FEES =
                    T.let(
                      :ramp_fees,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Call out fee
                  CALL_OUT_FEE =
                    T.let(
                      :call_out_fee,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Aircraft rental
                  AIRCRAFT_RENTAL =
                    T.let(
                      :aircraft_rental,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Instruction fee
                  INSTRUCTION_FEE =
                    T.let(
                      :instruction_fee,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Miscellaneous aviation products and services
                  MISCELLANEOUS_AVIATION_PRODUCTS_SERVICES =
                    T.let(
                      :miscellaneous_aviation_products_services,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Flight planning fees
                  FLIGHT_PLANNING_FEES =
                    T.let(
                      :flight_planning_fees,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Weather fees
                  WEATHER_FEES =
                    T.let(
                      :weather_fees,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Charter fee
                  CHARTER_FEE =
                    T.let(
                      :charter_fee,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Aircraft ground hauling
                  AIRCRAFT_GROUND_HAULING =
                    T.let(
                      :aircraft_ground_hauling,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Communication fee
                  COMMUNICATION_FEE =
                    T.let(
                      :communication_fee,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Aircraft cleaning
                  AIRCRAFT_CLEANING =
                    T.let(
                      :aircraft_cleaning,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Cargo handling
                  CARGO_HANDLING =
                    T.let(
                      :cargo_handling,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Aircraft accessories
                  AIRCRAFT_ACCESSORIES =
                    T.let(
                      :aircraft_accessories,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Avionics
                  AVIONICS =
                    T.let(
                      :avionics,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Aircraft maintenance
                  AIRCRAFT_MAINTENANCE =
                    T.let(
                      :aircraft_maintenance,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Aircraft fuel additive
                  AIRCRAFT_FUEL_ADDITIVE =
                    T.let(
                      :aircraft_fuel_additive,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Catering
                  CATERING =
                    T.let(
                      :catering,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # General health and beauty care
                  GENERAL_HEALTH_BEAUTY_CARE =
                    T.let(
                      :general_health_beauty_care,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # General grocery
                  GENERAL_GROCERY =
                    T.let(
                      :general_grocery,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Soda
                  SODA =
                    T.let(
                      :soda,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Alcoholic beer
                  BEER_ALCOHOLIC =
                    T.let(
                      :beer_alcoholic,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # General dairy
                  GENERAL_DAIRY =
                    T.let(
                      :general_dairy,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Miscellaneous
                  MISCELLANEOUS =
                    T.let(
                      :miscellaneous,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Sales tax
                  SALES_TAX =
                    T.let(
                      :sales_tax,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Storage
                  STORAGE =
                    T.let(
                      :storage,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Aircraft ground power unit
                  AIRCRAFT_GROUND_POWER_UNIT =
                    T.let(
                      :aircraft_ground_power_unit,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Aircraft labor
                  AIRCRAFT_LABOR =
                    T.let(
                      :aircraft_labor,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Aircraft work order
                  AIRCRAFT_WORK_ORDER =
                    T.let(
                      :aircraft_work_order,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Aircraft service
                  AIRCRAFT_SERVICE =
                    T.let(
                      :aircraft_service,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Transportation
                  TRANSPORTATION =
                    T.let(
                      :transportation,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Flight plans and weather brief
                  FLIGHT_PLANS_WEATHER_BRIEF =
                    T.let(
                      :flight_plans_weather_brief,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Pilot supplies
                  PILOT_SUPPLIES =
                    T.let(
                      :pilot_supplies,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Aircraft parking fees
                  AIRCRAFT_PARKING_FEES =
                    T.let(
                      :aircraft_parking_fees,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Aircraft tie down fees
                  AIRCRAFT_TIE_DOWN_FEES =
                    T.let(
                      :aircraft_tie_down_fees,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Aircraft sanitation fees
                  AIRCRAFT_SANITATION_FEES =
                    T.let(
                      :aircraft_sanitation_fees,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Aircraft parts
                  AIRCRAFT_PARTS =
                    T.let(
                      :aircraft_parts,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Oxygen
                  OXYGEN =
                    T.let(
                      :oxygen,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # De-fuel
                  DE_FUEL =
                    T.let(
                      :de_fuel,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Re-service
                  RE_SERVICE =
                    T.let(
                      :re_service,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Static dissipater additive
                  STATIC_DISSIPATER_ADDITIVE =
                    T.let(
                      :static_dissipater_additive,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Corrosion inhibitor
                  CORROSION_INHIBITOR =
                    T.let(
                      :corrosion_inhibitor,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Airport fees
                  AIRPORT_FEES =
                    T.let(
                      :airport_fees,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Overtime fees
                  OVERTIME_FEES =
                    T.let(
                      :overtime_fees,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # IT bladder
                  IT_BLADDER =
                    T.let(
                      :it_bladder,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Ground equipment service fees
                  GROUND_EQUIPMENT_SERVICE_FEES =
                    T.let(
                      :ground_equipment_service_fees,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Secure fees
                  SECURE_FEES =
                    T.let(
                      :secure_fees,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Flow fee
                  FLOW_FEE =
                    T.let(
                      :flow_fee,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # General automotive merchandise
                  GENERAL_AUTOMOTIVE_MERCHANDISE =
                    T.let(
                      :general_automotive_merchandise,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Oil filter
                  OIL_FILTER =
                    T.let(
                      :oil_filter,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Work order
                  WORK_ORDER =
                    T.let(
                      :work_order,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Antifreeze
                  ANTI_FREEZE =
                    T.let(
                      :anti_freeze,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Washer fluid
                  WASHER_FLUID =
                    T.let(
                      :washer_fluid,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Brake fluid
                  BRAKE_FLUID =
                    T.let(
                      :brake_fluid,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Federal excise tax on tires
                  FEDERAL_EXCISE_TAX_TIRES =
                    T.let(
                      :federal_excise_tax_tires,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Tire rotation
                  TIRE_ROTATION =
                    T.let(
                      :tire_rotation,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Lube
                  LUBE =
                    T.let(
                      :lube,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Inspection
                  INSPECTION =
                    T.let(
                      :inspection,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Labor
                  LABOR =
                    T.let(
                      :labor,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Towing
                  TOWING =
                    T.let(
                      :towing,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Road service
                  ROAD_SERVICE =
                    T.let(
                      :road_service,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Vehicle parts
                  VEHICLE_PARTS =
                    T.let(
                      :vehicle_parts,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Preventative maintenance
                  PREVENTATIVE_MAINTENANCE =
                    T.let(
                      :preventative_maintenance,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Air conditioning service
                  AIR_CONDITIONING_SERVICE =
                    T.let(
                      :air_conditioning_service,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Exhaust service
                  EXHAUST_SERVICE =
                    T.let(
                      :exhaust_service,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Body work
                  BODY_WORK =
                    T.let(
                      :body_work,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Synthetic oil
                  SYNTHETIC_OIL =
                    T.let(
                      :synthetic_oil,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Lamps
                  LAMPS =
                    T.let(
                      :lamps,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Wipers
                  WIPERS =
                    T.let(
                      :wipers,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Hoses
                  HOSES =
                    T.let(
                      :hoses,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Tire-related services, such as wheel balancing and valve stems
                  TIRE_RELATED_WHEEL_BALANCE_VALVE_STEM =
                    T.let(
                      :tire_related_wheel_balance_valve_stem,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Service package
                  SERVICE_PACKAGE =
                    T.let(
                      :service_package,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Vehicle parking
                  VEHICLE_PARKING =
                    T.let(
                      :vehicle_parking,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Truck tank cleaning
                  TRUCK_TANK_CLEANING =
                    T.let(
                      :truck_tank_cleaning,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Other lubricants
                  OTHER_LUBRICANTS =
                    T.let(
                      :other_lubricants,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Injected vehicle fuel additives or treatment
                  VEHICLE_FUEL_ADDITIVES_TREATMENT_INJECTED =
                    T.let(
                      :vehicle_fuel_additives_treatment_injected,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Vehicle rental
                  VEHICLE_RENTAL =
                    T.let(
                      :vehicle_rental,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Air filter
                  AIR_FILTER =
                    T.let(
                      :air_filter,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Vehicle preparation
                  VEHICLE_PREPARATION =
                    T.let(
                      :vehicle_preparation,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Fuel system
                  FUEL_SYSTEM =
                    T.let(
                      :fuel_system,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Miscellaneous vehicle products and services
                  MISCELLANEOUS_VEHICLE_PRODUCTS_SERVICES =
                    T.let(
                      :miscellaneous_vehicle_products_services,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # General dispensed beverage
                  GENERAL_DISPENSED_BEVERAGE =
                    T.let(
                      :general_dispensed_beverage,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Hot dispensed beverages
                  HOT_DISPENSED_BEVERAGES =
                    T.let(
                      :hot_dispensed_beverages,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Cold dispensed beverages
                  COLD_DISPENSED_BEVERAGES =
                    T.let(
                      :cold_dispensed_beverages,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Frozen dispensed beverages
                  FROZEN_DISPENSED_BEVERAGES =
                    T.let(
                      :frozen_dispensed_beverages,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Other dispensed beverages
                  OTHER_DISPENSED_BEVERAGES =
                    T.let(
                      :other_dispensed_beverages,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # General snacks
                  GENERAL_SNACKS =
                    T.let(
                      :general_snacks,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Salty snacks
                  SALTY_SNACKS =
                    T.let(
                      :salty_snacks,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Alternative snacks
                  ALTERNATIVE_SNACKS =
                    T.let(
                      :alternative_snacks,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Packaged sweet snacks
                  SWEET_SNACKS_PACKAGED =
                    T.let(
                      :sweet_snacks_packaged,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # General candy
                  GENERAL_CANDY =
                    T.let(
                      :general_candy,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Fluid milk products
                  FLUID_MILK_PRODUCTS =
                    T.let(
                      :fluid_milk_products,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Packaged ice cream and novelties
                  PACKAGED_ICE_CREAM_NOVELTIES =
                    T.let(
                      :packaged_ice_cream_novelties,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Other dairy
                  OTHER_DAIRY =
                    T.let(
                      :other_dairy,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Edible groceries
                  GROCERIES_EDIBLE =
                    T.let(
                      :groceries_edible,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Non-edible groceries
                  GROCERIES_NON_EDIBLE =
                    T.let(
                      :groceries_non_edible,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Perishable groceries
                  GROCERIES_PERISHABLE =
                    T.let(
                      :groceries_perishable,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Packaged bread
                  BREAD_PACKAGED =
                    T.let(
                      :bread_packaged,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Frozen foods
                  FROZEN_FOODS =
                    T.let(
                      :frozen_foods,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # General alcohol
                  GENERAL_ALCOHOL =
                    T.let(
                      :general_alcohol,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Non-alcoholic beer
                  BEER_NON_ALCOHOLIC =
                    T.let(
                      :beer_non_alcoholic,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Wine
                  WINE =
                    T.let(
                      :wine,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Liquor
                  LIQUOR =
                    T.let(
                      :liquor,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # General deli
                  GENERAL_DELI =
                    T.let(
                      :general_deli,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Packaged sandwiches and deli products
                  PACKAGED_SANDWICHES_DELI_PRODUCTS =
                    T.let(
                      :packaged_sandwiches_deli_products,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Prepared foods
                  PREPARED_FOODS =
                    T.let(
                      :prepared_foods,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Deli items
                  DELI_ITEMS =
                    T.let(
                      :deli_items,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # General food service
                  GENERAL_FOODSERVICE =
                    T.let(
                      :general_foodservice,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # General lottery
                  GENERAL_LOTTERY =
                    T.let(
                      :general_lottery,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Instant lottery
                  LOTTERY_INSTANT =
                    T.let(
                      :lottery_instant,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Online lottery
                  LOTTERY_ONLINE =
                    T.let(
                      :lottery_online,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Other lottery
                  LOTTERY_OTHER =
                    T.let(
                      :lottery_other,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # General money order
                  GENERAL_MONEY_ORDER =
                    T.let(
                      :general_money_order,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Vendor payment money order
                  MONEY_ORDER_VENDOR_PAYMENT =
                    T.let(
                      :money_order_vendor_payment,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Payroll check money order
                  MONEY_ORDER_PAYROLL_CHECK =
                    T.let(
                      :money_order_payroll_check,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Gift certificate money order
                  MONEY_ORDER_GIFT_CERTIFICATE =
                    T.let(
                      :money_order_gift_certificate,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Refund check money order
                  MONEY_ORDER_REFUND_CHECK =
                    T.let(
                      :money_order_refund_check,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Official check money order
                  MONEY_ORDER_OFFICIAL_CHECK =
                    T.let(
                      :money_order_official_check,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Rebate check money order
                  MONEY_ORDER_REBATE_CHECK =
                    T.let(
                      :money_order_rebate_check,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Dividend check money order
                  MONEY_ORDER_DIVIDEND_CHECK =
                    T.let(
                      :money_order_dividend_check,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Utility check money order
                  MONEY_ORDER_UTILITY_CHECK =
                    T.let(
                      :money_order_utility_check,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # General store service
                  GENERAL_STORE_SERVICE =
                    T.let(
                      :general_store_service,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Home delivery
                  HOME_DELIVERY =
                    T.let(
                      :home_delivery,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Prepaid card purchase
                  PREPAID_CARDS_PURCHASE =
                    T.let(
                      :prepaid_cards_purchase,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Prepaid card activation or recharge
                  PREPAID_CARDS_ACTIVATION_RECHARGE =
                    T.let(
                      :prepaid_cards_activation_recharge,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Membership or loyalty
                  MEMBERSHIP_LOYALTY =
                    T.let(
                      :membership_loyalty,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # General publications
                  GENERAL_PUBLICATIONS =
                    T.let(
                      :general_publications,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # PIN activation of a prepaid card
                  PIN_ACTIVATE_PREPAID_CARD =
                    T.let(
                      :pin_activate_prepaid_card,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # PIN return of a prepaid card
                  PIN_RETURN_PREPAID_CARD =
                    T.let(
                      :pin_return_prepaid_card,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Enable device or handset unlock
                  ENABLE_DEVICE_HANDSET_UNLOCK =
                    T.let(
                      :enable_device_handset_unlock,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Disable device or handset lock
                  DISABLE_DEVICE_HANDSET_LOCK =
                    T.let(
                      :disable_device_handset_lock,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Third-party prepaid card activation
                  THIRD_PARTY_PREPAID_CARD_ACTIVATE =
                    T.let(
                      :third_party_prepaid_card_activate,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Third-party prepaid card reload
                  THIRD_PARTY_PREPAID_CARD_RELOAD =
                    T.let(
                      :third_party_prepaid_card_reload,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Financial prepaid card activation
                  FINANCIAL_PREPAID_CARD_ACTIVATE =
                    T.let(
                      :financial_prepaid_card_activate,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Financial prepaid card reload
                  FINANCIAL_PREPAID_CARD_RELOAD =
                    T.let(
                      :financial_prepaid_card_reload,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Proprietary prepaid card activation
                  PROPRIETARY_PREPAID_CARD_ACTIVATE =
                    T.let(
                      :proprietary_prepaid_card_activate,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Proprietary prepaid card reload
                  PROPRIETARY_PREPAID_CARD_RELOAD =
                    T.let(
                      :proprietary_prepaid_card_reload,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # General purpose card activation
                  GENERAL_PURPOSE_ACTIVATE =
                    T.let(
                      :general_purpose_activate,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # General purpose card reload
                  GENERAL_PURPOSE_RELOAD =
                    T.let(
                      :general_purpose_reload,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Real-time recharge
                  REAL_TIME_RECHARGE =
                    T.let(
                      :real_time_recharge,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Wireless real-time recharge
                  WIRELESS_REAL_TIME_RECHARGE =
                    T.let(
                      :wireless_real_time_recharge,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Single payee bill pay
                  SINGLE_PAYEE_BILL_PAY =
                    T.let(
                      :single_payee_bill_pay,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Multiple payee bill pay
                  MULTIPLE_PAYEE_BILL_PAY =
                    T.let(
                      :multiple_payee_bill_pay,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Packaged diesel exhaust fluid
                  PACKAGED_DIESEL_EXHAUST_FLUID =
                    T.let(
                      :packaged_diesel_exhaust_fluid,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Packaged B99 biodiesel
                  PACKAGED_B99 =
                    T.let(
                      :packaged_b99,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Packaged B100 biodiesel
                  PACKAGED_B100 =
                    T.let(
                      :packaged_b100,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Packaged additive
                  PACKAGED_ADDITIVE =
                    T.let(
                      :packaged_additive,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Packaged kerosene
                  PACKAGED_KEROSENE =
                    T.let(
                      :packaged_kerosene,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Packaged propane
                  PACKAGED_PROPANE =
                    T.let(
                      :packaged_propane,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Miscellaneous packaged fuels
                  MISCELLANEOUS_PACKAGED_FUELS =
                    T.let(
                      :miscellaneous_packaged_fuels,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Marine service
                  MARINE_SERVICE =
                    T.let(
                      :marine_service,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Marine labor
                  MARINE_LABOR =
                    T.let(
                      :marine_labor,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Marine work order
                  MARINE_WORK_ORDER =
                    T.let(
                      :marine_work_order,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Launch fee
                  LAUNCH_FEE =
                    T.let(
                      :launch_fee,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Slip rental
                  SLIP_RENTAL =
                    T.let(
                      :slip_rental,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Miscellaneous marine products and services
                  MISCELLANEOUS_MARINE_PRODUCTS_SERVICES =
                    T.let(
                      :miscellaneous_marine_products_services,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Scales
                  SCALES =
                    T.let(
                      :scales,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Shower
                  SHOWER =
                    T.let(
                      :shower,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Tire repair
                  TIRE_REPAIR =
                    T.let(
                      :tire_repair,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Lodging
                  LODGING =
                    T.let(
                      :lodging,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Wash out
                  WASH_OUT =
                    T.let(
                      :wash_out,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Trailer wash
                  TRAILER_WASH =
                    T.let(
                      :trailer_wash,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Recreational vehicle dump fee
                  RECREATIONAL_VEHICLE_DUMP_FEE =
                    T.let(
                      :recreational_vehicle_dump_fee,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Electric vehicle charging fee
                  ELECTRIC_VEHICLE_CHARGING_FEE =
                    T.let(
                      :electric_vehicle_charging_fee,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Electric vehicle battery exchanges
                  ELECTRIC_VEHICLE_BATTERY_EXCHANGES =
                    T.let(
                      :electric_vehicle_battery_exchanges,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Toll payments
                  TOLL_PAYMENTS =
                    T.let(
                      :toll_payments,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Self service car wash
                  SELF_SERVICE_CAR_WASH =
                    T.let(
                      :self_service_car_wash,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Car care and detailing
                  CAR_CARE_DETAILING =
                    T.let(
                      :car_care_detailing,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Cannabidiol
                  CANNABIDIOL =
                    T.let(
                      :cannabidiol,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Discount
                  DISCOUNT =
                    T.let(
                      :discount,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Coupon
                  COUPON =
                    T.let(
                      :coupon,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Instant lottery pay out
                  LOTTERY_PAY_OUT_INSTANT =
                    T.let(
                      :lottery_pay_out_instant,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Online lottery pay out
                  LOTTERY_PAY_OUT_ONLINE =
                    T.let(
                      :lottery_pay_out_online,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Other lottery pay out
                  LOTTERY_PAY_OUT_OTHER =
                    T.let(
                      :lottery_pay_out_other,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Split tender
                  SPLIT_TENDER =
                    T.let(
                      :split_tender,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Tax discount or forgiven tax
                  TAX_DISCOUNT_FORGIVEN =
                    T.let(
                      :tax_discount_forgiven,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Local discount
                  LOCAL_DISCOUNT =
                    T.let(
                      :local_discount,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Point-of-sale loyalty reserved discount
                  POINT_OF_SALE_LOYALTY_RESERVED_DISCOUNT =
                    T.let(
                      :point_of_sale_loyalty_reserved_discount,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Bottle deposit refund
                  BOTTLE_DEPOSIT_REFUND =
                    T.let(
                      :bottle_deposit_refund,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Miscellaneous negative administrative item
                  MISCELLANEOUS_NEGATIVE_ADMINISTRATIVE =
                    T.let(
                      :miscellaneous_negative_administrative,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Tax
                  TAX =
                    T.let(
                      :tax,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Cash back
                  CASH_BACK =
                    T.let(
                      :cash_back,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Cash back fee
                  CASH_BACK_FEE =
                    T.let(
                      :cash_back_fee,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Fee
                  FEE =
                    T.let(
                      :fee,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Miscellaneous aviation tax
                  MISCELLANEOUS_AVIATION_TAX =
                    T.let(
                      :miscellaneous_aviation_tax,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Canadian Goods and Services Tax, Harmonized Sales Tax, or value-added tax
                  CANADIAN_GOODS_AND_SERVICES_TAX_OR_HARMONIZED_SALES_TAX_OR_VALUE_ADDED_TAX =
                    T.let(
                      :canadian_goods_and_services_tax_or_harmonized_sales_tax_or_value_added_tax,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Canadian Provincial Sales Tax, Quebec Sales Tax, or value-added tax
                  CANADIAN_PROVINCIAL_SALES_TAX_OR_QUEBEC_SALES_TAX_OR_VALUE_ADDED_TAX =
                    T.let(
                      :canadian_provincial_sales_tax_or_quebec_sales_tax_or_value_added_tax,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Canadian SWT rate
                  SWT_RATE_CANADIAN =
                    T.let(
                      :swt_rate_canadian,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Jet fuel federal excise tax
                  JET_FEDERAL_EXCISE_TAX =
                    T.let(
                      :jet_federal_excise_tax,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Aviation gasoline federal excise tax
                  AVIATION_GASOLINE_FEDERAL_EXCISE_TAX =
                    T.let(
                      :aviation_gasoline_federal_excise_tax,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Charity
                  CHARITY =
                    T.let(
                      :charity,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Gratuity
                  GRATUITY =
                    T.let(
                      :gratuity,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Bottle deposit
                  BOTTLE_DEPOSIT =
                    T.let(
                      :bottle_deposit,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Miscellaneous administrative item
                  MISCELLANEOUS_ADMINISTRATIVE =
                    T.let(
                      :miscellaneous_administrative,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # General merchandise
                  GENERAL_MERCHANDISE =
                    T.let(
                      :general_merchandise,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # General ice
                  GENERAL_ICE =
                    T.let(
                      :general_ice,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # General tobacco
                  GENERAL_TOBACCO =
                    T.let(
                      :general_tobacco,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Cigarettes
                  CIGARETTES =
                    T.let(
                      :cigarettes,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Other tobacco
                  TOBACCO_OTHER =
                    T.let(
                      :tobacco_other,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # General packaged beverage
                  GENERAL_PACKAGED_BEVERAGE =
                    T.let(
                      :general_packaged_beverage,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Non-alcoholic packaged beverages
                  PACKAGED_BEVERAGES_NON_ALCOHOLIC =
                    T.let(
                      :packaged_beverages_non_alcoholic,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Packaged juice
                  PACKAGED_JUICE =
                    T.let(
                      :packaged_juice,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Other packaged beverages
                  OTHER_PACKAGED_BEVERAGES =
                    T.let(
                      :other_packaged_beverages,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Unknown
                  UNKNOWN =
                    T.let(
                      :unknown,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  sig do
                    override.returns(
                      T::Array[
                        Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                      ]
                    )
                  end
                  def self.values
                  end
                end
              end

              # The method used to enter the cardholder's primary account number and card
              # expiration date.
              module PointOfServiceEntryMode
                extend Increase::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::PointOfServiceEntryMode
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                # Unknown
                UNKNOWN =
                  T.let(
                    :unknown,
                    Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::PointOfServiceEntryMode::TaggedSymbol
                  )

                # Manual key entry
                MANUAL =
                  T.let(
                    :manual,
                    Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::PointOfServiceEntryMode::TaggedSymbol
                  )

                # Magnetic stripe read, without card verification value
                MAGNETIC_STRIPE_NO_CVV =
                  T.let(
                    :magnetic_stripe_no_cvv,
                    Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::PointOfServiceEntryMode::TaggedSymbol
                  )

                # Optical code
                OPTICAL_CODE =
                  T.let(
                    :optical_code,
                    Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::PointOfServiceEntryMode::TaggedSymbol
                  )

                # Contact chip card
                INTEGRATED_CIRCUIT_CARD =
                  T.let(
                    :integrated_circuit_card,
                    Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::PointOfServiceEntryMode::TaggedSymbol
                  )

                # Contactless read of chip card
                CONTACTLESS =
                  T.let(
                    :contactless,
                    Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::PointOfServiceEntryMode::TaggedSymbol
                  )

                # Transaction initiated using a credential that has previously been stored on file
                CREDENTIAL_ON_FILE =
                  T.let(
                    :credential_on_file,
                    Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::PointOfServiceEntryMode::TaggedSymbol
                  )

                # Magnetic stripe read
                MAGNETIC_STRIPE =
                  T.let(
                    :magnetic_stripe,
                    Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::PointOfServiceEntryMode::TaggedSymbol
                  )

                # Contactless read of magnetic stripe data
                CONTACTLESS_MAGNETIC_STRIPE =
                  T.let(
                    :contactless_magnetic_stripe,
                    Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::PointOfServiceEntryMode::TaggedSymbol
                  )

                # Contact chip card, without card verification value
                INTEGRATED_CIRCUIT_CARD_NO_CVV =
                  T.let(
                    :integrated_circuit_card_no_cvv,
                    Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::PointOfServiceEntryMode::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::PointOfServiceEntryMode::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # Only present when `actioner: network`. Describes why a card authorization was
              # approved or declined by Visa through stand-in processing.
              module StandInProcessingReason
                extend Increase::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::StandInProcessingReason
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                # Increase failed to process the authorization in a timely manner.
                ISSUER_ERROR =
                  T.let(
                    :issuer_error,
                    Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::StandInProcessingReason::TaggedSymbol
                  )

                # The physical card read had an invalid CVV or dCVV.
                INVALID_PHYSICAL_CARD =
                  T.let(
                    :invalid_physical_card,
                    Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::StandInProcessingReason::TaggedSymbol
                  )

                # The card's authorization request cryptogram was invalid. The cryptogram can be from a physical card or a Digital Wallet Token purchase.
                INVALID_CRYPTOGRAM =
                  T.let(
                    :invalid_cryptogram,
                    Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::StandInProcessingReason::TaggedSymbol
                  )

                # The 3DS cardholder authentication verification value was invalid.
                INVALID_CARDHOLDER_AUTHENTICATION_VERIFICATION_VALUE =
                  T.let(
                    :invalid_cardholder_authentication_verification_value,
                    Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::StandInProcessingReason::TaggedSymbol
                  )

                # An internal Visa error occurred. Visa uses this reason code for certain expected occurrences as well, such as Application Transaction Counter (ATC) replays.
                INTERNAL_VISA_ERROR =
                  T.let(
                    :internal_visa_error,
                    Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::StandInProcessingReason::TaggedSymbol
                  )

                # The merchant has enabled Visa's Transaction Advisory Service and requires further authentication to perform the transaction. In practice this is often utilized at fuel pumps to tell the cardholder to see the cashier.
                MERCHANT_TRANSACTION_ADVISORY_SERVICE_AUTHENTICATION_REQUIRED =
                  T.let(
                    :merchant_transaction_advisory_service_authentication_required,
                    Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::StandInProcessingReason::TaggedSymbol
                  )

                # The transaction was blocked by Visa's Payment Fraud Disruption service due to fraudulent Acquirer behavior, such as card testing.
                PAYMENT_FRAUD_DISRUPTION_ACQUIRER_BLOCK =
                  T.let(
                    :payment_fraud_disruption_acquirer_block,
                    Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::StandInProcessingReason::TaggedSymbol
                  )

                # An unspecific reason for stand-in processing.
                OTHER =
                  T.let(
                    :other,
                    Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::StandInProcessingReason::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::StandInProcessingReason::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # The capability of the terminal being used to read the card. Shows whether a
              # terminal can e.g., accept chip cards or if it only supports magnetic stripe
              # reads. This reflects the highest capability of the terminal — for example, a
              # terminal that supports both chip and magnetic stripe will be identified as
              # chip-capable.
              module TerminalEntryCapability
                extend Increase::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::TerminalEntryCapability
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                # Unknown
                UNKNOWN =
                  T.let(
                    :unknown,
                    Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::TerminalEntryCapability::TaggedSymbol
                  )

                # No terminal was used for this transaction.
                TERMINAL_NOT_USED =
                  T.let(
                    :terminal_not_used,
                    Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::TerminalEntryCapability::TaggedSymbol
                  )

                # The terminal can only read magnetic stripes and does not have chip or contactless reading capability.
                MAGNETIC_STRIPE =
                  T.let(
                    :magnetic_stripe,
                    Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::TerminalEntryCapability::TaggedSymbol
                  )

                # The terminal can only read barcodes.
                BARCODE =
                  T.let(
                    :barcode,
                    Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::TerminalEntryCapability::TaggedSymbol
                  )

                # The terminal can only read cards via Optical Character Recognition.
                OPTICAL_CHARACTER_RECOGNITION =
                  T.let(
                    :optical_character_recognition,
                    Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::TerminalEntryCapability::TaggedSymbol
                  )

                # The terminal supports contact chip cards and can also read the magnetic stripe. If contact chip is supported, this value is used regardless of whether contactless is also supported.
                CHIP_OR_CONTACTLESS =
                  T.let(
                    :chip_or_contactless,
                    Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::TerminalEntryCapability::TaggedSymbol
                  )

                # The terminal supports contactless reads but does not support contact chip. Only used when the terminal lacks contact chip capability.
                CONTACTLESS_ONLY =
                  T.let(
                    :contactless_only,
                    Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::TerminalEntryCapability::TaggedSymbol
                  )

                # The terminal has no card reading capability.
                NO_CAPABILITY =
                  T.let(
                    :no_capability,
                    Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::TerminalEntryCapability::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Increase::PendingTransaction::Source::CardAuthorization::NetworkDetails::Visa::TerminalEntryCapability::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end
            end
          end

          class NetworkIdentifiers < Increase::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Increase::PendingTransaction::Source::CardAuthorization::NetworkIdentifiers,
                  Increase::Internal::AnyHash
                )
              end

            # The randomly generated 6-character Authorization Identification Response code
            # sent back to the acquirer in an approved response.
            sig { returns(T.nilable(String)) }
            attr_accessor :authorization_identification_response

            # A life-cycle identifier used across e.g., an authorization and a reversal.
            # Expected to be unique per acquirer within a window of time. For some card
            # networks the retrieval reference number includes the trace counter.
            sig { returns(T.nilable(String)) }
            attr_accessor :retrieval_reference_number

            # A counter used to verify an individual authorization. Expected to be unique per
            # acquirer within a window of time.
            sig { returns(T.nilable(String)) }
            attr_accessor :trace_number

            # A globally unique transaction identifier provided by the card network, used
            # across multiple life-cycle requests.
            sig { returns(T.nilable(String)) }
            attr_accessor :transaction_id

            # Network-specific identifiers for a specific request or transaction.
            sig do
              params(
                authorization_identification_response: T.nilable(String),
                retrieval_reference_number: T.nilable(String),
                trace_number: T.nilable(String),
                transaction_id: T.nilable(String)
              ).returns(T.attached_class)
            end
            def self.new(
              # The randomly generated 6-character Authorization Identification Response code
              # sent back to the acquirer in an approved response.
              authorization_identification_response:,
              # A life-cycle identifier used across e.g., an authorization and a reversal.
              # Expected to be unique per acquirer within a window of time. For some card
              # networks the retrieval reference number includes the trace counter.
              retrieval_reference_number:,
              # A counter used to verify an individual authorization. Expected to be unique per
              # acquirer within a window of time.
              trace_number:,
              # A globally unique transaction identifier provided by the card network, used
              # across multiple life-cycle requests.
              transaction_id:
            )
            end

            sig do
              override.returns(
                {
                  authorization_identification_response: T.nilable(String),
                  retrieval_reference_number: T.nilable(String),
                  trace_number: T.nilable(String),
                  transaction_id: T.nilable(String)
                }
              )
            end
            def to_hash
            end
          end

          # The processing category describes the intent behind the authorization, such as
          # whether it was used for bill payments or an automatic fuel dispenser.
          module ProcessingCategory
            extend Increase::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Increase::PendingTransaction::Source::CardAuthorization::ProcessingCategory
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            # Account funding transactions are transactions used to e.g., fund an account or transfer funds between accounts.
            ACCOUNT_FUNDING =
              T.let(
                :account_funding,
                Increase::PendingTransaction::Source::CardAuthorization::ProcessingCategory::TaggedSymbol
              )

            # Automatic fuel dispenser authorizations occur when a card is used at a gas pump, prior to the actual transaction amount being known. They are followed by an advice message that updates the amount of the pending transaction.
            AUTOMATIC_FUEL_DISPENSER =
              T.let(
                :automatic_fuel_dispenser,
                Increase::PendingTransaction::Source::CardAuthorization::ProcessingCategory::TaggedSymbol
              )

            # A transaction used to pay a bill.
            BILL_PAYMENT =
              T.let(
                :bill_payment,
                Increase::PendingTransaction::Source::CardAuthorization::ProcessingCategory::TaggedSymbol
              )

            # Original credit transactions are used to send money to a cardholder.
            ORIGINAL_CREDIT =
              T.let(
                :original_credit,
                Increase::PendingTransaction::Source::CardAuthorization::ProcessingCategory::TaggedSymbol
              )

            # A regular purchase.
            PURCHASE =
              T.let(
                :purchase,
                Increase::PendingTransaction::Source::CardAuthorization::ProcessingCategory::TaggedSymbol
              )

            # Quasi-cash transactions represent purchases of items which may be convertible to cash.
            QUASI_CASH =
              T.let(
                :quasi_cash,
                Increase::PendingTransaction::Source::CardAuthorization::ProcessingCategory::TaggedSymbol
              )

            # A refund card authorization, sometimes referred to as a credit voucher authorization, where funds are credited to the cardholder.
            REFUND =
              T.let(
                :refund,
                Increase::PendingTransaction::Source::CardAuthorization::ProcessingCategory::TaggedSymbol
              )

            # Cash disbursement transactions are used to withdraw cash from an ATM or a point of sale.
            CASH_DISBURSEMENT =
              T.let(
                :cash_disbursement,
                Increase::PendingTransaction::Source::CardAuthorization::ProcessingCategory::TaggedSymbol
              )

            # Cash deposit transactions are used to deposit cash at an ATM or a point of sale.
            CASH_DEPOSIT =
              T.let(
                :cash_deposit,
                Increase::PendingTransaction::Source::CardAuthorization::ProcessingCategory::TaggedSymbol
              )

            # A balance inquiry transaction is used to check the balance of an account associated with a card.
            BALANCE_INQUIRY =
              T.let(
                :balance_inquiry,
                Increase::PendingTransaction::Source::CardAuthorization::ProcessingCategory::TaggedSymbol
              )

            # The processing category is unknown.
            UNKNOWN =
              T.let(
                :unknown,
                Increase::PendingTransaction::Source::CardAuthorization::ProcessingCategory::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::PendingTransaction::Source::CardAuthorization::ProcessingCategory::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          class SchemeFee < Increase::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Increase::PendingTransaction::Source::CardAuthorization::SchemeFee,
                  Increase::Internal::AnyHash
                )
              end

            # The fee amount given as a string containing a decimal number.
            sig { returns(String) }
            attr_accessor :amount

            # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) time at which the fee was
            # created.
            sig { returns(Time) }
            attr_accessor :created_at

            # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the fee's
            # currency.
            sig do
              returns(
                Increase::PendingTransaction::Source::CardAuthorization::SchemeFee::Currency::TaggedSymbol
              )
            end
            attr_accessor :currency

            # The type of fee being assessed.
            sig do
              returns(
                Increase::PendingTransaction::Source::CardAuthorization::SchemeFee::FeeType::TaggedSymbol
              )
            end
            attr_accessor :fee_type

            # The fixed component of the fee, if applicable, given in major units of the fee
            # amount.
            sig { returns(T.nilable(String)) }
            attr_accessor :fixed_component

            # The variable rate component of the fee, if applicable, given as a decimal (e.g.,
            # 0.015 for 1.5%).
            sig { returns(T.nilable(String)) }
            attr_accessor :variable_rate

            sig do
              params(
                amount: String,
                created_at: Time,
                currency:
                  Increase::PendingTransaction::Source::CardAuthorization::SchemeFee::Currency::OrSymbol,
                fee_type:
                  Increase::PendingTransaction::Source::CardAuthorization::SchemeFee::FeeType::OrSymbol,
                fixed_component: T.nilable(String),
                variable_rate: T.nilable(String)
              ).returns(T.attached_class)
            end
            def self.new(
              # The fee amount given as a string containing a decimal number.
              amount:,
              # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) time at which the fee was
              # created.
              created_at:,
              # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the fee's
              # currency.
              currency:,
              # The type of fee being assessed.
              fee_type:,
              # The fixed component of the fee, if applicable, given in major units of the fee
              # amount.
              fixed_component:,
              # The variable rate component of the fee, if applicable, given as a decimal (e.g.,
              # 0.015 for 1.5%).
              variable_rate:
            )
            end

            sig do
              override.returns(
                {
                  amount: String,
                  created_at: Time,
                  currency:
                    Increase::PendingTransaction::Source::CardAuthorization::SchemeFee::Currency::TaggedSymbol,
                  fee_type:
                    Increase::PendingTransaction::Source::CardAuthorization::SchemeFee::FeeType::TaggedSymbol,
                  fixed_component: T.nilable(String),
                  variable_rate: T.nilable(String)
                }
              )
            end
            def to_hash
            end

            # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the fee's
            # currency.
            module Currency
              extend Increase::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    Increase::PendingTransaction::Source::CardAuthorization::SchemeFee::Currency
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              # US Dollar (USD)
              USD =
                T.let(
                  :USD,
                  Increase::PendingTransaction::Source::CardAuthorization::SchemeFee::Currency::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Increase::PendingTransaction::Source::CardAuthorization::SchemeFee::Currency::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end

            # The type of fee being assessed.
            module FeeType
              extend Increase::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    Increase::PendingTransaction::Source::CardAuthorization::SchemeFee::FeeType
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              # International Service Assessment (ISA) single-currency is a fee assessed by the card network for cross-border transactions presented and settled in the same currency.
              VISA_INTERNATIONAL_SERVICE_ASSESSMENT_SINGLE_CURRENCY =
                T.let(
                  :visa_international_service_assessment_single_currency,
                  Increase::PendingTransaction::Source::CardAuthorization::SchemeFee::FeeType::TaggedSymbol
                )

              # International Service Assessment (ISA) cross-currency is a fee assessed by the card network for cross-border transactions presented and settled in different currencies.
              VISA_INTERNATIONAL_SERVICE_ASSESSMENT_CROSS_CURRENCY =
                T.let(
                  :visa_international_service_assessment_cross_currency,
                  Increase::PendingTransaction::Source::CardAuthorization::SchemeFee::FeeType::TaggedSymbol
                )

              # Activity and charges for Visa Settlement System processing for POS (Point-Of-Sale) authorization transactions. Authorization is the process of approving or declining the transaction amount specified. The fee is assessed to the Issuer.
              VISA_AUTHORIZATION_DOMESTIC_POINT_OF_SALE =
                T.let(
                  :visa_authorization_domestic_point_of_sale,
                  Increase::PendingTransaction::Source::CardAuthorization::SchemeFee::FeeType::TaggedSymbol
                )

              # Activity and charges for Visa Settlement System processing for POS (Point-Of-Sale) International authorization transactions. Authorization is the process of approving or declining the transaction amount specified. The fee is assessed to the Issuer.
              VISA_AUTHORIZATION_INTERNATIONAL_POINT_OF_SALE =
                T.let(
                  :visa_authorization_international_point_of_sale,
                  Increase::PendingTransaction::Source::CardAuthorization::SchemeFee::FeeType::TaggedSymbol
                )

              # Activity and charges for Visa Settlement System processing for Canada Region POS (Point-of-Sale) authorization transactions. Authorization is the process of approving or declining the transaction amount specified.
              VISA_AUTHORIZATION_CANADA_POINT_OF_SALE =
                T.let(
                  :visa_authorization_canada_point_of_sale,
                  Increase::PendingTransaction::Source::CardAuthorization::SchemeFee::FeeType::TaggedSymbol
                )

              # Activity only for Visa Settlement System authorization processing of POS (Point-Of-Sale) reversal transactions. Authorization reversal represents a VSS message that undoes the complete or partial actions of a previous authorization request.
              VISA_AUTHORIZATION_REVERSAL_POINT_OF_SALE =
                T.let(
                  :visa_authorization_reversal_point_of_sale,
                  Increase::PendingTransaction::Source::CardAuthorization::SchemeFee::FeeType::TaggedSymbol
                )

              # Activity only for Visa Settlement System authorization processing of POS (Point-Of-Sale) International reversal transactions. Authorization reversal represents a VSS message that undoes the complete or partial actions of a previous authorization request.
              VISA_AUTHORIZATION_REVERSAL_INTERNATIONAL_POINT_OF_SALE =
                T.let(
                  :visa_authorization_reversal_international_point_of_sale,
                  Increase::PendingTransaction::Source::CardAuthorization::SchemeFee::FeeType::TaggedSymbol
                )

              # A per Address Verification Service (AVS) result fee. Applies to all usable AVS result codes.
              VISA_AUTHORIZATION_ADDRESS_VERIFICATION_SERVICE =
                T.let(
                  :visa_authorization_address_verification_service,
                  Increase::PendingTransaction::Source::CardAuthorization::SchemeFee::FeeType::TaggedSymbol
                )

              # Advanced Authorization is a fraud detection tool that monitors and risk evaluates 100 percent of US VisaNet authorizations in real-time. Activity related to Purchase (includes Signature Authenticated Visa and PIN Authenticated Visa Debit (PAVD) transactions) and ATM transactions.
              VISA_ADVANCED_AUTHORIZATION =
                T.let(
                  :visa_advanced_authorization,
                  Increase::PendingTransaction::Source::CardAuthorization::SchemeFee::FeeType::TaggedSymbol
                )

              # Issuer Transactions Visa represents a charge based on total actual monthly processing (Visa transactions only) through a VisaNet Access Point (VAP). Charges are assessed to the processor for each VisaNet Access Point.
              VISA_MESSAGE_TRANSMISSION =
                T.let(
                  :visa_message_transmission,
                  Increase::PendingTransaction::Source::CardAuthorization::SchemeFee::FeeType::TaggedSymbol
                )

              # Activity, per inquiry, related to the domestic Issuer for Account Number Verification.
              VISA_ACCOUNT_VERIFICATION_DOMESTIC =
                T.let(
                  :visa_account_verification_domestic,
                  Increase::PendingTransaction::Source::CardAuthorization::SchemeFee::FeeType::TaggedSymbol
                )

              # Activity, per inquiry, related to the international Issuer for Account Number Verification.
              VISA_ACCOUNT_VERIFICATION_INTERNATIONAL =
                T.let(
                  :visa_account_verification_international,
                  Increase::PendingTransaction::Source::CardAuthorization::SchemeFee::FeeType::TaggedSymbol
                )

              # Activity, per inquiry, related to the US-Canada Issuer for Account Number Verification.
              VISA_ACCOUNT_VERIFICATION_CANADA =
                T.let(
                  :visa_account_verification_canada,
                  Increase::PendingTransaction::Source::CardAuthorization::SchemeFee::FeeType::TaggedSymbol
                )

              # The Corporate Acceptance Fee is charged to issuers and is based on the monthly sales volume on Commercial and Government Debit, Prepaid, Credit, Charge, or Deferred Debit card transactions.
              VISA_CORPORATE_ACCEPTANCE_FEE =
                T.let(
                  :visa_corporate_acceptance_fee,
                  Increase::PendingTransaction::Source::CardAuthorization::SchemeFee::FeeType::TaggedSymbol
                )

              # The Consumer Debit Acceptance Fee is charged to issuers and is based on the monthly sales volume of Consumer Debit or Prepaid card transactions. The cashback portion of a Debit and Prepaid card transaction is excluded from the sales volume calculation.
              VISA_CONSUMER_DEBIT_ACCEPTANCE_FEE =
                T.let(
                  :visa_consumer_debit_acceptance_fee,
                  Increase::PendingTransaction::Source::CardAuthorization::SchemeFee::FeeType::TaggedSymbol
                )

              # The Business Acceptance Fee is charged to issuers and is based on the monthly sales volume on Business Debit, Prepaid, Credit, Charge, or Deferred Debit card transactions. The cashback portion is included in the sales volume calculation with the exception of a Debit and Prepaid card transactions.
              VISA_BUSINESS_DEBIT_ACCEPTANCE_FEE =
                T.let(
                  :visa_business_debit_acceptance_fee,
                  Increase::PendingTransaction::Source::CardAuthorization::SchemeFee::FeeType::TaggedSymbol
                )

              # The Business Credit Acceptance Fee is charged to issuers and is based on the monthly sales volume on Business Credit card transactions.
              VISA_BUSINESS_CREDIT_ACCEPTANCE_FEE =
                T.let(
                  :visa_business_credit_acceptance_fee,
                  Increase::PendingTransaction::Source::CardAuthorization::SchemeFee::FeeType::TaggedSymbol
                )

              # The Purchasing Card Acceptance Fee is charged to issuers and is based on the monthly sales volume on Commercial and Government Debit, Prepaid, Credit, Charge, or Deferred Debit card transactions.
              VISA_PURCHASING_ACCEPTANCE_FEE =
                T.let(
                  :visa_purchasing_acceptance_fee,
                  Increase::PendingTransaction::Source::CardAuthorization::SchemeFee::FeeType::TaggedSymbol
                )

              # Activity and fees for the processing of a sales draft original for a purchase transaction.
              VISA_PURCHASE_DOMESTIC =
                T.let(
                  :visa_purchase_domestic,
                  Increase::PendingTransaction::Source::CardAuthorization::SchemeFee::FeeType::TaggedSymbol
                )

              # Activity and fees for the processing of an international sales draft original for a purchase transaction.
              VISA_PURCHASE_INTERNATIONAL =
                T.let(
                  :visa_purchase_international,
                  Increase::PendingTransaction::Source::CardAuthorization::SchemeFee::FeeType::TaggedSymbol
                )

              # Apple Pay Credit Product Token Purchase Original Transactions. This fee is billed by Visa on behalf of Apple Inc. for Apple Pay transactions.
              VISA_CREDIT_PURCHASE_TOKEN =
                T.let(
                  :visa_credit_purchase_token,
                  Increase::PendingTransaction::Source::CardAuthorization::SchemeFee::FeeType::TaggedSymbol
                )

              # Apple Pay Debit Product Token Purchase Original Transactions. This fee is billed by Visa on behalf of Apple Inc. for Apple Pay transactions.
              VISA_DEBIT_PURCHASE_TOKEN =
                T.let(
                  :visa_debit_purchase_token,
                  Increase::PendingTransaction::Source::CardAuthorization::SchemeFee::FeeType::TaggedSymbol
                )

              # A per transaction fee assessed for Base II financial draft - Issuer.
              VISA_CLEARING_TRANSMISSION =
                T.let(
                  :visa_clearing_transmission,
                  Increase::PendingTransaction::Source::CardAuthorization::SchemeFee::FeeType::TaggedSymbol
                )

              # Issuer charge for Non-Financial OCT/AFT Authorization 0100 and Declined Financial OCT/AFT 0200 transactions.
              VISA_DIRECT_AUTHORIZATION =
                T.let(
                  :visa_direct_authorization,
                  Increase::PendingTransaction::Source::CardAuthorization::SchemeFee::FeeType::TaggedSymbol
                )

              # Data processing charge for Visa Direct OCTs for all business application identifiers (BAIs) other than money transfer-bank initiated (BI). BASE II transactions.
              VISA_DIRECT_TRANSACTION_DOMESTIC =
                T.let(
                  :visa_direct_transaction_domestic,
                  Increase::PendingTransaction::Source::CardAuthorization::SchemeFee::FeeType::TaggedSymbol
                )

              # Issuer card service fee for Commercial Credit cards.
              VISA_SERVICE_COMMERCIAL_CREDIT =
                T.let(
                  :visa_service_commercial_credit,
                  Increase::PendingTransaction::Source::CardAuthorization::SchemeFee::FeeType::TaggedSymbol
                )

              # Issuer Advertising Service Fee for Commercial Credit cards.
              VISA_ADVERTISING_SERVICE_COMMERCIAL_CREDIT =
                T.let(
                  :visa_advertising_service_commercial_credit,
                  Increase::PendingTransaction::Source::CardAuthorization::SchemeFee::FeeType::TaggedSymbol
                )

              # Issuer Community Growth Acceleration Program Fee.
              VISA_COMMUNITY_GROWTH_ACCELERATION_PROGRAM =
                T.let(
                  :visa_community_growth_acceleration_program,
                  Increase::PendingTransaction::Source::CardAuthorization::SchemeFee::FeeType::TaggedSymbol
                )

              # Issuer Processing Guarantee for Commercial Credit cards.
              VISA_PROCESSING_GUARANTEE_COMMERCIAL_CREDIT =
                T.let(
                  :visa_processing_guarantee_commercial_credit,
                  Increase::PendingTransaction::Source::CardAuthorization::SchemeFee::FeeType::TaggedSymbol
                )

              # Activity and fees for the processing of an original cash withdrawal at a domestic ATM.
              VISA_ATM_CASH_WITHDRAWAL_DOMESTIC =
                T.let(
                  :visa_atm_cash_withdrawal_domestic,
                  Increase::PendingTransaction::Source::CardAuthorization::SchemeFee::FeeType::TaggedSymbol
                )

              # Activity and fees for the processing of an original cash withdrawal at an international ATM.
              VISA_ATM_CASH_WITHDRAWAL_INTERNATIONAL =
                T.let(
                  :visa_atm_cash_withdrawal_international,
                  Increase::PendingTransaction::Source::CardAuthorization::SchemeFee::FeeType::TaggedSymbol
                )

              # Activity and fees for the processing of an original deposit at a domestic ATM.
              VISA_ATM_CASH_DEPOSIT_DOMESTIC =
                T.let(
                  :visa_atm_cash_deposit_domestic,
                  Increase::PendingTransaction::Source::CardAuthorization::SchemeFee::FeeType::TaggedSymbol
                )

              # Pulse Switch Fee is a fee charged by the Pulse network for processing transactions on its network.
              PULSE_SWITCH_FEE =
                T.let(
                  :pulse_switch_fee,
                  Increase::PendingTransaction::Source::CardAuthorization::SchemeFee::FeeType::TaggedSymbol
                )

              # Pulse Switch Fee Credit is a credit of the Pulse Switch Fee charged for an authorization that was subsequently reversed in full.
              PULSE_SWITCH_FEE_CREDIT =
                T.let(
                  :pulse_switch_fee_credit,
                  Increase::PendingTransaction::Source::CardAuthorization::SchemeFee::FeeType::TaggedSymbol
                )

              # Pulse Tokenization Fee is a fee charged by the Pulse network for processing tokenized transactions on its network.
              PULSE_TOKENIZATION_FEE =
                T.let(
                  :pulse_tokenization_fee,
                  Increase::PendingTransaction::Source::CardAuthorization::SchemeFee::FeeType::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Increase::PendingTransaction::Source::CardAuthorization::SchemeFee::FeeType::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          # A constant representing the object's type. For this resource it will always be
          # `card_authorization`.
          module Type
            extend Increase::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Increase::PendingTransaction::Source::CardAuthorization::Type
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            CARD_AUTHORIZATION =
              T.let(
                :card_authorization,
                Increase::PendingTransaction::Source::CardAuthorization::Type::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::PendingTransaction::Source::CardAuthorization::Type::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          class Verification < Increase::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Increase::PendingTransaction::Source::CardAuthorization::Verification,
                  Increase::Internal::AnyHash
                )
              end

            # Fields related to verification of the Card Verification Code, a 3-digit code on
            # the back of the card.
            sig do
              returns(
                Increase::PendingTransaction::Source::CardAuthorization::Verification::CardVerificationCode
              )
            end
            attr_reader :card_verification_code

            sig do
              params(
                card_verification_code:
                  Increase::PendingTransaction::Source::CardAuthorization::Verification::CardVerificationCode::OrHash
              ).void
            end
            attr_writer :card_verification_code

            # Cardholder address provided in the authorization request and the address on file
            # we verified it against.
            sig do
              returns(
                Increase::PendingTransaction::Source::CardAuthorization::Verification::CardholderAddress
              )
            end
            attr_reader :cardholder_address

            sig do
              params(
                cardholder_address:
                  Increase::PendingTransaction::Source::CardAuthorization::Verification::CardholderAddress::OrHash
              ).void
            end
            attr_writer :cardholder_address

            # Cardholder name provided in the authorization request.
            sig do
              returns(
                T.nilable(
                  Increase::PendingTransaction::Source::CardAuthorization::Verification::CardholderName
                )
              )
            end
            attr_reader :cardholder_name

            sig do
              params(
                cardholder_name:
                  T.nilable(
                    Increase::PendingTransaction::Source::CardAuthorization::Verification::CardholderName::OrHash
                  )
              ).void
            end
            attr_writer :cardholder_name

            # Fields related to verification of cardholder-provided values.
            sig do
              params(
                card_verification_code:
                  Increase::PendingTransaction::Source::CardAuthorization::Verification::CardVerificationCode::OrHash,
                cardholder_address:
                  Increase::PendingTransaction::Source::CardAuthorization::Verification::CardholderAddress::OrHash,
                cardholder_name:
                  T.nilable(
                    Increase::PendingTransaction::Source::CardAuthorization::Verification::CardholderName::OrHash
                  )
              ).returns(T.attached_class)
            end
            def self.new(
              # Fields related to verification of the Card Verification Code, a 3-digit code on
              # the back of the card.
              card_verification_code:,
              # Cardholder address provided in the authorization request and the address on file
              # we verified it against.
              cardholder_address:,
              # Cardholder name provided in the authorization request.
              cardholder_name:
            )
            end

            sig do
              override.returns(
                {
                  card_verification_code:
                    Increase::PendingTransaction::Source::CardAuthorization::Verification::CardVerificationCode,
                  cardholder_address:
                    Increase::PendingTransaction::Source::CardAuthorization::Verification::CardholderAddress,
                  cardholder_name:
                    T.nilable(
                      Increase::PendingTransaction::Source::CardAuthorization::Verification::CardholderName
                    )
                }
              )
            end
            def to_hash
            end

            class CardVerificationCode < Increase::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Increase::PendingTransaction::Source::CardAuthorization::Verification::CardVerificationCode,
                    Increase::Internal::AnyHash
                  )
                end

              # The result of verifying the Card Verification Code.
              sig do
                returns(
                  Increase::PendingTransaction::Source::CardAuthorization::Verification::CardVerificationCode::Result::TaggedSymbol
                )
              end
              attr_accessor :result

              # Fields related to verification of the Card Verification Code, a 3-digit code on
              # the back of the card.
              sig do
                params(
                  result:
                    Increase::PendingTransaction::Source::CardAuthorization::Verification::CardVerificationCode::Result::OrSymbol
                ).returns(T.attached_class)
              end
              def self.new(
                # The result of verifying the Card Verification Code.
                result:
              )
              end

              sig do
                override.returns(
                  {
                    result:
                      Increase::PendingTransaction::Source::CardAuthorization::Verification::CardVerificationCode::Result::TaggedSymbol
                  }
                )
              end
              def to_hash
              end

              # The result of verifying the Card Verification Code.
              module Result
                extend Increase::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Increase::PendingTransaction::Source::CardAuthorization::Verification::CardVerificationCode::Result
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                # No card verification code was provided in the authorization request.
                NOT_CHECKED =
                  T.let(
                    :not_checked,
                    Increase::PendingTransaction::Source::CardAuthorization::Verification::CardVerificationCode::Result::TaggedSymbol
                  )

                # The card verification code matched the one on file.
                MATCH =
                  T.let(
                    :match,
                    Increase::PendingTransaction::Source::CardAuthorization::Verification::CardVerificationCode::Result::TaggedSymbol
                  )

                # The card verification code did not match the one on file.
                NO_MATCH =
                  T.let(
                    :no_match,
                    Increase::PendingTransaction::Source::CardAuthorization::Verification::CardVerificationCode::Result::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Increase::PendingTransaction::Source::CardAuthorization::Verification::CardVerificationCode::Result::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end
            end

            class CardholderAddress < Increase::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Increase::PendingTransaction::Source::CardAuthorization::Verification::CardholderAddress,
                    Increase::Internal::AnyHash
                  )
                end

              # Line 1 of the address on file for the cardholder.
              sig { returns(T.nilable(String)) }
              attr_accessor :actual_line1

              # The postal code of the address on file for the cardholder.
              sig { returns(T.nilable(String)) }
              attr_accessor :actual_postal_code

              # The cardholder address line 1 provided for verification in the authorization
              # request.
              sig { returns(T.nilable(String)) }
              attr_accessor :provided_line1

              # The postal code provided for verification in the authorization request.
              sig { returns(T.nilable(String)) }
              attr_accessor :provided_postal_code

              # The address verification result returned to the card network.
              sig do
                returns(
                  Increase::PendingTransaction::Source::CardAuthorization::Verification::CardholderAddress::Result::TaggedSymbol
                )
              end
              attr_accessor :result

              # Cardholder address provided in the authorization request and the address on file
              # we verified it against.
              sig do
                params(
                  actual_line1: T.nilable(String),
                  actual_postal_code: T.nilable(String),
                  provided_line1: T.nilable(String),
                  provided_postal_code: T.nilable(String),
                  result:
                    Increase::PendingTransaction::Source::CardAuthorization::Verification::CardholderAddress::Result::OrSymbol
                ).returns(T.attached_class)
              end
              def self.new(
                # Line 1 of the address on file for the cardholder.
                actual_line1:,
                # The postal code of the address on file for the cardholder.
                actual_postal_code:,
                # The cardholder address line 1 provided for verification in the authorization
                # request.
                provided_line1:,
                # The postal code provided for verification in the authorization request.
                provided_postal_code:,
                # The address verification result returned to the card network.
                result:
              )
              end

              sig do
                override.returns(
                  {
                    actual_line1: T.nilable(String),
                    actual_postal_code: T.nilable(String),
                    provided_line1: T.nilable(String),
                    provided_postal_code: T.nilable(String),
                    result:
                      Increase::PendingTransaction::Source::CardAuthorization::Verification::CardholderAddress::Result::TaggedSymbol
                  }
                )
              end
              def to_hash
              end

              # The address verification result returned to the card network.
              module Result
                extend Increase::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Increase::PendingTransaction::Source::CardAuthorization::Verification::CardholderAddress::Result
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                # No address information was provided in the authorization request.
                NOT_CHECKED =
                  T.let(
                    :not_checked,
                    Increase::PendingTransaction::Source::CardAuthorization::Verification::CardholderAddress::Result::TaggedSymbol
                  )

                # Postal code matches, but the street address does not match or was not provided.
                POSTAL_CODE_MATCH_ADDRESS_NO_MATCH =
                  T.let(
                    :postal_code_match_address_no_match,
                    Increase::PendingTransaction::Source::CardAuthorization::Verification::CardholderAddress::Result::TaggedSymbol
                  )

                # Postal code does not match, but the street address matches or was not provided.
                POSTAL_CODE_NO_MATCH_ADDRESS_MATCH =
                  T.let(
                    :postal_code_no_match_address_match,
                    Increase::PendingTransaction::Source::CardAuthorization::Verification::CardholderAddress::Result::TaggedSymbol
                  )

                # Postal code and street address match.
                MATCH =
                  T.let(
                    :match,
                    Increase::PendingTransaction::Source::CardAuthorization::Verification::CardholderAddress::Result::TaggedSymbol
                  )

                # Postal code and street address do not match.
                NO_MATCH =
                  T.let(
                    :no_match,
                    Increase::PendingTransaction::Source::CardAuthorization::Verification::CardholderAddress::Result::TaggedSymbol
                  )

                # Postal code matches, but the street address was not verified. (deprecated)
                POSTAL_CODE_MATCH_ADDRESS_NOT_CHECKED =
                  T.let(
                    :postal_code_match_address_not_checked,
                    Increase::PendingTransaction::Source::CardAuthorization::Verification::CardholderAddress::Result::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Increase::PendingTransaction::Source::CardAuthorization::Verification::CardholderAddress::Result::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end
            end

            class CardholderName < Increase::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Increase::PendingTransaction::Source::CardAuthorization::Verification::CardholderName,
                    Increase::Internal::AnyHash
                  )
                end

              # The first name provided for verification in the authorization request.
              sig { returns(T.nilable(String)) }
              attr_accessor :provided_first_name

              # The last name provided for verification in the authorization request.
              sig { returns(T.nilable(String)) }
              attr_accessor :provided_last_name

              # The middle name provided for verification in the authorization request.
              sig { returns(T.nilable(String)) }
              attr_accessor :provided_middle_name

              # Cardholder name provided in the authorization request.
              sig do
                params(
                  provided_first_name: T.nilable(String),
                  provided_last_name: T.nilable(String),
                  provided_middle_name: T.nilable(String)
                ).returns(T.attached_class)
              end
              def self.new(
                # The first name provided for verification in the authorization request.
                provided_first_name:,
                # The last name provided for verification in the authorization request.
                provided_last_name:,
                # The middle name provided for verification in the authorization request.
                provided_middle_name:
              )
              end

              sig do
                override.returns(
                  {
                    provided_first_name: T.nilable(String),
                    provided_last_name: T.nilable(String),
                    provided_middle_name: T.nilable(String)
                  }
                )
              end
              def to_hash
              end
            end
          end
        end

        class CardPushTransferInstruction < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::PendingTransaction::Source::CardPushTransferInstruction,
                Increase::Internal::AnyHash
              )
            end

          # The transfer amount in USD cents.
          sig { returns(Integer) }
          attr_accessor :amount

          # The identifier of the Card Push Transfer that led to this Pending Transaction.
          sig { returns(String) }
          attr_accessor :transfer_id

          # A Card Push Transfer Instruction object. This field will be present in the JSON
          # response if and only if `category` is equal to `card_push_transfer_instruction`.
          sig do
            params(amount: Integer, transfer_id: String).returns(
              T.attached_class
            )
          end
          def self.new(
            # The transfer amount in USD cents.
            amount:,
            # The identifier of the Card Push Transfer that led to this Pending Transaction.
            transfer_id:
          )
          end

          sig { override.returns({ amount: Integer, transfer_id: String }) }
          def to_hash
          end
        end

        class CheckDepositInstruction < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::PendingTransaction::Source::CheckDepositInstruction,
                Increase::Internal::AnyHash
              )
            end

          # The pending amount in USD cents.
          sig { returns(Integer) }
          attr_accessor :amount

          # The identifier of the File containing the image of the back of the check that
          # was deposited.
          sig { returns(T.nilable(String)) }
          attr_accessor :back_image_file_id

          # The identifier of the Check Deposit.
          sig { returns(T.nilable(String)) }
          attr_accessor :check_deposit_id

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
          # transaction's currency.
          sig do
            returns(
              Increase::PendingTransaction::Source::CheckDepositInstruction::Currency::TaggedSymbol
            )
          end
          attr_accessor :currency

          # The identifier of the File containing the image of the front of the check that
          # was deposited.
          sig { returns(String) }
          attr_accessor :front_image_file_id

          # A Check Deposit Instruction object. This field will be present in the JSON
          # response if and only if `category` is equal to `check_deposit_instruction`.
          sig do
            params(
              amount: Integer,
              back_image_file_id: T.nilable(String),
              check_deposit_id: T.nilable(String),
              currency:
                Increase::PendingTransaction::Source::CheckDepositInstruction::Currency::OrSymbol,
              front_image_file_id: String
            ).returns(T.attached_class)
          end
          def self.new(
            # The pending amount in USD cents.
            amount:,
            # The identifier of the File containing the image of the back of the check that
            # was deposited.
            back_image_file_id:,
            # The identifier of the Check Deposit.
            check_deposit_id:,
            # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
            # transaction's currency.
            currency:,
            # The identifier of the File containing the image of the front of the check that
            # was deposited.
            front_image_file_id:
          )
          end

          sig do
            override.returns(
              {
                amount: Integer,
                back_image_file_id: T.nilable(String),
                check_deposit_id: T.nilable(String),
                currency:
                  Increase::PendingTransaction::Source::CheckDepositInstruction::Currency::TaggedSymbol,
                front_image_file_id: String
              }
            )
          end
          def to_hash
          end

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
          # transaction's currency.
          module Currency
            extend Increase::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Increase::PendingTransaction::Source::CheckDepositInstruction::Currency
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            # US Dollar (USD)
            USD =
              T.let(
                :USD,
                Increase::PendingTransaction::Source::CheckDepositInstruction::Currency::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::PendingTransaction::Source::CheckDepositInstruction::Currency::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class CheckTransferInstruction < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::PendingTransaction::Source::CheckTransferInstruction,
                Increase::Internal::AnyHash
              )
            end

          # The transfer amount in USD cents.
          sig { returns(Integer) }
          attr_accessor :amount

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the check's
          # currency.
          sig do
            returns(
              Increase::PendingTransaction::Source::CheckTransferInstruction::Currency::TaggedSymbol
            )
          end
          attr_accessor :currency

          # The identifier of the Check Transfer that led to this Pending Transaction.
          sig { returns(String) }
          attr_accessor :transfer_id

          # A Check Transfer Instruction object. This field will be present in the JSON
          # response if and only if `category` is equal to `check_transfer_instruction`.
          sig do
            params(
              amount: Integer,
              currency:
                Increase::PendingTransaction::Source::CheckTransferInstruction::Currency::OrSymbol,
              transfer_id: String
            ).returns(T.attached_class)
          end
          def self.new(
            # The transfer amount in USD cents.
            amount:,
            # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the check's
            # currency.
            currency:,
            # The identifier of the Check Transfer that led to this Pending Transaction.
            transfer_id:
          )
          end

          sig do
            override.returns(
              {
                amount: Integer,
                currency:
                  Increase::PendingTransaction::Source::CheckTransferInstruction::Currency::TaggedSymbol,
                transfer_id: String
              }
            )
          end
          def to_hash
          end

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the check's
          # currency.
          module Currency
            extend Increase::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Increase::PendingTransaction::Source::CheckTransferInstruction::Currency
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            # US Dollar (USD)
            USD =
              T.let(
                :USD,
                Increase::PendingTransaction::Source::CheckTransferInstruction::Currency::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::PendingTransaction::Source::CheckTransferInstruction::Currency::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class FednowTransferInstruction < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::PendingTransaction::Source::FednowTransferInstruction,
                Increase::Internal::AnyHash
              )
            end

          # The identifier of the FedNow Transfer that led to this Pending Transaction.
          sig { returns(String) }
          attr_accessor :transfer_id

          # A FedNow Transfer Instruction object. This field will be present in the JSON
          # response if and only if `category` is equal to `fednow_transfer_instruction`.
          sig { params(transfer_id: String).returns(T.attached_class) }
          def self.new(
            # The identifier of the FedNow Transfer that led to this Pending Transaction.
            transfer_id:
          )
          end

          sig { override.returns({ transfer_id: String }) }
          def to_hash
          end
        end

        class InboundFednowTransferReturn < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::PendingTransaction::Source::InboundFednowTransferReturn,
                Increase::Internal::AnyHash
              )
            end

          # The identifier of the Inbound FedNow Transfer that is being returned.
          sig { returns(String) }
          attr_accessor :inbound_fednow_transfer_id

          # The reason for the return.
          sig do
            returns(
              Increase::PendingTransaction::Source::InboundFednowTransferReturn::Reason::TaggedSymbol
            )
          end
          attr_accessor :reason

          # An Inbound FedNow Transfer Return object. This field will be present in the JSON
          # response if and only if `category` is equal to `inbound_fednow_transfer_return`.
          # An Inbound FedNow Transfer Return is created when Increase has received a FedNow
          # transfer and the User requests that it be returned.
          sig do
            params(
              inbound_fednow_transfer_id: String,
              reason:
                Increase::PendingTransaction::Source::InboundFednowTransferReturn::Reason::OrSymbol
            ).returns(T.attached_class)
          end
          def self.new(
            # The identifier of the Inbound FedNow Transfer that is being returned.
            inbound_fednow_transfer_id:,
            # The reason for the return.
            reason:
          )
          end

          sig do
            override.returns(
              {
                inbound_fednow_transfer_id: String,
                reason:
                  Increase::PendingTransaction::Source::InboundFednowTransferReturn::Reason::TaggedSymbol
              }
            )
          end
          def to_hash
          end

          # The reason for the return.
          module Reason
            extend Increase::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Increase::PendingTransaction::Source::InboundFednowTransferReturn::Reason
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            # The inbound FedNow transfer was a duplicate. Corresponds to the FedNow reason code `DUPL`.
            DUPLICATE =
              T.let(
                :duplicate,
                Increase::PendingTransaction::Source::InboundFednowTransferReturn::Reason::TaggedSymbol
              )

            # The recipient of the inbound FedNow transfer requested the funds be returned to the sender. Corresponds to the FedNow reason code `CUST`.
            CREDITOR_REQUEST =
              T.let(
                :creditor_request,
                Increase::PendingTransaction::Source::InboundFednowTransferReturn::Reason::TaggedSymbol
              )

            # The inbound FedNow transfer was for the wrong amount. Corresponds to the FedNow reason code `AM09`.
            WRONG_AMOUNT =
              T.let(
                :wrong_amount,
                Increase::PendingTransaction::Source::InboundFednowTransferReturn::Reason::TaggedSymbol
              )

            # The recipient of the inbound FedNow transfer was not owed the funds. Corresponds to the FedNow reason code `UPAY`.
            UNDUE_PAYMENT =
              T.let(
                :undue_payment,
                Increase::PendingTransaction::Source::InboundFednowTransferReturn::Reason::TaggedSymbol
              )

            # The inbound FedNow transfer was determined to be fraudulent. Corresponds to the FedNow reason code `FR01`, and reports the fraud to the Federal Reserve and the sending bank.
            FRAUD =
              T.let(
                :fraud,
                Increase::PendingTransaction::Source::InboundFednowTransferReturn::Reason::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::PendingTransaction::Source::InboundFednowTransferReturn::Reason::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class InboundFundsHold < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::PendingTransaction::Source::InboundFundsHold,
                Increase::Internal::AnyHash
              )
            end

          # The held amount in the minor unit of the account's currency. For dollars, for
          # example, this is cents.
          sig { returns(Integer) }
          attr_accessor :amount

          # When the hold will be released automatically. Certain conditions may cause it to
          # be released before this time.
          sig { returns(Time) }
          attr_accessor :automatically_releases_at

          # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) time at which the hold
          # was created.
          sig { returns(Time) }
          attr_accessor :created_at

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the hold's
          # currency.
          sig do
            returns(
              Increase::PendingTransaction::Source::InboundFundsHold::Currency::TaggedSymbol
            )
          end
          attr_accessor :currency

          # The ID of the Transaction for which funds were held.
          sig { returns(T.nilable(String)) }
          attr_accessor :held_transaction_id

          # The ID of the Pending Transaction representing the held funds.
          sig { returns(T.nilable(String)) }
          attr_accessor :pending_transaction_id

          # When the hold was released (if it has been released).
          sig { returns(T.nilable(Time)) }
          attr_accessor :released_at

          # The status of the hold.
          sig do
            returns(
              Increase::PendingTransaction::Source::InboundFundsHold::Status::TaggedSymbol
            )
          end
          attr_accessor :status

          # A constant representing the object's type. For this resource it will always be
          # `inbound_funds_hold`.
          sig do
            returns(
              Increase::PendingTransaction::Source::InboundFundsHold::Type::TaggedSymbol
            )
          end
          attr_accessor :type

          # An Inbound Funds Hold object. This field will be present in the JSON response if
          # and only if `category` is equal to `inbound_funds_hold`. We hold funds for
          # certain transaction types to account for return windows where funds might still
          # be clawed back by the sending institution.
          sig do
            params(
              amount: Integer,
              automatically_releases_at: Time,
              created_at: Time,
              currency:
                Increase::PendingTransaction::Source::InboundFundsHold::Currency::OrSymbol,
              held_transaction_id: T.nilable(String),
              pending_transaction_id: T.nilable(String),
              released_at: T.nilable(Time),
              status:
                Increase::PendingTransaction::Source::InboundFundsHold::Status::OrSymbol,
              type:
                Increase::PendingTransaction::Source::InboundFundsHold::Type::OrSymbol
            ).returns(T.attached_class)
          end
          def self.new(
            # The held amount in the minor unit of the account's currency. For dollars, for
            # example, this is cents.
            amount:,
            # When the hold will be released automatically. Certain conditions may cause it to
            # be released before this time.
            automatically_releases_at:,
            # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) time at which the hold
            # was created.
            created_at:,
            # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the hold's
            # currency.
            currency:,
            # The ID of the Transaction for which funds were held.
            held_transaction_id:,
            # The ID of the Pending Transaction representing the held funds.
            pending_transaction_id:,
            # When the hold was released (if it has been released).
            released_at:,
            # The status of the hold.
            status:,
            # A constant representing the object's type. For this resource it will always be
            # `inbound_funds_hold`.
            type:
          )
          end

          sig do
            override.returns(
              {
                amount: Integer,
                automatically_releases_at: Time,
                created_at: Time,
                currency:
                  Increase::PendingTransaction::Source::InboundFundsHold::Currency::TaggedSymbol,
                held_transaction_id: T.nilable(String),
                pending_transaction_id: T.nilable(String),
                released_at: T.nilable(Time),
                status:
                  Increase::PendingTransaction::Source::InboundFundsHold::Status::TaggedSymbol,
                type:
                  Increase::PendingTransaction::Source::InboundFundsHold::Type::TaggedSymbol
              }
            )
          end
          def to_hash
          end

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the hold's
          # currency.
          module Currency
            extend Increase::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Increase::PendingTransaction::Source::InboundFundsHold::Currency
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            # US Dollar (USD)
            USD =
              T.let(
                :USD,
                Increase::PendingTransaction::Source::InboundFundsHold::Currency::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::PendingTransaction::Source::InboundFundsHold::Currency::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          # The status of the hold.
          module Status
            extend Increase::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Increase::PendingTransaction::Source::InboundFundsHold::Status
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            # Funds are still being held.
            HELD =
              T.let(
                :held,
                Increase::PendingTransaction::Source::InboundFundsHold::Status::TaggedSymbol
              )

            # Funds have been released.
            COMPLETE =
              T.let(
                :complete,
                Increase::PendingTransaction::Source::InboundFundsHold::Status::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::PendingTransaction::Source::InboundFundsHold::Status::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          # A constant representing the object's type. For this resource it will always be
          # `inbound_funds_hold`.
          module Type
            extend Increase::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Increase::PendingTransaction::Source::InboundFundsHold::Type
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            INBOUND_FUNDS_HOLD =
              T.let(
                :inbound_funds_hold,
                Increase::PendingTransaction::Source::InboundFundsHold::Type::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::PendingTransaction::Source::InboundFundsHold::Type::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class InboundWireTransferReversal < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::PendingTransaction::Source::InboundWireTransferReversal,
                Increase::Internal::AnyHash
              )
            end

          # The ID of the Inbound Wire Transfer that is being reversed.
          sig { returns(String) }
          attr_accessor :inbound_wire_transfer_id

          # An Inbound Wire Transfer Reversal object. This field will be present in the JSON
          # response if and only if `category` is equal to `inbound_wire_transfer_reversal`.
          # An Inbound Wire Transfer Reversal is created when Increase has received a wire
          # and the User requests that it be reversed.
          sig do
            params(inbound_wire_transfer_id: String).returns(T.attached_class)
          end
          def self.new(
            # The ID of the Inbound Wire Transfer that is being reversed.
            inbound_wire_transfer_id:
          )
          end

          sig { override.returns({ inbound_wire_transfer_id: String }) }
          def to_hash
          end
        end

        class Other < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::PendingTransaction::Source::Other,
                Increase::Internal::AnyHash
              )
            end

          # If the category of this object is equal to `other`, this field will contain an
          # empty object, otherwise it will contain null.
          sig { returns(T.attached_class) }
          def self.new
          end

          sig { override.returns({}) }
          def to_hash
          end
        end

        class RealTimePaymentsTransferInstruction < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::PendingTransaction::Source::RealTimePaymentsTransferInstruction,
                Increase::Internal::AnyHash
              )
            end

          # The transfer amount in USD cents.
          sig { returns(Integer) }
          attr_accessor :amount

          # The identifier of the Real-Time Payments Transfer that led to this Pending
          # Transaction.
          sig { returns(String) }
          attr_accessor :transfer_id

          # A Real-Time Payments Transfer Instruction object. This field will be present in
          # the JSON response if and only if `category` is equal to
          # `real_time_payments_transfer_instruction`.
          sig do
            params(amount: Integer, transfer_id: String).returns(
              T.attached_class
            )
          end
          def self.new(
            # The transfer amount in USD cents.
            amount:,
            # The identifier of the Real-Time Payments Transfer that led to this Pending
            # Transaction.
            transfer_id:
          )
          end

          sig { override.returns({ amount: Integer, transfer_id: String }) }
          def to_hash
          end
        end

        class SepaInstantTransferInstruction < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::PendingTransaction::Source::SepaInstantTransferInstruction,
                Increase::Internal::AnyHash
              )
            end

          # The transfer amount in EUR cents.
          sig { returns(Integer) }
          attr_accessor :amount

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) currency code for the
          # transfer's currency. This is always `EUR`.
          sig do
            returns(
              Increase::PendingTransaction::Source::SepaInstantTransferInstruction::Currency::TaggedSymbol
            )
          end
          attr_accessor :currency

          # A SEPA Instant Transfer Instruction object. This field will be present in the
          # JSON response if and only if `category` is equal to
          # `sepa_instant_transfer_instruction`.
          sig do
            params(
              amount: Integer,
              currency:
                Increase::PendingTransaction::Source::SepaInstantTransferInstruction::Currency::OrSymbol
            ).returns(T.attached_class)
          end
          def self.new(
            # The transfer amount in EUR cents.
            amount:,
            # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) currency code for the
            # transfer's currency. This is always `EUR`.
            currency:
          )
          end

          sig do
            override.returns(
              {
                amount: Integer,
                currency:
                  Increase::PendingTransaction::Source::SepaInstantTransferInstruction::Currency::TaggedSymbol
              }
            )
          end
          def to_hash
          end

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) currency code for the
          # transfer's currency. This is always `EUR`.
          module Currency
            extend Increase::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Increase::PendingTransaction::Source::SepaInstantTransferInstruction::Currency
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            # EUR
            EUR =
              T.let(
                :EUR,
                Increase::PendingTransaction::Source::SepaInstantTransferInstruction::Currency::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::PendingTransaction::Source::SepaInstantTransferInstruction::Currency::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class SwiftTransferInstruction < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::PendingTransaction::Source::SwiftTransferInstruction,
                Increase::Internal::AnyHash
              )
            end

          # The identifier of the Swift Transfer that led to this Pending Transaction.
          sig { returns(String) }
          attr_accessor :transfer_id

          # A Swift Transfer Instruction object. This field will be present in the JSON
          # response if and only if `category` is equal to `swift_transfer_instruction`.
          sig { params(transfer_id: String).returns(T.attached_class) }
          def self.new(
            # The identifier of the Swift Transfer that led to this Pending Transaction.
            transfer_id:
          )
          end

          sig { override.returns({ transfer_id: String }) }
          def to_hash
          end
        end

        class UkFasterPaymentSystemTransferInstruction < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::PendingTransaction::Source::UkFasterPaymentSystemTransferInstruction,
                Increase::Internal::AnyHash
              )
            end

          # The transfer amount in GBP pence.
          sig { returns(Integer) }
          attr_accessor :amount

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) currency code for the
          # transfer's currency. This is always `GBP`.
          sig do
            returns(
              Increase::PendingTransaction::Source::UkFasterPaymentSystemTransferInstruction::Currency::TaggedSymbol
            )
          end
          attr_accessor :currency

          # An UK Faster Payment System Transfer Instruction object. This field will be
          # present in the JSON response if and only if `category` is equal to
          # `uk_faster_payment_system_transfer_instruction`.
          sig do
            params(
              amount: Integer,
              currency:
                Increase::PendingTransaction::Source::UkFasterPaymentSystemTransferInstruction::Currency::OrSymbol
            ).returns(T.attached_class)
          end
          def self.new(
            # The transfer amount in GBP pence.
            amount:,
            # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) currency code for the
            # transfer's currency. This is always `GBP`.
            currency:
          )
          end

          sig do
            override.returns(
              {
                amount: Integer,
                currency:
                  Increase::PendingTransaction::Source::UkFasterPaymentSystemTransferInstruction::Currency::TaggedSymbol
              }
            )
          end
          def to_hash
          end

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) currency code for the
          # transfer's currency. This is always `GBP`.
          module Currency
            extend Increase::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Increase::PendingTransaction::Source::UkFasterPaymentSystemTransferInstruction::Currency
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            # GBP
            GBP =
              T.let(
                :GBP,
                Increase::PendingTransaction::Source::UkFasterPaymentSystemTransferInstruction::Currency::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::PendingTransaction::Source::UkFasterPaymentSystemTransferInstruction::Currency::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class WireTransferInstruction < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::PendingTransaction::Source::WireTransferInstruction,
                Increase::Internal::AnyHash
              )
            end

          # The account number for the destination account.
          sig { returns(String) }
          attr_accessor :account_number

          # The transfer amount in USD cents.
          sig { returns(Integer) }
          attr_accessor :amount

          # The message that will show on the recipient's bank statement.
          sig { returns(String) }
          attr_accessor :message_to_recipient

          # The American Bankers' Association (ABA) Routing Transit Number (RTN) for the
          # destination account.
          sig { returns(String) }
          attr_accessor :routing_number

          # The identifier of the Wire Transfer that led to this Pending Transaction.
          sig { returns(String) }
          attr_accessor :transfer_id

          # A Wire Transfer Instruction object. This field will be present in the JSON
          # response if and only if `category` is equal to `wire_transfer_instruction`.
          sig do
            params(
              account_number: String,
              amount: Integer,
              message_to_recipient: String,
              routing_number: String,
              transfer_id: String
            ).returns(T.attached_class)
          end
          def self.new(
            # The account number for the destination account.
            account_number:,
            # The transfer amount in USD cents.
            amount:,
            # The message that will show on the recipient's bank statement.
            message_to_recipient:,
            # The American Bankers' Association (ABA) Routing Transit Number (RTN) for the
            # destination account.
            routing_number:,
            # The identifier of the Wire Transfer that led to this Pending Transaction.
            transfer_id:
          )
          end

          sig do
            override.returns(
              {
                account_number: String,
                amount: Integer,
                message_to_recipient: String,
                routing_number: String,
                transfer_id: String
              }
            )
          end
          def to_hash
          end
        end
      end

      # Whether the Pending Transaction has been confirmed and has an associated
      # Transaction.
      module Status
        extend Increase::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias { T.all(Symbol, Increase::PendingTransaction::Status) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        # The Pending Transaction is still awaiting confirmation.
        PENDING =
          T.let(:pending, Increase::PendingTransaction::Status::TaggedSymbol)

        # The Pending Transaction is confirmed. An associated Transaction exists for this object. The Pending Transaction will no longer count against your balance and can generally be hidden from UIs, etc. The Pending Transaction's `amount` is the amount that was still held when it completed, which can differ from the amount of the associated Transaction.
        COMPLETE =
          T.let(:complete, Increase::PendingTransaction::Status::TaggedSymbol)

        sig do
          override.returns(
            T::Array[Increase::PendingTransaction::Status::TaggedSymbol]
          )
        end
        def self.values
        end
      end

      # A constant representing the object's type. For this resource it will always be
      # `pending_transaction`.
      module Type
        extend Increase::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias { T.all(Symbol, Increase::PendingTransaction::Type) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        PENDING_TRANSACTION =
          T.let(
            :pending_transaction,
            Increase::PendingTransaction::Type::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[Increase::PendingTransaction::Type::TaggedSymbol]
          )
        end
        def self.values
        end
      end
    end
  end
end
