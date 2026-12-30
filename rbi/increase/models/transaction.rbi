# typed: strong

module Increase
  module Models
    class Transaction < Increase::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Increase::Transaction, Increase::Internal::AnyHash)
        end

      # The Transaction identifier.
      sig { returns(String) }
      attr_accessor :id

      # The identifier for the Account the Transaction belongs to.
      sig { returns(String) }
      attr_accessor :account_id

      # The Transaction amount in the minor unit of its currency. For dollars, for
      # example, this is cents.
      sig { returns(Integer) }
      attr_accessor :amount

      # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
      # the Transaction occurred.
      sig { returns(Time) }
      attr_accessor :created_at

      # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
      # Transaction's currency. This will match the currency on the Transaction's
      # Account.
      sig { returns(Increase::Transaction::Currency::TaggedSymbol) }
      attr_accessor :currency

      # An informational message describing this transaction. Use the fields in `source`
      # to get more detailed information. This field appears as the line-item on the
      # statement.
      sig { returns(String) }
      attr_accessor :description

      # The identifier for the route this Transaction came through. Routes are things
      # like cards and ACH details.
      sig { returns(T.nilable(String)) }
      attr_accessor :route_id

      # The type of the route this Transaction came through.
      sig { returns(T.nilable(Increase::Transaction::RouteType::TaggedSymbol)) }
      attr_accessor :route_type

      # This is an object giving more details on the network-level event that caused the
      # Transaction. Note that for backwards compatibility reasons, additional
      # undocumented keys may appear in this object. These should be treated as
      # deprecated and will be removed in the future.
      sig { returns(Increase::Transaction::Source) }
      attr_reader :source

      sig { params(source: Increase::Transaction::Source::OrHash).void }
      attr_writer :source

      # A constant representing the object's type. For this resource it will always be
      # `transaction`.
      sig { returns(Increase::Transaction::Type::TaggedSymbol) }
      attr_accessor :type

      # Transactions are the immutable additions and removals of money from your bank
      # account. They're the equivalent of line items on your bank statement. To learn
      # more, see [Transactions and Transfers](/documentation/transactions-transfers).
      sig do
        params(
          id: String,
          account_id: String,
          amount: Integer,
          created_at: Time,
          currency: Increase::Transaction::Currency::OrSymbol,
          description: String,
          route_id: T.nilable(String),
          route_type: T.nilable(Increase::Transaction::RouteType::OrSymbol),
          source: Increase::Transaction::Source::OrHash,
          type: Increase::Transaction::Type::OrSymbol
        ).returns(T.attached_class)
      end
      def self.new(
        # The Transaction identifier.
        id:,
        # The identifier for the Account the Transaction belongs to.
        account_id:,
        # The Transaction amount in the minor unit of its currency. For dollars, for
        # example, this is cents.
        amount:,
        # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
        # the Transaction occurred.
        created_at:,
        # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
        # Transaction's currency. This will match the currency on the Transaction's
        # Account.
        currency:,
        # An informational message describing this transaction. Use the fields in `source`
        # to get more detailed information. This field appears as the line-item on the
        # statement.
        description:,
        # The identifier for the route this Transaction came through. Routes are things
        # like cards and ACH details.
        route_id:,
        # The type of the route this Transaction came through.
        route_type:,
        # This is an object giving more details on the network-level event that caused the
        # Transaction. Note that for backwards compatibility reasons, additional
        # undocumented keys may appear in this object. These should be treated as
        # deprecated and will be removed in the future.
        source:,
        # A constant representing the object's type. For this resource it will always be
        # `transaction`.
        type:
      )
      end

      sig do
        override.returns(
          {
            id: String,
            account_id: String,
            amount: Integer,
            created_at: Time,
            currency: Increase::Transaction::Currency::TaggedSymbol,
            description: String,
            route_id: T.nilable(String),
            route_type:
              T.nilable(Increase::Transaction::RouteType::TaggedSymbol),
            source: Increase::Transaction::Source,
            type: Increase::Transaction::Type::TaggedSymbol
          }
        )
      end
      def to_hash
      end

      # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
      # Transaction's currency. This will match the currency on the Transaction's
      # Account.
      module Currency
        extend Increase::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias { T.all(Symbol, Increase::Transaction::Currency) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        # US Dollar (USD)
        USD = T.let(:USD, Increase::Transaction::Currency::TaggedSymbol)

        sig do
          override.returns(
            T::Array[Increase::Transaction::Currency::TaggedSymbol]
          )
        end
        def self.values
        end
      end

      # The type of the route this Transaction came through.
      module RouteType
        extend Increase::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias { T.all(Symbol, Increase::Transaction::RouteType) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        # An Account Number.
        ACCOUNT_NUMBER =
          T.let(:account_number, Increase::Transaction::RouteType::TaggedSymbol)

        # A Card.
        CARD = T.let(:card, Increase::Transaction::RouteType::TaggedSymbol)

        # A Lockbox.
        LOCKBOX =
          T.let(:lockbox, Increase::Transaction::RouteType::TaggedSymbol)

        sig do
          override.returns(
            T::Array[Increase::Transaction::RouteType::TaggedSymbol]
          )
        end
        def self.values
        end
      end

      class Source < Increase::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(Increase::Transaction::Source, Increase::Internal::AnyHash)
          end

        # The type of the resource. We may add additional possible values for this enum
        # over time; your application should be able to handle such additions gracefully.
        sig { returns(Increase::Transaction::Source::Category::TaggedSymbol) }
        attr_accessor :category

        # An Account Revenue Payment object. This field will be present in the JSON
        # response if and only if `category` is equal to `account_revenue_payment`. An
        # Account Revenue Payment represents a payment made to an account from the bank.
        # Account revenue is a type of non-interest income.
        sig do
          returns(
            T.nilable(Increase::Transaction::Source::AccountRevenuePayment)
          )
        end
        attr_reader :account_revenue_payment

        sig do
          params(
            account_revenue_payment:
              T.nilable(
                Increase::Transaction::Source::AccountRevenuePayment::OrHash
              )
          ).void
        end
        attr_writer :account_revenue_payment

        # An Account Transfer Intention object. This field will be present in the JSON
        # response if and only if `category` is equal to `account_transfer_intention`. Two
        # Account Transfer Intentions are created from each Account Transfer. One
        # decrements the source account, and the other increments the destination account.
        sig do
          returns(
            T.nilable(Increase::Transaction::Source::AccountTransferIntention)
          )
        end
        attr_reader :account_transfer_intention

        sig do
          params(
            account_transfer_intention:
              T.nilable(
                Increase::Transaction::Source::AccountTransferIntention::OrHash
              )
          ).void
        end
        attr_writer :account_transfer_intention

        # An ACH Transfer Intention object. This field will be present in the JSON
        # response if and only if `category` is equal to `ach_transfer_intention`. An ACH
        # Transfer Intention is created from an ACH Transfer. It reflects the intention to
        # move money into or out of an Increase account via the ACH network.
        sig do
          returns(
            T.nilable(Increase::Transaction::Source::ACHTransferIntention)
          )
        end
        attr_reader :ach_transfer_intention

        sig do
          params(
            ach_transfer_intention:
              T.nilable(
                Increase::Transaction::Source::ACHTransferIntention::OrHash
              )
          ).void
        end
        attr_writer :ach_transfer_intention

        # An ACH Transfer Rejection object. This field will be present in the JSON
        # response if and only if `category` is equal to `ach_transfer_rejection`. An ACH
        # Transfer Rejection is created when an ACH Transfer is rejected by Increase. It
        # offsets the ACH Transfer Intention. These rejections are rare.
        sig do
          returns(
            T.nilable(Increase::Transaction::Source::ACHTransferRejection)
          )
        end
        attr_reader :ach_transfer_rejection

        sig do
          params(
            ach_transfer_rejection:
              T.nilable(
                Increase::Transaction::Source::ACHTransferRejection::OrHash
              )
          ).void
        end
        attr_writer :ach_transfer_rejection

        # An ACH Transfer Return object. This field will be present in the JSON response
        # if and only if `category` is equal to `ach_transfer_return`. An ACH Transfer
        # Return is created when an ACH Transfer is returned by the receiving bank. It
        # offsets the ACH Transfer Intention. ACH Transfer Returns usually occur within
        # the first two business days after the transfer is initiated, but can occur much
        # later. The return appears as a new posted Transaction; no Pending Transaction is
        # created.
        sig do
          returns(T.nilable(Increase::Transaction::Source::ACHTransferReturn))
        end
        attr_reader :ach_transfer_return

        sig do
          params(
            ach_transfer_return:
              T.nilable(
                Increase::Transaction::Source::ACHTransferReturn::OrHash
              )
          ).void
        end
        attr_writer :ach_transfer_return

        # A Blockchain Off-Ramp Transfer Settlement object. This field will be present in
        # the JSON response if and only if `category` is equal to
        # `blockchain_offramp_transfer_settlement`.
        sig do
          returns(
            T.nilable(
              Increase::Transaction::Source::BlockchainOfframpTransferSettlement
            )
          )
        end
        attr_reader :blockchain_offramp_transfer_settlement

        sig do
          params(
            blockchain_offramp_transfer_settlement:
              T.nilable(
                Increase::Transaction::Source::BlockchainOfframpTransferSettlement::OrHash
              )
          ).void
        end
        attr_writer :blockchain_offramp_transfer_settlement

        # A Blockchain On-Ramp Transfer Intention object. This field will be present in
        # the JSON response if and only if `category` is equal to
        # `blockchain_onramp_transfer_intention`.
        sig do
          returns(
            T.nilable(
              Increase::Transaction::Source::BlockchainOnrampTransferIntention
            )
          )
        end
        attr_reader :blockchain_onramp_transfer_intention

        sig do
          params(
            blockchain_onramp_transfer_intention:
              T.nilable(
                Increase::Transaction::Source::BlockchainOnrampTransferIntention::OrHash
              )
          ).void
        end
        attr_writer :blockchain_onramp_transfer_intention

        # A Legacy Card Dispute Acceptance object. This field will be present in the JSON
        # response if and only if `category` is equal to `card_dispute_acceptance`.
        # Contains the details of a successful Card Dispute.
        sig do
          returns(
            T.nilable(Increase::Transaction::Source::CardDisputeAcceptance)
          )
        end
        attr_reader :card_dispute_acceptance

        sig do
          params(
            card_dispute_acceptance:
              T.nilable(
                Increase::Transaction::Source::CardDisputeAcceptance::OrHash
              )
          ).void
        end
        attr_writer :card_dispute_acceptance

        # A Card Dispute Financial object. This field will be present in the JSON response
        # if and only if `category` is equal to `card_dispute_financial`. Financial event
        # related to a Card Dispute.
        sig do
          returns(
            T.nilable(Increase::Transaction::Source::CardDisputeFinancial)
          )
        end
        attr_reader :card_dispute_financial

        sig do
          params(
            card_dispute_financial:
              T.nilable(
                Increase::Transaction::Source::CardDisputeFinancial::OrHash
              )
          ).void
        end
        attr_writer :card_dispute_financial

        # A Legacy Card Dispute Loss object. This field will be present in the JSON
        # response if and only if `category` is equal to `card_dispute_loss`. Contains the
        # details of a lost Card Dispute.
        sig do
          returns(T.nilable(Increase::Transaction::Source::CardDisputeLoss))
        end
        attr_reader :card_dispute_loss

        sig do
          params(
            card_dispute_loss:
              T.nilable(Increase::Transaction::Source::CardDisputeLoss::OrHash)
          ).void
        end
        attr_writer :card_dispute_loss

        # A Card Dispute Provisional Credit object. This field will be present in the JSON
        # response if and only if `category` is equal to
        # `card_dispute_provisional_credit`. A provisional credit given to the cardholder
        # while a Card Dispute is investigated, or its reversal. Two Transactions are
        # created: one on the cardholder's Account, and the other on the provisional
        # credit funding Account.
        sig do
          returns(
            T.nilable(
              Increase::Transaction::Source::CardDisputeProvisionalCredit
            )
          )
        end
        attr_reader :card_dispute_provisional_credit

        sig do
          params(
            card_dispute_provisional_credit:
              T.nilable(
                Increase::Transaction::Source::CardDisputeProvisionalCredit::OrHash
              )
          ).void
        end
        attr_writer :card_dispute_provisional_credit

        # A Card Financial object. This field will be present in the JSON response if and
        # only if `category` is equal to `card_financial`. Card Financials are card
        # transactions that have cleared and settled. Unlike a Card Settlement, which
        # clears a previous authorization, a Card Financial is usually authorized and
        # cleared in a single message. On single-message networks, an acquirer can instead
        # send an authorization followed by a non-declinable advice to complete it. In
        # that case, the Card Financial has an `actioner` of `network` and completes the
        # earlier Card Authorization on the same Card Payment.
        sig { returns(T.nilable(Increase::Transaction::Source::CardFinancial)) }
        attr_reader :card_financial

        sig do
          params(
            card_financial:
              T.nilable(Increase::Transaction::Source::CardFinancial::OrHash)
          ).void
        end
        attr_writer :card_financial

        # A Card Push Transfer Acceptance object. This field will be present in the JSON
        # response if and only if `category` is equal to `card_push_transfer_acceptance`.
        # A Card Push Transfer Acceptance is created when an Outbound Card Push Transfer
        # sent from Increase is accepted by the receiving bank.
        sig do
          returns(
            T.nilable(Increase::Transaction::Source::CardPushTransferAcceptance)
          )
        end
        attr_reader :card_push_transfer_acceptance

        sig do
          params(
            card_push_transfer_acceptance:
              T.nilable(
                Increase::Transaction::Source::CardPushTransferAcceptance::OrHash
              )
          ).void
        end
        attr_writer :card_push_transfer_acceptance

        # A Card Refund object. This field will be present in the JSON response if and
        # only if `category` is equal to `card_refund`. Card Refunds move money back to
        # the cardholder. While they are usually connected to a Card Settlement, an
        # acquirer can also refund money directly to a card without relation to a
        # transaction.
        sig { returns(T.nilable(Increase::Transaction::Source::CardRefund)) }
        attr_reader :card_refund

        sig do
          params(
            card_refund:
              T.nilable(Increase::Transaction::Source::CardRefund::OrHash)
          ).void
        end
        attr_writer :card_refund

        # A Card Revenue Payment object. This field will be present in the JSON response
        # if and only if `category` is equal to `card_revenue_payment`. Card Revenue
        # Payments reflect earnings from fees on card transactions.
        sig do
          returns(T.nilable(Increase::Transaction::Source::CardRevenuePayment))
        end
        attr_reader :card_revenue_payment

        sig do
          params(
            card_revenue_payment:
              T.nilable(
                Increase::Transaction::Source::CardRevenuePayment::OrHash
              )
          ).void
        end
        attr_writer :card_revenue_payment

        # A Card Settlement object. This field will be present in the JSON response if and
        # only if `category` is equal to `card_settlement`. Card Settlements are card
        # transactions that have cleared and settled. While a settlement is usually
        # preceded by an authorization, an acquirer can also directly clear a transaction
        # without first authorizing it.
        sig do
          returns(T.nilable(Increase::Transaction::Source::CardSettlement))
        end
        attr_reader :card_settlement

        sig do
          params(
            card_settlement:
              T.nilable(Increase::Transaction::Source::CardSettlement::OrHash)
          ).void
        end
        attr_writer :card_settlement

        # A Cashback Payment object. This field will be present in the JSON response if
        # and only if `category` is equal to `cashback_payment`. A Cashback Payment
        # represents the cashback paid to a cardholder for a given period. Cashback is
        # usually paid monthly for the prior month's transactions.
        sig do
          returns(T.nilable(Increase::Transaction::Source::CashbackPayment))
        end
        attr_reader :cashback_payment

        sig do
          params(
            cashback_payment:
              T.nilable(Increase::Transaction::Source::CashbackPayment::OrHash)
          ).void
        end
        attr_writer :cashback_payment

        # A Check Deposit Acceptance object. This field will be present in the JSON
        # response if and only if `category` is equal to `check_deposit_acceptance`. A
        # Check Deposit Acceptance is created when a Check Deposit is processed and its
        # details confirmed. Check Deposits may be returned by the receiving bank, which
        # will appear as a Check Deposit Return.
        sig do
          returns(
            T.nilable(Increase::Transaction::Source::CheckDepositAcceptance)
          )
        end
        attr_reader :check_deposit_acceptance

        sig do
          params(
            check_deposit_acceptance:
              T.nilable(
                Increase::Transaction::Source::CheckDepositAcceptance::OrHash
              )
          ).void
        end
        attr_writer :check_deposit_acceptance

        # A Check Deposit Return object. This field will be present in the JSON response
        # if and only if `category` is equal to `check_deposit_return`. A Check Deposit
        # Return is created when a Check Deposit is returned by the bank holding the
        # account it was drawn against. Check Deposits may be returned for a variety of
        # reasons, including insufficient funds or a mismatched account number. Usually,
        # checks are returned within the first 7 days after the deposit is made.
        sig do
          returns(T.nilable(Increase::Transaction::Source::CheckDepositReturn))
        end
        attr_reader :check_deposit_return

        sig do
          params(
            check_deposit_return:
              T.nilable(
                Increase::Transaction::Source::CheckDepositReturn::OrHash
              )
          ).void
        end
        attr_writer :check_deposit_return

        # A Check Transfer Deposit object. This field will be present in the JSON response
        # if and only if `category` is equal to `check_transfer_deposit`. An Inbound Check
        # is a check drawn on an Increase account that has been deposited by an external
        # bank account. These types of checks are not pre-registered.
        sig do
          returns(
            T.nilable(Increase::Transaction::Source::CheckTransferDeposit)
          )
        end
        attr_reader :check_transfer_deposit

        sig do
          params(
            check_transfer_deposit:
              T.nilable(
                Increase::Transaction::Source::CheckTransferDeposit::OrHash
              )
          ).void
        end
        attr_writer :check_transfer_deposit

        # A FedNow Transfer Acknowledgement object. This field will be present in the JSON
        # response if and only if `category` is equal to
        # `fednow_transfer_acknowledgement`. A FedNow Transfer Acknowledgement is created
        # when a FedNow Transfer sent from Increase is acknowledged by the receiving bank.
        sig do
          returns(
            T.nilable(
              Increase::Transaction::Source::FednowTransferAcknowledgement
            )
          )
        end
        attr_reader :fednow_transfer_acknowledgement

        sig do
          params(
            fednow_transfer_acknowledgement:
              T.nilable(
                Increase::Transaction::Source::FednowTransferAcknowledgement::OrHash
              )
          ).void
        end
        attr_writer :fednow_transfer_acknowledgement

        # A FedNow Transfer Return object. This field will be present in the JSON response
        # if and only if `category` is equal to `fednow_transfer_return`. A FedNow
        # Transfer Return is created when a FedNow Transfer sent from Increase is returned
        # by the recipient's bank.
        sig do
          returns(
            T.nilable(Increase::Transaction::Source::FednowTransferReturn)
          )
        end
        attr_reader :fednow_transfer_return

        sig do
          params(
            fednow_transfer_return:
              T.nilable(
                Increase::Transaction::Source::FednowTransferReturn::OrHash
              )
          ).void
        end
        attr_writer :fednow_transfer_return

        # A Fee Payment object. This field will be present in the JSON response if and
        # only if `category` is equal to `fee_payment`. A Fee Payment represents a payment
        # made to Increase.
        sig { returns(T.nilable(Increase::Transaction::Source::FeePayment)) }
        attr_reader :fee_payment

        sig do
          params(
            fee_payment:
              T.nilable(Increase::Transaction::Source::FeePayment::OrHash)
          ).void
        end
        attr_writer :fee_payment

        # An Inbound ACH Transfer Intention object. This field will be present in the JSON
        # response if and only if `category` is equal to `inbound_ach_transfer`. An
        # Inbound ACH Transfer Intention is created when an ACH transfer is initiated at
        # another bank and received by Increase.
        sig do
          returns(T.nilable(Increase::Transaction::Source::InboundACHTransfer))
        end
        attr_reader :inbound_ach_transfer

        sig do
          params(
            inbound_ach_transfer:
              T.nilable(
                Increase::Transaction::Source::InboundACHTransfer::OrHash
              )
          ).void
        end
        attr_writer :inbound_ach_transfer

        # An Inbound ACH Transfer Return Intention object. This field will be present in
        # the JSON response if and only if `category` is equal to
        # `inbound_ach_transfer_return_intention`. An Inbound ACH Transfer Return
        # Intention is created when an ACH transfer is initiated at another bank and
        # returned by Increase.
        sig do
          returns(
            T.nilable(
              Increase::Transaction::Source::InboundACHTransferReturnIntention
            )
          )
        end
        attr_reader :inbound_ach_transfer_return_intention

        sig do
          params(
            inbound_ach_transfer_return_intention:
              T.nilable(
                Increase::Transaction::Source::InboundACHTransferReturnIntention::OrHash
              )
          ).void
        end
        attr_writer :inbound_ach_transfer_return_intention

        # An Inbound Check Adjustment object. This field will be present in the JSON
        # response if and only if `category` is equal to `inbound_check_adjustment`. An
        # Inbound Check Adjustment is created when Increase receives an adjustment for a
        # check or return deposited through Check 21.
        sig do
          returns(
            T.nilable(Increase::Transaction::Source::InboundCheckAdjustment)
          )
        end
        attr_reader :inbound_check_adjustment

        sig do
          params(
            inbound_check_adjustment:
              T.nilable(
                Increase::Transaction::Source::InboundCheckAdjustment::OrHash
              )
          ).void
        end
        attr_writer :inbound_check_adjustment

        # An Inbound Check Deposit Return Intention object. This field will be present in
        # the JSON response if and only if `category` is equal to
        # `inbound_check_deposit_return_intention`. An Inbound Check Deposit Return
        # Intention is created when Increase receives an Inbound Check and the User
        # requests that it be returned.
        sig do
          returns(
            T.nilable(
              Increase::Transaction::Source::InboundCheckDepositReturnIntention
            )
          )
        end
        attr_reader :inbound_check_deposit_return_intention

        sig do
          params(
            inbound_check_deposit_return_intention:
              T.nilable(
                Increase::Transaction::Source::InboundCheckDepositReturnIntention::OrHash
              )
          ).void
        end
        attr_writer :inbound_check_deposit_return_intention

        # An Inbound FedNow Transfer Confirmation object. This field will be present in
        # the JSON response if and only if `category` is equal to
        # `inbound_fednow_transfer_confirmation`. An Inbound FedNow Transfer Confirmation
        # is created when a FedNow transfer is initiated at another bank and received by
        # Increase.
        sig do
          returns(
            T.nilable(
              Increase::Transaction::Source::InboundFednowTransferConfirmation
            )
          )
        end
        attr_reader :inbound_fednow_transfer_confirmation

        sig do
          params(
            inbound_fednow_transfer_confirmation:
              T.nilable(
                Increase::Transaction::Source::InboundFednowTransferConfirmation::OrHash
              )
          ).void
        end
        attr_writer :inbound_fednow_transfer_confirmation

        # An Inbound FedNow Transfer Return Acknowledgement object. This field will be
        # present in the JSON response if and only if `category` is equal to
        # `inbound_fednow_transfer_return_acknowledgement`. An Inbound FedNow Transfer
        # Return Acknowledgement is created when a return of an Inbound FedNow Transfer
        # has been accepted and settled by the FedNow Service.
        sig do
          returns(
            T.nilable(
              Increase::Transaction::Source::InboundFednowTransferReturnAcknowledgement
            )
          )
        end
        attr_reader :inbound_fednow_transfer_return_acknowledgement

        sig do
          params(
            inbound_fednow_transfer_return_acknowledgement:
              T.nilable(
                Increase::Transaction::Source::InboundFednowTransferReturnAcknowledgement::OrHash
              )
          ).void
        end
        attr_writer :inbound_fednow_transfer_return_acknowledgement

        # An Inbound Real-Time Payments Transfer Confirmation object. This field will be
        # present in the JSON response if and only if `category` is equal to
        # `inbound_real_time_payments_transfer_confirmation`. An Inbound Real-Time
        # Payments Transfer Confirmation is created when a Real-Time Payments transfer is
        # initiated at another bank and received by Increase.
        sig do
          returns(
            T.nilable(
              Increase::Transaction::Source::InboundRealTimePaymentsTransferConfirmation
            )
          )
        end
        attr_reader :inbound_real_time_payments_transfer_confirmation

        sig do
          params(
            inbound_real_time_payments_transfer_confirmation:
              T.nilable(
                Increase::Transaction::Source::InboundRealTimePaymentsTransferConfirmation::OrHash
              )
          ).void
        end
        attr_writer :inbound_real_time_payments_transfer_confirmation

        # An Inbound Wire Reversal object. This field will be present in the JSON response
        # if and only if `category` is equal to `inbound_wire_reversal`. An Inbound Wire
        # Reversal represents a reversal of a wire transfer that was initiated via
        # Increase. The other bank is sending the money back. This most often happens when
        # the original destination account details were incorrect.
        sig do
          returns(T.nilable(Increase::Transaction::Source::InboundWireReversal))
        end
        attr_reader :inbound_wire_reversal

        sig do
          params(
            inbound_wire_reversal:
              T.nilable(
                Increase::Transaction::Source::InboundWireReversal::OrHash
              )
          ).void
        end
        attr_writer :inbound_wire_reversal

        # An Inbound Wire Transfer Intention object. This field will be present in the
        # JSON response if and only if `category` is equal to `inbound_wire_transfer`. An
        # Inbound Wire Transfer Intention is created when a wire transfer is initiated at
        # another bank and received by Increase.
        sig do
          returns(T.nilable(Increase::Transaction::Source::InboundWireTransfer))
        end
        attr_reader :inbound_wire_transfer

        sig do
          params(
            inbound_wire_transfer:
              T.nilable(
                Increase::Transaction::Source::InboundWireTransfer::OrHash
              )
          ).void
        end
        attr_writer :inbound_wire_transfer

        # An Inbound Wire Transfer Reversal Intention object. This field will be present
        # in the JSON response if and only if `category` is equal to
        # `inbound_wire_transfer_reversal`. An Inbound Wire Transfer Reversal Intention is
        # created when Increase has received a wire and the User requests that it be
        # reversed.
        sig do
          returns(
            T.nilable(
              Increase::Transaction::Source::InboundWireTransferReversal
            )
          )
        end
        attr_reader :inbound_wire_transfer_reversal

        sig do
          params(
            inbound_wire_transfer_reversal:
              T.nilable(
                Increase::Transaction::Source::InboundWireTransferReversal::OrHash
              )
          ).void
        end
        attr_writer :inbound_wire_transfer_reversal

        # An Interest Payment object. This field will be present in the JSON response if
        # and only if `category` is equal to `interest_payment`. An Interest Payment
        # represents a payment of interest on an account. Interest is usually paid
        # monthly.
        sig do
          returns(T.nilable(Increase::Transaction::Source::InterestPayment))
        end
        attr_reader :interest_payment

        sig do
          params(
            interest_payment:
              T.nilable(Increase::Transaction::Source::InterestPayment::OrHash)
          ).void
        end
        attr_writer :interest_payment

        # An Internal Source object. This field will be present in the JSON response if
        # and only if `category` is equal to `internal_source`. A transaction between the
        # user and Increase. See the `reason` attribute for more information.
        sig do
          returns(T.nilable(Increase::Transaction::Source::InternalSource))
        end
        attr_reader :internal_source

        sig do
          params(
            internal_source:
              T.nilable(Increase::Transaction::Source::InternalSource::OrHash)
          ).void
        end
        attr_writer :internal_source

        # A Loan Distribution object. This field will be present in the JSON response if
        # and only if `category` is equal to `loan_distribution`. A Loan Distribution
        # returns collected funds on purchased receivables to the owner of those
        # receivables.
        sig do
          returns(T.nilable(Increase::Transaction::Source::LoanDistribution))
        end
        attr_reader :loan_distribution

        sig do
          params(
            loan_distribution:
              T.nilable(Increase::Transaction::Source::LoanDistribution::OrHash)
          ).void
        end
        attr_writer :loan_distribution

        # A Loan Draw Account Settlement object. This field will be present in the JSON
        # response if and only if `category` is equal to `loan_draw`. A Loan Draw Account
        # Settlement is created when a Loan Draw deposits funds into an Account.
        sig { returns(T.nilable(T::Hash[Symbol, T.anything])) }
        attr_accessor :loan_draw

        # A Loan Payment Account Settlement object. This field will be present in the JSON
        # response if and only if `category` is equal to `loan_payment`. A Loan Payment
        # Account Settlement is created when a Loan Payment moves funds out of an Account.
        sig { returns(T.nilable(T::Hash[Symbol, T.anything])) }
        attr_accessor :loan_payment

        # A Loan Purchase Offer Purchase object. This field will be present in the JSON
        # response if and only if `category` is equal to `loan_purchase`. A Loan Purchase
        # Offer Purchase is created when a Loan Purchase Offer is purchased. Increase
        # moves the funds out of the source Account.
        sig { returns(T.nilable(Increase::Transaction::Source::LoanPurchase)) }
        attr_reader :loan_purchase

        sig do
          params(
            loan_purchase:
              T.nilable(Increase::Transaction::Source::LoanPurchase::OrHash)
          ).void
        end
        attr_writer :loan_purchase

        # If the category of this object is equal to `other`, this field will contain an
        # empty object, otherwise it will contain null.
        sig { returns(T.nilable(Increase::Transaction::Source::Other)) }
        attr_reader :other

        sig do
          params(
            other: T.nilable(Increase::Transaction::Source::Other::OrHash)
          ).void
        end
        attr_writer :other

        # A Real-Time Payments Transfer Acknowledgement object. This field will be present
        # in the JSON response if and only if `category` is equal to
        # `real_time_payments_transfer_acknowledgement`. A Real-Time Payments Transfer
        # Acknowledgement is created when a Real-Time Payments Transfer sent from Increase
        # is acknowledged by the receiving bank.
        sig do
          returns(
            T.nilable(
              Increase::Transaction::Source::RealTimePaymentsTransferAcknowledgement
            )
          )
        end
        attr_reader :real_time_payments_transfer_acknowledgement

        sig do
          params(
            real_time_payments_transfer_acknowledgement:
              T.nilable(
                Increase::Transaction::Source::RealTimePaymentsTransferAcknowledgement::OrHash
              )
          ).void
        end
        attr_writer :real_time_payments_transfer_acknowledgement

        # A Sample Funds object. This field will be present in the JSON response if and
        # only if `category` is equal to `sample_funds`. Sample funds for testing
        # purposes.
        sig { returns(T.nilable(Increase::Transaction::Source::SampleFunds)) }
        attr_reader :sample_funds

        sig do
          params(
            sample_funds:
              T.nilable(Increase::Transaction::Source::SampleFunds::OrHash)
          ).void
        end
        attr_writer :sample_funds

        # A SEPA Instant Transfer Acceptance object. This field will be present in the
        # JSON response if and only if `category` is equal to
        # `sepa_instant_transfer_acceptance`. A SEPA Instant Transfer Acceptance is
        # created when a SEPA Instant Transfer sent from Increase is accepted by the
        # recipient's bank.
        sig do
          returns(
            T.nilable(
              Increase::Transaction::Source::SepaInstantTransferAcceptance
            )
          )
        end
        attr_reader :sepa_instant_transfer_acceptance

        sig do
          params(
            sepa_instant_transfer_acceptance:
              T.nilable(
                Increase::Transaction::Source::SepaInstantTransferAcceptance::OrHash
              )
          ).void
        end
        attr_writer :sepa_instant_transfer_acceptance

        # A Swift Transfer Intention object. This field will be present in the JSON
        # response if and only if `category` is equal to `swift_transfer_intention`. A
        # Swift Transfer initiated via Increase.
        sig do
          returns(
            T.nilable(Increase::Transaction::Source::SwiftTransferIntention)
          )
        end
        attr_reader :swift_transfer_intention

        sig do
          params(
            swift_transfer_intention:
              T.nilable(
                Increase::Transaction::Source::SwiftTransferIntention::OrHash
              )
          ).void
        end
        attr_writer :swift_transfer_intention

        # A Swift Transfer Return object. This field will be present in the JSON response
        # if and only if `category` is equal to `swift_transfer_return`. A Swift Transfer
        # Return is created when a Swift Transfer is returned by the receiving bank.
        sig do
          returns(T.nilable(Increase::Transaction::Source::SwiftTransferReturn))
        end
        attr_reader :swift_transfer_return

        sig do
          params(
            swift_transfer_return:
              T.nilable(
                Increase::Transaction::Source::SwiftTransferReturn::OrHash
              )
          ).void
        end
        attr_writer :swift_transfer_return

        # An UK Faster Payment System Transfer Acceptance object. This field will be
        # present in the JSON response if and only if `category` is equal to
        # `uk_faster_payment_system_transfer_acceptance`. A UK Faster Payment System
        # Transfer Acceptance is created when a UK Faster Payment System Transfer sent
        # from Increase is accepted by the recipient's bank.
        sig do
          returns(
            T.nilable(
              Increase::Transaction::Source::UkFasterPaymentSystemTransferAcceptance
            )
          )
        end
        attr_reader :uk_faster_payment_system_transfer_acceptance

        sig do
          params(
            uk_faster_payment_system_transfer_acceptance:
              T.nilable(
                Increase::Transaction::Source::UkFasterPaymentSystemTransferAcceptance::OrHash
              )
          ).void
        end
        attr_writer :uk_faster_payment_system_transfer_acceptance

        # An UK Faster Payment System Transfer Return object. This field will be present
        # in the JSON response if and only if `category` is equal to
        # `uk_faster_payment_system_transfer_return`. A UK Faster Payment System Transfer
        # Return is created when a UK Faster Payment System Transfer sent from Increase is
        # returned by the recipient's bank after it was accepted.
        sig do
          returns(
            T.nilable(
              Increase::Transaction::Source::UkFasterPaymentSystemTransferReturn
            )
          )
        end
        attr_reader :uk_faster_payment_system_transfer_return

        sig do
          params(
            uk_faster_payment_system_transfer_return:
              T.nilable(
                Increase::Transaction::Source::UkFasterPaymentSystemTransferReturn::OrHash
              )
          ).void
        end
        attr_writer :uk_faster_payment_system_transfer_return

        # A Wire Transfer Intention object. This field will be present in the JSON
        # response if and only if `category` is equal to `wire_transfer_intention`. A Wire
        # Transfer initiated via Increase and sent to a different bank.
        sig do
          returns(
            T.nilable(Increase::Transaction::Source::WireTransferIntention)
          )
        end
        attr_reader :wire_transfer_intention

        sig do
          params(
            wire_transfer_intention:
              T.nilable(
                Increase::Transaction::Source::WireTransferIntention::OrHash
              )
          ).void
        end
        attr_writer :wire_transfer_intention

        # This is an object giving more details on the network-level event that caused the
        # Transaction. Note that for backwards compatibility reasons, additional
        # undocumented keys may appear in this object. These should be treated as
        # deprecated and will be removed in the future.
        sig do
          params(
            category: Increase::Transaction::Source::Category::OrSymbol,
            account_revenue_payment:
              T.nilable(
                Increase::Transaction::Source::AccountRevenuePayment::OrHash
              ),
            account_transfer_intention:
              T.nilable(
                Increase::Transaction::Source::AccountTransferIntention::OrHash
              ),
            ach_transfer_intention:
              T.nilable(
                Increase::Transaction::Source::ACHTransferIntention::OrHash
              ),
            ach_transfer_rejection:
              T.nilable(
                Increase::Transaction::Source::ACHTransferRejection::OrHash
              ),
            ach_transfer_return:
              T.nilable(
                Increase::Transaction::Source::ACHTransferReturn::OrHash
              ),
            blockchain_offramp_transfer_settlement:
              T.nilable(
                Increase::Transaction::Source::BlockchainOfframpTransferSettlement::OrHash
              ),
            blockchain_onramp_transfer_intention:
              T.nilable(
                Increase::Transaction::Source::BlockchainOnrampTransferIntention::OrHash
              ),
            card_dispute_acceptance:
              T.nilable(
                Increase::Transaction::Source::CardDisputeAcceptance::OrHash
              ),
            card_dispute_financial:
              T.nilable(
                Increase::Transaction::Source::CardDisputeFinancial::OrHash
              ),
            card_dispute_loss:
              T.nilable(Increase::Transaction::Source::CardDisputeLoss::OrHash),
            card_dispute_provisional_credit:
              T.nilable(
                Increase::Transaction::Source::CardDisputeProvisionalCredit::OrHash
              ),
            card_financial:
              T.nilable(Increase::Transaction::Source::CardFinancial::OrHash),
            card_push_transfer_acceptance:
              T.nilable(
                Increase::Transaction::Source::CardPushTransferAcceptance::OrHash
              ),
            card_refund:
              T.nilable(Increase::Transaction::Source::CardRefund::OrHash),
            card_revenue_payment:
              T.nilable(
                Increase::Transaction::Source::CardRevenuePayment::OrHash
              ),
            card_settlement:
              T.nilable(Increase::Transaction::Source::CardSettlement::OrHash),
            cashback_payment:
              T.nilable(Increase::Transaction::Source::CashbackPayment::OrHash),
            check_deposit_acceptance:
              T.nilable(
                Increase::Transaction::Source::CheckDepositAcceptance::OrHash
              ),
            check_deposit_return:
              T.nilable(
                Increase::Transaction::Source::CheckDepositReturn::OrHash
              ),
            check_transfer_deposit:
              T.nilable(
                Increase::Transaction::Source::CheckTransferDeposit::OrHash
              ),
            fednow_transfer_acknowledgement:
              T.nilable(
                Increase::Transaction::Source::FednowTransferAcknowledgement::OrHash
              ),
            fednow_transfer_return:
              T.nilable(
                Increase::Transaction::Source::FednowTransferReturn::OrHash
              ),
            fee_payment:
              T.nilable(Increase::Transaction::Source::FeePayment::OrHash),
            inbound_ach_transfer:
              T.nilable(
                Increase::Transaction::Source::InboundACHTransfer::OrHash
              ),
            inbound_ach_transfer_return_intention:
              T.nilable(
                Increase::Transaction::Source::InboundACHTransferReturnIntention::OrHash
              ),
            inbound_check_adjustment:
              T.nilable(
                Increase::Transaction::Source::InboundCheckAdjustment::OrHash
              ),
            inbound_check_deposit_return_intention:
              T.nilable(
                Increase::Transaction::Source::InboundCheckDepositReturnIntention::OrHash
              ),
            inbound_fednow_transfer_confirmation:
              T.nilable(
                Increase::Transaction::Source::InboundFednowTransferConfirmation::OrHash
              ),
            inbound_fednow_transfer_return_acknowledgement:
              T.nilable(
                Increase::Transaction::Source::InboundFednowTransferReturnAcknowledgement::OrHash
              ),
            inbound_real_time_payments_transfer_confirmation:
              T.nilable(
                Increase::Transaction::Source::InboundRealTimePaymentsTransferConfirmation::OrHash
              ),
            inbound_wire_reversal:
              T.nilable(
                Increase::Transaction::Source::InboundWireReversal::OrHash
              ),
            inbound_wire_transfer:
              T.nilable(
                Increase::Transaction::Source::InboundWireTransfer::OrHash
              ),
            inbound_wire_transfer_reversal:
              T.nilable(
                Increase::Transaction::Source::InboundWireTransferReversal::OrHash
              ),
            interest_payment:
              T.nilable(Increase::Transaction::Source::InterestPayment::OrHash),
            internal_source:
              T.nilable(Increase::Transaction::Source::InternalSource::OrHash),
            loan_distribution:
              T.nilable(
                Increase::Transaction::Source::LoanDistribution::OrHash
              ),
            loan_draw: T.nilable(T::Hash[Symbol, T.anything]),
            loan_payment: T.nilable(T::Hash[Symbol, T.anything]),
            loan_purchase:
              T.nilable(Increase::Transaction::Source::LoanPurchase::OrHash),
            other: T.nilable(Increase::Transaction::Source::Other::OrHash),
            real_time_payments_transfer_acknowledgement:
              T.nilable(
                Increase::Transaction::Source::RealTimePaymentsTransferAcknowledgement::OrHash
              ),
            sample_funds:
              T.nilable(Increase::Transaction::Source::SampleFunds::OrHash),
            sepa_instant_transfer_acceptance:
              T.nilable(
                Increase::Transaction::Source::SepaInstantTransferAcceptance::OrHash
              ),
            swift_transfer_intention:
              T.nilable(
                Increase::Transaction::Source::SwiftTransferIntention::OrHash
              ),
            swift_transfer_return:
              T.nilable(
                Increase::Transaction::Source::SwiftTransferReturn::OrHash
              ),
            uk_faster_payment_system_transfer_acceptance:
              T.nilable(
                Increase::Transaction::Source::UkFasterPaymentSystemTransferAcceptance::OrHash
              ),
            uk_faster_payment_system_transfer_return:
              T.nilable(
                Increase::Transaction::Source::UkFasterPaymentSystemTransferReturn::OrHash
              ),
            wire_transfer_intention:
              T.nilable(
                Increase::Transaction::Source::WireTransferIntention::OrHash
              )
          ).returns(T.attached_class)
        end
        def self.new(
          # The type of the resource. We may add additional possible values for this enum
          # over time; your application should be able to handle such additions gracefully.
          category:,
          # An Account Revenue Payment object. This field will be present in the JSON
          # response if and only if `category` is equal to `account_revenue_payment`. An
          # Account Revenue Payment represents a payment made to an account from the bank.
          # Account revenue is a type of non-interest income.
          account_revenue_payment: nil,
          # An Account Transfer Intention object. This field will be present in the JSON
          # response if and only if `category` is equal to `account_transfer_intention`. Two
          # Account Transfer Intentions are created from each Account Transfer. One
          # decrements the source account, and the other increments the destination account.
          account_transfer_intention: nil,
          # An ACH Transfer Intention object. This field will be present in the JSON
          # response if and only if `category` is equal to `ach_transfer_intention`. An ACH
          # Transfer Intention is created from an ACH Transfer. It reflects the intention to
          # move money into or out of an Increase account via the ACH network.
          ach_transfer_intention: nil,
          # An ACH Transfer Rejection object. This field will be present in the JSON
          # response if and only if `category` is equal to `ach_transfer_rejection`. An ACH
          # Transfer Rejection is created when an ACH Transfer is rejected by Increase. It
          # offsets the ACH Transfer Intention. These rejections are rare.
          ach_transfer_rejection: nil,
          # An ACH Transfer Return object. This field will be present in the JSON response
          # if and only if `category` is equal to `ach_transfer_return`. An ACH Transfer
          # Return is created when an ACH Transfer is returned by the receiving bank. It
          # offsets the ACH Transfer Intention. ACH Transfer Returns usually occur within
          # the first two business days after the transfer is initiated, but can occur much
          # later. The return appears as a new posted Transaction; no Pending Transaction is
          # created.
          ach_transfer_return: nil,
          # A Blockchain Off-Ramp Transfer Settlement object. This field will be present in
          # the JSON response if and only if `category` is equal to
          # `blockchain_offramp_transfer_settlement`.
          blockchain_offramp_transfer_settlement: nil,
          # A Blockchain On-Ramp Transfer Intention object. This field will be present in
          # the JSON response if and only if `category` is equal to
          # `blockchain_onramp_transfer_intention`.
          blockchain_onramp_transfer_intention: nil,
          # A Legacy Card Dispute Acceptance object. This field will be present in the JSON
          # response if and only if `category` is equal to `card_dispute_acceptance`.
          # Contains the details of a successful Card Dispute.
          card_dispute_acceptance: nil,
          # A Card Dispute Financial object. This field will be present in the JSON response
          # if and only if `category` is equal to `card_dispute_financial`. Financial event
          # related to a Card Dispute.
          card_dispute_financial: nil,
          # A Legacy Card Dispute Loss object. This field will be present in the JSON
          # response if and only if `category` is equal to `card_dispute_loss`. Contains the
          # details of a lost Card Dispute.
          card_dispute_loss: nil,
          # A Card Dispute Provisional Credit object. This field will be present in the JSON
          # response if and only if `category` is equal to
          # `card_dispute_provisional_credit`. A provisional credit given to the cardholder
          # while a Card Dispute is investigated, or its reversal. Two Transactions are
          # created: one on the cardholder's Account, and the other on the provisional
          # credit funding Account.
          card_dispute_provisional_credit: nil,
          # A Card Financial object. This field will be present in the JSON response if and
          # only if `category` is equal to `card_financial`. Card Financials are card
          # transactions that have cleared and settled. Unlike a Card Settlement, which
          # clears a previous authorization, a Card Financial is usually authorized and
          # cleared in a single message. On single-message networks, an acquirer can instead
          # send an authorization followed by a non-declinable advice to complete it. In
          # that case, the Card Financial has an `actioner` of `network` and completes the
          # earlier Card Authorization on the same Card Payment.
          card_financial: nil,
          # A Card Push Transfer Acceptance object. This field will be present in the JSON
          # response if and only if `category` is equal to `card_push_transfer_acceptance`.
          # A Card Push Transfer Acceptance is created when an Outbound Card Push Transfer
          # sent from Increase is accepted by the receiving bank.
          card_push_transfer_acceptance: nil,
          # A Card Refund object. This field will be present in the JSON response if and
          # only if `category` is equal to `card_refund`. Card Refunds move money back to
          # the cardholder. While they are usually connected to a Card Settlement, an
          # acquirer can also refund money directly to a card without relation to a
          # transaction.
          card_refund: nil,
          # A Card Revenue Payment object. This field will be present in the JSON response
          # if and only if `category` is equal to `card_revenue_payment`. Card Revenue
          # Payments reflect earnings from fees on card transactions.
          card_revenue_payment: nil,
          # A Card Settlement object. This field will be present in the JSON response if and
          # only if `category` is equal to `card_settlement`. Card Settlements are card
          # transactions that have cleared and settled. While a settlement is usually
          # preceded by an authorization, an acquirer can also directly clear a transaction
          # without first authorizing it.
          card_settlement: nil,
          # A Cashback Payment object. This field will be present in the JSON response if
          # and only if `category` is equal to `cashback_payment`. A Cashback Payment
          # represents the cashback paid to a cardholder for a given period. Cashback is
          # usually paid monthly for the prior month's transactions.
          cashback_payment: nil,
          # A Check Deposit Acceptance object. This field will be present in the JSON
          # response if and only if `category` is equal to `check_deposit_acceptance`. A
          # Check Deposit Acceptance is created when a Check Deposit is processed and its
          # details confirmed. Check Deposits may be returned by the receiving bank, which
          # will appear as a Check Deposit Return.
          check_deposit_acceptance: nil,
          # A Check Deposit Return object. This field will be present in the JSON response
          # if and only if `category` is equal to `check_deposit_return`. A Check Deposit
          # Return is created when a Check Deposit is returned by the bank holding the
          # account it was drawn against. Check Deposits may be returned for a variety of
          # reasons, including insufficient funds or a mismatched account number. Usually,
          # checks are returned within the first 7 days after the deposit is made.
          check_deposit_return: nil,
          # A Check Transfer Deposit object. This field will be present in the JSON response
          # if and only if `category` is equal to `check_transfer_deposit`. An Inbound Check
          # is a check drawn on an Increase account that has been deposited by an external
          # bank account. These types of checks are not pre-registered.
          check_transfer_deposit: nil,
          # A FedNow Transfer Acknowledgement object. This field will be present in the JSON
          # response if and only if `category` is equal to
          # `fednow_transfer_acknowledgement`. A FedNow Transfer Acknowledgement is created
          # when a FedNow Transfer sent from Increase is acknowledged by the receiving bank.
          fednow_transfer_acknowledgement: nil,
          # A FedNow Transfer Return object. This field will be present in the JSON response
          # if and only if `category` is equal to `fednow_transfer_return`. A FedNow
          # Transfer Return is created when a FedNow Transfer sent from Increase is returned
          # by the recipient's bank.
          fednow_transfer_return: nil,
          # A Fee Payment object. This field will be present in the JSON response if and
          # only if `category` is equal to `fee_payment`. A Fee Payment represents a payment
          # made to Increase.
          fee_payment: nil,
          # An Inbound ACH Transfer Intention object. This field will be present in the JSON
          # response if and only if `category` is equal to `inbound_ach_transfer`. An
          # Inbound ACH Transfer Intention is created when an ACH transfer is initiated at
          # another bank and received by Increase.
          inbound_ach_transfer: nil,
          # An Inbound ACH Transfer Return Intention object. This field will be present in
          # the JSON response if and only if `category` is equal to
          # `inbound_ach_transfer_return_intention`. An Inbound ACH Transfer Return
          # Intention is created when an ACH transfer is initiated at another bank and
          # returned by Increase.
          inbound_ach_transfer_return_intention: nil,
          # An Inbound Check Adjustment object. This field will be present in the JSON
          # response if and only if `category` is equal to `inbound_check_adjustment`. An
          # Inbound Check Adjustment is created when Increase receives an adjustment for a
          # check or return deposited through Check 21.
          inbound_check_adjustment: nil,
          # An Inbound Check Deposit Return Intention object. This field will be present in
          # the JSON response if and only if `category` is equal to
          # `inbound_check_deposit_return_intention`. An Inbound Check Deposit Return
          # Intention is created when Increase receives an Inbound Check and the User
          # requests that it be returned.
          inbound_check_deposit_return_intention: nil,
          # An Inbound FedNow Transfer Confirmation object. This field will be present in
          # the JSON response if and only if `category` is equal to
          # `inbound_fednow_transfer_confirmation`. An Inbound FedNow Transfer Confirmation
          # is created when a FedNow transfer is initiated at another bank and received by
          # Increase.
          inbound_fednow_transfer_confirmation: nil,
          # An Inbound FedNow Transfer Return Acknowledgement object. This field will be
          # present in the JSON response if and only if `category` is equal to
          # `inbound_fednow_transfer_return_acknowledgement`. An Inbound FedNow Transfer
          # Return Acknowledgement is created when a return of an Inbound FedNow Transfer
          # has been accepted and settled by the FedNow Service.
          inbound_fednow_transfer_return_acknowledgement: nil,
          # An Inbound Real-Time Payments Transfer Confirmation object. This field will be
          # present in the JSON response if and only if `category` is equal to
          # `inbound_real_time_payments_transfer_confirmation`. An Inbound Real-Time
          # Payments Transfer Confirmation is created when a Real-Time Payments transfer is
          # initiated at another bank and received by Increase.
          inbound_real_time_payments_transfer_confirmation: nil,
          # An Inbound Wire Reversal object. This field will be present in the JSON response
          # if and only if `category` is equal to `inbound_wire_reversal`. An Inbound Wire
          # Reversal represents a reversal of a wire transfer that was initiated via
          # Increase. The other bank is sending the money back. This most often happens when
          # the original destination account details were incorrect.
          inbound_wire_reversal: nil,
          # An Inbound Wire Transfer Intention object. This field will be present in the
          # JSON response if and only if `category` is equal to `inbound_wire_transfer`. An
          # Inbound Wire Transfer Intention is created when a wire transfer is initiated at
          # another bank and received by Increase.
          inbound_wire_transfer: nil,
          # An Inbound Wire Transfer Reversal Intention object. This field will be present
          # in the JSON response if and only if `category` is equal to
          # `inbound_wire_transfer_reversal`. An Inbound Wire Transfer Reversal Intention is
          # created when Increase has received a wire and the User requests that it be
          # reversed.
          inbound_wire_transfer_reversal: nil,
          # An Interest Payment object. This field will be present in the JSON response if
          # and only if `category` is equal to `interest_payment`. An Interest Payment
          # represents a payment of interest on an account. Interest is usually paid
          # monthly.
          interest_payment: nil,
          # An Internal Source object. This field will be present in the JSON response if
          # and only if `category` is equal to `internal_source`. A transaction between the
          # user and Increase. See the `reason` attribute for more information.
          internal_source: nil,
          # A Loan Distribution object. This field will be present in the JSON response if
          # and only if `category` is equal to `loan_distribution`. A Loan Distribution
          # returns collected funds on purchased receivables to the owner of those
          # receivables.
          loan_distribution: nil,
          # A Loan Draw Account Settlement object. This field will be present in the JSON
          # response if and only if `category` is equal to `loan_draw`. A Loan Draw Account
          # Settlement is created when a Loan Draw deposits funds into an Account.
          loan_draw: nil,
          # A Loan Payment Account Settlement object. This field will be present in the JSON
          # response if and only if `category` is equal to `loan_payment`. A Loan Payment
          # Account Settlement is created when a Loan Payment moves funds out of an Account.
          loan_payment: nil,
          # A Loan Purchase Offer Purchase object. This field will be present in the JSON
          # response if and only if `category` is equal to `loan_purchase`. A Loan Purchase
          # Offer Purchase is created when a Loan Purchase Offer is purchased. Increase
          # moves the funds out of the source Account.
          loan_purchase: nil,
          # If the category of this object is equal to `other`, this field will contain an
          # empty object, otherwise it will contain null.
          other: nil,
          # A Real-Time Payments Transfer Acknowledgement object. This field will be present
          # in the JSON response if and only if `category` is equal to
          # `real_time_payments_transfer_acknowledgement`. A Real-Time Payments Transfer
          # Acknowledgement is created when a Real-Time Payments Transfer sent from Increase
          # is acknowledged by the receiving bank.
          real_time_payments_transfer_acknowledgement: nil,
          # A Sample Funds object. This field will be present in the JSON response if and
          # only if `category` is equal to `sample_funds`. Sample funds for testing
          # purposes.
          sample_funds: nil,
          # A SEPA Instant Transfer Acceptance object. This field will be present in the
          # JSON response if and only if `category` is equal to
          # `sepa_instant_transfer_acceptance`. A SEPA Instant Transfer Acceptance is
          # created when a SEPA Instant Transfer sent from Increase is accepted by the
          # recipient's bank.
          sepa_instant_transfer_acceptance: nil,
          # A Swift Transfer Intention object. This field will be present in the JSON
          # response if and only if `category` is equal to `swift_transfer_intention`. A
          # Swift Transfer initiated via Increase.
          swift_transfer_intention: nil,
          # A Swift Transfer Return object. This field will be present in the JSON response
          # if and only if `category` is equal to `swift_transfer_return`. A Swift Transfer
          # Return is created when a Swift Transfer is returned by the receiving bank.
          swift_transfer_return: nil,
          # An UK Faster Payment System Transfer Acceptance object. This field will be
          # present in the JSON response if and only if `category` is equal to
          # `uk_faster_payment_system_transfer_acceptance`. A UK Faster Payment System
          # Transfer Acceptance is created when a UK Faster Payment System Transfer sent
          # from Increase is accepted by the recipient's bank.
          uk_faster_payment_system_transfer_acceptance: nil,
          # An UK Faster Payment System Transfer Return object. This field will be present
          # in the JSON response if and only if `category` is equal to
          # `uk_faster_payment_system_transfer_return`. A UK Faster Payment System Transfer
          # Return is created when a UK Faster Payment System Transfer sent from Increase is
          # returned by the recipient's bank after it was accepted.
          uk_faster_payment_system_transfer_return: nil,
          # A Wire Transfer Intention object. This field will be present in the JSON
          # response if and only if `category` is equal to `wire_transfer_intention`. A Wire
          # Transfer initiated via Increase and sent to a different bank.
          wire_transfer_intention: nil
        )
        end

        sig do
          override.returns(
            {
              category: Increase::Transaction::Source::Category::TaggedSymbol,
              account_revenue_payment:
                T.nilable(Increase::Transaction::Source::AccountRevenuePayment),
              account_transfer_intention:
                T.nilable(
                  Increase::Transaction::Source::AccountTransferIntention
                ),
              ach_transfer_intention:
                T.nilable(Increase::Transaction::Source::ACHTransferIntention),
              ach_transfer_rejection:
                T.nilable(Increase::Transaction::Source::ACHTransferRejection),
              ach_transfer_return:
                T.nilable(Increase::Transaction::Source::ACHTransferReturn),
              blockchain_offramp_transfer_settlement:
                T.nilable(
                  Increase::Transaction::Source::BlockchainOfframpTransferSettlement
                ),
              blockchain_onramp_transfer_intention:
                T.nilable(
                  Increase::Transaction::Source::BlockchainOnrampTransferIntention
                ),
              card_dispute_acceptance:
                T.nilable(Increase::Transaction::Source::CardDisputeAcceptance),
              card_dispute_financial:
                T.nilable(Increase::Transaction::Source::CardDisputeFinancial),
              card_dispute_loss:
                T.nilable(Increase::Transaction::Source::CardDisputeLoss),
              card_dispute_provisional_credit:
                T.nilable(
                  Increase::Transaction::Source::CardDisputeProvisionalCredit
                ),
              card_financial:
                T.nilable(Increase::Transaction::Source::CardFinancial),
              card_push_transfer_acceptance:
                T.nilable(
                  Increase::Transaction::Source::CardPushTransferAcceptance
                ),
              card_refund: T.nilable(Increase::Transaction::Source::CardRefund),
              card_revenue_payment:
                T.nilable(Increase::Transaction::Source::CardRevenuePayment),
              card_settlement:
                T.nilable(Increase::Transaction::Source::CardSettlement),
              cashback_payment:
                T.nilable(Increase::Transaction::Source::CashbackPayment),
              check_deposit_acceptance:
                T.nilable(
                  Increase::Transaction::Source::CheckDepositAcceptance
                ),
              check_deposit_return:
                T.nilable(Increase::Transaction::Source::CheckDepositReturn),
              check_transfer_deposit:
                T.nilable(Increase::Transaction::Source::CheckTransferDeposit),
              fednow_transfer_acknowledgement:
                T.nilable(
                  Increase::Transaction::Source::FednowTransferAcknowledgement
                ),
              fednow_transfer_return:
                T.nilable(Increase::Transaction::Source::FednowTransferReturn),
              fee_payment: T.nilable(Increase::Transaction::Source::FeePayment),
              inbound_ach_transfer:
                T.nilable(Increase::Transaction::Source::InboundACHTransfer),
              inbound_ach_transfer_return_intention:
                T.nilable(
                  Increase::Transaction::Source::InboundACHTransferReturnIntention
                ),
              inbound_check_adjustment:
                T.nilable(
                  Increase::Transaction::Source::InboundCheckAdjustment
                ),
              inbound_check_deposit_return_intention:
                T.nilable(
                  Increase::Transaction::Source::InboundCheckDepositReturnIntention
                ),
              inbound_fednow_transfer_confirmation:
                T.nilable(
                  Increase::Transaction::Source::InboundFednowTransferConfirmation
                ),
              inbound_fednow_transfer_return_acknowledgement:
                T.nilable(
                  Increase::Transaction::Source::InboundFednowTransferReturnAcknowledgement
                ),
              inbound_real_time_payments_transfer_confirmation:
                T.nilable(
                  Increase::Transaction::Source::InboundRealTimePaymentsTransferConfirmation
                ),
              inbound_wire_reversal:
                T.nilable(Increase::Transaction::Source::InboundWireReversal),
              inbound_wire_transfer:
                T.nilable(Increase::Transaction::Source::InboundWireTransfer),
              inbound_wire_transfer_reversal:
                T.nilable(
                  Increase::Transaction::Source::InboundWireTransferReversal
                ),
              interest_payment:
                T.nilable(Increase::Transaction::Source::InterestPayment),
              internal_source:
                T.nilable(Increase::Transaction::Source::InternalSource),
              loan_distribution:
                T.nilable(Increase::Transaction::Source::LoanDistribution),
              loan_draw: T.nilable(T::Hash[Symbol, T.anything]),
              loan_payment: T.nilable(T::Hash[Symbol, T.anything]),
              loan_purchase:
                T.nilable(Increase::Transaction::Source::LoanPurchase),
              other: T.nilable(Increase::Transaction::Source::Other),
              real_time_payments_transfer_acknowledgement:
                T.nilable(
                  Increase::Transaction::Source::RealTimePaymentsTransferAcknowledgement
                ),
              sample_funds:
                T.nilable(Increase::Transaction::Source::SampleFunds),
              sepa_instant_transfer_acceptance:
                T.nilable(
                  Increase::Transaction::Source::SepaInstantTransferAcceptance
                ),
              swift_transfer_intention:
                T.nilable(
                  Increase::Transaction::Source::SwiftTransferIntention
                ),
              swift_transfer_return:
                T.nilable(Increase::Transaction::Source::SwiftTransferReturn),
              uk_faster_payment_system_transfer_acceptance:
                T.nilable(
                  Increase::Transaction::Source::UkFasterPaymentSystemTransferAcceptance
                ),
              uk_faster_payment_system_transfer_return:
                T.nilable(
                  Increase::Transaction::Source::UkFasterPaymentSystemTransferReturn
                ),
              wire_transfer_intention:
                T.nilable(Increase::Transaction::Source::WireTransferIntention)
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
              T.all(Symbol, Increase::Transaction::Source::Category)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          # Account Transfer Intention: details will be under the `account_transfer_intention` object.
          ACCOUNT_TRANSFER_INTENTION =
            T.let(
              :account_transfer_intention,
              Increase::Transaction::Source::Category::TaggedSymbol
            )

          # ACH Transfer Intention: details will be under the `ach_transfer_intention` object.
          ACH_TRANSFER_INTENTION =
            T.let(
              :ach_transfer_intention,
              Increase::Transaction::Source::Category::TaggedSymbol
            )

          # ACH Transfer Rejection: details will be under the `ach_transfer_rejection` object.
          ACH_TRANSFER_REJECTION =
            T.let(
              :ach_transfer_rejection,
              Increase::Transaction::Source::Category::TaggedSymbol
            )

          # ACH Transfer Return: details will be under the `ach_transfer_return` object.
          ACH_TRANSFER_RETURN =
            T.let(
              :ach_transfer_return,
              Increase::Transaction::Source::Category::TaggedSymbol
            )

          # Cashback Payment: details will be under the `cashback_payment` object.
          CASHBACK_PAYMENT =
            T.let(
              :cashback_payment,
              Increase::Transaction::Source::Category::TaggedSymbol
            )

          # Legacy Card Dispute Acceptance: details will be under the `card_dispute_acceptance` object.
          CARD_DISPUTE_ACCEPTANCE =
            T.let(
              :card_dispute_acceptance,
              Increase::Transaction::Source::Category::TaggedSymbol
            )

          # Card Dispute Financial: details will be under the `card_dispute_financial` object.
          CARD_DISPUTE_FINANCIAL =
            T.let(
              :card_dispute_financial,
              Increase::Transaction::Source::Category::TaggedSymbol
            )

          # Card Dispute Provisional Credit: details will be under the `card_dispute_provisional_credit` object.
          CARD_DISPUTE_PROVISIONAL_CREDIT =
            T.let(
              :card_dispute_provisional_credit,
              Increase::Transaction::Source::Category::TaggedSymbol
            )

          # Legacy Card Dispute Loss: details will be under the `card_dispute_loss` object.
          CARD_DISPUTE_LOSS =
            T.let(
              :card_dispute_loss,
              Increase::Transaction::Source::Category::TaggedSymbol
            )

          # Card Refund: details will be under the `card_refund` object.
          CARD_REFUND =
            T.let(
              :card_refund,
              Increase::Transaction::Source::Category::TaggedSymbol
            )

          # Card Settlement: details will be under the `card_settlement` object.
          CARD_SETTLEMENT =
            T.let(
              :card_settlement,
              Increase::Transaction::Source::Category::TaggedSymbol
            )

          # Card Financial: details will be under the `card_financial` object.
          CARD_FINANCIAL =
            T.let(
              :card_financial,
              Increase::Transaction::Source::Category::TaggedSymbol
            )

          # Card Revenue Payment: details will be under the `card_revenue_payment` object.
          CARD_REVENUE_PAYMENT =
            T.let(
              :card_revenue_payment,
              Increase::Transaction::Source::Category::TaggedSymbol
            )

          # Check Deposit Acceptance: details will be under the `check_deposit_acceptance` object.
          CHECK_DEPOSIT_ACCEPTANCE =
            T.let(
              :check_deposit_acceptance,
              Increase::Transaction::Source::Category::TaggedSymbol
            )

          # Check Deposit Return: details will be under the `check_deposit_return` object.
          CHECK_DEPOSIT_RETURN =
            T.let(
              :check_deposit_return,
              Increase::Transaction::Source::Category::TaggedSymbol
            )

          # FedNow Transfer Acknowledgement: details will be under the `fednow_transfer_acknowledgement` object.
          FEDNOW_TRANSFER_ACKNOWLEDGEMENT =
            T.let(
              :fednow_transfer_acknowledgement,
              Increase::Transaction::Source::Category::TaggedSymbol
            )

          # FedNow Transfer Return: details will be under the `fednow_transfer_return` object.
          FEDNOW_TRANSFER_RETURN =
            T.let(
              :fednow_transfer_return,
              Increase::Transaction::Source::Category::TaggedSymbol
            )

          # Check Transfer Deposit: details will be under the `check_transfer_deposit` object.
          CHECK_TRANSFER_DEPOSIT =
            T.let(
              :check_transfer_deposit,
              Increase::Transaction::Source::Category::TaggedSymbol
            )

          # Fee Payment: details will be under the `fee_payment` object.
          FEE_PAYMENT =
            T.let(
              :fee_payment,
              Increase::Transaction::Source::Category::TaggedSymbol
            )

          # Inbound ACH Transfer Intention: details will be under the `inbound_ach_transfer` object.
          INBOUND_ACH_TRANSFER =
            T.let(
              :inbound_ach_transfer,
              Increase::Transaction::Source::Category::TaggedSymbol
            )

          # Inbound ACH Transfer Return Intention: details will be under the `inbound_ach_transfer_return_intention` object.
          INBOUND_ACH_TRANSFER_RETURN_INTENTION =
            T.let(
              :inbound_ach_transfer_return_intention,
              Increase::Transaction::Source::Category::TaggedSymbol
            )

          # Inbound Check Deposit Return Intention: details will be under the `inbound_check_deposit_return_intention` object.
          INBOUND_CHECK_DEPOSIT_RETURN_INTENTION =
            T.let(
              :inbound_check_deposit_return_intention,
              Increase::Transaction::Source::Category::TaggedSymbol
            )

          # Inbound Check Adjustment: details will be under the `inbound_check_adjustment` object.
          INBOUND_CHECK_ADJUSTMENT =
            T.let(
              :inbound_check_adjustment,
              Increase::Transaction::Source::Category::TaggedSymbol
            )

          # Inbound FedNow Transfer Confirmation: details will be under the `inbound_fednow_transfer_confirmation` object.
          INBOUND_FEDNOW_TRANSFER_CONFIRMATION =
            T.let(
              :inbound_fednow_transfer_confirmation,
              Increase::Transaction::Source::Category::TaggedSymbol
            )

          # Inbound FedNow Transfer Return Acknowledgement: details will be under the `inbound_fednow_transfer_return_acknowledgement` object.
          INBOUND_FEDNOW_TRANSFER_RETURN_ACKNOWLEDGEMENT =
            T.let(
              :inbound_fednow_transfer_return_acknowledgement,
              Increase::Transaction::Source::Category::TaggedSymbol
            )

          # Inbound Real-Time Payments Transfer Confirmation: details will be under the `inbound_real_time_payments_transfer_confirmation` object.
          INBOUND_REAL_TIME_PAYMENTS_TRANSFER_CONFIRMATION =
            T.let(
              :inbound_real_time_payments_transfer_confirmation,
              Increase::Transaction::Source::Category::TaggedSymbol
            )

          # Inbound Wire Reversal: details will be under the `inbound_wire_reversal` object.
          INBOUND_WIRE_REVERSAL =
            T.let(
              :inbound_wire_reversal,
              Increase::Transaction::Source::Category::TaggedSymbol
            )

          # Inbound Wire Transfer Intention: details will be under the `inbound_wire_transfer` object.
          INBOUND_WIRE_TRANSFER =
            T.let(
              :inbound_wire_transfer,
              Increase::Transaction::Source::Category::TaggedSymbol
            )

          # Inbound Wire Transfer Reversal Intention: details will be under the `inbound_wire_transfer_reversal` object.
          INBOUND_WIRE_TRANSFER_REVERSAL =
            T.let(
              :inbound_wire_transfer_reversal,
              Increase::Transaction::Source::Category::TaggedSymbol
            )

          # Interest Payment: details will be under the `interest_payment` object.
          INTEREST_PAYMENT =
            T.let(
              :interest_payment,
              Increase::Transaction::Source::Category::TaggedSymbol
            )

          # Internal Source: details will be under the `internal_source` object.
          INTERNAL_SOURCE =
            T.let(
              :internal_source,
              Increase::Transaction::Source::Category::TaggedSymbol
            )

          # Real-Time Payments Transfer Acknowledgement: details will be under the `real_time_payments_transfer_acknowledgement` object.
          REAL_TIME_PAYMENTS_TRANSFER_ACKNOWLEDGEMENT =
            T.let(
              :real_time_payments_transfer_acknowledgement,
              Increase::Transaction::Source::Category::TaggedSymbol
            )

          # Sample Funds: details will be under the `sample_funds` object.
          SAMPLE_FUNDS =
            T.let(
              :sample_funds,
              Increase::Transaction::Source::Category::TaggedSymbol
            )

          # Wire Transfer Intention: details will be under the `wire_transfer_intention` object.
          WIRE_TRANSFER_INTENTION =
            T.let(
              :wire_transfer_intention,
              Increase::Transaction::Source::Category::TaggedSymbol
            )

          # Swift Transfer Intention: details will be under the `swift_transfer_intention` object.
          SWIFT_TRANSFER_INTENTION =
            T.let(
              :swift_transfer_intention,
              Increase::Transaction::Source::Category::TaggedSymbol
            )

          # Swift Transfer Return: details will be under the `swift_transfer_return` object.
          SWIFT_TRANSFER_RETURN =
            T.let(
              :swift_transfer_return,
              Increase::Transaction::Source::Category::TaggedSymbol
            )

          # Card Push Transfer Acceptance: details will be under the `card_push_transfer_acceptance` object.
          CARD_PUSH_TRANSFER_ACCEPTANCE =
            T.let(
              :card_push_transfer_acceptance,
              Increase::Transaction::Source::Category::TaggedSymbol
            )

          # Account Revenue Payment: details will be under the `account_revenue_payment` object.
          ACCOUNT_REVENUE_PAYMENT =
            T.let(
              :account_revenue_payment,
              Increase::Transaction::Source::Category::TaggedSymbol
            )

          # Blockchain On-Ramp Transfer Intention: details will be under the `blockchain_onramp_transfer_intention` object.
          BLOCKCHAIN_ONRAMP_TRANSFER_INTENTION =
            T.let(
              :blockchain_onramp_transfer_intention,
              Increase::Transaction::Source::Category::TaggedSymbol
            )

          # Blockchain Off-Ramp Transfer Settlement: details will be under the `blockchain_offramp_transfer_settlement` object.
          BLOCKCHAIN_OFFRAMP_TRANSFER_SETTLEMENT =
            T.let(
              :blockchain_offramp_transfer_settlement,
              Increase::Transaction::Source::Category::TaggedSymbol
            )

          # UK Faster Payment System Transfer Acceptance: details will be under the `uk_faster_payment_system_transfer_acceptance` object.
          UK_FASTER_PAYMENT_SYSTEM_TRANSFER_ACCEPTANCE =
            T.let(
              :uk_faster_payment_system_transfer_acceptance,
              Increase::Transaction::Source::Category::TaggedSymbol
            )

          # SEPA Instant Transfer Acceptance: details will be under the `sepa_instant_transfer_acceptance` object.
          SEPA_INSTANT_TRANSFER_ACCEPTANCE =
            T.let(
              :sepa_instant_transfer_acceptance,
              Increase::Transaction::Source::Category::TaggedSymbol
            )

          # UK Faster Payment System Transfer Return: details will be under the `uk_faster_payment_system_transfer_return` object.
          UK_FASTER_PAYMENT_SYSTEM_TRANSFER_RETURN =
            T.let(
              :uk_faster_payment_system_transfer_return,
              Increase::Transaction::Source::Category::TaggedSymbol
            )

          # Loan Purchase Offer Purchase: details will be under the `loan_purchase` object.
          LOAN_PURCHASE =
            T.let(
              :loan_purchase,
              Increase::Transaction::Source::Category::TaggedSymbol
            )

          # Loan Distribution: details will be under the `loan_distribution` object.
          LOAN_DISTRIBUTION =
            T.let(
              :loan_distribution,
              Increase::Transaction::Source::Category::TaggedSymbol
            )

          # Loan Draw Account Settlement: details will be under the `loan_draw` object.
          LOAN_DRAW =
            T.let(
              :loan_draw,
              Increase::Transaction::Source::Category::TaggedSymbol
            )

          # Loan Payment Account Settlement: details will be under the `loan_payment` object.
          LOAN_PAYMENT =
            T.let(
              :loan_payment,
              Increase::Transaction::Source::Category::TaggedSymbol
            )

          # The Transaction was made for an undocumented or deprecated reason.
          OTHER =
            T.let(:other, Increase::Transaction::Source::Category::TaggedSymbol)

          sig do
            override.returns(
              T::Array[Increase::Transaction::Source::Category::TaggedSymbol]
            )
          end
          def self.values
          end
        end

        class AccountRevenuePayment < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::Transaction::Source::AccountRevenuePayment,
                Increase::Internal::AnyHash
              )
            end

          # The account on which the account revenue was accrued.
          sig { returns(String) }
          attr_accessor :accrued_on_account_id

          # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) time of the end of the
          # period this payment covers. This is the last second of the month, 23:59:59 UTC,
          # and the period includes it.
          sig { returns(Time) }
          attr_accessor :period_end

          # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) time of the start of the
          # period this payment covers. Periods are calendar months in UTC, so this is
          # midnight UTC on the first of the month.
          sig { returns(Time) }
          attr_accessor :period_start

          # An Account Revenue Payment object. This field will be present in the JSON
          # response if and only if `category` is equal to `account_revenue_payment`. An
          # Account Revenue Payment represents a payment made to an account from the bank.
          # Account revenue is a type of non-interest income.
          sig do
            params(
              accrued_on_account_id: String,
              period_end: Time,
              period_start: Time
            ).returns(T.attached_class)
          end
          def self.new(
            # The account on which the account revenue was accrued.
            accrued_on_account_id:,
            # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) time of the end of the
            # period this payment covers. This is the last second of the month, 23:59:59 UTC,
            # and the period includes it.
            period_end:,
            # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) time of the start of the
            # period this payment covers. Periods are calendar months in UTC, so this is
            # midnight UTC on the first of the month.
            period_start:
          )
          end

          sig do
            override.returns(
              {
                accrued_on_account_id: String,
                period_end: Time,
                period_start: Time
              }
            )
          end
          def to_hash
          end
        end

        class AccountTransferIntention < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::Transaction::Source::AccountTransferIntention,
                Increase::Internal::AnyHash
              )
            end

          # The amount in the minor unit of the transaction's currency. For dollars, for
          # example, this is cents.
          sig { returns(Integer) }
          attr_accessor :amount

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the destination
          # account currency.
          sig do
            returns(
              Increase::Transaction::Source::AccountTransferIntention::Currency::TaggedSymbol
            )
          end
          attr_accessor :currency

          # The description you chose to give the transfer.
          sig { returns(String) }
          attr_accessor :description

          # The identifier of the Account to where the Account Transfer was sent.
          sig { returns(String) }
          attr_accessor :destination_account_id

          # The identifier of the Account from where the Account Transfer was sent.
          sig { returns(String) }
          attr_accessor :source_account_id

          # The identifier of the Account Transfer that led to this Transaction.
          sig { returns(String) }
          attr_accessor :transfer_id

          # An Account Transfer Intention object. This field will be present in the JSON
          # response if and only if `category` is equal to `account_transfer_intention`. Two
          # Account Transfer Intentions are created from each Account Transfer. One
          # decrements the source account, and the other increments the destination account.
          sig do
            params(
              amount: Integer,
              currency:
                Increase::Transaction::Source::AccountTransferIntention::Currency::OrSymbol,
              description: String,
              destination_account_id: String,
              source_account_id: String,
              transfer_id: String
            ).returns(T.attached_class)
          end
          def self.new(
            # The amount in the minor unit of the transaction's currency. For dollars, for
            # example, this is cents.
            amount:,
            # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the destination
            # account currency.
            currency:,
            # The description you chose to give the transfer.
            description:,
            # The identifier of the Account to where the Account Transfer was sent.
            destination_account_id:,
            # The identifier of the Account from where the Account Transfer was sent.
            source_account_id:,
            # The identifier of the Account Transfer that led to this Transaction.
            transfer_id:
          )
          end

          sig do
            override.returns(
              {
                amount: Integer,
                currency:
                  Increase::Transaction::Source::AccountTransferIntention::Currency::TaggedSymbol,
                description: String,
                destination_account_id: String,
                source_account_id: String,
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
                  Increase::Transaction::Source::AccountTransferIntention::Currency
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            # US Dollar (USD)
            USD =
              T.let(
                :USD,
                Increase::Transaction::Source::AccountTransferIntention::Currency::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::Transaction::Source::AccountTransferIntention::Currency::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class ACHTransferIntention < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::Transaction::Source::ACHTransferIntention,
                Increase::Internal::AnyHash
              )
            end

          # The account number for the destination account.
          sig { returns(String) }
          attr_accessor :account_number

          # The amount in the minor unit of the transaction's currency. For dollars, for
          # example, this is cents.
          sig { returns(Integer) }
          attr_accessor :amount

          # The American Bankers' Association (ABA) Routing Transit Number (RTN) for the
          # destination account.
          sig { returns(String) }
          attr_accessor :routing_number

          # A description set when the ACH Transfer was created.
          sig { returns(T.nilable(String)) }
          attr_accessor :statement_descriptor

          # The identifier of the ACH Transfer that led to this Transaction.
          sig { returns(String) }
          attr_accessor :transfer_id

          # An ACH Transfer Intention object. This field will be present in the JSON
          # response if and only if `category` is equal to `ach_transfer_intention`. An ACH
          # Transfer Intention is created from an ACH Transfer. It reflects the intention to
          # move money into or out of an Increase account via the ACH network.
          sig do
            params(
              account_number: String,
              amount: Integer,
              routing_number: String,
              statement_descriptor: T.nilable(String),
              transfer_id: String
            ).returns(T.attached_class)
          end
          def self.new(
            # The account number for the destination account.
            account_number:,
            # The amount in the minor unit of the transaction's currency. For dollars, for
            # example, this is cents.
            amount:,
            # The American Bankers' Association (ABA) Routing Transit Number (RTN) for the
            # destination account.
            routing_number:,
            # A description set when the ACH Transfer was created.
            statement_descriptor:,
            # The identifier of the ACH Transfer that led to this Transaction.
            transfer_id:
          )
          end

          sig do
            override.returns(
              {
                account_number: String,
                amount: Integer,
                routing_number: String,
                statement_descriptor: T.nilable(String),
                transfer_id: String
              }
            )
          end
          def to_hash
          end
        end

        class ACHTransferRejection < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::Transaction::Source::ACHTransferRejection,
                Increase::Internal::AnyHash
              )
            end

          # The identifier of the ACH Transfer that led to this Transaction.
          sig { returns(String) }
          attr_accessor :transfer_id

          # An ACH Transfer Rejection object. This field will be present in the JSON
          # response if and only if `category` is equal to `ach_transfer_rejection`. An ACH
          # Transfer Rejection is created when an ACH Transfer is rejected by Increase. It
          # offsets the ACH Transfer Intention. These rejections are rare.
          sig { params(transfer_id: String).returns(T.attached_class) }
          def self.new(
            # The identifier of the ACH Transfer that led to this Transaction.
            transfer_id:
          )
          end

          sig { override.returns({ transfer_id: String }) }
          def to_hash
          end
        end

        class ACHTransferReturn < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::Transaction::Source::ACHTransferReturn,
                Increase::Internal::AnyHash
              )
            end

          # Additional free-form information included by the receiving bank in the return's
          # addenda record. This is raw, uninterpreted text whose presence and format are
          # not guaranteed. For a `file_record_edit_criteria` (R17) return the receiving
          # bank may set this to `QUESTIONABLE` (optionally followed by more text) to
          # indicate it believes the transfer was initiated under questionable
          # circumstances.
          sig { returns(T.nilable(String)) }
          attr_accessor :addenda_information

          # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
          # the return was created.
          sig { returns(Time) }
          attr_accessor :created_at

          # The three character ACH return code, in the range R01 to R85.
          sig { returns(String) }
          attr_accessor :raw_return_reason_code

          # Why the ACH Transfer was returned. This reason code is sent by the receiving
          # bank back to Increase.
          sig do
            returns(
              Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
            )
          end
          attr_accessor :return_reason_code

          # A 15 digit number that was generated by the bank that initiated the return. The
          # trace number of the return is different than that of the original transfer. ACH
          # trace numbers are not unique, but along with the amount and date this number can
          # be used to identify the ACH return at the bank that initiated it.
          sig { returns(String) }
          attr_accessor :trace_number

          # The identifier of the Transaction associated with this return.
          sig { returns(String) }
          attr_accessor :transaction_id

          # The identifier of the ACH Transfer associated with this return. This matches the
          # original Transaction's `source.ach_transfer_intention.transfer_id`.
          sig { returns(String) }
          attr_accessor :transfer_id

          # An ACH Transfer Return object. This field will be present in the JSON response
          # if and only if `category` is equal to `ach_transfer_return`. An ACH Transfer
          # Return is created when an ACH Transfer is returned by the receiving bank. It
          # offsets the ACH Transfer Intention. ACH Transfer Returns usually occur within
          # the first two business days after the transfer is initiated, but can occur much
          # later. The return appears as a new posted Transaction; no Pending Transaction is
          # created.
          sig do
            params(
              addenda_information: T.nilable(String),
              created_at: Time,
              raw_return_reason_code: String,
              return_reason_code:
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::OrSymbol,
              trace_number: String,
              transaction_id: String,
              transfer_id: String
            ).returns(T.attached_class)
          end
          def self.new(
            # Additional free-form information included by the receiving bank in the return's
            # addenda record. This is raw, uninterpreted text whose presence and format are
            # not guaranteed. For a `file_record_edit_criteria` (R17) return the receiving
            # bank may set this to `QUESTIONABLE` (optionally followed by more text) to
            # indicate it believes the transfer was initiated under questionable
            # circumstances.
            addenda_information:,
            # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
            # the return was created.
            created_at:,
            # The three character ACH return code, in the range R01 to R85.
            raw_return_reason_code:,
            # Why the ACH Transfer was returned. This reason code is sent by the receiving
            # bank back to Increase.
            return_reason_code:,
            # A 15 digit number that was generated by the bank that initiated the return. The
            # trace number of the return is different than that of the original transfer. ACH
            # trace numbers are not unique, but along with the amount and date this number can
            # be used to identify the ACH return at the bank that initiated it.
            trace_number:,
            # The identifier of the Transaction associated with this return.
            transaction_id:,
            # The identifier of the ACH Transfer associated with this return. This matches the
            # original Transaction's `source.ach_transfer_intention.transfer_id`.
            transfer_id:
          )
          end

          sig do
            override.returns(
              {
                addenda_information: T.nilable(String),
                created_at: Time,
                raw_return_reason_code: String,
                return_reason_code:
                  Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol,
                trace_number: String,
                transaction_id: String,
                transfer_id: String
              }
            )
          end
          def to_hash
          end

          # Why the ACH Transfer was returned. This reason code is sent by the receiving
          # bank back to Increase.
          module ReturnReasonCode
            extend Increase::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            # Code R01. Insufficient funds in the receiving account. Sometimes abbreviated to "NSF."
            INSUFFICIENT_FUND =
              T.let(
                :insufficient_fund,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R03. The account does not exist or the receiving bank was unable to locate it.
            NO_ACCOUNT =
              T.let(
                :no_account,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R02. The account is closed at the receiving bank.
            ACCOUNT_CLOSED =
              T.let(
                :account_closed,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R04. The account number is invalid at the receiving bank.
            INVALID_ACCOUNT_NUMBER_STRUCTURE =
              T.let(
                :invalid_account_number_structure,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R16. This return code has two separate meanings. (1) The receiving bank froze the account or (2) the Office of Foreign Assets Control (OFAC) instructed the receiving bank to return the entry.
            ACCOUNT_FROZEN_ENTRY_RETURNED_PER_OFAC_INSTRUCTION =
              T.let(
                :account_frozen_entry_returned_per_ofac_instruction,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R23. The receiving bank refused the credit transfer.
            CREDIT_ENTRY_REFUSED_BY_RECEIVER =
              T.let(
                :credit_entry_refused_by_receiver,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R05. The receiving bank rejected because of an incorrect Standard Entry Class code. Consumer accounts cannot be debited as `corporate_credit_or_debit` or `corporate_trade_exchange`.
            UNAUTHORIZED_DEBIT_TO_CONSUMER_ACCOUNT_USING_CORPORATE_SEC_CODE =
              T.let(
                :unauthorized_debit_to_consumer_account_using_corporate_sec_code,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R29. The corporate customer at the receiving bank reversed the transfer.
            CORPORATE_CUSTOMER_ADVISED_NOT_AUTHORIZED =
              T.let(
                :corporate_customer_advised_not_authorized,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R08. The receiving bank stopped payment on this transfer.
            PAYMENT_STOPPED =
              T.let(
                :payment_stopped,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R20. The account is not eligible for ACH, such as a savings account with transaction limits.
            NON_TRANSACTION_ACCOUNT =
              T.let(
                :non_transaction_account,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R09. The receiving bank account does not have enough available balance for the transfer.
            UNCOLLECTED_FUNDS =
              T.let(
                :uncollected_funds,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R28. The routing number is incorrect.
            ROUTING_NUMBER_CHECK_DIGIT_ERROR =
              T.let(
                :routing_number_check_digit_error,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R10. The customer at the receiving bank reversed the transfer.
            CUSTOMER_ADVISED_UNAUTHORIZED_IMPROPER_INELIGIBLE_OR_INCOMPLETE =
              T.let(
                :customer_advised_unauthorized_improper_ineligible_or_incomplete,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R19. The amount field is incorrect or too large.
            AMOUNT_FIELD_ERROR =
              T.let(
                :amount_field_error,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R07. The customer revoked their authorization for a previously authorized transfer.
            AUTHORIZATION_REVOKED_BY_CUSTOMER =
              T.let(
                :authorization_revoked_by_customer,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R13. The routing number is invalid.
            INVALID_ACH_ROUTING_NUMBER =
              T.let(
                :invalid_ach_routing_number,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R17. This return code has multiple meanings. The receiving bank was either unable to process a field in the transfer, or believes the transfer was initiated under questionable circumstances (such as fraud), or identified an improperly-initiated reversing entry.
            FILE_RECORD_EDIT_CRITERIA =
              T.let(
                :file_record_edit_criteria,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R45. A rare return reason. The individual name field was invalid.
            ENR_INVALID_INDIVIDUAL_NAME =
              T.let(
                :enr_invalid_individual_name,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R06. The originating financial institution asked for this transfer to be returned. The receiving bank is complying with the request.
            RETURNED_PER_ODFI_REQUEST =
              T.let(
                :returned_per_odfi_request,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R34. The receiving bank's regulatory supervisor has limited their participation in the ACH network.
            LIMITED_PARTICIPATION_DFI =
              T.let(
                :limited_participation_dfi,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R85. The outbound international ACH transfer was incorrect.
            INCORRECTLY_CODED_OUTBOUND_INTERNATIONAL_PAYMENT =
              T.let(
                :incorrectly_coded_outbound_international_payment,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R12. A rare return reason. The account was sold to another bank.
            ACCOUNT_SOLD_TO_ANOTHER_DFI =
              T.let(
                :account_sold_to_another_dfi,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R25. The addenda record is incorrect or missing.
            ADDENDA_ERROR =
              T.let(
                :addenda_error,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R15. A rare return reason. The account holder is deceased.
            BENEFICIARY_OR_ACCOUNT_HOLDER_DECEASED =
              T.let(
                :beneficiary_or_account_holder_deceased,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R11. A rare return reason. The customer authorized some payment to the sender, but this payment was not in error.
            CUSTOMER_ADVISED_NOT_WITHIN_AUTHORIZATION_TERMS =
              T.let(
                :customer_advised_not_within_authorization_terms,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R74. A rare return reason. Sent in response to a return that was returned with code `field_error`. The latest return should include the corrected field(s).
            CORRECTED_RETURN =
              T.let(
                :corrected_return,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R24. A rare return reason. The receiving bank received an exact duplicate entry with the same trace number and amount.
            DUPLICATE_ENTRY =
              T.let(
                :duplicate_entry,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R67. A rare return reason. The return this message refers to was a duplicate.
            DUPLICATE_RETURN =
              T.let(
                :duplicate_return,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R47. A rare return reason. Only used for US Government agency non-monetary automatic enrollment messages.
            ENR_DUPLICATE_ENROLLMENT =
              T.let(
                :enr_duplicate_enrollment,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R43. A rare return reason. Only used for US Government agency non-monetary automatic enrollment messages.
            ENR_INVALID_DFI_ACCOUNT_NUMBER =
              T.let(
                :enr_invalid_dfi_account_number,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R44. A rare return reason. Only used for US Government agency non-monetary automatic enrollment messages.
            ENR_INVALID_INDIVIDUAL_ID_NUMBER =
              T.let(
                :enr_invalid_individual_id_number,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R46. A rare return reason. Only used for US Government agency non-monetary automatic enrollment messages.
            ENR_INVALID_REPRESENTATIVE_PAYEE_INDICATOR =
              T.let(
                :enr_invalid_representative_payee_indicator,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R41. A rare return reason. Only used for US Government agency non-monetary automatic enrollment messages.
            ENR_INVALID_TRANSACTION_CODE =
              T.let(
                :enr_invalid_transaction_code,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R40. A rare return reason. Only used for US Government agency non-monetary automatic enrollment messages.
            ENR_RETURN_OF_ENR_ENTRY =
              T.let(
                :enr_return_of_enr_entry,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R42. A rare return reason. Only used for US Government agency non-monetary automatic enrollment messages.
            ENR_ROUTING_NUMBER_CHECK_DIGIT_ERROR =
              T.let(
                :enr_routing_number_check_digit_error,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R84. A rare return reason. The International ACH Transfer cannot be processed by the gateway.
            ENTRY_NOT_PROCESSED_BY_GATEWAY =
              T.let(
                :entry_not_processed_by_gateway,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R69. A rare return reason. One or more of the fields in the ACH were malformed.
            FIELD_ERROR =
              T.let(
                :field_error,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R83. A rare return reason. The Foreign receiving bank was unable to settle this ACH transfer.
            FOREIGN_RECEIVING_DFI_UNABLE_TO_SETTLE =
              T.let(
                :foreign_receiving_dfi_unable_to_settle,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R80. A rare return reason. The International ACH Transfer is malformed.
            IAT_ENTRY_CODING_ERROR =
              T.let(
                :iat_entry_coding_error,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R18. A rare return reason. The ACH has an improper effective entry date field.
            IMPROPER_EFFECTIVE_ENTRY_DATE =
              T.let(
                :improper_effective_entry_date,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R39. A rare return reason. The source document related to this ACH, usually an ACH check conversion, was presented to the bank.
            IMPROPER_SOURCE_DOCUMENT_SOURCE_DOCUMENT_PRESENTED =
              T.let(
                :improper_source_document_source_document_presented,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R21. A rare return reason. The Company ID field of the ACH was invalid.
            INVALID_COMPANY_ID =
              T.let(
                :invalid_company_id,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R82. A rare return reason. The foreign receiving bank identifier for an International ACH Transfer was invalid.
            INVALID_FOREIGN_RECEIVING_DFI_IDENTIFICATION =
              T.let(
                :invalid_foreign_receiving_dfi_identification,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R22. A rare return reason. The Individual ID number field of the ACH was invalid.
            INVALID_INDIVIDUAL_ID_NUMBER =
              T.let(
                :invalid_individual_id_number,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R53. A rare return reason. Both the Represented Check ("RCK") entry and the original check were presented to the bank.
            ITEM_AND_RCK_ENTRY_PRESENTED_FOR_PAYMENT =
              T.let(
                :item_and_rck_entry_presented_for_payment,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R51. A rare return reason. The Represented Check ("RCK") entry is ineligible.
            ITEM_RELATED_TO_RCK_ENTRY_IS_INELIGIBLE =
              T.let(
                :item_related_to_rck_entry_is_ineligible,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R26. A rare return reason. The ACH is missing a required field.
            MANDATORY_FIELD_ERROR =
              T.let(
                :mandatory_field_error,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R71. A rare return reason. The receiving bank does not recognize the routing number in a dishonored return entry.
            MISROUTED_DISHONORED_RETURN =
              T.let(
                :misrouted_dishonored_return,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R61. A rare return reason. The receiving bank does not recognize the routing number in a return entry.
            MISROUTED_RETURN =
              T.let(
                :misrouted_return,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R76. A rare return reason. Sent in response to a return, the bank does not find the errors alleged by the returning bank.
            NO_ERRORS_FOUND =
              T.let(
                :no_errors_found,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R77. A rare return reason. The receiving bank does not accept the return of the erroneous debit. The funds are not available at the receiving bank.
            NON_ACCEPTANCE_OF_R62_DISHONORED_RETURN =
              T.let(
                :non_acceptance_of_r62_dishonored_return,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R81. A rare return reason. The receiving bank does not accept International ACH Transfers.
            NON_PARTICIPANT_IN_IAT_PROGRAM =
              T.let(
                :non_participant_in_iat_program,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R31. A rare return reason. A return that has been agreed to be accepted by the receiving bank, despite falling outside of the usual return timeframe.
            PERMISSIBLE_RETURN_ENTRY =
              T.let(
                :permissible_return_entry,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R70. A rare return reason. The receiving bank had not approved this return.
            PERMISSIBLE_RETURN_ENTRY_NOT_ACCEPTED =
              T.let(
                :permissible_return_entry_not_accepted,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R32. A rare return reason. The receiving bank could not settle this transaction.
            RDFI_NON_SETTLEMENT =
              T.let(
                :rdfi_non_settlement,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R30. A rare return reason. The receiving bank does not accept Check Truncation ACH transfers.
            RDFI_PARTICIPANT_IN_CHECK_TRUNCATION_PROGRAM =
              T.let(
                :rdfi_participant_in_check_truncation_program,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R14. A rare return reason. The payee is deceased.
            REPRESENTATIVE_PAYEE_DECEASED_OR_UNABLE_TO_CONTINUE_IN_THAT_CAPACITY =
              T.let(
                :representative_payee_deceased_or_unable_to_continue_in_that_capacity,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R75. A rare return reason. The originating bank disputes that an earlier `duplicate_entry` return was actually a duplicate.
            RETURN_NOT_A_DUPLICATE =
              T.let(
                :return_not_a_duplicate,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R62. A rare return reason. The originating financial institution made a mistake and this return corrects it.
            RETURN_OF_ERRONEOUS_OR_REVERSING_DEBIT =
              T.let(
                :return_of_erroneous_or_reversing_debit,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R36. A rare return reason. Return of a malformed credit entry.
            RETURN_OF_IMPROPER_CREDIT_ENTRY =
              T.let(
                :return_of_improper_credit_entry,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R35. A rare return reason. Return of a malformed debit entry.
            RETURN_OF_IMPROPER_DEBIT_ENTRY =
              T.let(
                :return_of_improper_debit_entry,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R33. A rare return reason. Return of a destroyed check ("XCK") entry.
            RETURN_OF_XCK_ENTRY =
              T.let(
                :return_of_xck_entry,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R37. A rare return reason. The source document related to this ACH, usually an ACH check conversion, was presented to the bank.
            SOURCE_DOCUMENT_PRESENTED_FOR_PAYMENT =
              T.let(
                :source_document_presented_for_payment,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R50. A rare return reason. State law prevents the bank from accepting the Represented Check ("RCK") entry.
            STATE_LAW_AFFECTING_RCK_ACCEPTANCE =
              T.let(
                :state_law_affecting_rck_acceptance,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R52. A rare return reason. A stop payment was issued on a Represented Check ("RCK") entry.
            STOP_PAYMENT_ON_ITEM_RELATED_TO_RCK_ENTRY =
              T.let(
                :stop_payment_on_item_related_to_rck_entry,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R38. A rare return reason. The source attached to the ACH, usually an ACH check conversion, includes a stop payment.
            STOP_PAYMENT_ON_SOURCE_DOCUMENT =
              T.let(
                :stop_payment_on_source_document,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R73. A rare return reason. The bank receiving an `untimely_return` believes it was on time.
            TIMELY_ORIGINAL_RETURN =
              T.let(
                :timely_original_return,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R27. A rare return reason. An ACH return's trace number does not match an originated ACH.
            TRACE_NUMBER_ERROR =
              T.let(
                :trace_number_error,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R72. A rare return reason. The dishonored return was sent too late.
            UNTIMELY_DISHONORED_RETURN =
              T.let(
                :untimely_dishonored_return,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # Code R68. A rare return reason. The return was sent too late.
            UNTIMELY_RETURN =
              T.let(
                :untimely_return,
                Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::Transaction::Source::ACHTransferReturn::ReturnReasonCode::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class BlockchainOfframpTransferSettlement < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::Transaction::Source::BlockchainOfframpTransferSettlement,
                Increase::Internal::AnyHash
              )
            end

          # The identifier of the Blockchain Address the funds were received at.
          sig { returns(String) }
          attr_accessor :source_blockchain_address_id

          # The identifier of the Blockchain Off-Ramp Transfer that led to this Transaction.
          sig { returns(String) }
          attr_accessor :transfer_id

          # A Blockchain Off-Ramp Transfer Settlement object. This field will be present in
          # the JSON response if and only if `category` is equal to
          # `blockchain_offramp_transfer_settlement`.
          sig do
            params(
              source_blockchain_address_id: String,
              transfer_id: String
            ).returns(T.attached_class)
          end
          def self.new(
            # The identifier of the Blockchain Address the funds were received at.
            source_blockchain_address_id:,
            # The identifier of the Blockchain Off-Ramp Transfer that led to this Transaction.
            transfer_id:
          )
          end

          sig do
            override.returns(
              { source_blockchain_address_id: String, transfer_id: String }
            )
          end
          def to_hash
          end
        end

        class BlockchainOnrampTransferIntention < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::Transaction::Source::BlockchainOnrampTransferIntention,
                Increase::Internal::AnyHash
              )
            end

          # The blockchain address the funds were sent to.
          sig { returns(String) }
          attr_accessor :destination_blockchain_address

          # The identifier of the Blockchain On-Ramp Transfer that led to this Transaction.
          sig { returns(String) }
          attr_accessor :transfer_id

          # A Blockchain On-Ramp Transfer Intention object. This field will be present in
          # the JSON response if and only if `category` is equal to
          # `blockchain_onramp_transfer_intention`.
          sig do
            params(
              destination_blockchain_address: String,
              transfer_id: String
            ).returns(T.attached_class)
          end
          def self.new(
            # The blockchain address the funds were sent to.
            destination_blockchain_address:,
            # The identifier of the Blockchain On-Ramp Transfer that led to this Transaction.
            transfer_id:
          )
          end

          sig do
            override.returns(
              { destination_blockchain_address: String, transfer_id: String }
            )
          end
          def to_hash
          end
        end

        class CardDisputeAcceptance < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::Transaction::Source::CardDisputeAcceptance,
                Increase::Internal::AnyHash
              )
            end

          # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
          # the Card Dispute was accepted.
          sig { returns(Time) }
          attr_accessor :accepted_at

          # The identifier of the Transaction that was created to return the disputed funds
          # to your account.
          sig { returns(String) }
          attr_accessor :transaction_id

          # A Legacy Card Dispute Acceptance object. This field will be present in the JSON
          # response if and only if `category` is equal to `card_dispute_acceptance`.
          # Contains the details of a successful Card Dispute.
          sig do
            params(accepted_at: Time, transaction_id: String).returns(
              T.attached_class
            )
          end
          def self.new(
            # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
            # the Card Dispute was accepted.
            accepted_at:,
            # The identifier of the Transaction that was created to return the disputed funds
            # to your account.
            transaction_id:
          )
          end

          sig do
            override.returns({ accepted_at: Time, transaction_id: String })
          end
          def to_hash
          end
        end

        class CardDisputeFinancial < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::Transaction::Source::CardDisputeFinancial,
                Increase::Internal::AnyHash
              )
            end

          # The amount of the financial event.
          sig { returns(Integer) }
          attr_accessor :amount

          # The network that the Card Dispute is associated with.
          sig do
            returns(
              Increase::Transaction::Source::CardDisputeFinancial::Network::TaggedSymbol
            )
          end
          attr_accessor :network

          # The identifier of the Transaction that was created to credit or debit the
          # disputed funds to or from your account.
          sig { returns(String) }
          attr_accessor :transaction_id

          # Information for events related to card dispute for card payments processed over
          # Visa's network. This field will be present in the JSON response if and only if
          # `network` is equal to `visa`.
          sig do
            returns(
              T.nilable(
                Increase::Transaction::Source::CardDisputeFinancial::Visa
              )
            )
          end
          attr_reader :visa

          sig do
            params(
              visa:
                T.nilable(
                  Increase::Transaction::Source::CardDisputeFinancial::Visa::OrHash
                )
            ).void
          end
          attr_writer :visa

          # A Card Dispute Financial object. This field will be present in the JSON response
          # if and only if `category` is equal to `card_dispute_financial`. Financial event
          # related to a Card Dispute.
          sig do
            params(
              amount: Integer,
              network:
                Increase::Transaction::Source::CardDisputeFinancial::Network::OrSymbol,
              transaction_id: String,
              visa:
                T.nilable(
                  Increase::Transaction::Source::CardDisputeFinancial::Visa::OrHash
                )
            ).returns(T.attached_class)
          end
          def self.new(
            # The amount of the financial event.
            amount:,
            # The network that the Card Dispute is associated with.
            network:,
            # The identifier of the Transaction that was created to credit or debit the
            # disputed funds to or from your account.
            transaction_id:,
            # Information for events related to card dispute for card payments processed over
            # Visa's network. This field will be present in the JSON response if and only if
            # `network` is equal to `visa`.
            visa:
          )
          end

          sig do
            override.returns(
              {
                amount: Integer,
                network:
                  Increase::Transaction::Source::CardDisputeFinancial::Network::TaggedSymbol,
                transaction_id: String,
                visa:
                  T.nilable(
                    Increase::Transaction::Source::CardDisputeFinancial::Visa
                  )
              }
            )
          end
          def to_hash
          end

          # The network that the Card Dispute is associated with.
          module Network
            extend Increase::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Increase::Transaction::Source::CardDisputeFinancial::Network
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            # Visa: details will be under the `visa` object.
            VISA =
              T.let(
                :visa,
                Increase::Transaction::Source::CardDisputeFinancial::Network::TaggedSymbol
              )

            # Pulse: details will be under the `pulse` object.
            PULSE =
              T.let(
                :pulse,
                Increase::Transaction::Source::CardDisputeFinancial::Network::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::Transaction::Source::CardDisputeFinancial::Network::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          class Visa < Increase::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Increase::Transaction::Source::CardDisputeFinancial::Visa,
                  Increase::Internal::AnyHash
                )
              end

            # The type of card dispute financial event.
            sig do
              returns(
                Increase::Transaction::Source::CardDisputeFinancial::Visa::EventType::TaggedSymbol
              )
            end
            attr_accessor :event_type

            # Information for events related to card dispute for card payments processed over
            # Visa's network. This field will be present in the JSON response if and only if
            # `network` is equal to `visa`.
            sig do
              params(
                event_type:
                  Increase::Transaction::Source::CardDisputeFinancial::Visa::EventType::OrSymbol
              ).returns(T.attached_class)
            end
            def self.new(
              # The type of card dispute financial event.
              event_type:
            )
            end

            sig do
              override.returns(
                {
                  event_type:
                    Increase::Transaction::Source::CardDisputeFinancial::Visa::EventType::TaggedSymbol
                }
              )
            end
            def to_hash
            end

            # The type of card dispute financial event.
            module EventType
              extend Increase::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    Increase::Transaction::Source::CardDisputeFinancial::Visa::EventType
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              # The user's chargeback was submitted.
              CHARGEBACK_SUBMITTED =
                T.let(
                  :chargeback_submitted,
                  Increase::Transaction::Source::CardDisputeFinancial::Visa::EventType::TaggedSymbol
                )

              # The merchant's pre-arbitration submission was accepted by the user or not responded to in time.
              MERCHANT_PREARBITRATION_ACCEPTED =
                T.let(
                  :merchant_prearbitration_accepted,
                  Increase::Transaction::Source::CardDisputeFinancial::Visa::EventType::TaggedSymbol
                )

              # The user declined the merchant's pre-arbitration submission.
              MERCHANT_PREARBITRATION_DECLINE_SUBMITTED =
                T.let(
                  :merchant_prearbitration_decline_submitted,
                  Increase::Transaction::Source::CardDisputeFinancial::Visa::EventType::TaggedSymbol
                )

              # The merchant's pre-arbitration submission was received.
              MERCHANT_PREARBITRATION_RECEIVED =
                T.let(
                  :merchant_prearbitration_received,
                  Increase::Transaction::Source::CardDisputeFinancial::Visa::EventType::TaggedSymbol
                )

              # The transaction was re-presented by the merchant.
              REPRESENTED =
                T.let(
                  :represented,
                  Increase::Transaction::Source::CardDisputeFinancial::Visa::EventType::TaggedSymbol
                )

              # The user's pre-arbitration was accepted by the merchant or not responded to in time.
              USER_PREARBITRATION_ACCEPTED =
                T.let(
                  :user_prearbitration_accepted,
                  Increase::Transaction::Source::CardDisputeFinancial::Visa::EventType::TaggedSymbol
                )

              # The user's pre-arbitration was declined by the merchant.
              USER_PREARBITRATION_DECLINE_RECEIVED =
                T.let(
                  :user_prearbitration_decline_received,
                  Increase::Transaction::Source::CardDisputeFinancial::Visa::EventType::TaggedSymbol
                )

              # The user's pre-arbitration was submitted.
              USER_PREARBITRATION_SUBMITTED =
                T.let(
                  :user_prearbitration_submitted,
                  Increase::Transaction::Source::CardDisputeFinancial::Visa::EventType::TaggedSymbol
                )

              # The user withdrew from the dispute.
              USER_WITHDRAWAL_SUBMITTED =
                T.let(
                  :user_withdrawal_submitted,
                  Increase::Transaction::Source::CardDisputeFinancial::Visa::EventType::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Increase::Transaction::Source::CardDisputeFinancial::Visa::EventType::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end
        end

        class CardDisputeLoss < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::Transaction::Source::CardDisputeLoss,
                Increase::Internal::AnyHash
              )
            end

          # Why the Card Dispute was lost.
          sig { returns(String) }
          attr_accessor :explanation

          # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
          # the Card Dispute was lost.
          sig { returns(Time) }
          attr_accessor :lost_at

          # The identifier of the Transaction that was created to debit the disputed funds
          # from your account.
          sig { returns(String) }
          attr_accessor :transaction_id

          # A Legacy Card Dispute Loss object. This field will be present in the JSON
          # response if and only if `category` is equal to `card_dispute_loss`. Contains the
          # details of a lost Card Dispute.
          sig do
            params(
              explanation: String,
              lost_at: Time,
              transaction_id: String
            ).returns(T.attached_class)
          end
          def self.new(
            # Why the Card Dispute was lost.
            explanation:,
            # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
            # the Card Dispute was lost.
            lost_at:,
            # The identifier of the Transaction that was created to debit the disputed funds
            # from your account.
            transaction_id:
          )
          end

          sig do
            override.returns(
              { explanation: String, lost_at: Time, transaction_id: String }
            )
          end
          def to_hash
          end
        end

        class CardDisputeProvisionalCredit < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::Transaction::Source::CardDisputeProvisionalCredit,
                Increase::Internal::AnyHash
              )
            end

          # The amount in the minor unit of the transaction's currency. For dollars, for
          # example, this is cents.
          sig { returns(Integer) }
          attr_accessor :amount

          # The identifier of the Card Dispute the provisional credit was given for.
          sig { returns(String) }
          attr_accessor :card_dispute_id

          # The identifier of the cardholder's Account. It is credited when the provisional
          # credit is provided, and debited when it is reversed.
          sig { returns(String) }
          attr_accessor :cardholder_account_id

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the provisional
          # credit's currency.
          sig do
            returns(
              Increase::Transaction::Source::CardDisputeProvisionalCredit::Currency::TaggedSymbol
            )
          end
          attr_accessor :currency

          # Whether the provisional credit was provided or reversed.
          sig do
            returns(
              Increase::Transaction::Source::CardDisputeProvisionalCredit::EventType::TaggedSymbol
            )
          end
          attr_accessor :event_type

          # The identifier of the provisional credit funding Account, the Account that funds
          # the provisional credit. It is debited when the provisional credit is provided,
          # and credited when it is reversed.
          sig { returns(String) }
          attr_accessor :provisional_credit_funding_account_id

          # A Card Dispute Provisional Credit object. This field will be present in the JSON
          # response if and only if `category` is equal to
          # `card_dispute_provisional_credit`. A provisional credit given to the cardholder
          # while a Card Dispute is investigated, or its reversal. Two Transactions are
          # created: one on the cardholder's Account, and the other on the provisional
          # credit funding Account.
          sig do
            params(
              amount: Integer,
              card_dispute_id: String,
              cardholder_account_id: String,
              currency:
                Increase::Transaction::Source::CardDisputeProvisionalCredit::Currency::OrSymbol,
              event_type:
                Increase::Transaction::Source::CardDisputeProvisionalCredit::EventType::OrSymbol,
              provisional_credit_funding_account_id: String
            ).returns(T.attached_class)
          end
          def self.new(
            # The amount in the minor unit of the transaction's currency. For dollars, for
            # example, this is cents.
            amount:,
            # The identifier of the Card Dispute the provisional credit was given for.
            card_dispute_id:,
            # The identifier of the cardholder's Account. It is credited when the provisional
            # credit is provided, and debited when it is reversed.
            cardholder_account_id:,
            # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the provisional
            # credit's currency.
            currency:,
            # Whether the provisional credit was provided or reversed.
            event_type:,
            # The identifier of the provisional credit funding Account, the Account that funds
            # the provisional credit. It is debited when the provisional credit is provided,
            # and credited when it is reversed.
            provisional_credit_funding_account_id:
          )
          end

          sig do
            override.returns(
              {
                amount: Integer,
                card_dispute_id: String,
                cardholder_account_id: String,
                currency:
                  Increase::Transaction::Source::CardDisputeProvisionalCredit::Currency::TaggedSymbol,
                event_type:
                  Increase::Transaction::Source::CardDisputeProvisionalCredit::EventType::TaggedSymbol,
                provisional_credit_funding_account_id: String
              }
            )
          end
          def to_hash
          end

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the provisional
          # credit's currency.
          module Currency
            extend Increase::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Increase::Transaction::Source::CardDisputeProvisionalCredit::Currency
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            # US Dollar (USD)
            USD =
              T.let(
                :USD,
                Increase::Transaction::Source::CardDisputeProvisionalCredit::Currency::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::Transaction::Source::CardDisputeProvisionalCredit::Currency::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          # Whether the provisional credit was provided or reversed.
          module EventType
            extend Increase::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Increase::Transaction::Source::CardDisputeProvisionalCredit::EventType
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            # The provisional credit was provided to the cardholder.
            PROVIDED =
              T.let(
                :provided,
                Increase::Transaction::Source::CardDisputeProvisionalCredit::EventType::TaggedSymbol
              )

            # The provisional credit was reversed from the cardholder.
            REVERSED =
              T.let(
                :reversed,
                Increase::Transaction::Source::CardDisputeProvisionalCredit::EventType::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::Transaction::Source::CardDisputeProvisionalCredit::EventType::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class CardFinancial < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::Transaction::Source::CardFinancial,
                Increase::Internal::AnyHash
              )
            end

          # The Card Financial identifier.
          sig { returns(String) }
          attr_accessor :id

          # Whether this financial was approved by Increase, the card network through a
          # completion advice or through stand-in processing, or the user through a
          # real-time decision.
          sig do
            returns(
              Increase::Transaction::Source::CardFinancial::Actioner::TaggedSymbol
            )
          end
          attr_accessor :actioner

          # Additional amounts associated with the card authorization, such as ATM surcharge
          # fees. These are usually a subset of the `amount` field and are used to provide
          # more detailed information about the transaction.
          sig do
            returns(
              Increase::Transaction::Source::CardFinancial::AdditionalAmounts
            )
          end
          attr_reader :additional_amounts

          sig do
            params(
              additional_amounts:
                Increase::Transaction::Source::CardFinancial::AdditionalAmounts::OrHash
            ).void
          end
          attr_writer :additional_amounts

          # The amount in the minor unit of the transaction's currency. For dollars, for
          # example, this is cents.
          sig { returns(Integer) }
          attr_accessor :amount

          # The ID of the Card Payment this transaction belongs to.
          sig { returns(String) }
          attr_accessor :card_payment_id

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
          # transaction's currency.
          sig do
            returns(
              Increase::Transaction::Source::CardFinancial::Currency::TaggedSymbol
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
              Increase::Transaction::Source::CardFinancial::Direction::TaggedSymbol
            )
          end
          attr_accessor :direction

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
              Increase::Transaction::Source::CardFinancial::NetworkDetails
            )
          end
          attr_reader :network_details

          sig do
            params(
              network_details:
                Increase::Transaction::Source::CardFinancial::NetworkDetails::OrHash
            ).void
          end
          attr_writer :network_details

          # Network-specific identifiers for a specific request or transaction.
          sig do
            returns(
              Increase::Transaction::Source::CardFinancial::NetworkIdentifiers
            )
          end
          attr_reader :network_identifiers

          sig do
            params(
              network_identifiers:
                Increase::Transaction::Source::CardFinancial::NetworkIdentifiers::OrHash
            ).void
          end
          attr_writer :network_identifiers

          # The risk score generated by the card network. For Visa this is the Visa Advanced
          # Authorization risk score, from 0 to 99, where 99 is the riskiest. For Pulse the
          # score is from 0 to 999, where 999 is the riskiest.
          sig { returns(T.nilable(Integer)) }
          attr_accessor :network_risk_score

          # If the authorization was made in-person with a physical card, the Physical Card
          # that was used.
          sig { returns(T.nilable(String)) }
          attr_accessor :physical_card_id

          # The amount in the minor unit of the transaction's presentment currency.
          sig { returns(Integer) }
          attr_accessor :presentment_amount

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
          # transaction's presentment currency.
          sig { returns(String) }
          attr_accessor :presentment_currency

          # The processing category describes the intent behind the financial, such as
          # whether it was used for bill payments or an automatic fuel dispenser.
          sig do
            returns(
              Increase::Transaction::Source::CardFinancial::ProcessingCategory::TaggedSymbol
            )
          end
          attr_accessor :processing_category

          # The identifier of the Real-Time Decision sent to approve or decline this
          # transaction.
          sig { returns(T.nilable(String)) }
          attr_accessor :real_time_decision_id

          # The scheme fees associated with this card financial.
          sig do
            returns(
              T::Array[Increase::Transaction::Source::CardFinancial::SchemeFee]
            )
          end
          attr_accessor :scheme_fees

          # The terminal identifier (commonly abbreviated as TID) of the terminal the card
          # is transacting with.
          sig { returns(T.nilable(String)) }
          attr_accessor :terminal_id

          # The identifier of the Transaction associated with this Transaction.
          sig { returns(String) }
          attr_accessor :transaction_id

          # A constant representing the object's type. For this resource it will always be
          # `card_financial`.
          sig do
            returns(
              Increase::Transaction::Source::CardFinancial::Type::TaggedSymbol
            )
          end
          attr_accessor :type

          # Fields related to verification of cardholder-provided values.
          sig do
            returns(Increase::Transaction::Source::CardFinancial::Verification)
          end
          attr_reader :verification

          sig do
            params(
              verification:
                Increase::Transaction::Source::CardFinancial::Verification::OrHash
            ).void
          end
          attr_writer :verification

          # A Card Financial object. This field will be present in the JSON response if and
          # only if `category` is equal to `card_financial`. Card Financials are card
          # transactions that have cleared and settled. Unlike a Card Settlement, which
          # clears a previous authorization, a Card Financial is usually authorized and
          # cleared in a single message. On single-message networks, an acquirer can instead
          # send an authorization followed by a non-declinable advice to complete it. In
          # that case, the Card Financial has an `actioner` of `network` and completes the
          # earlier Card Authorization on the same Card Payment.
          sig do
            params(
              id: String,
              actioner:
                Increase::Transaction::Source::CardFinancial::Actioner::OrSymbol,
              additional_amounts:
                Increase::Transaction::Source::CardFinancial::AdditionalAmounts::OrHash,
              amount: Integer,
              card_payment_id: String,
              currency:
                Increase::Transaction::Source::CardFinancial::Currency::OrSymbol,
              digital_wallet_token_id: T.nilable(String),
              direction:
                Increase::Transaction::Source::CardFinancial::Direction::OrSymbol,
              merchant_acceptor_id: String,
              merchant_category_code: String,
              merchant_city: T.nilable(String),
              merchant_country: String,
              merchant_descriptor: String,
              merchant_postal_code: T.nilable(String),
              merchant_state: T.nilable(String),
              network_details:
                Increase::Transaction::Source::CardFinancial::NetworkDetails::OrHash,
              network_identifiers:
                Increase::Transaction::Source::CardFinancial::NetworkIdentifiers::OrHash,
              network_risk_score: T.nilable(Integer),
              physical_card_id: T.nilable(String),
              presentment_amount: Integer,
              presentment_currency: String,
              processing_category:
                Increase::Transaction::Source::CardFinancial::ProcessingCategory::OrSymbol,
              real_time_decision_id: T.nilable(String),
              scheme_fees:
                T::Array[
                  Increase::Transaction::Source::CardFinancial::SchemeFee::OrHash
                ],
              terminal_id: T.nilable(String),
              transaction_id: String,
              type:
                Increase::Transaction::Source::CardFinancial::Type::OrSymbol,
              verification:
                Increase::Transaction::Source::CardFinancial::Verification::OrHash
            ).returns(T.attached_class)
          end
          def self.new(
            # The Card Financial identifier.
            id:,
            # Whether this financial was approved by Increase, the card network through a
            # completion advice or through stand-in processing, or the user through a
            # real-time decision.
            actioner:,
            # Additional amounts associated with the card authorization, such as ATM surcharge
            # fees. These are usually a subset of the `amount` field and are used to provide
            # more detailed information about the transaction.
            additional_amounts:,
            # The amount in the minor unit of the transaction's currency. For dollars, for
            # example, this is cents.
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
            # If the authorization was made in-person with a physical card, the Physical Card
            # that was used.
            physical_card_id:,
            # The amount in the minor unit of the transaction's presentment currency.
            presentment_amount:,
            # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
            # transaction's presentment currency.
            presentment_currency:,
            # The processing category describes the intent behind the financial, such as
            # whether it was used for bill payments or an automatic fuel dispenser.
            processing_category:,
            # The identifier of the Real-Time Decision sent to approve or decline this
            # transaction.
            real_time_decision_id:,
            # The scheme fees associated with this card financial.
            scheme_fees:,
            # The terminal identifier (commonly abbreviated as TID) of the terminal the card
            # is transacting with.
            terminal_id:,
            # The identifier of the Transaction associated with this Transaction.
            transaction_id:,
            # A constant representing the object's type. For this resource it will always be
            # `card_financial`.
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
                  Increase::Transaction::Source::CardFinancial::Actioner::TaggedSymbol,
                additional_amounts:
                  Increase::Transaction::Source::CardFinancial::AdditionalAmounts,
                amount: Integer,
                card_payment_id: String,
                currency:
                  Increase::Transaction::Source::CardFinancial::Currency::TaggedSymbol,
                digital_wallet_token_id: T.nilable(String),
                direction:
                  Increase::Transaction::Source::CardFinancial::Direction::TaggedSymbol,
                merchant_acceptor_id: String,
                merchant_category_code: String,
                merchant_city: T.nilable(String),
                merchant_country: String,
                merchant_descriptor: String,
                merchant_postal_code: T.nilable(String),
                merchant_state: T.nilable(String),
                network_details:
                  Increase::Transaction::Source::CardFinancial::NetworkDetails,
                network_identifiers:
                  Increase::Transaction::Source::CardFinancial::NetworkIdentifiers,
                network_risk_score: T.nilable(Integer),
                physical_card_id: T.nilable(String),
                presentment_amount: Integer,
                presentment_currency: String,
                processing_category:
                  Increase::Transaction::Source::CardFinancial::ProcessingCategory::TaggedSymbol,
                real_time_decision_id: T.nilable(String),
                scheme_fees:
                  T::Array[
                    Increase::Transaction::Source::CardFinancial::SchemeFee
                  ],
                terminal_id: T.nilable(String),
                transaction_id: String,
                type:
                  Increase::Transaction::Source::CardFinancial::Type::TaggedSymbol,
                verification:
                  Increase::Transaction::Source::CardFinancial::Verification
              }
            )
          end
          def to_hash
          end

          # Whether this financial was approved by Increase, the card network through a
          # completion advice or through stand-in processing, or the user through a
          # real-time decision.
          module Actioner
            extend Increase::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Increase::Transaction::Source::CardFinancial::Actioner
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            # This object was actioned by the user through a real-time decision.
            USER =
              T.let(
                :user,
                Increase::Transaction::Source::CardFinancial::Actioner::TaggedSymbol
              )

            # This object was actioned by Increase without user intervention.
            INCREASE =
              T.let(
                :increase,
                Increase::Transaction::Source::CardFinancial::Actioner::TaggedSymbol
              )

            # This object was actioned by the network, through stand-in processing.
            NETWORK =
              T.let(
                :network,
                Increase::Transaction::Source::CardFinancial::Actioner::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::Transaction::Source::CardFinancial::Actioner::TaggedSymbol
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
                  Increase::Transaction::Source::CardFinancial::AdditionalAmounts,
                  Increase::Internal::AnyHash
                )
              end

            # The part of this transaction amount that was for clinic-related services.
            sig do
              returns(
                T.nilable(
                  Increase::Transaction::Source::CardFinancial::AdditionalAmounts::Clinic
                )
              )
            end
            attr_reader :clinic

            sig do
              params(
                clinic:
                  T.nilable(
                    Increase::Transaction::Source::CardFinancial::AdditionalAmounts::Clinic::OrHash
                  )
              ).void
            end
            attr_writer :clinic

            # The part of this transaction amount that was for dental-related services.
            sig do
              returns(
                T.nilable(
                  Increase::Transaction::Source::CardFinancial::AdditionalAmounts::Dental
                )
              )
            end
            attr_reader :dental

            sig do
              params(
                dental:
                  T.nilable(
                    Increase::Transaction::Source::CardFinancial::AdditionalAmounts::Dental::OrHash
                  )
              ).void
            end
            attr_writer :dental

            # The original pre-authorized amount.
            sig do
              returns(
                T.nilable(
                  Increase::Transaction::Source::CardFinancial::AdditionalAmounts::Original
                )
              )
            end
            attr_reader :original

            sig do
              params(
                original:
                  T.nilable(
                    Increase::Transaction::Source::CardFinancial::AdditionalAmounts::Original::OrHash
                  )
              ).void
            end
            attr_writer :original

            # The part of this transaction amount that was for healthcare prescriptions.
            sig do
              returns(
                T.nilable(
                  Increase::Transaction::Source::CardFinancial::AdditionalAmounts::Prescription
                )
              )
            end
            attr_reader :prescription

            sig do
              params(
                prescription:
                  T.nilable(
                    Increase::Transaction::Source::CardFinancial::AdditionalAmounts::Prescription::OrHash
                  )
              ).void
            end
            attr_writer :prescription

            # The surcharge amount charged for this transaction by the merchant.
            sig do
              returns(
                T.nilable(
                  Increase::Transaction::Source::CardFinancial::AdditionalAmounts::Surcharge
                )
              )
            end
            attr_reader :surcharge

            sig do
              params(
                surcharge:
                  T.nilable(
                    Increase::Transaction::Source::CardFinancial::AdditionalAmounts::Surcharge::OrHash
                  )
              ).void
            end
            attr_writer :surcharge

            # The total amount of a series of incremental authorizations, optionally provided.
            sig do
              returns(
                T.nilable(
                  Increase::Transaction::Source::CardFinancial::AdditionalAmounts::TotalCumulative
                )
              )
            end
            attr_reader :total_cumulative

            sig do
              params(
                total_cumulative:
                  T.nilable(
                    Increase::Transaction::Source::CardFinancial::AdditionalAmounts::TotalCumulative::OrHash
                  )
              ).void
            end
            attr_writer :total_cumulative

            # The total amount of healthcare-related additional amounts.
            sig do
              returns(
                T.nilable(
                  Increase::Transaction::Source::CardFinancial::AdditionalAmounts::TotalHealthcare
                )
              )
            end
            attr_reader :total_healthcare

            sig do
              params(
                total_healthcare:
                  T.nilable(
                    Increase::Transaction::Source::CardFinancial::AdditionalAmounts::TotalHealthcare::OrHash
                  )
              ).void
            end
            attr_writer :total_healthcare

            # The part of this transaction amount that was for transit-related services.
            sig do
              returns(
                T.nilable(
                  Increase::Transaction::Source::CardFinancial::AdditionalAmounts::Transit
                )
              )
            end
            attr_reader :transit

            sig do
              params(
                transit:
                  T.nilable(
                    Increase::Transaction::Source::CardFinancial::AdditionalAmounts::Transit::OrHash
                  )
              ).void
            end
            attr_writer :transit

            # An unknown additional amount.
            sig do
              returns(
                T.nilable(
                  Increase::Transaction::Source::CardFinancial::AdditionalAmounts::Unknown
                )
              )
            end
            attr_reader :unknown

            sig do
              params(
                unknown:
                  T.nilable(
                    Increase::Transaction::Source::CardFinancial::AdditionalAmounts::Unknown::OrHash
                  )
              ).void
            end
            attr_writer :unknown

            # The part of this transaction amount that was for vision-related services.
            sig do
              returns(
                T.nilable(
                  Increase::Transaction::Source::CardFinancial::AdditionalAmounts::Vision
                )
              )
            end
            attr_reader :vision

            sig do
              params(
                vision:
                  T.nilable(
                    Increase::Transaction::Source::CardFinancial::AdditionalAmounts::Vision::OrHash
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
                    Increase::Transaction::Source::CardFinancial::AdditionalAmounts::Clinic::OrHash
                  ),
                dental:
                  T.nilable(
                    Increase::Transaction::Source::CardFinancial::AdditionalAmounts::Dental::OrHash
                  ),
                original:
                  T.nilable(
                    Increase::Transaction::Source::CardFinancial::AdditionalAmounts::Original::OrHash
                  ),
                prescription:
                  T.nilable(
                    Increase::Transaction::Source::CardFinancial::AdditionalAmounts::Prescription::OrHash
                  ),
                surcharge:
                  T.nilable(
                    Increase::Transaction::Source::CardFinancial::AdditionalAmounts::Surcharge::OrHash
                  ),
                total_cumulative:
                  T.nilable(
                    Increase::Transaction::Source::CardFinancial::AdditionalAmounts::TotalCumulative::OrHash
                  ),
                total_healthcare:
                  T.nilable(
                    Increase::Transaction::Source::CardFinancial::AdditionalAmounts::TotalHealthcare::OrHash
                  ),
                transit:
                  T.nilable(
                    Increase::Transaction::Source::CardFinancial::AdditionalAmounts::Transit::OrHash
                  ),
                unknown:
                  T.nilable(
                    Increase::Transaction::Source::CardFinancial::AdditionalAmounts::Unknown::OrHash
                  ),
                vision:
                  T.nilable(
                    Increase::Transaction::Source::CardFinancial::AdditionalAmounts::Vision::OrHash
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
                      Increase::Transaction::Source::CardFinancial::AdditionalAmounts::Clinic
                    ),
                  dental:
                    T.nilable(
                      Increase::Transaction::Source::CardFinancial::AdditionalAmounts::Dental
                    ),
                  original:
                    T.nilable(
                      Increase::Transaction::Source::CardFinancial::AdditionalAmounts::Original
                    ),
                  prescription:
                    T.nilable(
                      Increase::Transaction::Source::CardFinancial::AdditionalAmounts::Prescription
                    ),
                  surcharge:
                    T.nilable(
                      Increase::Transaction::Source::CardFinancial::AdditionalAmounts::Surcharge
                    ),
                  total_cumulative:
                    T.nilable(
                      Increase::Transaction::Source::CardFinancial::AdditionalAmounts::TotalCumulative
                    ),
                  total_healthcare:
                    T.nilable(
                      Increase::Transaction::Source::CardFinancial::AdditionalAmounts::TotalHealthcare
                    ),
                  transit:
                    T.nilable(
                      Increase::Transaction::Source::CardFinancial::AdditionalAmounts::Transit
                    ),
                  unknown:
                    T.nilable(
                      Increase::Transaction::Source::CardFinancial::AdditionalAmounts::Unknown
                    ),
                  vision:
                    T.nilable(
                      Increase::Transaction::Source::CardFinancial::AdditionalAmounts::Vision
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
                    Increase::Transaction::Source::CardFinancial::AdditionalAmounts::Clinic,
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
                    Increase::Transaction::Source::CardFinancial::AdditionalAmounts::Dental,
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
                    Increase::Transaction::Source::CardFinancial::AdditionalAmounts::Original,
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
                    Increase::Transaction::Source::CardFinancial::AdditionalAmounts::Prescription,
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
                    Increase::Transaction::Source::CardFinancial::AdditionalAmounts::Surcharge,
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
                    Increase::Transaction::Source::CardFinancial::AdditionalAmounts::TotalCumulative,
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
                    Increase::Transaction::Source::CardFinancial::AdditionalAmounts::TotalHealthcare,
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
                    Increase::Transaction::Source::CardFinancial::AdditionalAmounts::Transit,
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
                    Increase::Transaction::Source::CardFinancial::AdditionalAmounts::Unknown,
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
                    Increase::Transaction::Source::CardFinancial::AdditionalAmounts::Vision,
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
                  Increase::Transaction::Source::CardFinancial::Currency
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            # US Dollar (USD)
            USD =
              T.let(
                :USD,
                Increase::Transaction::Source::CardFinancial::Currency::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::Transaction::Source::CardFinancial::Currency::TaggedSymbol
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
                  Increase::Transaction::Source::CardFinancial::Direction
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            # A regular card authorization where funds are debited from the cardholder.
            SETTLEMENT =
              T.let(
                :settlement,
                Increase::Transaction::Source::CardFinancial::Direction::TaggedSymbol
              )

            # A refund card authorization, sometimes referred to as a credit voucher authorization, where funds are credited to the cardholder.
            REFUND =
              T.let(
                :refund,
                Increase::Transaction::Source::CardFinancial::Direction::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::Transaction::Source::CardFinancial::Direction::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          class NetworkDetails < Increase::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Increase::Transaction::Source::CardFinancial::NetworkDetails,
                  Increase::Internal::AnyHash
                )
              end

            # The payment network used to process this card authorization.
            sig do
              returns(
                Increase::Transaction::Source::CardFinancial::NetworkDetails::Category::TaggedSymbol
              )
            end
            attr_accessor :category

            # Fields specific to the `pulse` network.
            sig do
              returns(
                T.nilable(
                  Increase::Transaction::Source::CardFinancial::NetworkDetails::Pulse
                )
              )
            end
            attr_reader :pulse

            sig do
              params(
                pulse:
                  T.nilable(
                    Increase::Transaction::Source::CardFinancial::NetworkDetails::Pulse::OrHash
                  )
              ).void
            end
            attr_writer :pulse

            # Fields specific to the `visa` network.
            sig do
              returns(
                T.nilable(
                  Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa
                )
              )
            end
            attr_reader :visa

            sig do
              params(
                visa:
                  T.nilable(
                    Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::OrHash
                  )
              ).void
            end
            attr_writer :visa

            # Fields specific to the `network`.
            sig do
              params(
                category:
                  Increase::Transaction::Source::CardFinancial::NetworkDetails::Category::OrSymbol,
                pulse:
                  T.nilable(
                    Increase::Transaction::Source::CardFinancial::NetworkDetails::Pulse::OrHash
                  ),
                visa:
                  T.nilable(
                    Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::OrHash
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
                    Increase::Transaction::Source::CardFinancial::NetworkDetails::Category::TaggedSymbol,
                  pulse:
                    T.nilable(
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Pulse
                    ),
                  visa:
                    T.nilable(
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa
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
                    Increase::Transaction::Source::CardFinancial::NetworkDetails::Category
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              # Visa
              VISA =
                T.let(
                  :visa,
                  Increase::Transaction::Source::CardFinancial::NetworkDetails::Category::TaggedSymbol
                )

              # Pulse
              PULSE =
                T.let(
                  :pulse,
                  Increase::Transaction::Source::CardFinancial::NetworkDetails::Category::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Increase::Transaction::Source::CardFinancial::NetworkDetails::Category::TaggedSymbol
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
                    Increase::Transaction::Source::CardFinancial::NetworkDetails::Pulse,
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
                    Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa,
                    Increase::Internal::AnyHash
                  )
                end

              # For electronic commerce transactions, this identifies the level of security used
              # in obtaining the customer's payment credential. For mail or telephone order
              # transactions, identifies the type of mail or telephone order.
              sig do
                returns(
                  T.nilable(
                    Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::ElectronicCommerceIndicator::TaggedSymbol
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
                    Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet
                  )
                )
              end
              attr_reader :fleet

              sig do
                params(
                  fleet:
                    T.nilable(
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::OrHash
                    )
                ).void
              end
              attr_writer :fleet

              # The method used to enter the cardholder's primary account number and card
              # expiration date.
              sig do
                returns(
                  T.nilable(
                    Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::PointOfServiceEntryMode::TaggedSymbol
                  )
                )
              end
              attr_accessor :point_of_service_entry_mode

              # Only present when `actioner: network`. Describes why a card authorization was
              # approved or declined by Visa through stand-in processing.
              sig do
                returns(
                  T.nilable(
                    Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::StandInProcessingReason::TaggedSymbol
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
                    Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::TerminalEntryCapability::TaggedSymbol
                  )
                )
              end
              attr_accessor :terminal_entry_capability

              # Fields specific to the `visa` network.
              sig do
                params(
                  electronic_commerce_indicator:
                    T.nilable(
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::ElectronicCommerceIndicator::OrSymbol
                    ),
                  fleet:
                    T.nilable(
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::OrHash
                    ),
                  point_of_service_entry_mode:
                    T.nilable(
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::PointOfServiceEntryMode::OrSymbol
                    ),
                  stand_in_processing_reason:
                    T.nilable(
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::StandInProcessingReason::OrSymbol
                    ),
                  terminal_entry_capability:
                    T.nilable(
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::TerminalEntryCapability::OrSymbol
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
                        Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::ElectronicCommerceIndicator::TaggedSymbol
                      ),
                    fleet:
                      T.nilable(
                        Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet
                      ),
                    point_of_service_entry_mode:
                      T.nilable(
                        Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::PointOfServiceEntryMode::TaggedSymbol
                      ),
                    stand_in_processing_reason:
                      T.nilable(
                        Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::StandInProcessingReason::TaggedSymbol
                      ),
                    terminal_entry_capability:
                      T.nilable(
                        Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::TerminalEntryCapability::TaggedSymbol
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
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::ElectronicCommerceIndicator
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                # Single transaction of a mail/phone order: Use to indicate that the transaction is a mail/phone order purchase, not a recurring transaction or installment payment. For domestic transactions in the US region, this value may also indicate one bill payment transaction in the card-present or card-absent environments.
                MAIL_PHONE_ORDER =
                  T.let(
                    :mail_phone_order,
                    Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::ElectronicCommerceIndicator::TaggedSymbol
                  )

                # Recurring transaction: Payment indicator used to indicate a recurring transaction that originates from an acquirer in the US region.
                RECURRING =
                  T.let(
                    :recurring,
                    Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::ElectronicCommerceIndicator::TaggedSymbol
                  )

                # Installment payment: Payment indicator used to indicate one purchase of goods or services that is billed to the account in multiple charges over a period of time agreed upon by the cardholder and merchant from transactions that originate from an acquirer in the US region.
                INSTALLMENT =
                  T.let(
                    :installment,
                    Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::ElectronicCommerceIndicator::TaggedSymbol
                  )

                # Unknown classification: other mail order: Use to indicate that the type of mail/telephone order is unknown.
                UNKNOWN_MAIL_PHONE_ORDER =
                  T.let(
                    :unknown_mail_phone_order,
                    Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::ElectronicCommerceIndicator::TaggedSymbol
                  )

                # Secure electronic commerce transaction: Use to indicate that the electronic commerce transaction has been authenticated using e.g., 3-D Secure
                SECURE_ELECTRONIC_COMMERCE =
                  T.let(
                    :secure_electronic_commerce,
                    Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::ElectronicCommerceIndicator::TaggedSymbol
                  )

                # Non-authenticated security transaction at a 3-D Secure-capable merchant, and merchant attempted to authenticate the cardholder using 3-D Secure: Use to identify an electronic commerce transaction where the merchant attempted to authenticate the cardholder using 3-D Secure, but was unable to complete the authentication because the issuer or cardholder does not participate in the 3-D Secure program.
                NON_AUTHENTICATED_SECURITY_TRANSACTION_AT_3DS_CAPABLE_MERCHANT =
                  T.let(
                    :non_authenticated_security_transaction_at_3ds_capable_merchant,
                    Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::ElectronicCommerceIndicator::TaggedSymbol
                  )

                # Non-authenticated security transaction: Use to identify an electronic commerce transaction that uses data encryption for security however, cardholder authentication is not performed using 3-D Secure.
                NON_AUTHENTICATED_SECURITY_TRANSACTION =
                  T.let(
                    :non_authenticated_security_transaction,
                    Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::ElectronicCommerceIndicator::TaggedSymbol
                  )

                # Non-secure transaction: Use to identify an electronic commerce transaction that has no data protection.
                NON_SECURE_TRANSACTION =
                  T.let(
                    :non_secure_transaction,
                    Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::ElectronicCommerceIndicator::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::ElectronicCommerceIndicator::TaggedSymbol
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
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet,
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
                        Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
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
                          Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::OrSymbol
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
                            Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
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
                        Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode
                      )
                    end
                  OrSymbol = T.type_alias { T.any(Symbol, String) }

                  # Motor oil
                  MOTOR_OIL =
                    T.let(
                      :motor_oil,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Oil change
                  OIL_CHANGE =
                    T.let(
                      :oil_change,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Engine service
                  ENGINE_SERVICE =
                    T.let(
                      :engine_service,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Transmission service
                  TRANSMISSION_SERVICE =
                    T.let(
                      :transmission_service,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Brake service
                  BRAKE_SERVICE =
                    T.let(
                      :brake_service,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Repairs
                  REPAIRS =
                    T.let(
                      :repairs,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Tires, batteries, and accessories
                  TIRES_BATTERIES_AND_ACCESSORIES =
                    T.let(
                      :tires_batteries_and_accessories,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Tires
                  TIRES =
                    T.let(
                      :tires,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Batteries
                  BATTERIES =
                    T.let(
                      :batteries,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Vehicle accessories
                  VEHICLE_ACCESSORIES =
                    T.let(
                      :vehicle_accessories,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Vehicle glass
                  VEHICLE_GLASS =
                    T.let(
                      :vehicle_glass,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Car wash
                  CAR_WASH =
                    T.let(
                      :car_wash,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # De-icing
                  DE_ICING =
                    T.let(
                      :de_icing,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Auxiliary power unit or aircraft jump seat
                  AUXILIARY_POWER_UNIT_OR_AIRCRAFT_JUMP_SEAT =
                    T.let(
                      :auxiliary_power_unit_or_aircraft_jump_seat,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Hangar fee
                  HANGAR_FEE =
                    T.let(
                      :hangar_fee,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Landing fee
                  LANDING_FEE =
                    T.let(
                      :landing_fee,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Ramp fees
                  RAMP_FEES =
                    T.let(
                      :ramp_fees,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Call out fee
                  CALL_OUT_FEE =
                    T.let(
                      :call_out_fee,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Aircraft rental
                  AIRCRAFT_RENTAL =
                    T.let(
                      :aircraft_rental,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Instruction fee
                  INSTRUCTION_FEE =
                    T.let(
                      :instruction_fee,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Miscellaneous aviation products and services
                  MISCELLANEOUS_AVIATION_PRODUCTS_SERVICES =
                    T.let(
                      :miscellaneous_aviation_products_services,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Flight planning fees
                  FLIGHT_PLANNING_FEES =
                    T.let(
                      :flight_planning_fees,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Weather fees
                  WEATHER_FEES =
                    T.let(
                      :weather_fees,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Charter fee
                  CHARTER_FEE =
                    T.let(
                      :charter_fee,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Aircraft ground hauling
                  AIRCRAFT_GROUND_HAULING =
                    T.let(
                      :aircraft_ground_hauling,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Communication fee
                  COMMUNICATION_FEE =
                    T.let(
                      :communication_fee,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Aircraft cleaning
                  AIRCRAFT_CLEANING =
                    T.let(
                      :aircraft_cleaning,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Cargo handling
                  CARGO_HANDLING =
                    T.let(
                      :cargo_handling,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Aircraft accessories
                  AIRCRAFT_ACCESSORIES =
                    T.let(
                      :aircraft_accessories,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Avionics
                  AVIONICS =
                    T.let(
                      :avionics,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Aircraft maintenance
                  AIRCRAFT_MAINTENANCE =
                    T.let(
                      :aircraft_maintenance,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Aircraft fuel additive
                  AIRCRAFT_FUEL_ADDITIVE =
                    T.let(
                      :aircraft_fuel_additive,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Catering
                  CATERING =
                    T.let(
                      :catering,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # General health and beauty care
                  GENERAL_HEALTH_BEAUTY_CARE =
                    T.let(
                      :general_health_beauty_care,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # General grocery
                  GENERAL_GROCERY =
                    T.let(
                      :general_grocery,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Soda
                  SODA =
                    T.let(
                      :soda,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Alcoholic beer
                  BEER_ALCOHOLIC =
                    T.let(
                      :beer_alcoholic,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # General dairy
                  GENERAL_DAIRY =
                    T.let(
                      :general_dairy,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Miscellaneous
                  MISCELLANEOUS =
                    T.let(
                      :miscellaneous,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Sales tax
                  SALES_TAX =
                    T.let(
                      :sales_tax,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Storage
                  STORAGE =
                    T.let(
                      :storage,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Aircraft ground power unit
                  AIRCRAFT_GROUND_POWER_UNIT =
                    T.let(
                      :aircraft_ground_power_unit,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Aircraft labor
                  AIRCRAFT_LABOR =
                    T.let(
                      :aircraft_labor,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Aircraft work order
                  AIRCRAFT_WORK_ORDER =
                    T.let(
                      :aircraft_work_order,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Aircraft service
                  AIRCRAFT_SERVICE =
                    T.let(
                      :aircraft_service,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Transportation
                  TRANSPORTATION =
                    T.let(
                      :transportation,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Flight plans and weather brief
                  FLIGHT_PLANS_WEATHER_BRIEF =
                    T.let(
                      :flight_plans_weather_brief,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Pilot supplies
                  PILOT_SUPPLIES =
                    T.let(
                      :pilot_supplies,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Aircraft parking fees
                  AIRCRAFT_PARKING_FEES =
                    T.let(
                      :aircraft_parking_fees,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Aircraft tie down fees
                  AIRCRAFT_TIE_DOWN_FEES =
                    T.let(
                      :aircraft_tie_down_fees,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Aircraft sanitation fees
                  AIRCRAFT_SANITATION_FEES =
                    T.let(
                      :aircraft_sanitation_fees,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Aircraft parts
                  AIRCRAFT_PARTS =
                    T.let(
                      :aircraft_parts,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Oxygen
                  OXYGEN =
                    T.let(
                      :oxygen,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # De-fuel
                  DE_FUEL =
                    T.let(
                      :de_fuel,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Re-service
                  RE_SERVICE =
                    T.let(
                      :re_service,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Static dissipater additive
                  STATIC_DISSIPATER_ADDITIVE =
                    T.let(
                      :static_dissipater_additive,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Corrosion inhibitor
                  CORROSION_INHIBITOR =
                    T.let(
                      :corrosion_inhibitor,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Airport fees
                  AIRPORT_FEES =
                    T.let(
                      :airport_fees,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Overtime fees
                  OVERTIME_FEES =
                    T.let(
                      :overtime_fees,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # IT bladder
                  IT_BLADDER =
                    T.let(
                      :it_bladder,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Ground equipment service fees
                  GROUND_EQUIPMENT_SERVICE_FEES =
                    T.let(
                      :ground_equipment_service_fees,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Secure fees
                  SECURE_FEES =
                    T.let(
                      :secure_fees,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Flow fee
                  FLOW_FEE =
                    T.let(
                      :flow_fee,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # General automotive merchandise
                  GENERAL_AUTOMOTIVE_MERCHANDISE =
                    T.let(
                      :general_automotive_merchandise,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Oil filter
                  OIL_FILTER =
                    T.let(
                      :oil_filter,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Work order
                  WORK_ORDER =
                    T.let(
                      :work_order,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Antifreeze
                  ANTI_FREEZE =
                    T.let(
                      :anti_freeze,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Washer fluid
                  WASHER_FLUID =
                    T.let(
                      :washer_fluid,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Brake fluid
                  BRAKE_FLUID =
                    T.let(
                      :brake_fluid,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Federal excise tax on tires
                  FEDERAL_EXCISE_TAX_TIRES =
                    T.let(
                      :federal_excise_tax_tires,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Tire rotation
                  TIRE_ROTATION =
                    T.let(
                      :tire_rotation,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Lube
                  LUBE =
                    T.let(
                      :lube,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Inspection
                  INSPECTION =
                    T.let(
                      :inspection,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Labor
                  LABOR =
                    T.let(
                      :labor,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Towing
                  TOWING =
                    T.let(
                      :towing,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Road service
                  ROAD_SERVICE =
                    T.let(
                      :road_service,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Vehicle parts
                  VEHICLE_PARTS =
                    T.let(
                      :vehicle_parts,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Preventative maintenance
                  PREVENTATIVE_MAINTENANCE =
                    T.let(
                      :preventative_maintenance,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Air conditioning service
                  AIR_CONDITIONING_SERVICE =
                    T.let(
                      :air_conditioning_service,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Exhaust service
                  EXHAUST_SERVICE =
                    T.let(
                      :exhaust_service,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Body work
                  BODY_WORK =
                    T.let(
                      :body_work,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Synthetic oil
                  SYNTHETIC_OIL =
                    T.let(
                      :synthetic_oil,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Lamps
                  LAMPS =
                    T.let(
                      :lamps,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Wipers
                  WIPERS =
                    T.let(
                      :wipers,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Hoses
                  HOSES =
                    T.let(
                      :hoses,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Tire-related services, such as wheel balancing and valve stems
                  TIRE_RELATED_WHEEL_BALANCE_VALVE_STEM =
                    T.let(
                      :tire_related_wheel_balance_valve_stem,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Service package
                  SERVICE_PACKAGE =
                    T.let(
                      :service_package,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Vehicle parking
                  VEHICLE_PARKING =
                    T.let(
                      :vehicle_parking,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Truck tank cleaning
                  TRUCK_TANK_CLEANING =
                    T.let(
                      :truck_tank_cleaning,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Other lubricants
                  OTHER_LUBRICANTS =
                    T.let(
                      :other_lubricants,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Injected vehicle fuel additives or treatment
                  VEHICLE_FUEL_ADDITIVES_TREATMENT_INJECTED =
                    T.let(
                      :vehicle_fuel_additives_treatment_injected,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Vehicle rental
                  VEHICLE_RENTAL =
                    T.let(
                      :vehicle_rental,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Air filter
                  AIR_FILTER =
                    T.let(
                      :air_filter,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Vehicle preparation
                  VEHICLE_PREPARATION =
                    T.let(
                      :vehicle_preparation,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Fuel system
                  FUEL_SYSTEM =
                    T.let(
                      :fuel_system,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Miscellaneous vehicle products and services
                  MISCELLANEOUS_VEHICLE_PRODUCTS_SERVICES =
                    T.let(
                      :miscellaneous_vehicle_products_services,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # General dispensed beverage
                  GENERAL_DISPENSED_BEVERAGE =
                    T.let(
                      :general_dispensed_beverage,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Hot dispensed beverages
                  HOT_DISPENSED_BEVERAGES =
                    T.let(
                      :hot_dispensed_beverages,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Cold dispensed beverages
                  COLD_DISPENSED_BEVERAGES =
                    T.let(
                      :cold_dispensed_beverages,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Frozen dispensed beverages
                  FROZEN_DISPENSED_BEVERAGES =
                    T.let(
                      :frozen_dispensed_beverages,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Other dispensed beverages
                  OTHER_DISPENSED_BEVERAGES =
                    T.let(
                      :other_dispensed_beverages,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # General snacks
                  GENERAL_SNACKS =
                    T.let(
                      :general_snacks,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Salty snacks
                  SALTY_SNACKS =
                    T.let(
                      :salty_snacks,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Alternative snacks
                  ALTERNATIVE_SNACKS =
                    T.let(
                      :alternative_snacks,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Packaged sweet snacks
                  SWEET_SNACKS_PACKAGED =
                    T.let(
                      :sweet_snacks_packaged,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # General candy
                  GENERAL_CANDY =
                    T.let(
                      :general_candy,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Fluid milk products
                  FLUID_MILK_PRODUCTS =
                    T.let(
                      :fluid_milk_products,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Packaged ice cream and novelties
                  PACKAGED_ICE_CREAM_NOVELTIES =
                    T.let(
                      :packaged_ice_cream_novelties,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Other dairy
                  OTHER_DAIRY =
                    T.let(
                      :other_dairy,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Edible groceries
                  GROCERIES_EDIBLE =
                    T.let(
                      :groceries_edible,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Non-edible groceries
                  GROCERIES_NON_EDIBLE =
                    T.let(
                      :groceries_non_edible,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Perishable groceries
                  GROCERIES_PERISHABLE =
                    T.let(
                      :groceries_perishable,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Packaged bread
                  BREAD_PACKAGED =
                    T.let(
                      :bread_packaged,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Frozen foods
                  FROZEN_FOODS =
                    T.let(
                      :frozen_foods,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # General alcohol
                  GENERAL_ALCOHOL =
                    T.let(
                      :general_alcohol,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Non-alcoholic beer
                  BEER_NON_ALCOHOLIC =
                    T.let(
                      :beer_non_alcoholic,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Wine
                  WINE =
                    T.let(
                      :wine,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Liquor
                  LIQUOR =
                    T.let(
                      :liquor,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # General deli
                  GENERAL_DELI =
                    T.let(
                      :general_deli,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Packaged sandwiches and deli products
                  PACKAGED_SANDWICHES_DELI_PRODUCTS =
                    T.let(
                      :packaged_sandwiches_deli_products,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Prepared foods
                  PREPARED_FOODS =
                    T.let(
                      :prepared_foods,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Deli items
                  DELI_ITEMS =
                    T.let(
                      :deli_items,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # General food service
                  GENERAL_FOODSERVICE =
                    T.let(
                      :general_foodservice,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # General lottery
                  GENERAL_LOTTERY =
                    T.let(
                      :general_lottery,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Instant lottery
                  LOTTERY_INSTANT =
                    T.let(
                      :lottery_instant,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Online lottery
                  LOTTERY_ONLINE =
                    T.let(
                      :lottery_online,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Other lottery
                  LOTTERY_OTHER =
                    T.let(
                      :lottery_other,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # General money order
                  GENERAL_MONEY_ORDER =
                    T.let(
                      :general_money_order,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Vendor payment money order
                  MONEY_ORDER_VENDOR_PAYMENT =
                    T.let(
                      :money_order_vendor_payment,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Payroll check money order
                  MONEY_ORDER_PAYROLL_CHECK =
                    T.let(
                      :money_order_payroll_check,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Gift certificate money order
                  MONEY_ORDER_GIFT_CERTIFICATE =
                    T.let(
                      :money_order_gift_certificate,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Refund check money order
                  MONEY_ORDER_REFUND_CHECK =
                    T.let(
                      :money_order_refund_check,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Official check money order
                  MONEY_ORDER_OFFICIAL_CHECK =
                    T.let(
                      :money_order_official_check,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Rebate check money order
                  MONEY_ORDER_REBATE_CHECK =
                    T.let(
                      :money_order_rebate_check,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Dividend check money order
                  MONEY_ORDER_DIVIDEND_CHECK =
                    T.let(
                      :money_order_dividend_check,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Utility check money order
                  MONEY_ORDER_UTILITY_CHECK =
                    T.let(
                      :money_order_utility_check,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # General store service
                  GENERAL_STORE_SERVICE =
                    T.let(
                      :general_store_service,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Home delivery
                  HOME_DELIVERY =
                    T.let(
                      :home_delivery,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Prepaid card purchase
                  PREPAID_CARDS_PURCHASE =
                    T.let(
                      :prepaid_cards_purchase,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Prepaid card activation or recharge
                  PREPAID_CARDS_ACTIVATION_RECHARGE =
                    T.let(
                      :prepaid_cards_activation_recharge,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Membership or loyalty
                  MEMBERSHIP_LOYALTY =
                    T.let(
                      :membership_loyalty,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # General publications
                  GENERAL_PUBLICATIONS =
                    T.let(
                      :general_publications,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # PIN activation of a prepaid card
                  PIN_ACTIVATE_PREPAID_CARD =
                    T.let(
                      :pin_activate_prepaid_card,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # PIN return of a prepaid card
                  PIN_RETURN_PREPAID_CARD =
                    T.let(
                      :pin_return_prepaid_card,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Enable device or handset unlock
                  ENABLE_DEVICE_HANDSET_UNLOCK =
                    T.let(
                      :enable_device_handset_unlock,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Disable device or handset lock
                  DISABLE_DEVICE_HANDSET_LOCK =
                    T.let(
                      :disable_device_handset_lock,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Third-party prepaid card activation
                  THIRD_PARTY_PREPAID_CARD_ACTIVATE =
                    T.let(
                      :third_party_prepaid_card_activate,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Third-party prepaid card reload
                  THIRD_PARTY_PREPAID_CARD_RELOAD =
                    T.let(
                      :third_party_prepaid_card_reload,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Financial prepaid card activation
                  FINANCIAL_PREPAID_CARD_ACTIVATE =
                    T.let(
                      :financial_prepaid_card_activate,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Financial prepaid card reload
                  FINANCIAL_PREPAID_CARD_RELOAD =
                    T.let(
                      :financial_prepaid_card_reload,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Proprietary prepaid card activation
                  PROPRIETARY_PREPAID_CARD_ACTIVATE =
                    T.let(
                      :proprietary_prepaid_card_activate,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Proprietary prepaid card reload
                  PROPRIETARY_PREPAID_CARD_RELOAD =
                    T.let(
                      :proprietary_prepaid_card_reload,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # General purpose card activation
                  GENERAL_PURPOSE_ACTIVATE =
                    T.let(
                      :general_purpose_activate,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # General purpose card reload
                  GENERAL_PURPOSE_RELOAD =
                    T.let(
                      :general_purpose_reload,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Real-time recharge
                  REAL_TIME_RECHARGE =
                    T.let(
                      :real_time_recharge,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Wireless real-time recharge
                  WIRELESS_REAL_TIME_RECHARGE =
                    T.let(
                      :wireless_real_time_recharge,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Single payee bill pay
                  SINGLE_PAYEE_BILL_PAY =
                    T.let(
                      :single_payee_bill_pay,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Multiple payee bill pay
                  MULTIPLE_PAYEE_BILL_PAY =
                    T.let(
                      :multiple_payee_bill_pay,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Packaged diesel exhaust fluid
                  PACKAGED_DIESEL_EXHAUST_FLUID =
                    T.let(
                      :packaged_diesel_exhaust_fluid,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Packaged B99 biodiesel
                  PACKAGED_B99 =
                    T.let(
                      :packaged_b99,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Packaged B100 biodiesel
                  PACKAGED_B100 =
                    T.let(
                      :packaged_b100,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Packaged additive
                  PACKAGED_ADDITIVE =
                    T.let(
                      :packaged_additive,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Packaged kerosene
                  PACKAGED_KEROSENE =
                    T.let(
                      :packaged_kerosene,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Packaged propane
                  PACKAGED_PROPANE =
                    T.let(
                      :packaged_propane,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Miscellaneous packaged fuels
                  MISCELLANEOUS_PACKAGED_FUELS =
                    T.let(
                      :miscellaneous_packaged_fuels,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Marine service
                  MARINE_SERVICE =
                    T.let(
                      :marine_service,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Marine labor
                  MARINE_LABOR =
                    T.let(
                      :marine_labor,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Marine work order
                  MARINE_WORK_ORDER =
                    T.let(
                      :marine_work_order,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Launch fee
                  LAUNCH_FEE =
                    T.let(
                      :launch_fee,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Slip rental
                  SLIP_RENTAL =
                    T.let(
                      :slip_rental,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Miscellaneous marine products and services
                  MISCELLANEOUS_MARINE_PRODUCTS_SERVICES =
                    T.let(
                      :miscellaneous_marine_products_services,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Scales
                  SCALES =
                    T.let(
                      :scales,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Shower
                  SHOWER =
                    T.let(
                      :shower,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Tire repair
                  TIRE_REPAIR =
                    T.let(
                      :tire_repair,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Lodging
                  LODGING =
                    T.let(
                      :lodging,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Wash out
                  WASH_OUT =
                    T.let(
                      :wash_out,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Trailer wash
                  TRAILER_WASH =
                    T.let(
                      :trailer_wash,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Recreational vehicle dump fee
                  RECREATIONAL_VEHICLE_DUMP_FEE =
                    T.let(
                      :recreational_vehicle_dump_fee,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Electric vehicle charging fee
                  ELECTRIC_VEHICLE_CHARGING_FEE =
                    T.let(
                      :electric_vehicle_charging_fee,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Electric vehicle battery exchanges
                  ELECTRIC_VEHICLE_BATTERY_EXCHANGES =
                    T.let(
                      :electric_vehicle_battery_exchanges,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Toll payments
                  TOLL_PAYMENTS =
                    T.let(
                      :toll_payments,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Self service car wash
                  SELF_SERVICE_CAR_WASH =
                    T.let(
                      :self_service_car_wash,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Car care and detailing
                  CAR_CARE_DETAILING =
                    T.let(
                      :car_care_detailing,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Cannabidiol
                  CANNABIDIOL =
                    T.let(
                      :cannabidiol,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Discount
                  DISCOUNT =
                    T.let(
                      :discount,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Coupon
                  COUPON =
                    T.let(
                      :coupon,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Instant lottery pay out
                  LOTTERY_PAY_OUT_INSTANT =
                    T.let(
                      :lottery_pay_out_instant,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Online lottery pay out
                  LOTTERY_PAY_OUT_ONLINE =
                    T.let(
                      :lottery_pay_out_online,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Other lottery pay out
                  LOTTERY_PAY_OUT_OTHER =
                    T.let(
                      :lottery_pay_out_other,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Split tender
                  SPLIT_TENDER =
                    T.let(
                      :split_tender,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Tax discount or forgiven tax
                  TAX_DISCOUNT_FORGIVEN =
                    T.let(
                      :tax_discount_forgiven,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Local discount
                  LOCAL_DISCOUNT =
                    T.let(
                      :local_discount,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Point-of-sale loyalty reserved discount
                  POINT_OF_SALE_LOYALTY_RESERVED_DISCOUNT =
                    T.let(
                      :point_of_sale_loyalty_reserved_discount,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Bottle deposit refund
                  BOTTLE_DEPOSIT_REFUND =
                    T.let(
                      :bottle_deposit_refund,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Miscellaneous negative administrative item
                  MISCELLANEOUS_NEGATIVE_ADMINISTRATIVE =
                    T.let(
                      :miscellaneous_negative_administrative,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Tax
                  TAX =
                    T.let(
                      :tax,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Cash back
                  CASH_BACK =
                    T.let(
                      :cash_back,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Cash back fee
                  CASH_BACK_FEE =
                    T.let(
                      :cash_back_fee,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Fee
                  FEE =
                    T.let(
                      :fee,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Miscellaneous aviation tax
                  MISCELLANEOUS_AVIATION_TAX =
                    T.let(
                      :miscellaneous_aviation_tax,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Canadian Goods and Services Tax, Harmonized Sales Tax, or value-added tax
                  CANADIAN_GOODS_AND_SERVICES_TAX_OR_HARMONIZED_SALES_TAX_OR_VALUE_ADDED_TAX =
                    T.let(
                      :canadian_goods_and_services_tax_or_harmonized_sales_tax_or_value_added_tax,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Canadian Provincial Sales Tax, Quebec Sales Tax, or value-added tax
                  CANADIAN_PROVINCIAL_SALES_TAX_OR_QUEBEC_SALES_TAX_OR_VALUE_ADDED_TAX =
                    T.let(
                      :canadian_provincial_sales_tax_or_quebec_sales_tax_or_value_added_tax,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Canadian SWT rate
                  SWT_RATE_CANADIAN =
                    T.let(
                      :swt_rate_canadian,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Jet fuel federal excise tax
                  JET_FEDERAL_EXCISE_TAX =
                    T.let(
                      :jet_federal_excise_tax,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Aviation gasoline federal excise tax
                  AVIATION_GASOLINE_FEDERAL_EXCISE_TAX =
                    T.let(
                      :aviation_gasoline_federal_excise_tax,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Charity
                  CHARITY =
                    T.let(
                      :charity,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Gratuity
                  GRATUITY =
                    T.let(
                      :gratuity,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Bottle deposit
                  BOTTLE_DEPOSIT =
                    T.let(
                      :bottle_deposit,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Miscellaneous administrative item
                  MISCELLANEOUS_ADMINISTRATIVE =
                    T.let(
                      :miscellaneous_administrative,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # General merchandise
                  GENERAL_MERCHANDISE =
                    T.let(
                      :general_merchandise,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # General ice
                  GENERAL_ICE =
                    T.let(
                      :general_ice,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # General tobacco
                  GENERAL_TOBACCO =
                    T.let(
                      :general_tobacco,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Cigarettes
                  CIGARETTES =
                    T.let(
                      :cigarettes,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Other tobacco
                  TOBACCO_OTHER =
                    T.let(
                      :tobacco_other,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # General packaged beverage
                  GENERAL_PACKAGED_BEVERAGE =
                    T.let(
                      :general_packaged_beverage,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Non-alcoholic packaged beverages
                  PACKAGED_BEVERAGES_NON_ALCOHOLIC =
                    T.let(
                      :packaged_beverages_non_alcoholic,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Packaged juice
                  PACKAGED_JUICE =
                    T.let(
                      :packaged_juice,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Other packaged beverages
                  OTHER_PACKAGED_BEVERAGES =
                    T.let(
                      :other_packaged_beverages,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Unknown
                  UNKNOWN =
                    T.let(
                      :unknown,
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  sig do
                    override.returns(
                      T::Array[
                        Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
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
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::PointOfServiceEntryMode
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                # Unknown
                UNKNOWN =
                  T.let(
                    :unknown,
                    Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::PointOfServiceEntryMode::TaggedSymbol
                  )

                # Manual key entry
                MANUAL =
                  T.let(
                    :manual,
                    Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::PointOfServiceEntryMode::TaggedSymbol
                  )

                # Magnetic stripe read, without card verification value
                MAGNETIC_STRIPE_NO_CVV =
                  T.let(
                    :magnetic_stripe_no_cvv,
                    Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::PointOfServiceEntryMode::TaggedSymbol
                  )

                # Optical code
                OPTICAL_CODE =
                  T.let(
                    :optical_code,
                    Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::PointOfServiceEntryMode::TaggedSymbol
                  )

                # Contact chip card
                INTEGRATED_CIRCUIT_CARD =
                  T.let(
                    :integrated_circuit_card,
                    Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::PointOfServiceEntryMode::TaggedSymbol
                  )

                # Contactless read of chip card
                CONTACTLESS =
                  T.let(
                    :contactless,
                    Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::PointOfServiceEntryMode::TaggedSymbol
                  )

                # Transaction initiated using a credential that has previously been stored on file
                CREDENTIAL_ON_FILE =
                  T.let(
                    :credential_on_file,
                    Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::PointOfServiceEntryMode::TaggedSymbol
                  )

                # Magnetic stripe read
                MAGNETIC_STRIPE =
                  T.let(
                    :magnetic_stripe,
                    Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::PointOfServiceEntryMode::TaggedSymbol
                  )

                # Contactless read of magnetic stripe data
                CONTACTLESS_MAGNETIC_STRIPE =
                  T.let(
                    :contactless_magnetic_stripe,
                    Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::PointOfServiceEntryMode::TaggedSymbol
                  )

                # Contact chip card, without card verification value
                INTEGRATED_CIRCUIT_CARD_NO_CVV =
                  T.let(
                    :integrated_circuit_card_no_cvv,
                    Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::PointOfServiceEntryMode::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::PointOfServiceEntryMode::TaggedSymbol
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
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::StandInProcessingReason
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                # Increase failed to process the authorization in a timely manner.
                ISSUER_ERROR =
                  T.let(
                    :issuer_error,
                    Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::StandInProcessingReason::TaggedSymbol
                  )

                # The physical card read had an invalid CVV or dCVV.
                INVALID_PHYSICAL_CARD =
                  T.let(
                    :invalid_physical_card,
                    Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::StandInProcessingReason::TaggedSymbol
                  )

                # The card's authorization request cryptogram was invalid. The cryptogram can be from a physical card or a Digital Wallet Token purchase.
                INVALID_CRYPTOGRAM =
                  T.let(
                    :invalid_cryptogram,
                    Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::StandInProcessingReason::TaggedSymbol
                  )

                # The 3DS cardholder authentication verification value was invalid.
                INVALID_CARDHOLDER_AUTHENTICATION_VERIFICATION_VALUE =
                  T.let(
                    :invalid_cardholder_authentication_verification_value,
                    Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::StandInProcessingReason::TaggedSymbol
                  )

                # An internal Visa error occurred. Visa uses this reason code for certain expected occurrences as well, such as Application Transaction Counter (ATC) replays.
                INTERNAL_VISA_ERROR =
                  T.let(
                    :internal_visa_error,
                    Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::StandInProcessingReason::TaggedSymbol
                  )

                # The merchant has enabled Visa's Transaction Advisory Service and requires further authentication to perform the transaction. In practice this is often utilized at fuel pumps to tell the cardholder to see the cashier.
                MERCHANT_TRANSACTION_ADVISORY_SERVICE_AUTHENTICATION_REQUIRED =
                  T.let(
                    :merchant_transaction_advisory_service_authentication_required,
                    Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::StandInProcessingReason::TaggedSymbol
                  )

                # The transaction was blocked by Visa's Payment Fraud Disruption service due to fraudulent Acquirer behavior, such as card testing.
                PAYMENT_FRAUD_DISRUPTION_ACQUIRER_BLOCK =
                  T.let(
                    :payment_fraud_disruption_acquirer_block,
                    Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::StandInProcessingReason::TaggedSymbol
                  )

                # An unspecific reason for stand-in processing.
                OTHER =
                  T.let(
                    :other,
                    Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::StandInProcessingReason::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::StandInProcessingReason::TaggedSymbol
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
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::TerminalEntryCapability
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                # Unknown
                UNKNOWN =
                  T.let(
                    :unknown,
                    Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::TerminalEntryCapability::TaggedSymbol
                  )

                # No terminal was used for this transaction.
                TERMINAL_NOT_USED =
                  T.let(
                    :terminal_not_used,
                    Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::TerminalEntryCapability::TaggedSymbol
                  )

                # The terminal can only read magnetic stripes and does not have chip or contactless reading capability.
                MAGNETIC_STRIPE =
                  T.let(
                    :magnetic_stripe,
                    Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::TerminalEntryCapability::TaggedSymbol
                  )

                # The terminal can only read barcodes.
                BARCODE =
                  T.let(
                    :barcode,
                    Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::TerminalEntryCapability::TaggedSymbol
                  )

                # The terminal can only read cards via Optical Character Recognition.
                OPTICAL_CHARACTER_RECOGNITION =
                  T.let(
                    :optical_character_recognition,
                    Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::TerminalEntryCapability::TaggedSymbol
                  )

                # The terminal supports contact chip cards and can also read the magnetic stripe. If contact chip is supported, this value is used regardless of whether contactless is also supported.
                CHIP_OR_CONTACTLESS =
                  T.let(
                    :chip_or_contactless,
                    Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::TerminalEntryCapability::TaggedSymbol
                  )

                # The terminal supports contactless reads but does not support contact chip. Only used when the terminal lacks contact chip capability.
                CONTACTLESS_ONLY =
                  T.let(
                    :contactless_only,
                    Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::TerminalEntryCapability::TaggedSymbol
                  )

                # The terminal has no card reading capability.
                NO_CAPABILITY =
                  T.let(
                    :no_capability,
                    Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::TerminalEntryCapability::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Increase::Transaction::Source::CardFinancial::NetworkDetails::Visa::TerminalEntryCapability::TaggedSymbol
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
                  Increase::Transaction::Source::CardFinancial::NetworkIdentifiers,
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

          # The processing category describes the intent behind the financial, such as
          # whether it was used for bill payments or an automatic fuel dispenser.
          module ProcessingCategory
            extend Increase::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Increase::Transaction::Source::CardFinancial::ProcessingCategory
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            # Account funding transactions are transactions used to e.g., fund an account or transfer funds between accounts.
            ACCOUNT_FUNDING =
              T.let(
                :account_funding,
                Increase::Transaction::Source::CardFinancial::ProcessingCategory::TaggedSymbol
              )

            # Automatic fuel dispenser authorizations occur when a card is used at a gas pump, prior to the actual transaction amount being known. They are followed by an advice message that updates the amount of the pending transaction.
            AUTOMATIC_FUEL_DISPENSER =
              T.let(
                :automatic_fuel_dispenser,
                Increase::Transaction::Source::CardFinancial::ProcessingCategory::TaggedSymbol
              )

            # A transaction used to pay a bill.
            BILL_PAYMENT =
              T.let(
                :bill_payment,
                Increase::Transaction::Source::CardFinancial::ProcessingCategory::TaggedSymbol
              )

            # Original credit transactions are used to send money to a cardholder.
            ORIGINAL_CREDIT =
              T.let(
                :original_credit,
                Increase::Transaction::Source::CardFinancial::ProcessingCategory::TaggedSymbol
              )

            # A regular purchase.
            PURCHASE =
              T.let(
                :purchase,
                Increase::Transaction::Source::CardFinancial::ProcessingCategory::TaggedSymbol
              )

            # Quasi-cash transactions represent purchases of items which may be convertible to cash.
            QUASI_CASH =
              T.let(
                :quasi_cash,
                Increase::Transaction::Source::CardFinancial::ProcessingCategory::TaggedSymbol
              )

            # A refund card authorization, sometimes referred to as a credit voucher authorization, where funds are credited to the cardholder.
            REFUND =
              T.let(
                :refund,
                Increase::Transaction::Source::CardFinancial::ProcessingCategory::TaggedSymbol
              )

            # Cash disbursement transactions are used to withdraw cash from an ATM or a point of sale.
            CASH_DISBURSEMENT =
              T.let(
                :cash_disbursement,
                Increase::Transaction::Source::CardFinancial::ProcessingCategory::TaggedSymbol
              )

            # Cash deposit transactions are used to deposit cash at an ATM or a point of sale.
            CASH_DEPOSIT =
              T.let(
                :cash_deposit,
                Increase::Transaction::Source::CardFinancial::ProcessingCategory::TaggedSymbol
              )

            # A balance inquiry transaction is used to check the balance of an account associated with a card.
            BALANCE_INQUIRY =
              T.let(
                :balance_inquiry,
                Increase::Transaction::Source::CardFinancial::ProcessingCategory::TaggedSymbol
              )

            # The processing category is unknown.
            UNKNOWN =
              T.let(
                :unknown,
                Increase::Transaction::Source::CardFinancial::ProcessingCategory::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::Transaction::Source::CardFinancial::ProcessingCategory::TaggedSymbol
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
                  Increase::Transaction::Source::CardFinancial::SchemeFee,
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
                Increase::Transaction::Source::CardFinancial::SchemeFee::Currency::TaggedSymbol
              )
            end
            attr_accessor :currency

            # The type of fee being assessed.
            sig do
              returns(
                Increase::Transaction::Source::CardFinancial::SchemeFee::FeeType::TaggedSymbol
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
                  Increase::Transaction::Source::CardFinancial::SchemeFee::Currency::OrSymbol,
                fee_type:
                  Increase::Transaction::Source::CardFinancial::SchemeFee::FeeType::OrSymbol,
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
                    Increase::Transaction::Source::CardFinancial::SchemeFee::Currency::TaggedSymbol,
                  fee_type:
                    Increase::Transaction::Source::CardFinancial::SchemeFee::FeeType::TaggedSymbol,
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
                    Increase::Transaction::Source::CardFinancial::SchemeFee::Currency
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              # US Dollar (USD)
              USD =
                T.let(
                  :USD,
                  Increase::Transaction::Source::CardFinancial::SchemeFee::Currency::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Increase::Transaction::Source::CardFinancial::SchemeFee::Currency::TaggedSymbol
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
                    Increase::Transaction::Source::CardFinancial::SchemeFee::FeeType
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              # International Service Assessment (ISA) single-currency is a fee assessed by the card network for cross-border transactions presented and settled in the same currency.
              VISA_INTERNATIONAL_SERVICE_ASSESSMENT_SINGLE_CURRENCY =
                T.let(
                  :visa_international_service_assessment_single_currency,
                  Increase::Transaction::Source::CardFinancial::SchemeFee::FeeType::TaggedSymbol
                )

              # International Service Assessment (ISA) cross-currency is a fee assessed by the card network for cross-border transactions presented and settled in different currencies.
              VISA_INTERNATIONAL_SERVICE_ASSESSMENT_CROSS_CURRENCY =
                T.let(
                  :visa_international_service_assessment_cross_currency,
                  Increase::Transaction::Source::CardFinancial::SchemeFee::FeeType::TaggedSymbol
                )

              # Activity and charges for Visa Settlement System processing for POS (Point-Of-Sale) authorization transactions. Authorization is the process of approving or declining the transaction amount specified. The fee is assessed to the Issuer.
              VISA_AUTHORIZATION_DOMESTIC_POINT_OF_SALE =
                T.let(
                  :visa_authorization_domestic_point_of_sale,
                  Increase::Transaction::Source::CardFinancial::SchemeFee::FeeType::TaggedSymbol
                )

              # Activity and charges for Visa Settlement System processing for POS (Point-Of-Sale) International authorization transactions. Authorization is the process of approving or declining the transaction amount specified. The fee is assessed to the Issuer.
              VISA_AUTHORIZATION_INTERNATIONAL_POINT_OF_SALE =
                T.let(
                  :visa_authorization_international_point_of_sale,
                  Increase::Transaction::Source::CardFinancial::SchemeFee::FeeType::TaggedSymbol
                )

              # Activity and charges for Visa Settlement System processing for Canada Region POS (Point-of-Sale) authorization transactions. Authorization is the process of approving or declining the transaction amount specified.
              VISA_AUTHORIZATION_CANADA_POINT_OF_SALE =
                T.let(
                  :visa_authorization_canada_point_of_sale,
                  Increase::Transaction::Source::CardFinancial::SchemeFee::FeeType::TaggedSymbol
                )

              # Activity only for Visa Settlement System authorization processing of POS (Point-Of-Sale) reversal transactions. Authorization reversal represents a VSS message that undoes the complete or partial actions of a previous authorization request.
              VISA_AUTHORIZATION_REVERSAL_POINT_OF_SALE =
                T.let(
                  :visa_authorization_reversal_point_of_sale,
                  Increase::Transaction::Source::CardFinancial::SchemeFee::FeeType::TaggedSymbol
                )

              # Activity only for Visa Settlement System authorization processing of POS (Point-Of-Sale) International reversal transactions. Authorization reversal represents a VSS message that undoes the complete or partial actions of a previous authorization request.
              VISA_AUTHORIZATION_REVERSAL_INTERNATIONAL_POINT_OF_SALE =
                T.let(
                  :visa_authorization_reversal_international_point_of_sale,
                  Increase::Transaction::Source::CardFinancial::SchemeFee::FeeType::TaggedSymbol
                )

              # A per Address Verification Service (AVS) result fee. Applies to all usable AVS result codes.
              VISA_AUTHORIZATION_ADDRESS_VERIFICATION_SERVICE =
                T.let(
                  :visa_authorization_address_verification_service,
                  Increase::Transaction::Source::CardFinancial::SchemeFee::FeeType::TaggedSymbol
                )

              # Advanced Authorization is a fraud detection tool that monitors and risk evaluates 100 percent of US VisaNet authorizations in real-time. Activity related to Purchase (includes Signature Authenticated Visa and PIN Authenticated Visa Debit (PAVD) transactions) and ATM transactions.
              VISA_ADVANCED_AUTHORIZATION =
                T.let(
                  :visa_advanced_authorization,
                  Increase::Transaction::Source::CardFinancial::SchemeFee::FeeType::TaggedSymbol
                )

              # Issuer Transactions Visa represents a charge based on total actual monthly processing (Visa transactions only) through a VisaNet Access Point (VAP). Charges are assessed to the processor for each VisaNet Access Point.
              VISA_MESSAGE_TRANSMISSION =
                T.let(
                  :visa_message_transmission,
                  Increase::Transaction::Source::CardFinancial::SchemeFee::FeeType::TaggedSymbol
                )

              # Activity, per inquiry, related to the domestic Issuer for Account Number Verification.
              VISA_ACCOUNT_VERIFICATION_DOMESTIC =
                T.let(
                  :visa_account_verification_domestic,
                  Increase::Transaction::Source::CardFinancial::SchemeFee::FeeType::TaggedSymbol
                )

              # Activity, per inquiry, related to the international Issuer for Account Number Verification.
              VISA_ACCOUNT_VERIFICATION_INTERNATIONAL =
                T.let(
                  :visa_account_verification_international,
                  Increase::Transaction::Source::CardFinancial::SchemeFee::FeeType::TaggedSymbol
                )

              # Activity, per inquiry, related to the US-Canada Issuer for Account Number Verification.
              VISA_ACCOUNT_VERIFICATION_CANADA =
                T.let(
                  :visa_account_verification_canada,
                  Increase::Transaction::Source::CardFinancial::SchemeFee::FeeType::TaggedSymbol
                )

              # The Corporate Acceptance Fee is charged to issuers and is based on the monthly sales volume on Commercial and Government Debit, Prepaid, Credit, Charge, or Deferred Debit card transactions.
              VISA_CORPORATE_ACCEPTANCE_FEE =
                T.let(
                  :visa_corporate_acceptance_fee,
                  Increase::Transaction::Source::CardFinancial::SchemeFee::FeeType::TaggedSymbol
                )

              # The Consumer Debit Acceptance Fee is charged to issuers and is based on the monthly sales volume of Consumer Debit or Prepaid card transactions. The cashback portion of a Debit and Prepaid card transaction is excluded from the sales volume calculation.
              VISA_CONSUMER_DEBIT_ACCEPTANCE_FEE =
                T.let(
                  :visa_consumer_debit_acceptance_fee,
                  Increase::Transaction::Source::CardFinancial::SchemeFee::FeeType::TaggedSymbol
                )

              # The Business Acceptance Fee is charged to issuers and is based on the monthly sales volume on Business Debit, Prepaid, Credit, Charge, or Deferred Debit card transactions. The cashback portion is included in the sales volume calculation with the exception of a Debit and Prepaid card transactions.
              VISA_BUSINESS_DEBIT_ACCEPTANCE_FEE =
                T.let(
                  :visa_business_debit_acceptance_fee,
                  Increase::Transaction::Source::CardFinancial::SchemeFee::FeeType::TaggedSymbol
                )

              # The Business Credit Acceptance Fee is charged to issuers and is based on the monthly sales volume on Business Credit card transactions.
              VISA_BUSINESS_CREDIT_ACCEPTANCE_FEE =
                T.let(
                  :visa_business_credit_acceptance_fee,
                  Increase::Transaction::Source::CardFinancial::SchemeFee::FeeType::TaggedSymbol
                )

              # The Purchasing Card Acceptance Fee is charged to issuers and is based on the monthly sales volume on Commercial and Government Debit, Prepaid, Credit, Charge, or Deferred Debit card transactions.
              VISA_PURCHASING_ACCEPTANCE_FEE =
                T.let(
                  :visa_purchasing_acceptance_fee,
                  Increase::Transaction::Source::CardFinancial::SchemeFee::FeeType::TaggedSymbol
                )

              # Activity and fees for the processing of a sales draft original for a purchase transaction.
              VISA_PURCHASE_DOMESTIC =
                T.let(
                  :visa_purchase_domestic,
                  Increase::Transaction::Source::CardFinancial::SchemeFee::FeeType::TaggedSymbol
                )

              # Activity and fees for the processing of an international sales draft original for a purchase transaction.
              VISA_PURCHASE_INTERNATIONAL =
                T.let(
                  :visa_purchase_international,
                  Increase::Transaction::Source::CardFinancial::SchemeFee::FeeType::TaggedSymbol
                )

              # Apple Pay Credit Product Token Purchase Original Transactions. This fee is billed by Visa on behalf of Apple Inc. for Apple Pay transactions.
              VISA_CREDIT_PURCHASE_TOKEN =
                T.let(
                  :visa_credit_purchase_token,
                  Increase::Transaction::Source::CardFinancial::SchemeFee::FeeType::TaggedSymbol
                )

              # Apple Pay Debit Product Token Purchase Original Transactions. This fee is billed by Visa on behalf of Apple Inc. for Apple Pay transactions.
              VISA_DEBIT_PURCHASE_TOKEN =
                T.let(
                  :visa_debit_purchase_token,
                  Increase::Transaction::Source::CardFinancial::SchemeFee::FeeType::TaggedSymbol
                )

              # A per transaction fee assessed for Base II financial draft - Issuer.
              VISA_CLEARING_TRANSMISSION =
                T.let(
                  :visa_clearing_transmission,
                  Increase::Transaction::Source::CardFinancial::SchemeFee::FeeType::TaggedSymbol
                )

              # Issuer charge for Non-Financial OCT/AFT Authorization 0100 and Declined Financial OCT/AFT 0200 transactions.
              VISA_DIRECT_AUTHORIZATION =
                T.let(
                  :visa_direct_authorization,
                  Increase::Transaction::Source::CardFinancial::SchemeFee::FeeType::TaggedSymbol
                )

              # Data processing charge for Visa Direct OCTs for all business application identifiers (BAIs) other than money transfer-bank initiated (BI). BASE II transactions.
              VISA_DIRECT_TRANSACTION_DOMESTIC =
                T.let(
                  :visa_direct_transaction_domestic,
                  Increase::Transaction::Source::CardFinancial::SchemeFee::FeeType::TaggedSymbol
                )

              # Issuer card service fee for Commercial Credit cards.
              VISA_SERVICE_COMMERCIAL_CREDIT =
                T.let(
                  :visa_service_commercial_credit,
                  Increase::Transaction::Source::CardFinancial::SchemeFee::FeeType::TaggedSymbol
                )

              # Issuer Advertising Service Fee for Commercial Credit cards.
              VISA_ADVERTISING_SERVICE_COMMERCIAL_CREDIT =
                T.let(
                  :visa_advertising_service_commercial_credit,
                  Increase::Transaction::Source::CardFinancial::SchemeFee::FeeType::TaggedSymbol
                )

              # Issuer Community Growth Acceleration Program Fee.
              VISA_COMMUNITY_GROWTH_ACCELERATION_PROGRAM =
                T.let(
                  :visa_community_growth_acceleration_program,
                  Increase::Transaction::Source::CardFinancial::SchemeFee::FeeType::TaggedSymbol
                )

              # Issuer Processing Guarantee for Commercial Credit cards.
              VISA_PROCESSING_GUARANTEE_COMMERCIAL_CREDIT =
                T.let(
                  :visa_processing_guarantee_commercial_credit,
                  Increase::Transaction::Source::CardFinancial::SchemeFee::FeeType::TaggedSymbol
                )

              # Activity and fees for the processing of an original cash withdrawal at a domestic ATM.
              VISA_ATM_CASH_WITHDRAWAL_DOMESTIC =
                T.let(
                  :visa_atm_cash_withdrawal_domestic,
                  Increase::Transaction::Source::CardFinancial::SchemeFee::FeeType::TaggedSymbol
                )

              # Activity and fees for the processing of an original cash withdrawal at an international ATM.
              VISA_ATM_CASH_WITHDRAWAL_INTERNATIONAL =
                T.let(
                  :visa_atm_cash_withdrawal_international,
                  Increase::Transaction::Source::CardFinancial::SchemeFee::FeeType::TaggedSymbol
                )

              # Activity and fees for the processing of an original deposit at a domestic ATM.
              VISA_ATM_CASH_DEPOSIT_DOMESTIC =
                T.let(
                  :visa_atm_cash_deposit_domestic,
                  Increase::Transaction::Source::CardFinancial::SchemeFee::FeeType::TaggedSymbol
                )

              # Pulse Switch Fee is a fee charged by the Pulse network for processing transactions on its network.
              PULSE_SWITCH_FEE =
                T.let(
                  :pulse_switch_fee,
                  Increase::Transaction::Source::CardFinancial::SchemeFee::FeeType::TaggedSymbol
                )

              # Pulse Switch Fee Credit is a credit of the Pulse Switch Fee charged for an authorization that was subsequently reversed in full.
              PULSE_SWITCH_FEE_CREDIT =
                T.let(
                  :pulse_switch_fee_credit,
                  Increase::Transaction::Source::CardFinancial::SchemeFee::FeeType::TaggedSymbol
                )

              # Pulse Tokenization Fee is a fee charged by the Pulse network for processing tokenized transactions on its network.
              PULSE_TOKENIZATION_FEE =
                T.let(
                  :pulse_tokenization_fee,
                  Increase::Transaction::Source::CardFinancial::SchemeFee::FeeType::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Increase::Transaction::Source::CardFinancial::SchemeFee::FeeType::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          # A constant representing the object's type. For this resource it will always be
          # `card_financial`.
          module Type
            extend Increase::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Increase::Transaction::Source::CardFinancial::Type
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            CARD_FINANCIAL =
              T.let(
                :card_financial,
                Increase::Transaction::Source::CardFinancial::Type::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::Transaction::Source::CardFinancial::Type::TaggedSymbol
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
                  Increase::Transaction::Source::CardFinancial::Verification,
                  Increase::Internal::AnyHash
                )
              end

            # Fields related to verification of the Card Verification Code, a 3-digit code on
            # the back of the card.
            sig do
              returns(
                Increase::Transaction::Source::CardFinancial::Verification::CardVerificationCode
              )
            end
            attr_reader :card_verification_code

            sig do
              params(
                card_verification_code:
                  Increase::Transaction::Source::CardFinancial::Verification::CardVerificationCode::OrHash
              ).void
            end
            attr_writer :card_verification_code

            # Cardholder address provided in the authorization request and the address on file
            # we verified it against.
            sig do
              returns(
                Increase::Transaction::Source::CardFinancial::Verification::CardholderAddress
              )
            end
            attr_reader :cardholder_address

            sig do
              params(
                cardholder_address:
                  Increase::Transaction::Source::CardFinancial::Verification::CardholderAddress::OrHash
              ).void
            end
            attr_writer :cardholder_address

            # Cardholder name provided in the authorization request.
            sig do
              returns(
                T.nilable(
                  Increase::Transaction::Source::CardFinancial::Verification::CardholderName
                )
              )
            end
            attr_reader :cardholder_name

            sig do
              params(
                cardholder_name:
                  T.nilable(
                    Increase::Transaction::Source::CardFinancial::Verification::CardholderName::OrHash
                  )
              ).void
            end
            attr_writer :cardholder_name

            # Fields related to verification of cardholder-provided values.
            sig do
              params(
                card_verification_code:
                  Increase::Transaction::Source::CardFinancial::Verification::CardVerificationCode::OrHash,
                cardholder_address:
                  Increase::Transaction::Source::CardFinancial::Verification::CardholderAddress::OrHash,
                cardholder_name:
                  T.nilable(
                    Increase::Transaction::Source::CardFinancial::Verification::CardholderName::OrHash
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
                    Increase::Transaction::Source::CardFinancial::Verification::CardVerificationCode,
                  cardholder_address:
                    Increase::Transaction::Source::CardFinancial::Verification::CardholderAddress,
                  cardholder_name:
                    T.nilable(
                      Increase::Transaction::Source::CardFinancial::Verification::CardholderName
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
                    Increase::Transaction::Source::CardFinancial::Verification::CardVerificationCode,
                    Increase::Internal::AnyHash
                  )
                end

              # The result of verifying the Card Verification Code.
              sig do
                returns(
                  Increase::Transaction::Source::CardFinancial::Verification::CardVerificationCode::Result::TaggedSymbol
                )
              end
              attr_accessor :result

              # Fields related to verification of the Card Verification Code, a 3-digit code on
              # the back of the card.
              sig do
                params(
                  result:
                    Increase::Transaction::Source::CardFinancial::Verification::CardVerificationCode::Result::OrSymbol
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
                      Increase::Transaction::Source::CardFinancial::Verification::CardVerificationCode::Result::TaggedSymbol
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
                      Increase::Transaction::Source::CardFinancial::Verification::CardVerificationCode::Result
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                # No card verification code was provided in the authorization request.
                NOT_CHECKED =
                  T.let(
                    :not_checked,
                    Increase::Transaction::Source::CardFinancial::Verification::CardVerificationCode::Result::TaggedSymbol
                  )

                # The card verification code matched the one on file.
                MATCH =
                  T.let(
                    :match,
                    Increase::Transaction::Source::CardFinancial::Verification::CardVerificationCode::Result::TaggedSymbol
                  )

                # The card verification code did not match the one on file.
                NO_MATCH =
                  T.let(
                    :no_match,
                    Increase::Transaction::Source::CardFinancial::Verification::CardVerificationCode::Result::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Increase::Transaction::Source::CardFinancial::Verification::CardVerificationCode::Result::TaggedSymbol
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
                    Increase::Transaction::Source::CardFinancial::Verification::CardholderAddress,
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
                  Increase::Transaction::Source::CardFinancial::Verification::CardholderAddress::Result::TaggedSymbol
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
                    Increase::Transaction::Source::CardFinancial::Verification::CardholderAddress::Result::OrSymbol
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
                      Increase::Transaction::Source::CardFinancial::Verification::CardholderAddress::Result::TaggedSymbol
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
                      Increase::Transaction::Source::CardFinancial::Verification::CardholderAddress::Result
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                # No address information was provided in the authorization request.
                NOT_CHECKED =
                  T.let(
                    :not_checked,
                    Increase::Transaction::Source::CardFinancial::Verification::CardholderAddress::Result::TaggedSymbol
                  )

                # Postal code matches, but the street address does not match or was not provided.
                POSTAL_CODE_MATCH_ADDRESS_NO_MATCH =
                  T.let(
                    :postal_code_match_address_no_match,
                    Increase::Transaction::Source::CardFinancial::Verification::CardholderAddress::Result::TaggedSymbol
                  )

                # Postal code does not match, but the street address matches or was not provided.
                POSTAL_CODE_NO_MATCH_ADDRESS_MATCH =
                  T.let(
                    :postal_code_no_match_address_match,
                    Increase::Transaction::Source::CardFinancial::Verification::CardholderAddress::Result::TaggedSymbol
                  )

                # Postal code and street address match.
                MATCH =
                  T.let(
                    :match,
                    Increase::Transaction::Source::CardFinancial::Verification::CardholderAddress::Result::TaggedSymbol
                  )

                # Postal code and street address do not match.
                NO_MATCH =
                  T.let(
                    :no_match,
                    Increase::Transaction::Source::CardFinancial::Verification::CardholderAddress::Result::TaggedSymbol
                  )

                # Postal code matches, but the street address was not verified. (deprecated)
                POSTAL_CODE_MATCH_ADDRESS_NOT_CHECKED =
                  T.let(
                    :postal_code_match_address_not_checked,
                    Increase::Transaction::Source::CardFinancial::Verification::CardholderAddress::Result::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Increase::Transaction::Source::CardFinancial::Verification::CardholderAddress::Result::TaggedSymbol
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
                    Increase::Transaction::Source::CardFinancial::Verification::CardholderName,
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

        class CardPushTransferAcceptance < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::Transaction::Source::CardPushTransferAcceptance,
                Increase::Internal::AnyHash
              )
            end

          # The transfer amount in USD cents.
          sig { returns(Integer) }
          attr_accessor :settlement_amount

          # The identifier of the Card Push Transfer that led to this Transaction.
          sig { returns(String) }
          attr_accessor :transfer_id

          # A Card Push Transfer Acceptance object. This field will be present in the JSON
          # response if and only if `category` is equal to `card_push_transfer_acceptance`.
          # A Card Push Transfer Acceptance is created when an Outbound Card Push Transfer
          # sent from Increase is accepted by the receiving bank.
          sig do
            params(settlement_amount: Integer, transfer_id: String).returns(
              T.attached_class
            )
          end
          def self.new(
            # The transfer amount in USD cents.
            settlement_amount:,
            # The identifier of the Card Push Transfer that led to this Transaction.
            transfer_id:
          )
          end

          sig do
            override.returns(
              { settlement_amount: Integer, transfer_id: String }
            )
          end
          def to_hash
          end
        end

        class CardRefund < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::Transaction::Source::CardRefund,
                Increase::Internal::AnyHash
              )
            end

          # The Card Refund identifier.
          sig { returns(String) }
          attr_accessor :id

          # The amount in the minor unit of the transaction's settlement currency. For
          # dollars, for example, this is cents.
          sig { returns(Integer) }
          attr_accessor :amount

          # The ID of the Card Payment this transaction belongs to.
          sig { returns(String) }
          attr_accessor :card_payment_id

          # Cashback debited for this transaction, if eligible. Cashback is paid out in
          # aggregate, monthly.
          sig do
            returns(
              T.nilable(Increase::Transaction::Source::CardRefund::Cashback)
            )
          end
          attr_reader :cashback

          sig do
            params(
              cashback:
                T.nilable(
                  Increase::Transaction::Source::CardRefund::Cashback::OrHash
                )
            ).void
          end
          attr_writer :cashback

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
          # transaction's settlement currency.
          sig do
            returns(
              Increase::Transaction::Source::CardRefund::Currency::TaggedSymbol
            )
          end
          attr_accessor :currency

          # Interchange assessed as a part of this transaction.
          sig do
            returns(
              T.nilable(Increase::Transaction::Source::CardRefund::Interchange)
            )
          end
          attr_reader :interchange

          sig do
            params(
              interchange:
                T.nilable(
                  Increase::Transaction::Source::CardRefund::Interchange::OrHash
                )
            ).void
          end
          attr_writer :interchange

          # The merchant identifier (commonly abbreviated as MID) of the merchant the card
          # is transacting with.
          sig { returns(String) }
          attr_accessor :merchant_acceptor_id

          # The 4-digit MCC describing the merchant's business.
          sig { returns(String) }
          attr_accessor :merchant_category_code

          # The city the merchant resides in.
          sig { returns(String) }
          attr_accessor :merchant_city

          # The country the merchant resides in.
          sig { returns(String) }
          attr_accessor :merchant_country

          # The name of the merchant.
          sig { returns(String) }
          attr_accessor :merchant_name

          # The merchant's postal code. For US merchants this is always a 5-digit ZIP code.
          sig { returns(T.nilable(String)) }
          attr_accessor :merchant_postal_code

          # The state the merchant resides in.
          sig { returns(T.nilable(String)) }
          attr_accessor :merchant_state

          # The card network on which this transaction was processed.
          sig do
            returns(
              Increase::Transaction::Source::CardRefund::Network::TaggedSymbol
            )
          end
          attr_accessor :network

          # Network-specific identifiers for this refund.
          sig do
            returns(
              Increase::Transaction::Source::CardRefund::NetworkIdentifiers
            )
          end
          attr_reader :network_identifiers

          sig do
            params(
              network_identifiers:
                Increase::Transaction::Source::CardRefund::NetworkIdentifiers::OrHash
            ).void
          end
          attr_writer :network_identifiers

          # The amount in the minor unit of the transaction's presentment currency.
          sig { returns(Integer) }
          attr_accessor :presentment_amount

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
          # transaction's presentment currency.
          sig { returns(String) }
          attr_accessor :presentment_currency

          # Additional details about the card purchase, such as tax and industry-specific
          # fields.
          sig do
            returns(
              T.nilable(
                Increase::Transaction::Source::CardRefund::PurchaseDetails
              )
            )
          end
          attr_reader :purchase_details

          sig do
            params(
              purchase_details:
                T.nilable(
                  Increase::Transaction::Source::CardRefund::PurchaseDetails::OrHash
                )
            ).void
          end
          attr_writer :purchase_details

          # The scheme fees associated with this card refund.
          sig do
            returns(
              T::Array[Increase::Transaction::Source::CardRefund::SchemeFee]
            )
          end
          attr_accessor :scheme_fees

          # The identifier of the Transaction associated with this Transaction.
          sig { returns(String) }
          attr_accessor :transaction_id

          # A constant representing the object's type. For this resource it will always be
          # `card_refund`.
          sig do
            returns(
              Increase::Transaction::Source::CardRefund::Type::TaggedSymbol
            )
          end
          attr_accessor :type

          # A Card Refund object. This field will be present in the JSON response if and
          # only if `category` is equal to `card_refund`. Card Refunds move money back to
          # the cardholder. While they are usually connected to a Card Settlement, an
          # acquirer can also refund money directly to a card without relation to a
          # transaction.
          sig do
            params(
              id: String,
              amount: Integer,
              card_payment_id: String,
              cashback:
                T.nilable(
                  Increase::Transaction::Source::CardRefund::Cashback::OrHash
                ),
              currency:
                Increase::Transaction::Source::CardRefund::Currency::OrSymbol,
              interchange:
                T.nilable(
                  Increase::Transaction::Source::CardRefund::Interchange::OrHash
                ),
              merchant_acceptor_id: String,
              merchant_category_code: String,
              merchant_city: String,
              merchant_country: String,
              merchant_name: String,
              merchant_postal_code: T.nilable(String),
              merchant_state: T.nilable(String),
              network:
                Increase::Transaction::Source::CardRefund::Network::OrSymbol,
              network_identifiers:
                Increase::Transaction::Source::CardRefund::NetworkIdentifiers::OrHash,
              presentment_amount: Integer,
              presentment_currency: String,
              purchase_details:
                T.nilable(
                  Increase::Transaction::Source::CardRefund::PurchaseDetails::OrHash
                ),
              scheme_fees:
                T::Array[
                  Increase::Transaction::Source::CardRefund::SchemeFee::OrHash
                ],
              transaction_id: String,
              type: Increase::Transaction::Source::CardRefund::Type::OrSymbol
            ).returns(T.attached_class)
          end
          def self.new(
            # The Card Refund identifier.
            id:,
            # The amount in the minor unit of the transaction's settlement currency. For
            # dollars, for example, this is cents.
            amount:,
            # The ID of the Card Payment this transaction belongs to.
            card_payment_id:,
            # Cashback debited for this transaction, if eligible. Cashback is paid out in
            # aggregate, monthly.
            cashback:,
            # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
            # transaction's settlement currency.
            currency:,
            # Interchange assessed as a part of this transaction.
            interchange:,
            # The merchant identifier (commonly abbreviated as MID) of the merchant the card
            # is transacting with.
            merchant_acceptor_id:,
            # The 4-digit MCC describing the merchant's business.
            merchant_category_code:,
            # The city the merchant resides in.
            merchant_city:,
            # The country the merchant resides in.
            merchant_country:,
            # The name of the merchant.
            merchant_name:,
            # The merchant's postal code. For US merchants this is always a 5-digit ZIP code.
            merchant_postal_code:,
            # The state the merchant resides in.
            merchant_state:,
            # The card network on which this transaction was processed.
            network:,
            # Network-specific identifiers for this refund.
            network_identifiers:,
            # The amount in the minor unit of the transaction's presentment currency.
            presentment_amount:,
            # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
            # transaction's presentment currency.
            presentment_currency:,
            # Additional details about the card purchase, such as tax and industry-specific
            # fields.
            purchase_details:,
            # The scheme fees associated with this card refund.
            scheme_fees:,
            # The identifier of the Transaction associated with this Transaction.
            transaction_id:,
            # A constant representing the object's type. For this resource it will always be
            # `card_refund`.
            type:
          )
          end

          sig do
            override.returns(
              {
                id: String,
                amount: Integer,
                card_payment_id: String,
                cashback:
                  T.nilable(
                    Increase::Transaction::Source::CardRefund::Cashback
                  ),
                currency:
                  Increase::Transaction::Source::CardRefund::Currency::TaggedSymbol,
                interchange:
                  T.nilable(
                    Increase::Transaction::Source::CardRefund::Interchange
                  ),
                merchant_acceptor_id: String,
                merchant_category_code: String,
                merchant_city: String,
                merchant_country: String,
                merchant_name: String,
                merchant_postal_code: T.nilable(String),
                merchant_state: T.nilable(String),
                network:
                  Increase::Transaction::Source::CardRefund::Network::TaggedSymbol,
                network_identifiers:
                  Increase::Transaction::Source::CardRefund::NetworkIdentifiers,
                presentment_amount: Integer,
                presentment_currency: String,
                purchase_details:
                  T.nilable(
                    Increase::Transaction::Source::CardRefund::PurchaseDetails
                  ),
                scheme_fees:
                  T::Array[
                    Increase::Transaction::Source::CardRefund::SchemeFee
                  ],
                transaction_id: String,
                type:
                  Increase::Transaction::Source::CardRefund::Type::TaggedSymbol
              }
            )
          end
          def to_hash
          end

          class Cashback < Increase::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Increase::Transaction::Source::CardRefund::Cashback,
                  Increase::Internal::AnyHash
                )
              end

            # The cashback amount given as a string containing a decimal number. The amount is
            # a positive number if it will be credited to you (e.g., settlements) and a
            # negative number if it will be debited (e.g., refunds).
            sig { returns(String) }
            attr_accessor :amount

            # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the cashback.
            sig do
              returns(
                Increase::Transaction::Source::CardRefund::Cashback::Currency::TaggedSymbol
              )
            end
            attr_accessor :currency

            # Cashback debited for this transaction, if eligible. Cashback is paid out in
            # aggregate, monthly.
            sig do
              params(
                amount: String,
                currency:
                  Increase::Transaction::Source::CardRefund::Cashback::Currency::OrSymbol
              ).returns(T.attached_class)
            end
            def self.new(
              # The cashback amount given as a string containing a decimal number. The amount is
              # a positive number if it will be credited to you (e.g., settlements) and a
              # negative number if it will be debited (e.g., refunds).
              amount:,
              # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the cashback.
              currency:
            )
            end

            sig do
              override.returns(
                {
                  amount: String,
                  currency:
                    Increase::Transaction::Source::CardRefund::Cashback::Currency::TaggedSymbol
                }
              )
            end
            def to_hash
            end

            # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the cashback.
            module Currency
              extend Increase::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    Increase::Transaction::Source::CardRefund::Cashback::Currency
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              # US Dollar (USD)
              USD =
                T.let(
                  :USD,
                  Increase::Transaction::Source::CardRefund::Cashback::Currency::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Increase::Transaction::Source::CardRefund::Cashback::Currency::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
          # transaction's settlement currency.
          module Currency
            extend Increase::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Increase::Transaction::Source::CardRefund::Currency
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            # US Dollar (USD)
            USD =
              T.let(
                :USD,
                Increase::Transaction::Source::CardRefund::Currency::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::Transaction::Source::CardRefund::Currency::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          class Interchange < Increase::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Increase::Transaction::Source::CardRefund::Interchange,
                  Increase::Internal::AnyHash
                )
              end

            # An adjustment the card network made to the interchange after this transaction
            # cleared, if any.
            sig do
              returns(
                T.nilable(
                  Increase::Transaction::Source::CardRefund::Interchange::Adjustment
                )
              )
            end
            attr_reader :adjustment

            sig do
              params(
                adjustment:
                  T.nilable(
                    Increase::Transaction::Source::CardRefund::Interchange::Adjustment::OrHash
                  )
              ).void
            end
            attr_writer :adjustment

            # The interchange amount given as a string containing a decimal number in major
            # units (so e.g., "3.14" for $3.14). The amount is a positive number if it is
            # credited to Increase (e.g., settlements) and a negative number if it is debited
            # (e.g., refunds).
            sig { returns(String) }
            attr_accessor :amount

            # The card network specific interchange code.
            sig { returns(T.nilable(String)) }
            attr_accessor :code

            # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the interchange
            # reimbursement.
            sig do
              returns(
                Increase::Transaction::Source::CardRefund::Interchange::Currency::TaggedSymbol
              )
            end
            attr_accessor :currency

            # Interchange assessed as a part of this transaction.
            sig do
              params(
                adjustment:
                  T.nilable(
                    Increase::Transaction::Source::CardRefund::Interchange::Adjustment::OrHash
                  ),
                amount: String,
                code: T.nilable(String),
                currency:
                  Increase::Transaction::Source::CardRefund::Interchange::Currency::OrSymbol
              ).returns(T.attached_class)
            end
            def self.new(
              # An adjustment the card network made to the interchange after this transaction
              # cleared, if any.
              adjustment:,
              # The interchange amount given as a string containing a decimal number in major
              # units (so e.g., "3.14" for $3.14). The amount is a positive number if it is
              # credited to Increase (e.g., settlements) and a negative number if it is debited
              # (e.g., refunds).
              amount:,
              # The card network specific interchange code.
              code:,
              # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the interchange
              # reimbursement.
              currency:
            )
            end

            sig do
              override.returns(
                {
                  adjustment:
                    T.nilable(
                      Increase::Transaction::Source::CardRefund::Interchange::Adjustment
                    ),
                  amount: String,
                  code: T.nilable(String),
                  currency:
                    Increase::Transaction::Source::CardRefund::Interchange::Currency::TaggedSymbol
                }
              )
            end
            def to_hash
            end

            class Adjustment < Increase::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Increase::Transaction::Source::CardRefund::Interchange::Adjustment,
                    Increase::Internal::AnyHash
                  )
                end

              # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
              # the interchange was adjusted.
              sig { returns(Time) }
              attr_accessor :adjusted_at

              # The adjustment amount given as a string containing a decimal number in major
              # units (so e.g., "3.14" for $3.14). The amount is a positive number if it is
              # credited to Increase and a negative number if it is debited.
              sig { returns(String) }
              attr_accessor :amount

              # The card network specific interchange code that applies after the adjustment.
              sig { returns(String) }
              attr_accessor :code

              # An adjustment the card network made to the interchange after this transaction
              # cleared, if any.
              sig do
                params(adjusted_at: Time, amount: String, code: String).returns(
                  T.attached_class
                )
              end
              def self.new(
                # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
                # the interchange was adjusted.
                adjusted_at:,
                # The adjustment amount given as a string containing a decimal number in major
                # units (so e.g., "3.14" for $3.14). The amount is a positive number if it is
                # credited to Increase and a negative number if it is debited.
                amount:,
                # The card network specific interchange code that applies after the adjustment.
                code:
              )
              end

              sig do
                override.returns(
                  { adjusted_at: Time, amount: String, code: String }
                )
              end
              def to_hash
              end
            end

            # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the interchange
            # reimbursement.
            module Currency
              extend Increase::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    Increase::Transaction::Source::CardRefund::Interchange::Currency
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              # US Dollar (USD)
              USD =
                T.let(
                  :USD,
                  Increase::Transaction::Source::CardRefund::Interchange::Currency::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Increase::Transaction::Source::CardRefund::Interchange::Currency::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          # The card network on which this transaction was processed.
          module Network
            extend Increase::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Increase::Transaction::Source::CardRefund::Network
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            # Visa
            VISA =
              T.let(
                :visa,
                Increase::Transaction::Source::CardRefund::Network::TaggedSymbol
              )

            # Pulse
            PULSE =
              T.let(
                :pulse,
                Increase::Transaction::Source::CardRefund::Network::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::Transaction::Source::CardRefund::Network::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          class NetworkIdentifiers < Increase::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Increase::Transaction::Source::CardRefund::NetworkIdentifiers,
                  Increase::Internal::AnyHash
                )
              end

            # A network assigned business ID that identifies the acquirer that processed this
            # transaction.
            sig { returns(String) }
            attr_accessor :acquirer_business_id

            # A globally unique identifier for this refund.
            sig { returns(String) }
            attr_accessor :acquirer_reference_number

            # The randomly generated 6-character Authorization Identification Response code
            # sent back to the acquirer in an approved response.
            sig { returns(T.nilable(String)) }
            attr_accessor :authorization_identification_response

            # A globally unique transaction identifier provided by the card network, used
            # across multiple life-cycle requests.
            sig { returns(T.nilable(String)) }
            attr_accessor :transaction_id

            # Network-specific identifiers for this refund.
            sig do
              params(
                acquirer_business_id: String,
                acquirer_reference_number: String,
                authorization_identification_response: T.nilable(String),
                transaction_id: T.nilable(String)
              ).returns(T.attached_class)
            end
            def self.new(
              # A network assigned business ID that identifies the acquirer that processed this
              # transaction.
              acquirer_business_id:,
              # A globally unique identifier for this refund.
              acquirer_reference_number:,
              # The randomly generated 6-character Authorization Identification Response code
              # sent back to the acquirer in an approved response.
              authorization_identification_response:,
              # A globally unique transaction identifier provided by the card network, used
              # across multiple life-cycle requests.
              transaction_id:
            )
            end

            sig do
              override.returns(
                {
                  acquirer_business_id: String,
                  acquirer_reference_number: String,
                  authorization_identification_response: T.nilable(String),
                  transaction_id: T.nilable(String)
                }
              )
            end
            def to_hash
            end
          end

          class PurchaseDetails < Increase::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Increase::Transaction::Source::CardRefund::PurchaseDetails,
                  Increase::Internal::AnyHash
                )
              end

            # Fields specific to car rentals.
            sig do
              returns(
                T.nilable(
                  Increase::Transaction::Source::CardRefund::PurchaseDetails::CarRental
                )
              )
            end
            attr_reader :car_rental

            sig do
              params(
                car_rental:
                  T.nilable(
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::CarRental::OrHash
                  )
              ).void
            end
            attr_writer :car_rental

            # An identifier from the merchant for the customer or consumer.
            sig { returns(T.nilable(String)) }
            attr_accessor :customer_reference_identifier

            # Fields specific to fleet purchases.
            sig do
              returns(
                T.nilable(
                  Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet
                )
              )
            end
            attr_reader :fleet

            sig do
              params(
                fleet:
                  T.nilable(
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::OrHash
                  )
              ).void
            end
            attr_writer :fleet

            # The state or provincial tax amount in minor units.
            sig { returns(T.nilable(Integer)) }
            attr_accessor :local_tax_amount

            # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the local tax
            # assessed.
            sig { returns(T.nilable(String)) }
            attr_accessor :local_tax_currency

            # Fields specific to lodging.
            sig do
              returns(
                T.nilable(
                  Increase::Transaction::Source::CardRefund::PurchaseDetails::Lodging
                )
              )
            end
            attr_reader :lodging

            sig do
              params(
                lodging:
                  T.nilable(
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Lodging::OrHash
                  )
              ).void
            end
            attr_writer :lodging

            # The national tax amount in minor units.
            sig { returns(T.nilable(Integer)) }
            attr_accessor :national_tax_amount

            # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the national tax
            # assessed.
            sig { returns(T.nilable(String)) }
            attr_accessor :national_tax_currency

            # An identifier from the merchant for the purchase to the issuer and cardholder.
            sig { returns(T.nilable(String)) }
            attr_accessor :purchase_identifier

            # The format of the purchase identifier.
            sig do
              returns(
                T.nilable(
                  Increase::Transaction::Source::CardRefund::PurchaseDetails::PurchaseIdentifierFormat::TaggedSymbol
                )
              )
            end
            attr_accessor :purchase_identifier_format

            # Fields specific to travel.
            sig do
              returns(
                T.nilable(
                  Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel
                )
              )
            end
            attr_reader :travel

            sig do
              params(
                travel:
                  T.nilable(
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::OrHash
                  )
              ).void
            end
            attr_writer :travel

            # Additional details about the card purchase, such as tax and industry-specific
            # fields.
            sig do
              params(
                car_rental:
                  T.nilable(
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::CarRental::OrHash
                  ),
                customer_reference_identifier: T.nilable(String),
                fleet:
                  T.nilable(
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::OrHash
                  ),
                local_tax_amount: T.nilable(Integer),
                local_tax_currency: T.nilable(String),
                lodging:
                  T.nilable(
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Lodging::OrHash
                  ),
                national_tax_amount: T.nilable(Integer),
                national_tax_currency: T.nilable(String),
                purchase_identifier: T.nilable(String),
                purchase_identifier_format:
                  T.nilable(
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::PurchaseIdentifierFormat::OrSymbol
                  ),
                travel:
                  T.nilable(
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::OrHash
                  )
              ).returns(T.attached_class)
            end
            def self.new(
              # Fields specific to car rentals.
              car_rental:,
              # An identifier from the merchant for the customer or consumer.
              customer_reference_identifier:,
              # Fields specific to fleet purchases.
              fleet:,
              # The state or provincial tax amount in minor units.
              local_tax_amount:,
              # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the local tax
              # assessed.
              local_tax_currency:,
              # Fields specific to lodging.
              lodging:,
              # The national tax amount in minor units.
              national_tax_amount:,
              # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the national tax
              # assessed.
              national_tax_currency:,
              # An identifier from the merchant for the purchase to the issuer and cardholder.
              purchase_identifier:,
              # The format of the purchase identifier.
              purchase_identifier_format:,
              # Fields specific to travel.
              travel:
            )
            end

            sig do
              override.returns(
                {
                  car_rental:
                    T.nilable(
                      Increase::Transaction::Source::CardRefund::PurchaseDetails::CarRental
                    ),
                  customer_reference_identifier: T.nilable(String),
                  fleet:
                    T.nilable(
                      Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet
                    ),
                  local_tax_amount: T.nilable(Integer),
                  local_tax_currency: T.nilable(String),
                  lodging:
                    T.nilable(
                      Increase::Transaction::Source::CardRefund::PurchaseDetails::Lodging
                    ),
                  national_tax_amount: T.nilable(Integer),
                  national_tax_currency: T.nilable(String),
                  purchase_identifier: T.nilable(String),
                  purchase_identifier_format:
                    T.nilable(
                      Increase::Transaction::Source::CardRefund::PurchaseDetails::PurchaseIdentifierFormat::TaggedSymbol
                    ),
                  travel:
                    T.nilable(
                      Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel
                    )
                }
              )
            end
            def to_hash
            end

            class CarRental < Increase::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::CarRental,
                    Increase::Internal::AnyHash
                  )
                end

              # Code indicating the vehicle's class.
              sig { returns(T.nilable(String)) }
              attr_accessor :car_class_code

              # Date the customer picked up the car or, in the case of a no-show or pre-pay
              # transaction, the scheduled pick up date.
              sig { returns(T.nilable(Date)) }
              attr_accessor :checkout_date

              # Daily rate being charged for the vehicle.
              sig { returns(T.nilable(Integer)) }
              attr_accessor :daily_rental_rate_amount

              # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the daily rental
              # rate.
              sig { returns(T.nilable(String)) }
              attr_accessor :daily_rental_rate_currency

              # Number of days the vehicle was rented.
              sig { returns(T.nilable(Integer)) }
              attr_accessor :days_rented

              # Additional charges (gas, late fee, etc.) being billed.
              sig do
                returns(
                  T.nilable(
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::CarRental::ExtraCharges::TaggedSymbol
                  )
                )
              end
              attr_accessor :extra_charges

              # Fuel charges for the vehicle.
              sig { returns(T.nilable(Integer)) }
              attr_accessor :fuel_charges_amount

              # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the fuel charges
              # assessed.
              sig { returns(T.nilable(String)) }
              attr_accessor :fuel_charges_currency

              # Any insurance being charged for the vehicle.
              sig { returns(T.nilable(Integer)) }
              attr_accessor :insurance_charges_amount

              # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the insurance
              # charges assessed.
              sig { returns(T.nilable(String)) }
              attr_accessor :insurance_charges_currency

              # An indicator that the cardholder is being billed for a reserved vehicle that was
              # not actually rented (that is, a "no-show" charge).
              sig do
                returns(
                  T.nilable(
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::CarRental::NoShowIndicator::TaggedSymbol
                  )
                )
              end
              attr_accessor :no_show_indicator

              # Charges for returning the vehicle at a different location than where it was
              # picked up.
              sig { returns(T.nilable(Integer)) }
              attr_accessor :one_way_drop_off_charges_amount

              # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the one-way
              # drop-off charges assessed.
              sig { returns(T.nilable(String)) }
              attr_accessor :one_way_drop_off_charges_currency

              # Name of the person renting the vehicle.
              sig { returns(T.nilable(String)) }
              attr_accessor :renter_name

              # Weekly rate being charged for the vehicle.
              sig { returns(T.nilable(Integer)) }
              attr_accessor :weekly_rental_rate_amount

              # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the weekly
              # rental rate.
              sig { returns(T.nilable(String)) }
              attr_accessor :weekly_rental_rate_currency

              # Fields specific to car rentals.
              sig do
                params(
                  car_class_code: T.nilable(String),
                  checkout_date: T.nilable(Date),
                  daily_rental_rate_amount: T.nilable(Integer),
                  daily_rental_rate_currency: T.nilable(String),
                  days_rented: T.nilable(Integer),
                  extra_charges:
                    T.nilable(
                      Increase::Transaction::Source::CardRefund::PurchaseDetails::CarRental::ExtraCharges::OrSymbol
                    ),
                  fuel_charges_amount: T.nilable(Integer),
                  fuel_charges_currency: T.nilable(String),
                  insurance_charges_amount: T.nilable(Integer),
                  insurance_charges_currency: T.nilable(String),
                  no_show_indicator:
                    T.nilable(
                      Increase::Transaction::Source::CardRefund::PurchaseDetails::CarRental::NoShowIndicator::OrSymbol
                    ),
                  one_way_drop_off_charges_amount: T.nilable(Integer),
                  one_way_drop_off_charges_currency: T.nilable(String),
                  renter_name: T.nilable(String),
                  weekly_rental_rate_amount: T.nilable(Integer),
                  weekly_rental_rate_currency: T.nilable(String)
                ).returns(T.attached_class)
              end
              def self.new(
                # Code indicating the vehicle's class.
                car_class_code:,
                # Date the customer picked up the car or, in the case of a no-show or pre-pay
                # transaction, the scheduled pick up date.
                checkout_date:,
                # Daily rate being charged for the vehicle.
                daily_rental_rate_amount:,
                # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the daily rental
                # rate.
                daily_rental_rate_currency:,
                # Number of days the vehicle was rented.
                days_rented:,
                # Additional charges (gas, late fee, etc.) being billed.
                extra_charges:,
                # Fuel charges for the vehicle.
                fuel_charges_amount:,
                # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the fuel charges
                # assessed.
                fuel_charges_currency:,
                # Any insurance being charged for the vehicle.
                insurance_charges_amount:,
                # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the insurance
                # charges assessed.
                insurance_charges_currency:,
                # An indicator that the cardholder is being billed for a reserved vehicle that was
                # not actually rented (that is, a "no-show" charge).
                no_show_indicator:,
                # Charges for returning the vehicle at a different location than where it was
                # picked up.
                one_way_drop_off_charges_amount:,
                # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the one-way
                # drop-off charges assessed.
                one_way_drop_off_charges_currency:,
                # Name of the person renting the vehicle.
                renter_name:,
                # Weekly rate being charged for the vehicle.
                weekly_rental_rate_amount:,
                # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the weekly
                # rental rate.
                weekly_rental_rate_currency:
              )
              end

              sig do
                override.returns(
                  {
                    car_class_code: T.nilable(String),
                    checkout_date: T.nilable(Date),
                    daily_rental_rate_amount: T.nilable(Integer),
                    daily_rental_rate_currency: T.nilable(String),
                    days_rented: T.nilable(Integer),
                    extra_charges:
                      T.nilable(
                        Increase::Transaction::Source::CardRefund::PurchaseDetails::CarRental::ExtraCharges::TaggedSymbol
                      ),
                    fuel_charges_amount: T.nilable(Integer),
                    fuel_charges_currency: T.nilable(String),
                    insurance_charges_amount: T.nilable(Integer),
                    insurance_charges_currency: T.nilable(String),
                    no_show_indicator:
                      T.nilable(
                        Increase::Transaction::Source::CardRefund::PurchaseDetails::CarRental::NoShowIndicator::TaggedSymbol
                      ),
                    one_way_drop_off_charges_amount: T.nilable(Integer),
                    one_way_drop_off_charges_currency: T.nilable(String),
                    renter_name: T.nilable(String),
                    weekly_rental_rate_amount: T.nilable(Integer),
                    weekly_rental_rate_currency: T.nilable(String)
                  }
                )
              end
              def to_hash
              end

              # Additional charges (gas, late fee, etc.) being billed.
              module ExtraCharges
                extend Increase::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Increase::Transaction::Source::CardRefund::PurchaseDetails::CarRental::ExtraCharges
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                # No extra charge
                NO_EXTRA_CHARGE =
                  T.let(
                    :no_extra_charge,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::CarRental::ExtraCharges::TaggedSymbol
                  )

                # Gas
                GAS =
                  T.let(
                    :gas,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::CarRental::ExtraCharges::TaggedSymbol
                  )

                # Extra mileage
                EXTRA_MILEAGE =
                  T.let(
                    :extra_mileage,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::CarRental::ExtraCharges::TaggedSymbol
                  )

                # Late return
                LATE_RETURN =
                  T.let(
                    :late_return,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::CarRental::ExtraCharges::TaggedSymbol
                  )

                # One way service fee
                ONE_WAY_SERVICE_FEE =
                  T.let(
                    :one_way_service_fee,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::CarRental::ExtraCharges::TaggedSymbol
                  )

                # Parking violation
                PARKING_VIOLATION =
                  T.let(
                    :parking_violation,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::CarRental::ExtraCharges::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Increase::Transaction::Source::CardRefund::PurchaseDetails::CarRental::ExtraCharges::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # An indicator that the cardholder is being billed for a reserved vehicle that was
              # not actually rented (that is, a "no-show" charge).
              module NoShowIndicator
                extend Increase::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Increase::Transaction::Source::CardRefund::PurchaseDetails::CarRental::NoShowIndicator
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                # Not applicable
                NOT_APPLICABLE =
                  T.let(
                    :not_applicable,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::CarRental::NoShowIndicator::TaggedSymbol
                  )

                # No show for specialized vehicle
                NO_SHOW_FOR_SPECIALIZED_VEHICLE =
                  T.let(
                    :no_show_for_specialized_vehicle,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::CarRental::NoShowIndicator::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Increase::Transaction::Source::CardRefund::PurchaseDetails::CarRental::NoShowIndicator::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end
            end

            class Fleet < Increase::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet,
                    Increase::Internal::AnyHash
                  )
                end

              # The fleet employee number.
              sig { returns(T.nilable(String)) }
              attr_accessor :employee_number

              # The quantity of fuel purchased, given as a string containing a decimal number in
              # the indicated unit of measure.
              sig { returns(T.nilable(String)) }
              attr_accessor :fuel_quantity

              # The type of fuel purchased.
              sig do
                returns(
                  T.nilable(
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )
                )
              end
              attr_accessor :fuel_type

              # The cost per unit of fuel in minor units.
              sig { returns(T.nilable(Integer)) }
              attr_accessor :fuel_unit_cost_amount

              # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the fuel unit
              # cost.
              sig { returns(T.nilable(String)) }
              attr_accessor :fuel_unit_cost_currency

              # The unit of measure for the fuel quantity.
              sig do
                returns(
                  T.nilable(
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelUnitOfMeasure::TaggedSymbol
                  )
                )
              end
              attr_accessor :fuel_unit_of_measure

              # The gross fuel price in minor units.
              sig { returns(T.nilable(Integer)) }
              attr_accessor :gross_fuel_price_amount

              # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the gross fuel
              # price.
              sig { returns(T.nilable(String)) }
              attr_accessor :gross_fuel_price_currency

              # The gross non-fuel price in minor units.
              sig { returns(T.nilable(Integer)) }
              attr_accessor :gross_non_fuel_price_amount

              # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the gross
              # non-fuel price.
              sig { returns(T.nilable(String)) }
              attr_accessor :gross_non_fuel_price_currency

              # The net fuel price in minor units.
              sig { returns(T.nilable(Integer)) }
              attr_accessor :net_fuel_price_amount

              # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the net fuel
              # price.
              sig { returns(T.nilable(String)) }
              attr_accessor :net_fuel_price_currency

              # The net non-fuel price in minor units.
              sig { returns(T.nilable(Integer)) }
              attr_accessor :net_non_fuel_price_amount

              # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the net non-fuel
              # price.
              sig { returns(T.nilable(String)) }
              attr_accessor :net_non_fuel_price_currency

              # The non-fuel products and services purchased, as reported by the merchant.
              sig do
                returns(
                  T.nilable(
                    T::Array[
                      Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                    ]
                  )
                )
              end
              attr_accessor :non_fuel_product_codes

              # The odometer reading reported by the merchant.
              sig { returns(T.nilable(Integer)) }
              attr_accessor :odometer_reading

              # The type of fleet purchase.
              sig do
                returns(
                  T.nilable(
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::PurchaseType::TaggedSymbol
                  )
                )
              end
              attr_accessor :purchase_type

              # The type of service provided.
              sig do
                returns(
                  T.nilable(
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::ServiceType::TaggedSymbol
                  )
                )
              end
              attr_accessor :service_type

              # The fleet trailer number.
              sig { returns(T.nilable(String)) }
              attr_accessor :trailer_number

              # Fields specific to fleet purchases.
              sig do
                params(
                  employee_number: T.nilable(String),
                  fuel_quantity: T.nilable(String),
                  fuel_type:
                    T.nilable(
                      Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::OrSymbol
                    ),
                  fuel_unit_cost_amount: T.nilable(Integer),
                  fuel_unit_cost_currency: T.nilable(String),
                  fuel_unit_of_measure:
                    T.nilable(
                      Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelUnitOfMeasure::OrSymbol
                    ),
                  gross_fuel_price_amount: T.nilable(Integer),
                  gross_fuel_price_currency: T.nilable(String),
                  gross_non_fuel_price_amount: T.nilable(Integer),
                  gross_non_fuel_price_currency: T.nilable(String),
                  net_fuel_price_amount: T.nilable(Integer),
                  net_fuel_price_currency: T.nilable(String),
                  net_non_fuel_price_amount: T.nilable(Integer),
                  net_non_fuel_price_currency: T.nilable(String),
                  non_fuel_product_codes:
                    T.nilable(
                      T::Array[
                        Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::OrSymbol
                      ]
                    ),
                  odometer_reading: T.nilable(Integer),
                  purchase_type:
                    T.nilable(
                      Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::PurchaseType::OrSymbol
                    ),
                  service_type:
                    T.nilable(
                      Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::ServiceType::OrSymbol
                    ),
                  trailer_number: T.nilable(String)
                ).returns(T.attached_class)
              end
              def self.new(
                # The fleet employee number.
                employee_number:,
                # The quantity of fuel purchased, given as a string containing a decimal number in
                # the indicated unit of measure.
                fuel_quantity:,
                # The type of fuel purchased.
                fuel_type:,
                # The cost per unit of fuel in minor units.
                fuel_unit_cost_amount:,
                # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the fuel unit
                # cost.
                fuel_unit_cost_currency:,
                # The unit of measure for the fuel quantity.
                fuel_unit_of_measure:,
                # The gross fuel price in minor units.
                gross_fuel_price_amount:,
                # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the gross fuel
                # price.
                gross_fuel_price_currency:,
                # The gross non-fuel price in minor units.
                gross_non_fuel_price_amount:,
                # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the gross
                # non-fuel price.
                gross_non_fuel_price_currency:,
                # The net fuel price in minor units.
                net_fuel_price_amount:,
                # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the net fuel
                # price.
                net_fuel_price_currency:,
                # The net non-fuel price in minor units.
                net_non_fuel_price_amount:,
                # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the net non-fuel
                # price.
                net_non_fuel_price_currency:,
                # The non-fuel products and services purchased, as reported by the merchant.
                non_fuel_product_codes:,
                # The odometer reading reported by the merchant.
                odometer_reading:,
                # The type of fleet purchase.
                purchase_type:,
                # The type of service provided.
                service_type:,
                # The fleet trailer number.
                trailer_number:
              )
              end

              sig do
                override.returns(
                  {
                    employee_number: T.nilable(String),
                    fuel_quantity: T.nilable(String),
                    fuel_type:
                      T.nilable(
                        Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                      ),
                    fuel_unit_cost_amount: T.nilable(Integer),
                    fuel_unit_cost_currency: T.nilable(String),
                    fuel_unit_of_measure:
                      T.nilable(
                        Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelUnitOfMeasure::TaggedSymbol
                      ),
                    gross_fuel_price_amount: T.nilable(Integer),
                    gross_fuel_price_currency: T.nilable(String),
                    gross_non_fuel_price_amount: T.nilable(Integer),
                    gross_non_fuel_price_currency: T.nilable(String),
                    net_fuel_price_amount: T.nilable(Integer),
                    net_fuel_price_currency: T.nilable(String),
                    net_non_fuel_price_amount: T.nilable(Integer),
                    net_non_fuel_price_currency: T.nilable(String),
                    non_fuel_product_codes:
                      T.nilable(
                        T::Array[
                          Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                        ]
                      ),
                    odometer_reading: T.nilable(Integer),
                    purchase_type:
                      T.nilable(
                        Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::PurchaseType::TaggedSymbol
                      ),
                    service_type:
                      T.nilable(
                        Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::ServiceType::TaggedSymbol
                      ),
                    trailer_number: T.nilable(String)
                  }
                )
              end
              def to_hash
              end

              # The type of fuel purchased.
              module FuelType
                extend Increase::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                # Regular
                REGULAR =
                  T.let(
                    :regular,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Mid or plus
                MID_OR_PLUS =
                  T.let(
                    :mid_or_plus,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Premium or super
                PREMIUM_OR_SUPER =
                  T.let(
                    :premium_or_super,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Mid or plus 2
                MID_OR_PLUS_2 =
                  T.let(
                    :mid_or_plus_2,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Premium or super 2
                PREMIUM_OR_SUPER_2 =
                  T.let(
                    :premium_or_super_2,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Regular ethanol 5% blend outside the United States
                REGULAR_ETHANOL_5_BLEND_NON_US =
                  T.let(
                    :regular_ethanol_5_blend_non_us,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Mid or plus ethanol 5% blend outside the United States
                MID_OR_PLUS_ETHANOL_5_BLEND_NON_US =
                  T.let(
                    :mid_or_plus_ethanol_5_blend_non_us,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Premium or super ethanol 5% blend outside the United States
                PREMIUM_OR_SUPER_ETHANOL_5_BLEND_NON_US =
                  T.let(
                    :premium_or_super_ethanol_5_blend_non_us,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Ethanol 7.7% blend
                ETHANOL_7_7_BLEND =
                  T.let(
                    :ethanol_7_7_blend,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Mid or plus 2 ethanol 5% blend outside the United States
                MID_OR_PLUS_2_ETHANOL_5_BLEND_NON_US =
                  T.let(
                    :mid_or_plus_2_ethanol_5_blend_non_us,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Green gasoline regular
                GREEN_GASOLINE_REGULAR =
                  T.let(
                    :green_gasoline_regular,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Green gasoline mid or plus
                GREEN_GASOLINE_MID_OR_PLUS =
                  T.let(
                    :green_gasoline_mid_or_plus,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Green gasoline premium or super
                GREEN_GASOLINE_PREMIUM_OR_SUPER =
                  T.let(
                    :green_gasoline_premium_or_super,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Regular diesel 2
                REGULAR_DIESEL_2 =
                  T.let(
                    :regular_diesel_2,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Premium diesel 2
                PREMIUM_DIESEL_2 =
                  T.let(
                    :premium_diesel_2,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Regular diesel 1
                REGULAR_DIESEL_1 =
                  T.let(
                    :regular_diesel_1,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Compressed natural gas
                COMPRESSED_NATURAL_GAS =
                  T.let(
                    :compressed_natural_gas,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Liquid propane gas
                LIQUID_PROPANE_GAS =
                  T.let(
                    :liquid_propane_gas,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Liquid natural gas
                LIQUID_NATURAL_GAS =
                  T.let(
                    :liquid_natural_gas,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # E85
                E85 =
                  T.let(
                    :e85,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Regular reformulated
                REGULAR_REFORMULATED =
                  T.let(
                    :regular_reformulated,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Mid or plus reformulated
                MID_OR_PLUS_REFORMULATED =
                  T.let(
                    :mid_or_plus_reformulated,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Premium or super reformulated
                PREMIUM_OR_SUPER_REFORMULATED =
                  T.let(
                    :premium_or_super_reformulated,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Mid or plus 2 reformulated
                MID_OR_PLUS_2_REFORMULATED =
                  T.let(
                    :mid_or_plus_2_reformulated,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Premium or super 2 reformulated
                PREMIUM_OR_SUPER_2_REFORMULATED =
                  T.let(
                    :premium_or_super_2_reformulated,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Diesel off-road 1/2 non-taxable
                DIESEL_OFF_ROAD_1_2_NON_TAXABLE =
                  T.let(
                    :diesel_off_road_1_2_non_taxable,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Diesel off-road non-taxable
                DIESEL_OFF_ROAD_NON_TAXABLE =
                  T.let(
                    :diesel_off_road_non_taxable,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Biodiesel blend off-road non-taxable
                BIODIESEL_BLEND_OFF_ROAD_NON_TAXABLE =
                  T.let(
                    :biodiesel_blend_off_road_non_taxable,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Racing fuel
                RACING_FUEL =
                  T.let(
                    :racing_fuel,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Mid or plus 2 ethanol 10% blend
                MID_OR_PLUS_2_ETHANOL_10_BLEND =
                  T.let(
                    :mid_or_plus_2_ethanol_10_blend,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Premium or super 2 ethanol 10% blend
                PREMIUM_OR_SUPER_2_ETHANOL_10_BLEND =
                  T.let(
                    :premium_or_super_2_ethanol_10_blend,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Mid or plus ethanol 2–15% blend
                MID_OR_PLUS_ETHANOL_2_15_BLEND =
                  T.let(
                    :mid_or_plus_ethanol_2_15_blend,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Premium or super ethanol 2–15% blend
                PREMIUM_OR_SUPER_ETHANOL_2_15_BLEND =
                  T.let(
                    :premium_or_super_ethanol_2_15_blend,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Premium or super 2 ethanol 5% blend outside the United States
                PREMIUM_OR_SUPER_2_ETHANOL_5_BLEND_NON_US =
                  T.let(
                    :premium_or_super_2_ethanol_5_blend_non_us,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Regular ethanol 10% blend
                REGULAR_ETHANOL_10_BLEND =
                  T.let(
                    :regular_ethanol_10_blend,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Mid or plus ethanol 10% blend
                MID_OR_PLUS_ETHANOL_10_BLEND =
                  T.let(
                    :mid_or_plus_ethanol_10_blend,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Premium or super ethanol 10% blend
                PREMIUM_OR_SUPER_ETHANOL_10_BLEND =
                  T.let(
                    :premium_or_super_ethanol_10_blend,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # B2 diesel blend 2% biodiesel
                B2_DIESEL_BLEND_2_BIODIESEL =
                  T.let(
                    :b2_diesel_blend_2_biodiesel,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # B5 diesel blend 5% biodiesel
                B5_DIESEL_BLEND_5_BIODIESEL =
                  T.let(
                    :b5_diesel_blend_5_biodiesel,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # B10 diesel blend 10% biodiesel
                B10_DIESEL_BLEND_10_BIODIESEL =
                  T.let(
                    :b10_diesel_blend_10_biodiesel,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # B11 diesel blend 11% biodiesel
                B11_DIESEL_BLEND_11_BIODIESEL =
                  T.let(
                    :b11_diesel_blend_11_biodiesel,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # B15 diesel blend 15% biodiesel
                B15_DIESEL_BLEND_15_BIODIESEL =
                  T.let(
                    :b15_diesel_blend_15_biodiesel,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # B20 diesel blend 20% biodiesel
                B20_DIESEL_BLEND_20_BIODIESEL =
                  T.let(
                    :b20_diesel_blend_20_biodiesel,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # B100 diesel blend 100% biodiesel
                B100_DIESEL_BLEND_100_BIODIESEL =
                  T.let(
                    :b100_diesel_blend_100_biodiesel,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # B1 diesel blend 1% biodiesel
                B1_DIESEL_BLEND_1_BIODIESEL =
                  T.let(
                    :b1_diesel_blend_1_biodiesel,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Additized diesel 2
                ADDITIZED_DIESEL_2 =
                  T.let(
                    :additized_diesel_2,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Additized diesel 3
                ADDITIZED_DIESEL_3 =
                  T.let(
                    :additized_diesel_3,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # B7 diesel blend 7% biodiesel outside the United States
                B7_DIESEL_BLEND_7_BIODIESEL_NON_US =
                  T.let(
                    :b7_diesel_blend_7_biodiesel_non_us,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # B7 premium diesel blend 7% biodiesel outside the United States
                B7_PREMIUM_DIESEL_BLEND_7_BIODIESEL_NON_US =
                  T.let(
                    :b7_premium_diesel_blend_7_biodiesel_non_us,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Renewable diesel R95 or greater
                RENEWABLE_DIESEL_R95_OR_GREATER =
                  T.let(
                    :renewable_diesel_r95_or_greater,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Renewable diesel biodiesel 6% to 20%
                RENEWABLE_DIESEL_BIODIESEL_6_TO_20 =
                  T.let(
                    :renewable_diesel_biodiesel_6_to_20,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Diesel exhaust fluid pump
                DIESEL_EXHAUST_FLUID_PUMP =
                  T.let(
                    :diesel_exhaust_fluid_pump,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Premium diesel 1
                PREMIUM_DIESEL_1 =
                  T.let(
                    :premium_diesel_1,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Regular ethanol 15% blend
                REGULAR_ETHANOL_15_BLEND =
                  T.let(
                    :regular_ethanol_15_blend,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Mid or plus ethanol 15% blend
                MID_OR_PLUS_ETHANOL_15_BLEND =
                  T.let(
                    :mid_or_plus_ethanol_15_blend,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Premium or super ethanol 15% blend
                PREMIUM_OR_SUPER_ETHANOL_15_BLEND =
                  T.let(
                    :premium_or_super_ethanol_15_blend,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Premium diesel blend less than 20% biodiesel
                PREMIUM_DIESEL_BLEND_LESS_THAN_20_BIODIESEL =
                  T.let(
                    :premium_diesel_blend_less_than_20_biodiesel,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Premium diesel blend 20% or more biodiesel
                PREMIUM_DIESEL_BLEND_20_OR_MORE_BIODIESEL =
                  T.let(
                    :premium_diesel_blend_20_or_more_biodiesel,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # B75 diesel blend 75% biodiesel
                B75_DIESEL_BLEND_75_BIODIESEL =
                  T.let(
                    :b75_diesel_blend_75_biodiesel,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # B99 diesel blend 99% biodiesel
                B99_DIESEL_BLEND_99_BIODIESEL =
                  T.let(
                    :b99_diesel_blend_99_biodiesel,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Reserved for preauthorization use only
                RESERVED_FOR_PREAUTHORIZATION_USE_ONLY =
                  T.let(
                    :reserved_for_preauthorization_use_only,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Undefined fuel reserved for proprietary use
                UNDEFINED_FUEL_RESERVED_FOR_PROPRIETARY_USE =
                  T.let(
                    :undefined_fuel_reserved_for_proprietary_use,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Miscellaneous fuel
                MISCELLANEOUS_FUEL =
                  T.let(
                    :miscellaneous_fuel,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Jet fuel
                JET_FUEL =
                  T.let(
                    :jet_fuel,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Aviation fuel regular
                AVIATION_FUEL_REGULAR =
                  T.let(
                    :aviation_fuel_regular,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Aviation fuel premium
                AVIATION_FUEL_PREMIUM =
                  T.let(
                    :aviation_fuel_premium,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Aviation fuel JP8
                AVIATION_FUEL_JP8 =
                  T.let(
                    :aviation_fuel_jp8,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Aviation fuel 4
                AVIATION_FUEL_4 =
                  T.let(
                    :aviation_fuel_4,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Aviation fuel 5
                AVIATION_FUEL_5 =
                  T.let(
                    :aviation_fuel_5,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Biojet diesel
                BIOJET_DIESEL =
                  T.let(
                    :biojet_diesel,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Aviation biofuel gasoline
                AVIATION_BIOFUEL_GASOLINE =
                  T.let(
                    :aviation_biofuel_gasoline,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Undefined aviation fuel reserved for proprietary use
                UNDEFINED_AVIATION_FUEL_RESERVED_FOR_PROPRIETARY_USE =
                  T.let(
                    :undefined_aviation_fuel_reserved_for_proprietary_use,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Miscellaneous aviation fuel
                MISCELLANEOUS_AVIATION_FUEL =
                  T.let(
                    :miscellaneous_aviation_fuel,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Marine fuel 1
                MARINE_FUEL_1 =
                  T.let(
                    :marine_fuel_1,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Marine fuel 2
                MARINE_FUEL_2 =
                  T.let(
                    :marine_fuel_2,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Marine fuel 3
                MARINE_FUEL_3 =
                  T.let(
                    :marine_fuel_3,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Marine fuel 4
                MARINE_FUEL_4 =
                  T.let(
                    :marine_fuel_4,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Marine fuel 5
                MARINE_FUEL_5 =
                  T.let(
                    :marine_fuel_5,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Marine other
                MARINE_OTHER =
                  T.let(
                    :marine_other,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Marine diesel
                MARINE_DIESEL =
                  T.let(
                    :marine_diesel,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Miscellaneous marine fuel
                MISCELLANEOUS_MARINE_FUEL =
                  T.let(
                    :miscellaneous_marine_fuel,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Kerosene low sulfur
                KEROSENE_LOW_SULFUR =
                  T.let(
                    :kerosene_low_sulfur,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # White gas
                WHITE_GAS =
                  T.let(
                    :white_gas,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Heating oil
                HEATING_OIL =
                  T.let(
                    :heating_oil,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Other fuel non-taxable
                OTHER_FUEL_NON_TAXABLE =
                  T.let(
                    :other_fuel_non_taxable,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Kerosene ultra low sulfur
                KEROSENE_ULTRA_LOW_SULFUR =
                  T.let(
                    :kerosene_ultra_low_sulfur,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Kerosene low sulfur non-taxable
                KEROSENE_LOW_SULFUR_NON_TAXABLE =
                  T.let(
                    :kerosene_low_sulfur_non_taxable,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Kerosene ultra low sulfur non-taxable
                KEROSENE_ULTRA_LOW_SULFUR_NON_TAXABLE =
                  T.let(
                    :kerosene_ultra_low_sulfur_non_taxable,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Electric vehicle charging level 1 110 volt
                ELECTRIC_VEHICLE_CHARGING_LEVEL_1_110_VOLT =
                  T.let(
                    :electric_vehicle_charging_level_1_110_volt,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Electric vehicle charging level 2 240 volt
                ELECTRIC_VEHICLE_CHARGING_LEVEL_2_240_VOLT =
                  T.let(
                    :electric_vehicle_charging_level_2_240_volt,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Electric vehicle charging level 3 480 volt
                ELECTRIC_VEHICLE_CHARGING_LEVEL_3_480_VOLT =
                  T.let(
                    :electric_vehicle_charging_level_3_480_volt,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Biodiesel blend 2% off-road non-taxable
                BIODIESEL_BLEND_2_OFF_ROAD_NON_TAXABLE =
                  T.let(
                    :biodiesel_blend_2_off_road_non_taxable,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Biodiesel blend 5% off-road non-taxable
                BIODIESEL_BLEND_5_OFF_ROAD_NON_TAXABLE =
                  T.let(
                    :biodiesel_blend_5_off_road_non_taxable,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Biodiesel blend 10% off-road non-taxable
                BIODIESEL_BLEND_10_OFF_ROAD_NON_TAXABLE =
                  T.let(
                    :biodiesel_blend_10_off_road_non_taxable,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Biodiesel blend 11% off-road non-taxable
                BIODIESEL_BLEND_11_OFF_ROAD_NON_TAXABLE =
                  T.let(
                    :biodiesel_blend_11_off_road_non_taxable,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Biodiesel blend 15% off-road non-taxable
                BIODIESEL_BLEND_15_OFF_ROAD_NON_TAXABLE =
                  T.let(
                    :biodiesel_blend_15_off_road_non_taxable,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Biodiesel blend 20% off-road non-taxable
                BIODIESEL_BLEND_20_OFF_ROAD_NON_TAXABLE =
                  T.let(
                    :biodiesel_blend_20_off_road_non_taxable,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Diesel 1 off-road non-taxable
                DIESEL_1_OFF_ROAD_NON_TAXABLE =
                  T.let(
                    :diesel_1_off_road_non_taxable,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Diesel 2 off-road non-taxable
                DIESEL_2_OFF_ROAD_NON_TAXABLE =
                  T.let(
                    :diesel_2_off_road_non_taxable,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Diesel 1 premium off-road non-taxable
                DIESEL_1_PREMIUM_OFF_ROAD_NON_TAXABLE =
                  T.let(
                    :diesel_1_premium_off_road_non_taxable,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Diesel 2 premium off-road non-taxable
                DIESEL_2_PREMIUM_OFF_ROAD_NON_TAXABLE =
                  T.let(
                    :diesel_2_premium_off_road_non_taxable,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Additive dosage
                ADDITIVE_DOSAGE =
                  T.let(
                    :additive_dosage,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Ethanol blends E16 to E84
                ETHANOL_BLENDS_E16_TO_E84 =
                  T.let(
                    :ethanol_blends_e16_to_e84,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Low octane unleaded
                LOW_OCTANE_UNLEADED =
                  T.let(
                    :low_octane_unleaded,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Blended diesel 1 and 2
                BLENDED_DIESEL_1_AND_2 =
                  T.let(
                    :blended_diesel_1_and_2,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Off-road regular non-taxable
                OFF_ROAD_REGULAR_NON_TAXABLE =
                  T.let(
                    :off_road_regular_non_taxable,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Off-road mid or plus non-taxable
                OFF_ROAD_MID_OR_PLUS_NON_TAXABLE =
                  T.let(
                    :off_road_mid_or_plus_non_taxable,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Off-road premium or super non-taxable
                OFF_ROAD_PREMIUM_OR_SUPER_NON_TAXABLE =
                  T.let(
                    :off_road_premium_or_super_non_taxable,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Off-road mid or plus 2 non-taxable
                OFF_ROAD_MID_OR_PLUS_2_NON_TAXABLE =
                  T.let(
                    :off_road_mid_or_plus_2_non_taxable,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Off-road premium or super 2 non-taxable
                OFF_ROAD_PREMIUM_OR_SUPER_2_NON_TAXABLE =
                  T.let(
                    :off_road_premium_or_super_2_non_taxable,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Recreational fuel 90 octane
                RECREATIONAL_FUEL_90_OCTANE =
                  T.let(
                    :recreational_fuel_90_octane,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Hydrogen H35
                HYDROGEN_H35 =
                  T.let(
                    :hydrogen_h35,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Hydrogen H70
                HYDROGEN_H70 =
                  T.let(
                    :hydrogen_h70,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Renewable diesel R95 or greater off-road non-taxable
                RENEWABLE_DIESEL_R95_OR_GREATER_OFF_ROAD_NON_TAXABLE =
                  T.let(
                    :renewable_diesel_r95_or_greater_off_road_non_taxable,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Biodiesel blend 1% off-road non-taxable
                BIODIESEL_BLEND_1_OFF_ROAD_NON_TAXABLE =
                  T.let(
                    :biodiesel_blend_1_off_road_non_taxable,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Biodiesel blend 75% off-road non-taxable
                BIODIESEL_BLEND_75_OFF_ROAD_NON_TAXABLE =
                  T.let(
                    :biodiesel_blend_75_off_road_non_taxable,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Biodiesel blend 99% off-road non-taxable
                BIODIESEL_BLEND_99_OFF_ROAD_NON_TAXABLE =
                  T.let(
                    :biodiesel_blend_99_off_road_non_taxable,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Biodiesel blend 100% off-road non-taxable
                BIODIESEL_BLEND_100_OFF_ROAD_NON_TAXABLE =
                  T.let(
                    :biodiesel_blend_100_off_road_non_taxable,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Renewable diesel biodiesel 6% to 20% off-road non-taxable
                RENEWABLE_DIESEL_BIODIESEL_6_TO_20_OFF_ROAD_NON_TAXABLE =
                  T.let(
                    :renewable_diesel_biodiesel_6_to_20_off_road_non_taxable,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Renewable diesel R25 hydrotreated vegetable oil 25% blend
                RENEWABLE_DIESEL_R25_HYDROTREATED_VEGETABLE_OIL_25_BLEND =
                  T.let(
                    :renewable_diesel_r25_hydrotreated_vegetable_oil_25_blend,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Electric vehicle charging level 4 800 volt
                ELECTRIC_VEHICLE_CHARGING_LEVEL_4_800_VOLT =
                  T.let(
                    :electric_vehicle_charging_level_4_800_volt,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Electric vehicle charging level 5 megawatt
                ELECTRIC_VEHICLE_CHARGING_LEVEL_5_MEGAWATT =
                  T.let(
                    :electric_vehicle_charging_level_5_megawatt,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Hydrotreated vegetable oil 100
                HYDROTREATED_VEGETABLE_OIL_100 =
                  T.let(
                    :hydrotreated_vegetable_oil_100,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Bio compressed natural gas
                BIO_COMPRESSED_NATURAL_GAS =
                  T.let(
                    :bio_compressed_natural_gas,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Miscellaneous other fuel
                MISCELLANEOUS_OTHER_FUEL =
                  T.let(
                    :miscellaneous_other_fuel,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # The unit of measure for the fuel quantity.
              module FuelUnitOfMeasure
                extend Increase::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelUnitOfMeasure
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                # Liter
                LITER =
                  T.let(
                    :liter,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelUnitOfMeasure::TaggedSymbol
                  )

                # US gallon
                US_GALLON =
                  T.let(
                    :us_gallon,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelUnitOfMeasure::TaggedSymbol
                  )

                # Imperial gallon
                IMPERIAL_GALLON =
                  T.let(
                    :imperial_gallon,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelUnitOfMeasure::TaggedSymbol
                  )

                # Kilogram
                KILOGRAM =
                  T.let(
                    :kilogram,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelUnitOfMeasure::TaggedSymbol
                  )

                # Pound
                POUND =
                  T.let(
                    :pound,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelUnitOfMeasure::TaggedSymbol
                  )

                # Charging minutes
                CHARGING_MINUTES =
                  T.let(
                    :charging_minutes,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelUnitOfMeasure::TaggedSymbol
                  )

                # Kilowatt hour
                KILOWATT_HOUR =
                  T.let(
                    :kilowatt_hour,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelUnitOfMeasure::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::FuelUnitOfMeasure::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              module NonFuelProductCode
                extend Increase::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                # Motor oil
                MOTOR_OIL =
                  T.let(
                    :motor_oil,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Oil change
                OIL_CHANGE =
                  T.let(
                    :oil_change,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Engine service
                ENGINE_SERVICE =
                  T.let(
                    :engine_service,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Transmission service
                TRANSMISSION_SERVICE =
                  T.let(
                    :transmission_service,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Brake service
                BRAKE_SERVICE =
                  T.let(
                    :brake_service,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Repairs
                REPAIRS =
                  T.let(
                    :repairs,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Tires, batteries, and accessories
                TIRES_BATTERIES_AND_ACCESSORIES =
                  T.let(
                    :tires_batteries_and_accessories,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Tires
                TIRES =
                  T.let(
                    :tires,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Batteries
                BATTERIES =
                  T.let(
                    :batteries,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Vehicle accessories
                VEHICLE_ACCESSORIES =
                  T.let(
                    :vehicle_accessories,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Vehicle glass
                VEHICLE_GLASS =
                  T.let(
                    :vehicle_glass,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Car wash
                CAR_WASH =
                  T.let(
                    :car_wash,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # De-icing
                DE_ICING =
                  T.let(
                    :de_icing,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Auxiliary power unit or aircraft jump seat
                AUXILIARY_POWER_UNIT_OR_AIRCRAFT_JUMP_SEAT =
                  T.let(
                    :auxiliary_power_unit_or_aircraft_jump_seat,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Hangar fee
                HANGAR_FEE =
                  T.let(
                    :hangar_fee,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Landing fee
                LANDING_FEE =
                  T.let(
                    :landing_fee,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Ramp fees
                RAMP_FEES =
                  T.let(
                    :ramp_fees,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Call out fee
                CALL_OUT_FEE =
                  T.let(
                    :call_out_fee,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Aircraft rental
                AIRCRAFT_RENTAL =
                  T.let(
                    :aircraft_rental,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Instruction fee
                INSTRUCTION_FEE =
                  T.let(
                    :instruction_fee,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Miscellaneous aviation products and services
                MISCELLANEOUS_AVIATION_PRODUCTS_SERVICES =
                  T.let(
                    :miscellaneous_aviation_products_services,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Flight planning fees
                FLIGHT_PLANNING_FEES =
                  T.let(
                    :flight_planning_fees,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Weather fees
                WEATHER_FEES =
                  T.let(
                    :weather_fees,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Charter fee
                CHARTER_FEE =
                  T.let(
                    :charter_fee,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Aircraft ground hauling
                AIRCRAFT_GROUND_HAULING =
                  T.let(
                    :aircraft_ground_hauling,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Communication fee
                COMMUNICATION_FEE =
                  T.let(
                    :communication_fee,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Aircraft cleaning
                AIRCRAFT_CLEANING =
                  T.let(
                    :aircraft_cleaning,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Cargo handling
                CARGO_HANDLING =
                  T.let(
                    :cargo_handling,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Aircraft accessories
                AIRCRAFT_ACCESSORIES =
                  T.let(
                    :aircraft_accessories,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Avionics
                AVIONICS =
                  T.let(
                    :avionics,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Aircraft maintenance
                AIRCRAFT_MAINTENANCE =
                  T.let(
                    :aircraft_maintenance,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Aircraft fuel additive
                AIRCRAFT_FUEL_ADDITIVE =
                  T.let(
                    :aircraft_fuel_additive,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Catering
                CATERING =
                  T.let(
                    :catering,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General health and beauty care
                GENERAL_HEALTH_BEAUTY_CARE =
                  T.let(
                    :general_health_beauty_care,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General grocery
                GENERAL_GROCERY =
                  T.let(
                    :general_grocery,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Soda
                SODA =
                  T.let(
                    :soda,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Alcoholic beer
                BEER_ALCOHOLIC =
                  T.let(
                    :beer_alcoholic,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General dairy
                GENERAL_DAIRY =
                  T.let(
                    :general_dairy,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Miscellaneous
                MISCELLANEOUS =
                  T.let(
                    :miscellaneous,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Sales tax
                SALES_TAX =
                  T.let(
                    :sales_tax,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Storage
                STORAGE =
                  T.let(
                    :storage,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Aircraft ground power unit
                AIRCRAFT_GROUND_POWER_UNIT =
                  T.let(
                    :aircraft_ground_power_unit,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Aircraft labor
                AIRCRAFT_LABOR =
                  T.let(
                    :aircraft_labor,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Aircraft work order
                AIRCRAFT_WORK_ORDER =
                  T.let(
                    :aircraft_work_order,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Aircraft service
                AIRCRAFT_SERVICE =
                  T.let(
                    :aircraft_service,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Transportation
                TRANSPORTATION =
                  T.let(
                    :transportation,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Flight plans and weather brief
                FLIGHT_PLANS_WEATHER_BRIEF =
                  T.let(
                    :flight_plans_weather_brief,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Pilot supplies
                PILOT_SUPPLIES =
                  T.let(
                    :pilot_supplies,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Aircraft parking fees
                AIRCRAFT_PARKING_FEES =
                  T.let(
                    :aircraft_parking_fees,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Aircraft tie down fees
                AIRCRAFT_TIE_DOWN_FEES =
                  T.let(
                    :aircraft_tie_down_fees,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Aircraft sanitation fees
                AIRCRAFT_SANITATION_FEES =
                  T.let(
                    :aircraft_sanitation_fees,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Aircraft parts
                AIRCRAFT_PARTS =
                  T.let(
                    :aircraft_parts,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Oxygen
                OXYGEN =
                  T.let(
                    :oxygen,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # De-fuel
                DE_FUEL =
                  T.let(
                    :de_fuel,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Re-service
                RE_SERVICE =
                  T.let(
                    :re_service,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Static dissipater additive
                STATIC_DISSIPATER_ADDITIVE =
                  T.let(
                    :static_dissipater_additive,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Corrosion inhibitor
                CORROSION_INHIBITOR =
                  T.let(
                    :corrosion_inhibitor,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Airport fees
                AIRPORT_FEES =
                  T.let(
                    :airport_fees,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Overtime fees
                OVERTIME_FEES =
                  T.let(
                    :overtime_fees,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # IT bladder
                IT_BLADDER =
                  T.let(
                    :it_bladder,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Ground equipment service fees
                GROUND_EQUIPMENT_SERVICE_FEES =
                  T.let(
                    :ground_equipment_service_fees,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Secure fees
                SECURE_FEES =
                  T.let(
                    :secure_fees,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Flow fee
                FLOW_FEE =
                  T.let(
                    :flow_fee,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General automotive merchandise
                GENERAL_AUTOMOTIVE_MERCHANDISE =
                  T.let(
                    :general_automotive_merchandise,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Oil filter
                OIL_FILTER =
                  T.let(
                    :oil_filter,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Work order
                WORK_ORDER =
                  T.let(
                    :work_order,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Antifreeze
                ANTI_FREEZE =
                  T.let(
                    :anti_freeze,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Washer fluid
                WASHER_FLUID =
                  T.let(
                    :washer_fluid,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Brake fluid
                BRAKE_FLUID =
                  T.let(
                    :brake_fluid,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Federal excise tax on tires
                FEDERAL_EXCISE_TAX_TIRES =
                  T.let(
                    :federal_excise_tax_tires,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Tire rotation
                TIRE_ROTATION =
                  T.let(
                    :tire_rotation,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Lube
                LUBE =
                  T.let(
                    :lube,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Inspection
                INSPECTION =
                  T.let(
                    :inspection,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Labor
                LABOR =
                  T.let(
                    :labor,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Towing
                TOWING =
                  T.let(
                    :towing,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Road service
                ROAD_SERVICE =
                  T.let(
                    :road_service,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Vehicle parts
                VEHICLE_PARTS =
                  T.let(
                    :vehicle_parts,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Preventative maintenance
                PREVENTATIVE_MAINTENANCE =
                  T.let(
                    :preventative_maintenance,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Air conditioning service
                AIR_CONDITIONING_SERVICE =
                  T.let(
                    :air_conditioning_service,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Exhaust service
                EXHAUST_SERVICE =
                  T.let(
                    :exhaust_service,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Body work
                BODY_WORK =
                  T.let(
                    :body_work,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Synthetic oil
                SYNTHETIC_OIL =
                  T.let(
                    :synthetic_oil,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Lamps
                LAMPS =
                  T.let(
                    :lamps,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Wipers
                WIPERS =
                  T.let(
                    :wipers,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Hoses
                HOSES =
                  T.let(
                    :hoses,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Tire-related services, such as wheel balancing and valve stems
                TIRE_RELATED_WHEEL_BALANCE_VALVE_STEM =
                  T.let(
                    :tire_related_wheel_balance_valve_stem,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Service package
                SERVICE_PACKAGE =
                  T.let(
                    :service_package,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Vehicle parking
                VEHICLE_PARKING =
                  T.let(
                    :vehicle_parking,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Truck tank cleaning
                TRUCK_TANK_CLEANING =
                  T.let(
                    :truck_tank_cleaning,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Other lubricants
                OTHER_LUBRICANTS =
                  T.let(
                    :other_lubricants,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Injected vehicle fuel additives or treatment
                VEHICLE_FUEL_ADDITIVES_TREATMENT_INJECTED =
                  T.let(
                    :vehicle_fuel_additives_treatment_injected,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Vehicle rental
                VEHICLE_RENTAL =
                  T.let(
                    :vehicle_rental,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Air filter
                AIR_FILTER =
                  T.let(
                    :air_filter,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Vehicle preparation
                VEHICLE_PREPARATION =
                  T.let(
                    :vehicle_preparation,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Fuel system
                FUEL_SYSTEM =
                  T.let(
                    :fuel_system,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Miscellaneous vehicle products and services
                MISCELLANEOUS_VEHICLE_PRODUCTS_SERVICES =
                  T.let(
                    :miscellaneous_vehicle_products_services,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General dispensed beverage
                GENERAL_DISPENSED_BEVERAGE =
                  T.let(
                    :general_dispensed_beverage,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Hot dispensed beverages
                HOT_DISPENSED_BEVERAGES =
                  T.let(
                    :hot_dispensed_beverages,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Cold dispensed beverages
                COLD_DISPENSED_BEVERAGES =
                  T.let(
                    :cold_dispensed_beverages,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Frozen dispensed beverages
                FROZEN_DISPENSED_BEVERAGES =
                  T.let(
                    :frozen_dispensed_beverages,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Other dispensed beverages
                OTHER_DISPENSED_BEVERAGES =
                  T.let(
                    :other_dispensed_beverages,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General snacks
                GENERAL_SNACKS =
                  T.let(
                    :general_snacks,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Salty snacks
                SALTY_SNACKS =
                  T.let(
                    :salty_snacks,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Alternative snacks
                ALTERNATIVE_SNACKS =
                  T.let(
                    :alternative_snacks,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Packaged sweet snacks
                SWEET_SNACKS_PACKAGED =
                  T.let(
                    :sweet_snacks_packaged,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General candy
                GENERAL_CANDY =
                  T.let(
                    :general_candy,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Fluid milk products
                FLUID_MILK_PRODUCTS =
                  T.let(
                    :fluid_milk_products,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Packaged ice cream and novelties
                PACKAGED_ICE_CREAM_NOVELTIES =
                  T.let(
                    :packaged_ice_cream_novelties,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Other dairy
                OTHER_DAIRY =
                  T.let(
                    :other_dairy,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Edible groceries
                GROCERIES_EDIBLE =
                  T.let(
                    :groceries_edible,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Non-edible groceries
                GROCERIES_NON_EDIBLE =
                  T.let(
                    :groceries_non_edible,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Perishable groceries
                GROCERIES_PERISHABLE =
                  T.let(
                    :groceries_perishable,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Packaged bread
                BREAD_PACKAGED =
                  T.let(
                    :bread_packaged,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Frozen foods
                FROZEN_FOODS =
                  T.let(
                    :frozen_foods,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General alcohol
                GENERAL_ALCOHOL =
                  T.let(
                    :general_alcohol,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Non-alcoholic beer
                BEER_NON_ALCOHOLIC =
                  T.let(
                    :beer_non_alcoholic,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Wine
                WINE =
                  T.let(
                    :wine,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Liquor
                LIQUOR =
                  T.let(
                    :liquor,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General deli
                GENERAL_DELI =
                  T.let(
                    :general_deli,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Packaged sandwiches and deli products
                PACKAGED_SANDWICHES_DELI_PRODUCTS =
                  T.let(
                    :packaged_sandwiches_deli_products,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Prepared foods
                PREPARED_FOODS =
                  T.let(
                    :prepared_foods,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Deli items
                DELI_ITEMS =
                  T.let(
                    :deli_items,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General food service
                GENERAL_FOODSERVICE =
                  T.let(
                    :general_foodservice,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General lottery
                GENERAL_LOTTERY =
                  T.let(
                    :general_lottery,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Instant lottery
                LOTTERY_INSTANT =
                  T.let(
                    :lottery_instant,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Online lottery
                LOTTERY_ONLINE =
                  T.let(
                    :lottery_online,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Other lottery
                LOTTERY_OTHER =
                  T.let(
                    :lottery_other,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General money order
                GENERAL_MONEY_ORDER =
                  T.let(
                    :general_money_order,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Vendor payment money order
                MONEY_ORDER_VENDOR_PAYMENT =
                  T.let(
                    :money_order_vendor_payment,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Payroll check money order
                MONEY_ORDER_PAYROLL_CHECK =
                  T.let(
                    :money_order_payroll_check,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Gift certificate money order
                MONEY_ORDER_GIFT_CERTIFICATE =
                  T.let(
                    :money_order_gift_certificate,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Refund check money order
                MONEY_ORDER_REFUND_CHECK =
                  T.let(
                    :money_order_refund_check,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Official check money order
                MONEY_ORDER_OFFICIAL_CHECK =
                  T.let(
                    :money_order_official_check,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Rebate check money order
                MONEY_ORDER_REBATE_CHECK =
                  T.let(
                    :money_order_rebate_check,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Dividend check money order
                MONEY_ORDER_DIVIDEND_CHECK =
                  T.let(
                    :money_order_dividend_check,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Utility check money order
                MONEY_ORDER_UTILITY_CHECK =
                  T.let(
                    :money_order_utility_check,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General store service
                GENERAL_STORE_SERVICE =
                  T.let(
                    :general_store_service,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Home delivery
                HOME_DELIVERY =
                  T.let(
                    :home_delivery,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Prepaid card purchase
                PREPAID_CARDS_PURCHASE =
                  T.let(
                    :prepaid_cards_purchase,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Prepaid card activation or recharge
                PREPAID_CARDS_ACTIVATION_RECHARGE =
                  T.let(
                    :prepaid_cards_activation_recharge,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Membership or loyalty
                MEMBERSHIP_LOYALTY =
                  T.let(
                    :membership_loyalty,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General publications
                GENERAL_PUBLICATIONS =
                  T.let(
                    :general_publications,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # PIN activation of a prepaid card
                PIN_ACTIVATE_PREPAID_CARD =
                  T.let(
                    :pin_activate_prepaid_card,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # PIN return of a prepaid card
                PIN_RETURN_PREPAID_CARD =
                  T.let(
                    :pin_return_prepaid_card,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Enable device or handset unlock
                ENABLE_DEVICE_HANDSET_UNLOCK =
                  T.let(
                    :enable_device_handset_unlock,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Disable device or handset lock
                DISABLE_DEVICE_HANDSET_LOCK =
                  T.let(
                    :disable_device_handset_lock,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Third-party prepaid card activation
                THIRD_PARTY_PREPAID_CARD_ACTIVATE =
                  T.let(
                    :third_party_prepaid_card_activate,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Third-party prepaid card reload
                THIRD_PARTY_PREPAID_CARD_RELOAD =
                  T.let(
                    :third_party_prepaid_card_reload,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Financial prepaid card activation
                FINANCIAL_PREPAID_CARD_ACTIVATE =
                  T.let(
                    :financial_prepaid_card_activate,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Financial prepaid card reload
                FINANCIAL_PREPAID_CARD_RELOAD =
                  T.let(
                    :financial_prepaid_card_reload,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Proprietary prepaid card activation
                PROPRIETARY_PREPAID_CARD_ACTIVATE =
                  T.let(
                    :proprietary_prepaid_card_activate,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Proprietary prepaid card reload
                PROPRIETARY_PREPAID_CARD_RELOAD =
                  T.let(
                    :proprietary_prepaid_card_reload,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General purpose card activation
                GENERAL_PURPOSE_ACTIVATE =
                  T.let(
                    :general_purpose_activate,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General purpose card reload
                GENERAL_PURPOSE_RELOAD =
                  T.let(
                    :general_purpose_reload,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Real-time recharge
                REAL_TIME_RECHARGE =
                  T.let(
                    :real_time_recharge,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Wireless real-time recharge
                WIRELESS_REAL_TIME_RECHARGE =
                  T.let(
                    :wireless_real_time_recharge,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Single payee bill pay
                SINGLE_PAYEE_BILL_PAY =
                  T.let(
                    :single_payee_bill_pay,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Multiple payee bill pay
                MULTIPLE_PAYEE_BILL_PAY =
                  T.let(
                    :multiple_payee_bill_pay,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Packaged diesel exhaust fluid
                PACKAGED_DIESEL_EXHAUST_FLUID =
                  T.let(
                    :packaged_diesel_exhaust_fluid,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Packaged B99 biodiesel
                PACKAGED_B99 =
                  T.let(
                    :packaged_b99,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Packaged B100 biodiesel
                PACKAGED_B100 =
                  T.let(
                    :packaged_b100,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Packaged additive
                PACKAGED_ADDITIVE =
                  T.let(
                    :packaged_additive,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Packaged kerosene
                PACKAGED_KEROSENE =
                  T.let(
                    :packaged_kerosene,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Packaged propane
                PACKAGED_PROPANE =
                  T.let(
                    :packaged_propane,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Miscellaneous packaged fuels
                MISCELLANEOUS_PACKAGED_FUELS =
                  T.let(
                    :miscellaneous_packaged_fuels,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Marine service
                MARINE_SERVICE =
                  T.let(
                    :marine_service,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Marine labor
                MARINE_LABOR =
                  T.let(
                    :marine_labor,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Marine work order
                MARINE_WORK_ORDER =
                  T.let(
                    :marine_work_order,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Launch fee
                LAUNCH_FEE =
                  T.let(
                    :launch_fee,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Slip rental
                SLIP_RENTAL =
                  T.let(
                    :slip_rental,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Miscellaneous marine products and services
                MISCELLANEOUS_MARINE_PRODUCTS_SERVICES =
                  T.let(
                    :miscellaneous_marine_products_services,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Scales
                SCALES =
                  T.let(
                    :scales,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Shower
                SHOWER =
                  T.let(
                    :shower,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Tire repair
                TIRE_REPAIR =
                  T.let(
                    :tire_repair,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Lodging
                LODGING =
                  T.let(
                    :lodging,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Wash out
                WASH_OUT =
                  T.let(
                    :wash_out,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Trailer wash
                TRAILER_WASH =
                  T.let(
                    :trailer_wash,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Recreational vehicle dump fee
                RECREATIONAL_VEHICLE_DUMP_FEE =
                  T.let(
                    :recreational_vehicle_dump_fee,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Electric vehicle charging fee
                ELECTRIC_VEHICLE_CHARGING_FEE =
                  T.let(
                    :electric_vehicle_charging_fee,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Electric vehicle battery exchanges
                ELECTRIC_VEHICLE_BATTERY_EXCHANGES =
                  T.let(
                    :electric_vehicle_battery_exchanges,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Toll payments
                TOLL_PAYMENTS =
                  T.let(
                    :toll_payments,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Self service car wash
                SELF_SERVICE_CAR_WASH =
                  T.let(
                    :self_service_car_wash,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Car care and detailing
                CAR_CARE_DETAILING =
                  T.let(
                    :car_care_detailing,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Cannabidiol
                CANNABIDIOL =
                  T.let(
                    :cannabidiol,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Discount
                DISCOUNT =
                  T.let(
                    :discount,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Coupon
                COUPON =
                  T.let(
                    :coupon,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Instant lottery pay out
                LOTTERY_PAY_OUT_INSTANT =
                  T.let(
                    :lottery_pay_out_instant,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Online lottery pay out
                LOTTERY_PAY_OUT_ONLINE =
                  T.let(
                    :lottery_pay_out_online,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Other lottery pay out
                LOTTERY_PAY_OUT_OTHER =
                  T.let(
                    :lottery_pay_out_other,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Split tender
                SPLIT_TENDER =
                  T.let(
                    :split_tender,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Tax discount or forgiven tax
                TAX_DISCOUNT_FORGIVEN =
                  T.let(
                    :tax_discount_forgiven,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Local discount
                LOCAL_DISCOUNT =
                  T.let(
                    :local_discount,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Point-of-sale loyalty reserved discount
                POINT_OF_SALE_LOYALTY_RESERVED_DISCOUNT =
                  T.let(
                    :point_of_sale_loyalty_reserved_discount,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Bottle deposit refund
                BOTTLE_DEPOSIT_REFUND =
                  T.let(
                    :bottle_deposit_refund,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Miscellaneous negative administrative item
                MISCELLANEOUS_NEGATIVE_ADMINISTRATIVE =
                  T.let(
                    :miscellaneous_negative_administrative,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Tax
                TAX =
                  T.let(
                    :tax,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Cash back
                CASH_BACK =
                  T.let(
                    :cash_back,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Cash back fee
                CASH_BACK_FEE =
                  T.let(
                    :cash_back_fee,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Fee
                FEE =
                  T.let(
                    :fee,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Miscellaneous aviation tax
                MISCELLANEOUS_AVIATION_TAX =
                  T.let(
                    :miscellaneous_aviation_tax,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Canadian Goods and Services Tax, Harmonized Sales Tax, or value-added tax
                CANADIAN_GOODS_AND_SERVICES_TAX_OR_HARMONIZED_SALES_TAX_OR_VALUE_ADDED_TAX =
                  T.let(
                    :canadian_goods_and_services_tax_or_harmonized_sales_tax_or_value_added_tax,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Canadian Provincial Sales Tax, Quebec Sales Tax, or value-added tax
                CANADIAN_PROVINCIAL_SALES_TAX_OR_QUEBEC_SALES_TAX_OR_VALUE_ADDED_TAX =
                  T.let(
                    :canadian_provincial_sales_tax_or_quebec_sales_tax_or_value_added_tax,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Canadian SWT rate
                SWT_RATE_CANADIAN =
                  T.let(
                    :swt_rate_canadian,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Jet fuel federal excise tax
                JET_FEDERAL_EXCISE_TAX =
                  T.let(
                    :jet_federal_excise_tax,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Aviation gasoline federal excise tax
                AVIATION_GASOLINE_FEDERAL_EXCISE_TAX =
                  T.let(
                    :aviation_gasoline_federal_excise_tax,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Charity
                CHARITY =
                  T.let(
                    :charity,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Gratuity
                GRATUITY =
                  T.let(
                    :gratuity,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Bottle deposit
                BOTTLE_DEPOSIT =
                  T.let(
                    :bottle_deposit,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Miscellaneous administrative item
                MISCELLANEOUS_ADMINISTRATIVE =
                  T.let(
                    :miscellaneous_administrative,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General merchandise
                GENERAL_MERCHANDISE =
                  T.let(
                    :general_merchandise,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General ice
                GENERAL_ICE =
                  T.let(
                    :general_ice,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General tobacco
                GENERAL_TOBACCO =
                  T.let(
                    :general_tobacco,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Cigarettes
                CIGARETTES =
                  T.let(
                    :cigarettes,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Other tobacco
                TOBACCO_OTHER =
                  T.let(
                    :tobacco_other,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General packaged beverage
                GENERAL_PACKAGED_BEVERAGE =
                  T.let(
                    :general_packaged_beverage,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Non-alcoholic packaged beverages
                PACKAGED_BEVERAGES_NON_ALCOHOLIC =
                  T.let(
                    :packaged_beverages_non_alcoholic,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Packaged juice
                PACKAGED_JUICE =
                  T.let(
                    :packaged_juice,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Other packaged beverages
                OTHER_PACKAGED_BEVERAGES =
                  T.let(
                    :other_packaged_beverages,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Unknown
                UNKNOWN =
                  T.let(
                    :unknown,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # The type of fleet purchase.
              module PurchaseType
                extend Increase::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::PurchaseType
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                # Fuel purchase
                FUEL_PURCHASE =
                  T.let(
                    :fuel_purchase,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::PurchaseType::TaggedSymbol
                  )

                # Non-fuel purchase
                NON_FUEL_PURCHASE =
                  T.let(
                    :non_fuel_purchase,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::PurchaseType::TaggedSymbol
                  )

                # Fuel and non-fuel purchase
                FUEL_AND_NON_FUEL_PURCHASE =
                  T.let(
                    :fuel_and_non_fuel_purchase,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::PurchaseType::TaggedSymbol
                  )

                # Fuel purchase with multiple fuel types
                FUEL_PURCHASE_WITH_MULTIPLE_FUEL_TYPES =
                  T.let(
                    :fuel_purchase_with_multiple_fuel_types,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::PurchaseType::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::PurchaseType::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # The type of service provided.
              module ServiceType
                extend Increase::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::ServiceType
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                # Full service
                FULL_SERVICE =
                  T.let(
                    :full_service,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::ServiceType::TaggedSymbol
                  )

                # Self service
                SELF_SERVICE =
                  T.let(
                    :self_service,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::ServiceType::TaggedSymbol
                  )

                # High speed dispense
                HIGH_SPEED_DISPENSE =
                  T.let(
                    :high_speed_dispense,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::ServiceType::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Increase::Transaction::Source::CardRefund::PurchaseDetails::Fleet::ServiceType::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end
            end

            class Lodging < Increase::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Lodging,
                    Increase::Internal::AnyHash
                  )
                end

              # Date the customer checked in.
              sig { returns(T.nilable(Date)) }
              attr_accessor :check_in_date

              # Daily rate being charged for the room.
              sig { returns(T.nilable(Integer)) }
              attr_accessor :daily_room_rate_amount

              # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the daily room
              # rate.
              sig { returns(T.nilable(String)) }
              attr_accessor :daily_room_rate_currency

              # Additional charges (phone, late check-out, etc.) being billed.
              sig do
                returns(
                  T.nilable(
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Lodging::ExtraCharges::TaggedSymbol
                  )
                )
              end
              attr_accessor :extra_charges

              # Folio cash advances for the room.
              sig { returns(T.nilable(Integer)) }
              attr_accessor :folio_cash_advances_amount

              # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the folio cash
              # advances.
              sig { returns(T.nilable(String)) }
              attr_accessor :folio_cash_advances_currency

              # Food and beverage charges for the room.
              sig { returns(T.nilable(Integer)) }
              attr_accessor :food_beverage_charges_amount

              # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the food and
              # beverage charges.
              sig { returns(T.nilable(String)) }
              attr_accessor :food_beverage_charges_currency

              # Indicator that the cardholder is being billed for a reserved room that was not
              # actually used.
              sig do
                returns(
                  T.nilable(
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Lodging::NoShowIndicator::TaggedSymbol
                  )
                )
              end
              attr_accessor :no_show_indicator

              # Prepaid expenses being charged for the room.
              sig { returns(T.nilable(Integer)) }
              attr_accessor :prepaid_expenses_amount

              # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the prepaid
              # expenses.
              sig { returns(T.nilable(String)) }
              attr_accessor :prepaid_expenses_currency

              # Number of nights the room was rented.
              sig { returns(T.nilable(Integer)) }
              attr_accessor :room_nights

              # Total room tax being charged.
              sig { returns(T.nilable(Integer)) }
              attr_accessor :total_room_tax_amount

              # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the total room
              # tax.
              sig { returns(T.nilable(String)) }
              attr_accessor :total_room_tax_currency

              # Total tax being charged for the room.
              sig { returns(T.nilable(Integer)) }
              attr_accessor :total_tax_amount

              # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the total tax
              # assessed.
              sig { returns(T.nilable(String)) }
              attr_accessor :total_tax_currency

              # Fields specific to lodging.
              sig do
                params(
                  check_in_date: T.nilable(Date),
                  daily_room_rate_amount: T.nilable(Integer),
                  daily_room_rate_currency: T.nilable(String),
                  extra_charges:
                    T.nilable(
                      Increase::Transaction::Source::CardRefund::PurchaseDetails::Lodging::ExtraCharges::OrSymbol
                    ),
                  folio_cash_advances_amount: T.nilable(Integer),
                  folio_cash_advances_currency: T.nilable(String),
                  food_beverage_charges_amount: T.nilable(Integer),
                  food_beverage_charges_currency: T.nilable(String),
                  no_show_indicator:
                    T.nilable(
                      Increase::Transaction::Source::CardRefund::PurchaseDetails::Lodging::NoShowIndicator::OrSymbol
                    ),
                  prepaid_expenses_amount: T.nilable(Integer),
                  prepaid_expenses_currency: T.nilable(String),
                  room_nights: T.nilable(Integer),
                  total_room_tax_amount: T.nilable(Integer),
                  total_room_tax_currency: T.nilable(String),
                  total_tax_amount: T.nilable(Integer),
                  total_tax_currency: T.nilable(String)
                ).returns(T.attached_class)
              end
              def self.new(
                # Date the customer checked in.
                check_in_date:,
                # Daily rate being charged for the room.
                daily_room_rate_amount:,
                # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the daily room
                # rate.
                daily_room_rate_currency:,
                # Additional charges (phone, late check-out, etc.) being billed.
                extra_charges:,
                # Folio cash advances for the room.
                folio_cash_advances_amount:,
                # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the folio cash
                # advances.
                folio_cash_advances_currency:,
                # Food and beverage charges for the room.
                food_beverage_charges_amount:,
                # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the food and
                # beverage charges.
                food_beverage_charges_currency:,
                # Indicator that the cardholder is being billed for a reserved room that was not
                # actually used.
                no_show_indicator:,
                # Prepaid expenses being charged for the room.
                prepaid_expenses_amount:,
                # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the prepaid
                # expenses.
                prepaid_expenses_currency:,
                # Number of nights the room was rented.
                room_nights:,
                # Total room tax being charged.
                total_room_tax_amount:,
                # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the total room
                # tax.
                total_room_tax_currency:,
                # Total tax being charged for the room.
                total_tax_amount:,
                # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the total tax
                # assessed.
                total_tax_currency:
              )
              end

              sig do
                override.returns(
                  {
                    check_in_date: T.nilable(Date),
                    daily_room_rate_amount: T.nilable(Integer),
                    daily_room_rate_currency: T.nilable(String),
                    extra_charges:
                      T.nilable(
                        Increase::Transaction::Source::CardRefund::PurchaseDetails::Lodging::ExtraCharges::TaggedSymbol
                      ),
                    folio_cash_advances_amount: T.nilable(Integer),
                    folio_cash_advances_currency: T.nilable(String),
                    food_beverage_charges_amount: T.nilable(Integer),
                    food_beverage_charges_currency: T.nilable(String),
                    no_show_indicator:
                      T.nilable(
                        Increase::Transaction::Source::CardRefund::PurchaseDetails::Lodging::NoShowIndicator::TaggedSymbol
                      ),
                    prepaid_expenses_amount: T.nilable(Integer),
                    prepaid_expenses_currency: T.nilable(String),
                    room_nights: T.nilable(Integer),
                    total_room_tax_amount: T.nilable(Integer),
                    total_room_tax_currency: T.nilable(String),
                    total_tax_amount: T.nilable(Integer),
                    total_tax_currency: T.nilable(String)
                  }
                )
              end
              def to_hash
              end

              # Additional charges (phone, late check-out, etc.) being billed.
              module ExtraCharges
                extend Increase::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Increase::Transaction::Source::CardRefund::PurchaseDetails::Lodging::ExtraCharges
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                # No extra charge
                NO_EXTRA_CHARGE =
                  T.let(
                    :no_extra_charge,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Lodging::ExtraCharges::TaggedSymbol
                  )

                # Restaurant
                RESTAURANT =
                  T.let(
                    :restaurant,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Lodging::ExtraCharges::TaggedSymbol
                  )

                # Gift shop
                GIFT_SHOP =
                  T.let(
                    :gift_shop,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Lodging::ExtraCharges::TaggedSymbol
                  )

                # Mini bar
                MINI_BAR =
                  T.let(
                    :mini_bar,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Lodging::ExtraCharges::TaggedSymbol
                  )

                # Telephone
                TELEPHONE =
                  T.let(
                    :telephone,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Lodging::ExtraCharges::TaggedSymbol
                  )

                # Other
                OTHER =
                  T.let(
                    :other,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Lodging::ExtraCharges::TaggedSymbol
                  )

                # Laundry
                LAUNDRY =
                  T.let(
                    :laundry,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Lodging::ExtraCharges::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Increase::Transaction::Source::CardRefund::PurchaseDetails::Lodging::ExtraCharges::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # Indicator that the cardholder is being billed for a reserved room that was not
              # actually used.
              module NoShowIndicator
                extend Increase::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Increase::Transaction::Source::CardRefund::PurchaseDetails::Lodging::NoShowIndicator
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                # Not applicable
                NOT_APPLICABLE =
                  T.let(
                    :not_applicable,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Lodging::NoShowIndicator::TaggedSymbol
                  )

                # No show
                NO_SHOW =
                  T.let(
                    :no_show,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Lodging::NoShowIndicator::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Increase::Transaction::Source::CardRefund::PurchaseDetails::Lodging::NoShowIndicator::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end
            end

            # The format of the purchase identifier.
            module PurchaseIdentifierFormat
              extend Increase::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::PurchaseIdentifierFormat
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              # Free text
              FREE_TEXT =
                T.let(
                  :free_text,
                  Increase::Transaction::Source::CardRefund::PurchaseDetails::PurchaseIdentifierFormat::TaggedSymbol
                )

              # Order number
              ORDER_NUMBER =
                T.let(
                  :order_number,
                  Increase::Transaction::Source::CardRefund::PurchaseDetails::PurchaseIdentifierFormat::TaggedSymbol
                )

              # Rental agreement number
              RENTAL_AGREEMENT_NUMBER =
                T.let(
                  :rental_agreement_number,
                  Increase::Transaction::Source::CardRefund::PurchaseDetails::PurchaseIdentifierFormat::TaggedSymbol
                )

              # Hotel folio number
              HOTEL_FOLIO_NUMBER =
                T.let(
                  :hotel_folio_number,
                  Increase::Transaction::Source::CardRefund::PurchaseDetails::PurchaseIdentifierFormat::TaggedSymbol
                )

              # Invoice number
              INVOICE_NUMBER =
                T.let(
                  :invoice_number,
                  Increase::Transaction::Source::CardRefund::PurchaseDetails::PurchaseIdentifierFormat::TaggedSymbol
                )

              # Visa Recurrent reference identifier
              VISA_RECURRENT_REFERENCE_IDENTIFIER =
                T.let(
                  :visa_recurrent_reference_identifier,
                  Increase::Transaction::Source::CardRefund::PurchaseDetails::PurchaseIdentifierFormat::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::PurchaseIdentifierFormat::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end

            class Travel < Increase::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel,
                    Increase::Internal::AnyHash
                  )
                end

              # Ancillary purchases in addition to the airfare.
              sig do
                returns(
                  T.nilable(
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::Ancillary
                  )
                )
              end
              attr_reader :ancillary

              sig do
                params(
                  ancillary:
                    T.nilable(
                      Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::Ancillary::OrHash
                    )
                ).void
              end
              attr_writer :ancillary

              # Indicates the computerized reservation system used to book the ticket.
              sig { returns(T.nilable(String)) }
              attr_accessor :computerized_reservation_system

              # Indicates the reason for a credit to the cardholder.
              sig do
                returns(
                  T.nilable(
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::CreditReasonIndicator::TaggedSymbol
                  )
                )
              end
              attr_accessor :credit_reason_indicator

              # Date of departure.
              sig { returns(T.nilable(Date)) }
              attr_accessor :departure_date

              # Code for the originating city or airport.
              sig { returns(T.nilable(String)) }
              attr_accessor :origination_city_airport_code

              # Name of the passenger.
              sig { returns(T.nilable(String)) }
              attr_accessor :passenger_name

              # Indicates whether this ticket is non-refundable.
              sig do
                returns(
                  T.nilable(
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::RestrictedTicketIndicator::TaggedSymbol
                  )
                )
              end
              attr_accessor :restricted_ticket_indicator

              # Indicates why a ticket was changed.
              sig do
                returns(
                  T.nilable(
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::TicketChangeIndicator::TaggedSymbol
                  )
                )
              end
              attr_accessor :ticket_change_indicator

              # Ticket number.
              sig { returns(T.nilable(String)) }
              attr_accessor :ticket_number

              # Code for the travel agency if the ticket was issued by a travel agency.
              sig { returns(T.nilable(String)) }
              attr_accessor :travel_agency_code

              # Name of the travel agency if the ticket was issued by a travel agency.
              sig { returns(T.nilable(String)) }
              attr_accessor :travel_agency_name

              # Fields specific to each leg of the journey.
              sig do
                returns(
                  T.nilable(
                    T::Array[
                      Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::TripLeg
                    ]
                  )
                )
              end
              attr_accessor :trip_legs

              # Fields specific to travel.
              sig do
                params(
                  ancillary:
                    T.nilable(
                      Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::Ancillary::OrHash
                    ),
                  computerized_reservation_system: T.nilable(String),
                  credit_reason_indicator:
                    T.nilable(
                      Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::CreditReasonIndicator::OrSymbol
                    ),
                  departure_date: T.nilable(Date),
                  origination_city_airport_code: T.nilable(String),
                  passenger_name: T.nilable(String),
                  restricted_ticket_indicator:
                    T.nilable(
                      Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::RestrictedTicketIndicator::OrSymbol
                    ),
                  ticket_change_indicator:
                    T.nilable(
                      Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::TicketChangeIndicator::OrSymbol
                    ),
                  ticket_number: T.nilable(String),
                  travel_agency_code: T.nilable(String),
                  travel_agency_name: T.nilable(String),
                  trip_legs:
                    T.nilable(
                      T::Array[
                        Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::TripLeg::OrHash
                      ]
                    )
                ).returns(T.attached_class)
              end
              def self.new(
                # Ancillary purchases in addition to the airfare.
                ancillary:,
                # Indicates the computerized reservation system used to book the ticket.
                computerized_reservation_system:,
                # Indicates the reason for a credit to the cardholder.
                credit_reason_indicator:,
                # Date of departure.
                departure_date:,
                # Code for the originating city or airport.
                origination_city_airport_code:,
                # Name of the passenger.
                passenger_name:,
                # Indicates whether this ticket is non-refundable.
                restricted_ticket_indicator:,
                # Indicates why a ticket was changed.
                ticket_change_indicator:,
                # Ticket number.
                ticket_number:,
                # Code for the travel agency if the ticket was issued by a travel agency.
                travel_agency_code:,
                # Name of the travel agency if the ticket was issued by a travel agency.
                travel_agency_name:,
                # Fields specific to each leg of the journey.
                trip_legs:
              )
              end

              sig do
                override.returns(
                  {
                    ancillary:
                      T.nilable(
                        Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::Ancillary
                      ),
                    computerized_reservation_system: T.nilable(String),
                    credit_reason_indicator:
                      T.nilable(
                        Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::CreditReasonIndicator::TaggedSymbol
                      ),
                    departure_date: T.nilable(Date),
                    origination_city_airport_code: T.nilable(String),
                    passenger_name: T.nilable(String),
                    restricted_ticket_indicator:
                      T.nilable(
                        Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::RestrictedTicketIndicator::TaggedSymbol
                      ),
                    ticket_change_indicator:
                      T.nilable(
                        Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::TicketChangeIndicator::TaggedSymbol
                      ),
                    ticket_number: T.nilable(String),
                    travel_agency_code: T.nilable(String),
                    travel_agency_name: T.nilable(String),
                    trip_legs:
                      T.nilable(
                        T::Array[
                          Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::TripLeg
                        ]
                      )
                  }
                )
              end
              def to_hash
              end

              class Ancillary < Increase::Internal::Type::BaseModel
                OrHash =
                  T.type_alias do
                    T.any(
                      Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::Ancillary,
                      Increase::Internal::AnyHash
                    )
                  end

                # If this purchase has a connection or relationship to another purchase, such as a
                # baggage fee for a passenger transport ticket, this field should contain the
                # ticket document number for the other purchase.
                sig { returns(T.nilable(String)) }
                attr_accessor :connected_ticket_document_number

                # Indicates the reason for a credit to the cardholder.
                sig do
                  returns(
                    T.nilable(
                      Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::Ancillary::CreditReasonIndicator::TaggedSymbol
                    )
                  )
                end
                attr_accessor :credit_reason_indicator

                # Name of the passenger or description of the ancillary purchase.
                sig { returns(T.nilable(String)) }
                attr_accessor :passenger_name_or_description

                # Additional travel charges, such as baggage fees.
                sig do
                  returns(
                    T::Array[
                      Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::Ancillary::Service
                    ]
                  )
                end
                attr_accessor :services

                # Ticket document number.
                sig { returns(T.nilable(String)) }
                attr_accessor :ticket_document_number

                # Ancillary purchases in addition to the airfare.
                sig do
                  params(
                    connected_ticket_document_number: T.nilable(String),
                    credit_reason_indicator:
                      T.nilable(
                        Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::Ancillary::CreditReasonIndicator::OrSymbol
                      ),
                    passenger_name_or_description: T.nilable(String),
                    services:
                      T::Array[
                        Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::Ancillary::Service::OrHash
                      ],
                    ticket_document_number: T.nilable(String)
                  ).returns(T.attached_class)
                end
                def self.new(
                  # If this purchase has a connection or relationship to another purchase, such as a
                  # baggage fee for a passenger transport ticket, this field should contain the
                  # ticket document number for the other purchase.
                  connected_ticket_document_number:,
                  # Indicates the reason for a credit to the cardholder.
                  credit_reason_indicator:,
                  # Name of the passenger or description of the ancillary purchase.
                  passenger_name_or_description:,
                  # Additional travel charges, such as baggage fees.
                  services:,
                  # Ticket document number.
                  ticket_document_number:
                )
                end

                sig do
                  override.returns(
                    {
                      connected_ticket_document_number: T.nilable(String),
                      credit_reason_indicator:
                        T.nilable(
                          Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::Ancillary::CreditReasonIndicator::TaggedSymbol
                        ),
                      passenger_name_or_description: T.nilable(String),
                      services:
                        T::Array[
                          Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::Ancillary::Service
                        ],
                      ticket_document_number: T.nilable(String)
                    }
                  )
                end
                def to_hash
                end

                # Indicates the reason for a credit to the cardholder.
                module CreditReasonIndicator
                  extend Increase::Internal::Type::Enum

                  TaggedSymbol =
                    T.type_alias do
                      T.all(
                        Symbol,
                        Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::Ancillary::CreditReasonIndicator
                      )
                    end
                  OrSymbol = T.type_alias { T.any(Symbol, String) }

                  # No credit
                  NO_CREDIT =
                    T.let(
                      :no_credit,
                      Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::Ancillary::CreditReasonIndicator::TaggedSymbol
                    )

                  # Passenger transport ancillary purchase cancellation
                  PASSENGER_TRANSPORT_ANCILLARY_PURCHASE_CANCELLATION =
                    T.let(
                      :passenger_transport_ancillary_purchase_cancellation,
                      Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::Ancillary::CreditReasonIndicator::TaggedSymbol
                    )

                  # Airline ticket and passenger transport ancillary purchase cancellation
                  AIRLINE_TICKET_AND_PASSENGER_TRANSPORT_ANCILLARY_PURCHASE_CANCELLATION =
                    T.let(
                      :airline_ticket_and_passenger_transport_ancillary_purchase_cancellation,
                      Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::Ancillary::CreditReasonIndicator::TaggedSymbol
                    )

                  # Other
                  OTHER =
                    T.let(
                      :other,
                      Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::Ancillary::CreditReasonIndicator::TaggedSymbol
                    )

                  sig do
                    override.returns(
                      T::Array[
                        Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::Ancillary::CreditReasonIndicator::TaggedSymbol
                      ]
                    )
                  end
                  def self.values
                  end
                end

                class Service < Increase::Internal::Type::BaseModel
                  OrHash =
                    T.type_alias do
                      T.any(
                        Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::Ancillary::Service,
                        Increase::Internal::AnyHash
                      )
                    end

                  # Category of the ancillary service.
                  sig do
                    returns(
                      T.nilable(
                        Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::Ancillary::Service::Category::TaggedSymbol
                      )
                    )
                  end
                  attr_accessor :category

                  # Sub-category of the ancillary service, free-form.
                  sig { returns(T.nilable(String)) }
                  attr_accessor :sub_category

                  sig do
                    params(
                      category:
                        T.nilable(
                          Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::Ancillary::Service::Category::OrSymbol
                        ),
                      sub_category: T.nilable(String)
                    ).returns(T.attached_class)
                  end
                  def self.new(
                    # Category of the ancillary service.
                    category:,
                    # Sub-category of the ancillary service, free-form.
                    sub_category:
                  )
                  end

                  sig do
                    override.returns(
                      {
                        category:
                          T.nilable(
                            Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::Ancillary::Service::Category::TaggedSymbol
                          ),
                        sub_category: T.nilable(String)
                      }
                    )
                  end
                  def to_hash
                  end

                  # Category of the ancillary service.
                  module Category
                    extend Increase::Internal::Type::Enum

                    TaggedSymbol =
                      T.type_alias do
                        T.all(
                          Symbol,
                          Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::Ancillary::Service::Category
                        )
                      end
                    OrSymbol = T.type_alias { T.any(Symbol, String) }

                    # None
                    NONE =
                      T.let(
                        :none,
                        Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::Ancillary::Service::Category::TaggedSymbol
                      )

                    # Bundled service
                    BUNDLED_SERVICE =
                      T.let(
                        :bundled_service,
                        Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::Ancillary::Service::Category::TaggedSymbol
                      )

                    # Baggage fee
                    BAGGAGE_FEE =
                      T.let(
                        :baggage_fee,
                        Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::Ancillary::Service::Category::TaggedSymbol
                      )

                    # Change fee
                    CHANGE_FEE =
                      T.let(
                        :change_fee,
                        Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::Ancillary::Service::Category::TaggedSymbol
                      )

                    # Cargo
                    CARGO =
                      T.let(
                        :cargo,
                        Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::Ancillary::Service::Category::TaggedSymbol
                      )

                    # Carbon offset
                    CARBON_OFFSET =
                      T.let(
                        :carbon_offset,
                        Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::Ancillary::Service::Category::TaggedSymbol
                      )

                    # Frequent flyer
                    FREQUENT_FLYER =
                      T.let(
                        :frequent_flyer,
                        Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::Ancillary::Service::Category::TaggedSymbol
                      )

                    # Gift card
                    GIFT_CARD =
                      T.let(
                        :gift_card,
                        Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::Ancillary::Service::Category::TaggedSymbol
                      )

                    # Ground transport
                    GROUND_TRANSPORT =
                      T.let(
                        :ground_transport,
                        Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::Ancillary::Service::Category::TaggedSymbol
                      )

                    # In-flight entertainment
                    IN_FLIGHT_ENTERTAINMENT =
                      T.let(
                        :in_flight_entertainment,
                        Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::Ancillary::Service::Category::TaggedSymbol
                      )

                    # Lounge
                    LOUNGE =
                      T.let(
                        :lounge,
                        Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::Ancillary::Service::Category::TaggedSymbol
                      )

                    # Medical
                    MEDICAL =
                      T.let(
                        :medical,
                        Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::Ancillary::Service::Category::TaggedSymbol
                      )

                    # Meal beverage
                    MEAL_BEVERAGE =
                      T.let(
                        :meal_beverage,
                        Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::Ancillary::Service::Category::TaggedSymbol
                      )

                    # Other
                    OTHER =
                      T.let(
                        :other,
                        Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::Ancillary::Service::Category::TaggedSymbol
                      )

                    # Passenger assist fee
                    PASSENGER_ASSIST_FEE =
                      T.let(
                        :passenger_assist_fee,
                        Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::Ancillary::Service::Category::TaggedSymbol
                      )

                    # Pets
                    PETS =
                      T.let(
                        :pets,
                        Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::Ancillary::Service::Category::TaggedSymbol
                      )

                    # Seat fees
                    SEAT_FEES =
                      T.let(
                        :seat_fees,
                        Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::Ancillary::Service::Category::TaggedSymbol
                      )

                    # Standby
                    STANDBY =
                      T.let(
                        :standby,
                        Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::Ancillary::Service::Category::TaggedSymbol
                      )

                    # Service fee
                    SERVICE_FEE =
                      T.let(
                        :service_fee,
                        Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::Ancillary::Service::Category::TaggedSymbol
                      )

                    # Store
                    STORE =
                      T.let(
                        :store,
                        Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::Ancillary::Service::Category::TaggedSymbol
                      )

                    # Travel service
                    TRAVEL_SERVICE =
                      T.let(
                        :travel_service,
                        Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::Ancillary::Service::Category::TaggedSymbol
                      )

                    # Unaccompanied travel
                    UNACCOMPANIED_TRAVEL =
                      T.let(
                        :unaccompanied_travel,
                        Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::Ancillary::Service::Category::TaggedSymbol
                      )

                    # Upgrades
                    UPGRADES =
                      T.let(
                        :upgrades,
                        Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::Ancillary::Service::Category::TaggedSymbol
                      )

                    # Wi-fi
                    WIFI =
                      T.let(
                        :wifi,
                        Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::Ancillary::Service::Category::TaggedSymbol
                      )

                    sig do
                      override.returns(
                        T::Array[
                          Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::Ancillary::Service::Category::TaggedSymbol
                        ]
                      )
                    end
                    def self.values
                    end
                  end
                end
              end

              # Indicates the reason for a credit to the cardholder.
              module CreditReasonIndicator
                extend Increase::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::CreditReasonIndicator
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                # No credit
                NO_CREDIT =
                  T.let(
                    :no_credit,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::CreditReasonIndicator::TaggedSymbol
                  )

                # Passenger transport ancillary purchase cancellation
                PASSENGER_TRANSPORT_ANCILLARY_PURCHASE_CANCELLATION =
                  T.let(
                    :passenger_transport_ancillary_purchase_cancellation,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::CreditReasonIndicator::TaggedSymbol
                  )

                # Airline ticket and passenger transport ancillary purchase cancellation
                AIRLINE_TICKET_AND_PASSENGER_TRANSPORT_ANCILLARY_PURCHASE_CANCELLATION =
                  T.let(
                    :airline_ticket_and_passenger_transport_ancillary_purchase_cancellation,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::CreditReasonIndicator::TaggedSymbol
                  )

                # Airline ticket cancellation
                AIRLINE_TICKET_CANCELLATION =
                  T.let(
                    :airline_ticket_cancellation,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::CreditReasonIndicator::TaggedSymbol
                  )

                # Other
                OTHER =
                  T.let(
                    :other,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::CreditReasonIndicator::TaggedSymbol
                  )

                # Partial refund of airline ticket
                PARTIAL_REFUND_OF_AIRLINE_TICKET =
                  T.let(
                    :partial_refund_of_airline_ticket,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::CreditReasonIndicator::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::CreditReasonIndicator::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # Indicates whether this ticket is non-refundable.
              module RestrictedTicketIndicator
                extend Increase::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::RestrictedTicketIndicator
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                # No restrictions
                NO_RESTRICTIONS =
                  T.let(
                    :no_restrictions,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::RestrictedTicketIndicator::TaggedSymbol
                  )

                # Restricted non-refundable ticket
                RESTRICTED_NON_REFUNDABLE_TICKET =
                  T.let(
                    :restricted_non_refundable_ticket,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::RestrictedTicketIndicator::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::RestrictedTicketIndicator::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # Indicates why a ticket was changed.
              module TicketChangeIndicator
                extend Increase::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::TicketChangeIndicator
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                # None
                NONE =
                  T.let(
                    :none,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::TicketChangeIndicator::TaggedSymbol
                  )

                # Change to existing ticket
                CHANGE_TO_EXISTING_TICKET =
                  T.let(
                    :change_to_existing_ticket,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::TicketChangeIndicator::TaggedSymbol
                  )

                # New ticket
                NEW_TICKET =
                  T.let(
                    :new_ticket,
                    Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::TicketChangeIndicator::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::TicketChangeIndicator::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              class TripLeg < Increase::Internal::Type::BaseModel
                OrHash =
                  T.type_alias do
                    T.any(
                      Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::TripLeg,
                      Increase::Internal::AnyHash
                    )
                  end

                # Carrier code (e.g., United Airlines, Jet Blue, etc.).
                sig { returns(T.nilable(String)) }
                attr_accessor :carrier_code

                # Code for the destination city or airport.
                sig { returns(T.nilable(String)) }
                attr_accessor :destination_city_airport_code

                # Fare basis code.
                sig { returns(T.nilable(String)) }
                attr_accessor :fare_basis_code

                # Flight number.
                sig { returns(T.nilable(String)) }
                attr_accessor :flight_number

                # Service class (e.g., first class, business class, etc.).
                sig { returns(T.nilable(String)) }
                attr_accessor :service_class

                # Indicates whether a stopover is allowed on this ticket.
                sig do
                  returns(
                    T.nilable(
                      Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::TripLeg::StopOverCode::TaggedSymbol
                    )
                  )
                end
                attr_accessor :stop_over_code

                sig do
                  params(
                    carrier_code: T.nilable(String),
                    destination_city_airport_code: T.nilable(String),
                    fare_basis_code: T.nilable(String),
                    flight_number: T.nilable(String),
                    service_class: T.nilable(String),
                    stop_over_code:
                      T.nilable(
                        Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::TripLeg::StopOverCode::OrSymbol
                      )
                  ).returns(T.attached_class)
                end
                def self.new(
                  # Carrier code (e.g., United Airlines, Jet Blue, etc.).
                  carrier_code:,
                  # Code for the destination city or airport.
                  destination_city_airport_code:,
                  # Fare basis code.
                  fare_basis_code:,
                  # Flight number.
                  flight_number:,
                  # Service class (e.g., first class, business class, etc.).
                  service_class:,
                  # Indicates whether a stopover is allowed on this ticket.
                  stop_over_code:
                )
                end

                sig do
                  override.returns(
                    {
                      carrier_code: T.nilable(String),
                      destination_city_airport_code: T.nilable(String),
                      fare_basis_code: T.nilable(String),
                      flight_number: T.nilable(String),
                      service_class: T.nilable(String),
                      stop_over_code:
                        T.nilable(
                          Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::TripLeg::StopOverCode::TaggedSymbol
                        )
                    }
                  )
                end
                def to_hash
                end

                # Indicates whether a stopover is allowed on this ticket.
                module StopOverCode
                  extend Increase::Internal::Type::Enum

                  TaggedSymbol =
                    T.type_alias do
                      T.all(
                        Symbol,
                        Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::TripLeg::StopOverCode
                      )
                    end
                  OrSymbol = T.type_alias { T.any(Symbol, String) }

                  # None
                  NONE =
                    T.let(
                      :none,
                      Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::TripLeg::StopOverCode::TaggedSymbol
                    )

                  # Stop over allowed
                  STOP_OVER_ALLOWED =
                    T.let(
                      :stop_over_allowed,
                      Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::TripLeg::StopOverCode::TaggedSymbol
                    )

                  # Stop over not allowed
                  STOP_OVER_NOT_ALLOWED =
                    T.let(
                      :stop_over_not_allowed,
                      Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::TripLeg::StopOverCode::TaggedSymbol
                    )

                  sig do
                    override.returns(
                      T::Array[
                        Increase::Transaction::Source::CardRefund::PurchaseDetails::Travel::TripLeg::StopOverCode::TaggedSymbol
                      ]
                    )
                  end
                  def self.values
                  end
                end
              end
            end
          end

          class SchemeFee < Increase::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Increase::Transaction::Source::CardRefund::SchemeFee,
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
                Increase::Transaction::Source::CardRefund::SchemeFee::Currency::TaggedSymbol
              )
            end
            attr_accessor :currency

            # The type of fee being assessed.
            sig do
              returns(
                Increase::Transaction::Source::CardRefund::SchemeFee::FeeType::TaggedSymbol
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
                  Increase::Transaction::Source::CardRefund::SchemeFee::Currency::OrSymbol,
                fee_type:
                  Increase::Transaction::Source::CardRefund::SchemeFee::FeeType::OrSymbol,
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
                    Increase::Transaction::Source::CardRefund::SchemeFee::Currency::TaggedSymbol,
                  fee_type:
                    Increase::Transaction::Source::CardRefund::SchemeFee::FeeType::TaggedSymbol,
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
                    Increase::Transaction::Source::CardRefund::SchemeFee::Currency
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              # US Dollar (USD)
              USD =
                T.let(
                  :USD,
                  Increase::Transaction::Source::CardRefund::SchemeFee::Currency::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Increase::Transaction::Source::CardRefund::SchemeFee::Currency::TaggedSymbol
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
                    Increase::Transaction::Source::CardRefund::SchemeFee::FeeType
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              # International Service Assessment (ISA) single-currency is a fee assessed by the card network for cross-border transactions presented and settled in the same currency.
              VISA_INTERNATIONAL_SERVICE_ASSESSMENT_SINGLE_CURRENCY =
                T.let(
                  :visa_international_service_assessment_single_currency,
                  Increase::Transaction::Source::CardRefund::SchemeFee::FeeType::TaggedSymbol
                )

              # International Service Assessment (ISA) cross-currency is a fee assessed by the card network for cross-border transactions presented and settled in different currencies.
              VISA_INTERNATIONAL_SERVICE_ASSESSMENT_CROSS_CURRENCY =
                T.let(
                  :visa_international_service_assessment_cross_currency,
                  Increase::Transaction::Source::CardRefund::SchemeFee::FeeType::TaggedSymbol
                )

              # Activity and charges for Visa Settlement System processing for POS (Point-Of-Sale) authorization transactions. Authorization is the process of approving or declining the transaction amount specified. The fee is assessed to the Issuer.
              VISA_AUTHORIZATION_DOMESTIC_POINT_OF_SALE =
                T.let(
                  :visa_authorization_domestic_point_of_sale,
                  Increase::Transaction::Source::CardRefund::SchemeFee::FeeType::TaggedSymbol
                )

              # Activity and charges for Visa Settlement System processing for POS (Point-Of-Sale) International authorization transactions. Authorization is the process of approving or declining the transaction amount specified. The fee is assessed to the Issuer.
              VISA_AUTHORIZATION_INTERNATIONAL_POINT_OF_SALE =
                T.let(
                  :visa_authorization_international_point_of_sale,
                  Increase::Transaction::Source::CardRefund::SchemeFee::FeeType::TaggedSymbol
                )

              # Activity and charges for Visa Settlement System processing for Canada Region POS (Point-of-Sale) authorization transactions. Authorization is the process of approving or declining the transaction amount specified.
              VISA_AUTHORIZATION_CANADA_POINT_OF_SALE =
                T.let(
                  :visa_authorization_canada_point_of_sale,
                  Increase::Transaction::Source::CardRefund::SchemeFee::FeeType::TaggedSymbol
                )

              # Activity only for Visa Settlement System authorization processing of POS (Point-Of-Sale) reversal transactions. Authorization reversal represents a VSS message that undoes the complete or partial actions of a previous authorization request.
              VISA_AUTHORIZATION_REVERSAL_POINT_OF_SALE =
                T.let(
                  :visa_authorization_reversal_point_of_sale,
                  Increase::Transaction::Source::CardRefund::SchemeFee::FeeType::TaggedSymbol
                )

              # Activity only for Visa Settlement System authorization processing of POS (Point-Of-Sale) International reversal transactions. Authorization reversal represents a VSS message that undoes the complete or partial actions of a previous authorization request.
              VISA_AUTHORIZATION_REVERSAL_INTERNATIONAL_POINT_OF_SALE =
                T.let(
                  :visa_authorization_reversal_international_point_of_sale,
                  Increase::Transaction::Source::CardRefund::SchemeFee::FeeType::TaggedSymbol
                )

              # A per Address Verification Service (AVS) result fee. Applies to all usable AVS result codes.
              VISA_AUTHORIZATION_ADDRESS_VERIFICATION_SERVICE =
                T.let(
                  :visa_authorization_address_verification_service,
                  Increase::Transaction::Source::CardRefund::SchemeFee::FeeType::TaggedSymbol
                )

              # Advanced Authorization is a fraud detection tool that monitors and risk evaluates 100 percent of US VisaNet authorizations in real-time. Activity related to Purchase (includes Signature Authenticated Visa and PIN Authenticated Visa Debit (PAVD) transactions) and ATM transactions.
              VISA_ADVANCED_AUTHORIZATION =
                T.let(
                  :visa_advanced_authorization,
                  Increase::Transaction::Source::CardRefund::SchemeFee::FeeType::TaggedSymbol
                )

              # Issuer Transactions Visa represents a charge based on total actual monthly processing (Visa transactions only) through a VisaNet Access Point (VAP). Charges are assessed to the processor for each VisaNet Access Point.
              VISA_MESSAGE_TRANSMISSION =
                T.let(
                  :visa_message_transmission,
                  Increase::Transaction::Source::CardRefund::SchemeFee::FeeType::TaggedSymbol
                )

              # Activity, per inquiry, related to the domestic Issuer for Account Number Verification.
              VISA_ACCOUNT_VERIFICATION_DOMESTIC =
                T.let(
                  :visa_account_verification_domestic,
                  Increase::Transaction::Source::CardRefund::SchemeFee::FeeType::TaggedSymbol
                )

              # Activity, per inquiry, related to the international Issuer for Account Number Verification.
              VISA_ACCOUNT_VERIFICATION_INTERNATIONAL =
                T.let(
                  :visa_account_verification_international,
                  Increase::Transaction::Source::CardRefund::SchemeFee::FeeType::TaggedSymbol
                )

              # Activity, per inquiry, related to the US-Canada Issuer for Account Number Verification.
              VISA_ACCOUNT_VERIFICATION_CANADA =
                T.let(
                  :visa_account_verification_canada,
                  Increase::Transaction::Source::CardRefund::SchemeFee::FeeType::TaggedSymbol
                )

              # The Corporate Acceptance Fee is charged to issuers and is based on the monthly sales volume on Commercial and Government Debit, Prepaid, Credit, Charge, or Deferred Debit card transactions.
              VISA_CORPORATE_ACCEPTANCE_FEE =
                T.let(
                  :visa_corporate_acceptance_fee,
                  Increase::Transaction::Source::CardRefund::SchemeFee::FeeType::TaggedSymbol
                )

              # The Consumer Debit Acceptance Fee is charged to issuers and is based on the monthly sales volume of Consumer Debit or Prepaid card transactions. The cashback portion of a Debit and Prepaid card transaction is excluded from the sales volume calculation.
              VISA_CONSUMER_DEBIT_ACCEPTANCE_FEE =
                T.let(
                  :visa_consumer_debit_acceptance_fee,
                  Increase::Transaction::Source::CardRefund::SchemeFee::FeeType::TaggedSymbol
                )

              # The Business Acceptance Fee is charged to issuers and is based on the monthly sales volume on Business Debit, Prepaid, Credit, Charge, or Deferred Debit card transactions. The cashback portion is included in the sales volume calculation with the exception of a Debit and Prepaid card transactions.
              VISA_BUSINESS_DEBIT_ACCEPTANCE_FEE =
                T.let(
                  :visa_business_debit_acceptance_fee,
                  Increase::Transaction::Source::CardRefund::SchemeFee::FeeType::TaggedSymbol
                )

              # The Business Credit Acceptance Fee is charged to issuers and is based on the monthly sales volume on Business Credit card transactions.
              VISA_BUSINESS_CREDIT_ACCEPTANCE_FEE =
                T.let(
                  :visa_business_credit_acceptance_fee,
                  Increase::Transaction::Source::CardRefund::SchemeFee::FeeType::TaggedSymbol
                )

              # The Purchasing Card Acceptance Fee is charged to issuers and is based on the monthly sales volume on Commercial and Government Debit, Prepaid, Credit, Charge, or Deferred Debit card transactions.
              VISA_PURCHASING_ACCEPTANCE_FEE =
                T.let(
                  :visa_purchasing_acceptance_fee,
                  Increase::Transaction::Source::CardRefund::SchemeFee::FeeType::TaggedSymbol
                )

              # Activity and fees for the processing of a sales draft original for a purchase transaction.
              VISA_PURCHASE_DOMESTIC =
                T.let(
                  :visa_purchase_domestic,
                  Increase::Transaction::Source::CardRefund::SchemeFee::FeeType::TaggedSymbol
                )

              # Activity and fees for the processing of an international sales draft original for a purchase transaction.
              VISA_PURCHASE_INTERNATIONAL =
                T.let(
                  :visa_purchase_international,
                  Increase::Transaction::Source::CardRefund::SchemeFee::FeeType::TaggedSymbol
                )

              # Apple Pay Credit Product Token Purchase Original Transactions. This fee is billed by Visa on behalf of Apple Inc. for Apple Pay transactions.
              VISA_CREDIT_PURCHASE_TOKEN =
                T.let(
                  :visa_credit_purchase_token,
                  Increase::Transaction::Source::CardRefund::SchemeFee::FeeType::TaggedSymbol
                )

              # Apple Pay Debit Product Token Purchase Original Transactions. This fee is billed by Visa on behalf of Apple Inc. for Apple Pay transactions.
              VISA_DEBIT_PURCHASE_TOKEN =
                T.let(
                  :visa_debit_purchase_token,
                  Increase::Transaction::Source::CardRefund::SchemeFee::FeeType::TaggedSymbol
                )

              # A per transaction fee assessed for Base II financial draft - Issuer.
              VISA_CLEARING_TRANSMISSION =
                T.let(
                  :visa_clearing_transmission,
                  Increase::Transaction::Source::CardRefund::SchemeFee::FeeType::TaggedSymbol
                )

              # Issuer charge for Non-Financial OCT/AFT Authorization 0100 and Declined Financial OCT/AFT 0200 transactions.
              VISA_DIRECT_AUTHORIZATION =
                T.let(
                  :visa_direct_authorization,
                  Increase::Transaction::Source::CardRefund::SchemeFee::FeeType::TaggedSymbol
                )

              # Data processing charge for Visa Direct OCTs for all business application identifiers (BAIs) other than money transfer-bank initiated (BI). BASE II transactions.
              VISA_DIRECT_TRANSACTION_DOMESTIC =
                T.let(
                  :visa_direct_transaction_domestic,
                  Increase::Transaction::Source::CardRefund::SchemeFee::FeeType::TaggedSymbol
                )

              # Issuer card service fee for Commercial Credit cards.
              VISA_SERVICE_COMMERCIAL_CREDIT =
                T.let(
                  :visa_service_commercial_credit,
                  Increase::Transaction::Source::CardRefund::SchemeFee::FeeType::TaggedSymbol
                )

              # Issuer Advertising Service Fee for Commercial Credit cards.
              VISA_ADVERTISING_SERVICE_COMMERCIAL_CREDIT =
                T.let(
                  :visa_advertising_service_commercial_credit,
                  Increase::Transaction::Source::CardRefund::SchemeFee::FeeType::TaggedSymbol
                )

              # Issuer Community Growth Acceleration Program Fee.
              VISA_COMMUNITY_GROWTH_ACCELERATION_PROGRAM =
                T.let(
                  :visa_community_growth_acceleration_program,
                  Increase::Transaction::Source::CardRefund::SchemeFee::FeeType::TaggedSymbol
                )

              # Issuer Processing Guarantee for Commercial Credit cards.
              VISA_PROCESSING_GUARANTEE_COMMERCIAL_CREDIT =
                T.let(
                  :visa_processing_guarantee_commercial_credit,
                  Increase::Transaction::Source::CardRefund::SchemeFee::FeeType::TaggedSymbol
                )

              # Activity and fees for the processing of an original cash withdrawal at a domestic ATM.
              VISA_ATM_CASH_WITHDRAWAL_DOMESTIC =
                T.let(
                  :visa_atm_cash_withdrawal_domestic,
                  Increase::Transaction::Source::CardRefund::SchemeFee::FeeType::TaggedSymbol
                )

              # Activity and fees for the processing of an original cash withdrawal at an international ATM.
              VISA_ATM_CASH_WITHDRAWAL_INTERNATIONAL =
                T.let(
                  :visa_atm_cash_withdrawal_international,
                  Increase::Transaction::Source::CardRefund::SchemeFee::FeeType::TaggedSymbol
                )

              # Activity and fees for the processing of an original deposit at a domestic ATM.
              VISA_ATM_CASH_DEPOSIT_DOMESTIC =
                T.let(
                  :visa_atm_cash_deposit_domestic,
                  Increase::Transaction::Source::CardRefund::SchemeFee::FeeType::TaggedSymbol
                )

              # Pulse Switch Fee is a fee charged by the Pulse network for processing transactions on its network.
              PULSE_SWITCH_FEE =
                T.let(
                  :pulse_switch_fee,
                  Increase::Transaction::Source::CardRefund::SchemeFee::FeeType::TaggedSymbol
                )

              # Pulse Switch Fee Credit is a credit of the Pulse Switch Fee charged for an authorization that was subsequently reversed in full.
              PULSE_SWITCH_FEE_CREDIT =
                T.let(
                  :pulse_switch_fee_credit,
                  Increase::Transaction::Source::CardRefund::SchemeFee::FeeType::TaggedSymbol
                )

              # Pulse Tokenization Fee is a fee charged by the Pulse network for processing tokenized transactions on its network.
              PULSE_TOKENIZATION_FEE =
                T.let(
                  :pulse_tokenization_fee,
                  Increase::Transaction::Source::CardRefund::SchemeFee::FeeType::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Increase::Transaction::Source::CardRefund::SchemeFee::FeeType::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          # A constant representing the object's type. For this resource it will always be
          # `card_refund`.
          module Type
            extend Increase::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(Symbol, Increase::Transaction::Source::CardRefund::Type)
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            CARD_REFUND =
              T.let(
                :card_refund,
                Increase::Transaction::Source::CardRefund::Type::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::Transaction::Source::CardRefund::Type::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class CardRevenuePayment < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::Transaction::Source::CardRevenuePayment,
                Increase::Internal::AnyHash
              )
            end

          # The amount in the minor unit of the transaction's currency. For dollars, for
          # example, this is cents.
          sig { returns(Integer) }
          attr_accessor :amount

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the transaction
          # currency.
          sig do
            returns(
              Increase::Transaction::Source::CardRevenuePayment::Currency::TaggedSymbol
            )
          end
          attr_accessor :currency

          # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) time of the end of the
          # period this payment covers. The period runs up to, but not including, this time,
          # which is midnight UTC on the first of the following month.
          sig { returns(Time) }
          attr_accessor :period_end

          # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) time of the start of the
          # period this payment covers. Periods are calendar months in UTC, so this is
          # midnight UTC on the first of the month.
          sig { returns(Time) }
          attr_accessor :period_start

          # The account the card belonged to.
          sig { returns(T.nilable(String)) }
          attr_accessor :transacted_on_account_id

          # A Card Revenue Payment object. This field will be present in the JSON response
          # if and only if `category` is equal to `card_revenue_payment`. Card Revenue
          # Payments reflect earnings from fees on card transactions.
          sig do
            params(
              amount: Integer,
              currency:
                Increase::Transaction::Source::CardRevenuePayment::Currency::OrSymbol,
              period_end: Time,
              period_start: Time,
              transacted_on_account_id: T.nilable(String)
            ).returns(T.attached_class)
          end
          def self.new(
            # The amount in the minor unit of the transaction's currency. For dollars, for
            # example, this is cents.
            amount:,
            # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the transaction
            # currency.
            currency:,
            # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) time of the end of the
            # period this payment covers. The period runs up to, but not including, this time,
            # which is midnight UTC on the first of the following month.
            period_end:,
            # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) time of the start of the
            # period this payment covers. Periods are calendar months in UTC, so this is
            # midnight UTC on the first of the month.
            period_start:,
            # The account the card belonged to.
            transacted_on_account_id:
          )
          end

          sig do
            override.returns(
              {
                amount: Integer,
                currency:
                  Increase::Transaction::Source::CardRevenuePayment::Currency::TaggedSymbol,
                period_end: Time,
                period_start: Time,
                transacted_on_account_id: T.nilable(String)
              }
            )
          end
          def to_hash
          end

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the transaction
          # currency.
          module Currency
            extend Increase::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Increase::Transaction::Source::CardRevenuePayment::Currency
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            # US Dollar (USD)
            USD =
              T.let(
                :USD,
                Increase::Transaction::Source::CardRevenuePayment::Currency::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::Transaction::Source::CardRevenuePayment::Currency::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class CardSettlement < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::Transaction::Source::CardSettlement,
                Increase::Internal::AnyHash
              )
            end

          # The Card Settlement identifier.
          sig { returns(String) }
          attr_accessor :id

          # The amount in the minor unit of the transaction's settlement currency. For
          # dollars, for example, this is cents.
          sig { returns(Integer) }
          attr_accessor :amount

          # The Card Authorization that was created prior to this Card Settlement, if one
          # exists.
          sig { returns(T.nilable(String)) }
          attr_accessor :card_authorization

          # The ID of the Card Payment this transaction belongs to.
          sig { returns(String) }
          attr_accessor :card_payment_id

          # Cashback earned on this transaction, if eligible. Cashback is paid out in
          # aggregate, monthly.
          sig do
            returns(
              T.nilable(Increase::Transaction::Source::CardSettlement::Cashback)
            )
          end
          attr_reader :cashback

          sig do
            params(
              cashback:
                T.nilable(
                  Increase::Transaction::Source::CardSettlement::Cashback::OrHash
                )
            ).void
          end
          attr_writer :cashback

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
          # transaction's settlement currency.
          sig do
            returns(
              Increase::Transaction::Source::CardSettlement::Currency::TaggedSymbol
            )
          end
          attr_accessor :currency

          # Interchange assessed as a part of this transaction.
          sig do
            returns(
              T.nilable(
                Increase::Transaction::Source::CardSettlement::Interchange
              )
            )
          end
          attr_reader :interchange

          sig do
            params(
              interchange:
                T.nilable(
                  Increase::Transaction::Source::CardSettlement::Interchange::OrHash
                )
            ).void
          end
          attr_writer :interchange

          # The merchant identifier (commonly abbreviated as MID) of the merchant the card
          # is transacting with.
          sig { returns(String) }
          attr_accessor :merchant_acceptor_id

          # The 4-digit MCC describing the merchant's business.
          sig { returns(String) }
          attr_accessor :merchant_category_code

          # The city the merchant resides in.
          sig { returns(String) }
          attr_accessor :merchant_city

          # The country the merchant resides in.
          sig { returns(String) }
          attr_accessor :merchant_country

          # The name of the merchant.
          sig { returns(String) }
          attr_accessor :merchant_name

          # The merchant's postal code. For US merchants this is always a 5-digit ZIP code.
          sig { returns(T.nilable(String)) }
          attr_accessor :merchant_postal_code

          # The state the merchant resides in.
          sig { returns(T.nilable(String)) }
          attr_accessor :merchant_state

          # The card network on which this transaction was processed.
          sig do
            returns(
              Increase::Transaction::Source::CardSettlement::Network::TaggedSymbol
            )
          end
          attr_accessor :network

          # Network-specific identifiers for this settlement.
          sig do
            returns(
              Increase::Transaction::Source::CardSettlement::NetworkIdentifiers
            )
          end
          attr_reader :network_identifiers

          sig do
            params(
              network_identifiers:
                Increase::Transaction::Source::CardSettlement::NetworkIdentifiers::OrHash
            ).void
          end
          attr_writer :network_identifiers

          # The identifier of the Pending Transaction associated with this Transaction.
          sig { returns(T.nilable(String)) }
          attr_accessor :pending_transaction_id

          # The amount in the minor unit of the transaction's presentment currency.
          sig { returns(Integer) }
          attr_accessor :presentment_amount

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
          # transaction's presentment currency.
          sig { returns(String) }
          attr_accessor :presentment_currency

          # Additional details about the card purchase, such as tax and industry-specific
          # fields.
          sig do
            returns(
              T.nilable(
                Increase::Transaction::Source::CardSettlement::PurchaseDetails
              )
            )
          end
          attr_reader :purchase_details

          sig do
            params(
              purchase_details:
                T.nilable(
                  Increase::Transaction::Source::CardSettlement::PurchaseDetails::OrHash
                )
            ).void
          end
          attr_writer :purchase_details

          # The scheme fees associated with this card settlement.
          sig do
            returns(
              T::Array[Increase::Transaction::Source::CardSettlement::SchemeFee]
            )
          end
          attr_accessor :scheme_fees

          # Surcharge amount details, if applicable. The amount is positive if the surcharge
          # is added to the overall transaction amount (surcharge), and negative if the
          # surcharge is deducted from the overall transaction amount (discount).
          sig do
            returns(
              T.nilable(
                Increase::Transaction::Source::CardSettlement::Surcharge
              )
            )
          end
          attr_reader :surcharge

          sig do
            params(
              surcharge:
                T.nilable(
                  Increase::Transaction::Source::CardSettlement::Surcharge::OrHash
                )
            ).void
          end
          attr_writer :surcharge

          # The identifier of the Transaction associated with this Transaction.
          sig { returns(String) }
          attr_accessor :transaction_id

          # A constant representing the object's type. For this resource it will always be
          # `card_settlement`.
          sig do
            returns(
              Increase::Transaction::Source::CardSettlement::Type::TaggedSymbol
            )
          end
          attr_accessor :type

          # A Card Settlement object. This field will be present in the JSON response if and
          # only if `category` is equal to `card_settlement`. Card Settlements are card
          # transactions that have cleared and settled. While a settlement is usually
          # preceded by an authorization, an acquirer can also directly clear a transaction
          # without first authorizing it.
          sig do
            params(
              id: String,
              amount: Integer,
              card_authorization: T.nilable(String),
              card_payment_id: String,
              cashback:
                T.nilable(
                  Increase::Transaction::Source::CardSettlement::Cashback::OrHash
                ),
              currency:
                Increase::Transaction::Source::CardSettlement::Currency::OrSymbol,
              interchange:
                T.nilable(
                  Increase::Transaction::Source::CardSettlement::Interchange::OrHash
                ),
              merchant_acceptor_id: String,
              merchant_category_code: String,
              merchant_city: String,
              merchant_country: String,
              merchant_name: String,
              merchant_postal_code: T.nilable(String),
              merchant_state: T.nilable(String),
              network:
                Increase::Transaction::Source::CardSettlement::Network::OrSymbol,
              network_identifiers:
                Increase::Transaction::Source::CardSettlement::NetworkIdentifiers::OrHash,
              pending_transaction_id: T.nilable(String),
              presentment_amount: Integer,
              presentment_currency: String,
              purchase_details:
                T.nilable(
                  Increase::Transaction::Source::CardSettlement::PurchaseDetails::OrHash
                ),
              scheme_fees:
                T::Array[
                  Increase::Transaction::Source::CardSettlement::SchemeFee::OrHash
                ],
              surcharge:
                T.nilable(
                  Increase::Transaction::Source::CardSettlement::Surcharge::OrHash
                ),
              transaction_id: String,
              type:
                Increase::Transaction::Source::CardSettlement::Type::OrSymbol
            ).returns(T.attached_class)
          end
          def self.new(
            # The Card Settlement identifier.
            id:,
            # The amount in the minor unit of the transaction's settlement currency. For
            # dollars, for example, this is cents.
            amount:,
            # The Card Authorization that was created prior to this Card Settlement, if one
            # exists.
            card_authorization:,
            # The ID of the Card Payment this transaction belongs to.
            card_payment_id:,
            # Cashback earned on this transaction, if eligible. Cashback is paid out in
            # aggregate, monthly.
            cashback:,
            # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
            # transaction's settlement currency.
            currency:,
            # Interchange assessed as a part of this transaction.
            interchange:,
            # The merchant identifier (commonly abbreviated as MID) of the merchant the card
            # is transacting with.
            merchant_acceptor_id:,
            # The 4-digit MCC describing the merchant's business.
            merchant_category_code:,
            # The city the merchant resides in.
            merchant_city:,
            # The country the merchant resides in.
            merchant_country:,
            # The name of the merchant.
            merchant_name:,
            # The merchant's postal code. For US merchants this is always a 5-digit ZIP code.
            merchant_postal_code:,
            # The state the merchant resides in.
            merchant_state:,
            # The card network on which this transaction was processed.
            network:,
            # Network-specific identifiers for this settlement.
            network_identifiers:,
            # The identifier of the Pending Transaction associated with this Transaction.
            pending_transaction_id:,
            # The amount in the minor unit of the transaction's presentment currency.
            presentment_amount:,
            # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
            # transaction's presentment currency.
            presentment_currency:,
            # Additional details about the card purchase, such as tax and industry-specific
            # fields.
            purchase_details:,
            # The scheme fees associated with this card settlement.
            scheme_fees:,
            # Surcharge amount details, if applicable. The amount is positive if the surcharge
            # is added to the overall transaction amount (surcharge), and negative if the
            # surcharge is deducted from the overall transaction amount (discount).
            surcharge:,
            # The identifier of the Transaction associated with this Transaction.
            transaction_id:,
            # A constant representing the object's type. For this resource it will always be
            # `card_settlement`.
            type:
          )
          end

          sig do
            override.returns(
              {
                id: String,
                amount: Integer,
                card_authorization: T.nilable(String),
                card_payment_id: String,
                cashback:
                  T.nilable(
                    Increase::Transaction::Source::CardSettlement::Cashback
                  ),
                currency:
                  Increase::Transaction::Source::CardSettlement::Currency::TaggedSymbol,
                interchange:
                  T.nilable(
                    Increase::Transaction::Source::CardSettlement::Interchange
                  ),
                merchant_acceptor_id: String,
                merchant_category_code: String,
                merchant_city: String,
                merchant_country: String,
                merchant_name: String,
                merchant_postal_code: T.nilable(String),
                merchant_state: T.nilable(String),
                network:
                  Increase::Transaction::Source::CardSettlement::Network::TaggedSymbol,
                network_identifiers:
                  Increase::Transaction::Source::CardSettlement::NetworkIdentifiers,
                pending_transaction_id: T.nilable(String),
                presentment_amount: Integer,
                presentment_currency: String,
                purchase_details:
                  T.nilable(
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails
                  ),
                scheme_fees:
                  T::Array[
                    Increase::Transaction::Source::CardSettlement::SchemeFee
                  ],
                surcharge:
                  T.nilable(
                    Increase::Transaction::Source::CardSettlement::Surcharge
                  ),
                transaction_id: String,
                type:
                  Increase::Transaction::Source::CardSettlement::Type::TaggedSymbol
              }
            )
          end
          def to_hash
          end

          class Cashback < Increase::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Increase::Transaction::Source::CardSettlement::Cashback,
                  Increase::Internal::AnyHash
                )
              end

            # The cashback amount given as a string containing a decimal number. The amount is
            # a positive number if it will be credited to you (e.g., settlements) and a
            # negative number if it will be debited (e.g., refunds).
            sig { returns(String) }
            attr_accessor :amount

            # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the cashback.
            sig do
              returns(
                Increase::Transaction::Source::CardSettlement::Cashback::Currency::TaggedSymbol
              )
            end
            attr_accessor :currency

            # Cashback earned on this transaction, if eligible. Cashback is paid out in
            # aggregate, monthly.
            sig do
              params(
                amount: String,
                currency:
                  Increase::Transaction::Source::CardSettlement::Cashback::Currency::OrSymbol
              ).returns(T.attached_class)
            end
            def self.new(
              # The cashback amount given as a string containing a decimal number. The amount is
              # a positive number if it will be credited to you (e.g., settlements) and a
              # negative number if it will be debited (e.g., refunds).
              amount:,
              # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the cashback.
              currency:
            )
            end

            sig do
              override.returns(
                {
                  amount: String,
                  currency:
                    Increase::Transaction::Source::CardSettlement::Cashback::Currency::TaggedSymbol
                }
              )
            end
            def to_hash
            end

            # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the cashback.
            module Currency
              extend Increase::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    Increase::Transaction::Source::CardSettlement::Cashback::Currency
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              # US Dollar (USD)
              USD =
                T.let(
                  :USD,
                  Increase::Transaction::Source::CardSettlement::Cashback::Currency::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Increase::Transaction::Source::CardSettlement::Cashback::Currency::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
          # transaction's settlement currency.
          module Currency
            extend Increase::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Increase::Transaction::Source::CardSettlement::Currency
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            # US Dollar (USD)
            USD =
              T.let(
                :USD,
                Increase::Transaction::Source::CardSettlement::Currency::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::Transaction::Source::CardSettlement::Currency::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          class Interchange < Increase::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Increase::Transaction::Source::CardSettlement::Interchange,
                  Increase::Internal::AnyHash
                )
              end

            # An adjustment the card network made to the interchange after this transaction
            # cleared, if any.
            sig do
              returns(
                T.nilable(
                  Increase::Transaction::Source::CardSettlement::Interchange::Adjustment
                )
              )
            end
            attr_reader :adjustment

            sig do
              params(
                adjustment:
                  T.nilable(
                    Increase::Transaction::Source::CardSettlement::Interchange::Adjustment::OrHash
                  )
              ).void
            end
            attr_writer :adjustment

            # The interchange amount given as a string containing a decimal number in major
            # units (so e.g., "3.14" for $3.14). The amount is a positive number if it is
            # credited to Increase (e.g., settlements) and a negative number if it is debited
            # (e.g., refunds).
            sig { returns(String) }
            attr_accessor :amount

            # The card network specific interchange code.
            sig { returns(T.nilable(String)) }
            attr_accessor :code

            # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the interchange
            # reimbursement.
            sig do
              returns(
                Increase::Transaction::Source::CardSettlement::Interchange::Currency::TaggedSymbol
              )
            end
            attr_accessor :currency

            # Interchange assessed as a part of this transaction.
            sig do
              params(
                adjustment:
                  T.nilable(
                    Increase::Transaction::Source::CardSettlement::Interchange::Adjustment::OrHash
                  ),
                amount: String,
                code: T.nilable(String),
                currency:
                  Increase::Transaction::Source::CardSettlement::Interchange::Currency::OrSymbol
              ).returns(T.attached_class)
            end
            def self.new(
              # An adjustment the card network made to the interchange after this transaction
              # cleared, if any.
              adjustment:,
              # The interchange amount given as a string containing a decimal number in major
              # units (so e.g., "3.14" for $3.14). The amount is a positive number if it is
              # credited to Increase (e.g., settlements) and a negative number if it is debited
              # (e.g., refunds).
              amount:,
              # The card network specific interchange code.
              code:,
              # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the interchange
              # reimbursement.
              currency:
            )
            end

            sig do
              override.returns(
                {
                  adjustment:
                    T.nilable(
                      Increase::Transaction::Source::CardSettlement::Interchange::Adjustment
                    ),
                  amount: String,
                  code: T.nilable(String),
                  currency:
                    Increase::Transaction::Source::CardSettlement::Interchange::Currency::TaggedSymbol
                }
              )
            end
            def to_hash
            end

            class Adjustment < Increase::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Increase::Transaction::Source::CardSettlement::Interchange::Adjustment,
                    Increase::Internal::AnyHash
                  )
                end

              # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
              # the interchange was adjusted.
              sig { returns(Time) }
              attr_accessor :adjusted_at

              # The adjustment amount given as a string containing a decimal number in major
              # units (so e.g., "3.14" for $3.14). The amount is a positive number if it is
              # credited to Increase and a negative number if it is debited.
              sig { returns(String) }
              attr_accessor :amount

              # The card network specific interchange code that applies after the adjustment.
              sig { returns(String) }
              attr_accessor :code

              # An adjustment the card network made to the interchange after this transaction
              # cleared, if any.
              sig do
                params(adjusted_at: Time, amount: String, code: String).returns(
                  T.attached_class
                )
              end
              def self.new(
                # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
                # the interchange was adjusted.
                adjusted_at:,
                # The adjustment amount given as a string containing a decimal number in major
                # units (so e.g., "3.14" for $3.14). The amount is a positive number if it is
                # credited to Increase and a negative number if it is debited.
                amount:,
                # The card network specific interchange code that applies after the adjustment.
                code:
              )
              end

              sig do
                override.returns(
                  { adjusted_at: Time, amount: String, code: String }
                )
              end
              def to_hash
              end
            end

            # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the interchange
            # reimbursement.
            module Currency
              extend Increase::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    Increase::Transaction::Source::CardSettlement::Interchange::Currency
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              # US Dollar (USD)
              USD =
                T.let(
                  :USD,
                  Increase::Transaction::Source::CardSettlement::Interchange::Currency::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Increase::Transaction::Source::CardSettlement::Interchange::Currency::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          # The card network on which this transaction was processed.
          module Network
            extend Increase::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Increase::Transaction::Source::CardSettlement::Network
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            # Visa
            VISA =
              T.let(
                :visa,
                Increase::Transaction::Source::CardSettlement::Network::TaggedSymbol
              )

            # Pulse
            PULSE =
              T.let(
                :pulse,
                Increase::Transaction::Source::CardSettlement::Network::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::Transaction::Source::CardSettlement::Network::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          class NetworkIdentifiers < Increase::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Increase::Transaction::Source::CardSettlement::NetworkIdentifiers,
                  Increase::Internal::AnyHash
                )
              end

            # A network assigned business ID that identifies the acquirer that processed this
            # transaction.
            sig { returns(String) }
            attr_accessor :acquirer_business_id

            # A globally unique identifier for this settlement.
            sig { returns(String) }
            attr_accessor :acquirer_reference_number

            # The randomly generated 6-character Authorization Identification Response code
            # sent back to the acquirer in an approved response.
            sig { returns(T.nilable(String)) }
            attr_accessor :authorization_identification_response

            # A globally unique transaction identifier provided by the card network, used
            # across multiple life-cycle requests.
            sig { returns(T.nilable(String)) }
            attr_accessor :transaction_id

            # Network-specific identifiers for this settlement.
            sig do
              params(
                acquirer_business_id: String,
                acquirer_reference_number: String,
                authorization_identification_response: T.nilable(String),
                transaction_id: T.nilable(String)
              ).returns(T.attached_class)
            end
            def self.new(
              # A network assigned business ID that identifies the acquirer that processed this
              # transaction.
              acquirer_business_id:,
              # A globally unique identifier for this settlement.
              acquirer_reference_number:,
              # The randomly generated 6-character Authorization Identification Response code
              # sent back to the acquirer in an approved response.
              authorization_identification_response:,
              # A globally unique transaction identifier provided by the card network, used
              # across multiple life-cycle requests.
              transaction_id:
            )
            end

            sig do
              override.returns(
                {
                  acquirer_business_id: String,
                  acquirer_reference_number: String,
                  authorization_identification_response: T.nilable(String),
                  transaction_id: T.nilable(String)
                }
              )
            end
            def to_hash
            end
          end

          class PurchaseDetails < Increase::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Increase::Transaction::Source::CardSettlement::PurchaseDetails,
                  Increase::Internal::AnyHash
                )
              end

            # Fields specific to car rentals.
            sig do
              returns(
                T.nilable(
                  Increase::Transaction::Source::CardSettlement::PurchaseDetails::CarRental
                )
              )
            end
            attr_reader :car_rental

            sig do
              params(
                car_rental:
                  T.nilable(
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::CarRental::OrHash
                  )
              ).void
            end
            attr_writer :car_rental

            # An identifier from the merchant for the customer or consumer.
            sig { returns(T.nilable(String)) }
            attr_accessor :customer_reference_identifier

            # Fields specific to fleet purchases.
            sig do
              returns(
                T.nilable(
                  Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet
                )
              )
            end
            attr_reader :fleet

            sig do
              params(
                fleet:
                  T.nilable(
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::OrHash
                  )
              ).void
            end
            attr_writer :fleet

            # The state or provincial tax amount in minor units.
            sig { returns(T.nilable(Integer)) }
            attr_accessor :local_tax_amount

            # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the local tax
            # assessed.
            sig { returns(T.nilable(String)) }
            attr_accessor :local_tax_currency

            # Fields specific to lodging.
            sig do
              returns(
                T.nilable(
                  Increase::Transaction::Source::CardSettlement::PurchaseDetails::Lodging
                )
              )
            end
            attr_reader :lodging

            sig do
              params(
                lodging:
                  T.nilable(
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Lodging::OrHash
                  )
              ).void
            end
            attr_writer :lodging

            # The national tax amount in minor units.
            sig { returns(T.nilable(Integer)) }
            attr_accessor :national_tax_amount

            # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the national tax
            # assessed.
            sig { returns(T.nilable(String)) }
            attr_accessor :national_tax_currency

            # An identifier from the merchant for the purchase to the issuer and cardholder.
            sig { returns(T.nilable(String)) }
            attr_accessor :purchase_identifier

            # The format of the purchase identifier.
            sig do
              returns(
                T.nilable(
                  Increase::Transaction::Source::CardSettlement::PurchaseDetails::PurchaseIdentifierFormat::TaggedSymbol
                )
              )
            end
            attr_accessor :purchase_identifier_format

            # Fields specific to travel.
            sig do
              returns(
                T.nilable(
                  Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel
                )
              )
            end
            attr_reader :travel

            sig do
              params(
                travel:
                  T.nilable(
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::OrHash
                  )
              ).void
            end
            attr_writer :travel

            # Additional details about the card purchase, such as tax and industry-specific
            # fields.
            sig do
              params(
                car_rental:
                  T.nilable(
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::CarRental::OrHash
                  ),
                customer_reference_identifier: T.nilable(String),
                fleet:
                  T.nilable(
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::OrHash
                  ),
                local_tax_amount: T.nilable(Integer),
                local_tax_currency: T.nilable(String),
                lodging:
                  T.nilable(
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Lodging::OrHash
                  ),
                national_tax_amount: T.nilable(Integer),
                national_tax_currency: T.nilable(String),
                purchase_identifier: T.nilable(String),
                purchase_identifier_format:
                  T.nilable(
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::PurchaseIdentifierFormat::OrSymbol
                  ),
                travel:
                  T.nilable(
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::OrHash
                  )
              ).returns(T.attached_class)
            end
            def self.new(
              # Fields specific to car rentals.
              car_rental:,
              # An identifier from the merchant for the customer or consumer.
              customer_reference_identifier:,
              # Fields specific to fleet purchases.
              fleet:,
              # The state or provincial tax amount in minor units.
              local_tax_amount:,
              # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the local tax
              # assessed.
              local_tax_currency:,
              # Fields specific to lodging.
              lodging:,
              # The national tax amount in minor units.
              national_tax_amount:,
              # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the national tax
              # assessed.
              national_tax_currency:,
              # An identifier from the merchant for the purchase to the issuer and cardholder.
              purchase_identifier:,
              # The format of the purchase identifier.
              purchase_identifier_format:,
              # Fields specific to travel.
              travel:
            )
            end

            sig do
              override.returns(
                {
                  car_rental:
                    T.nilable(
                      Increase::Transaction::Source::CardSettlement::PurchaseDetails::CarRental
                    ),
                  customer_reference_identifier: T.nilable(String),
                  fleet:
                    T.nilable(
                      Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet
                    ),
                  local_tax_amount: T.nilable(Integer),
                  local_tax_currency: T.nilable(String),
                  lodging:
                    T.nilable(
                      Increase::Transaction::Source::CardSettlement::PurchaseDetails::Lodging
                    ),
                  national_tax_amount: T.nilable(Integer),
                  national_tax_currency: T.nilable(String),
                  purchase_identifier: T.nilable(String),
                  purchase_identifier_format:
                    T.nilable(
                      Increase::Transaction::Source::CardSettlement::PurchaseDetails::PurchaseIdentifierFormat::TaggedSymbol
                    ),
                  travel:
                    T.nilable(
                      Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel
                    )
                }
              )
            end
            def to_hash
            end

            class CarRental < Increase::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::CarRental,
                    Increase::Internal::AnyHash
                  )
                end

              # Code indicating the vehicle's class.
              sig { returns(T.nilable(String)) }
              attr_accessor :car_class_code

              # Date the customer picked up the car or, in the case of a no-show or pre-pay
              # transaction, the scheduled pick up date.
              sig { returns(T.nilable(Date)) }
              attr_accessor :checkout_date

              # Daily rate being charged for the vehicle.
              sig { returns(T.nilable(Integer)) }
              attr_accessor :daily_rental_rate_amount

              # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the daily rental
              # rate.
              sig { returns(T.nilable(String)) }
              attr_accessor :daily_rental_rate_currency

              # Number of days the vehicle was rented.
              sig { returns(T.nilable(Integer)) }
              attr_accessor :days_rented

              # Additional charges (gas, late fee, etc.) being billed.
              sig do
                returns(
                  T.nilable(
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::CarRental::ExtraCharges::TaggedSymbol
                  )
                )
              end
              attr_accessor :extra_charges

              # Fuel charges for the vehicle.
              sig { returns(T.nilable(Integer)) }
              attr_accessor :fuel_charges_amount

              # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the fuel charges
              # assessed.
              sig { returns(T.nilable(String)) }
              attr_accessor :fuel_charges_currency

              # Any insurance being charged for the vehicle.
              sig { returns(T.nilable(Integer)) }
              attr_accessor :insurance_charges_amount

              # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the insurance
              # charges assessed.
              sig { returns(T.nilable(String)) }
              attr_accessor :insurance_charges_currency

              # An indicator that the cardholder is being billed for a reserved vehicle that was
              # not actually rented (that is, a "no-show" charge).
              sig do
                returns(
                  T.nilable(
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::CarRental::NoShowIndicator::TaggedSymbol
                  )
                )
              end
              attr_accessor :no_show_indicator

              # Charges for returning the vehicle at a different location than where it was
              # picked up.
              sig { returns(T.nilable(Integer)) }
              attr_accessor :one_way_drop_off_charges_amount

              # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the one-way
              # drop-off charges assessed.
              sig { returns(T.nilable(String)) }
              attr_accessor :one_way_drop_off_charges_currency

              # Name of the person renting the vehicle.
              sig { returns(T.nilable(String)) }
              attr_accessor :renter_name

              # Weekly rate being charged for the vehicle.
              sig { returns(T.nilable(Integer)) }
              attr_accessor :weekly_rental_rate_amount

              # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the weekly
              # rental rate.
              sig { returns(T.nilable(String)) }
              attr_accessor :weekly_rental_rate_currency

              # Fields specific to car rentals.
              sig do
                params(
                  car_class_code: T.nilable(String),
                  checkout_date: T.nilable(Date),
                  daily_rental_rate_amount: T.nilable(Integer),
                  daily_rental_rate_currency: T.nilable(String),
                  days_rented: T.nilable(Integer),
                  extra_charges:
                    T.nilable(
                      Increase::Transaction::Source::CardSettlement::PurchaseDetails::CarRental::ExtraCharges::OrSymbol
                    ),
                  fuel_charges_amount: T.nilable(Integer),
                  fuel_charges_currency: T.nilable(String),
                  insurance_charges_amount: T.nilable(Integer),
                  insurance_charges_currency: T.nilable(String),
                  no_show_indicator:
                    T.nilable(
                      Increase::Transaction::Source::CardSettlement::PurchaseDetails::CarRental::NoShowIndicator::OrSymbol
                    ),
                  one_way_drop_off_charges_amount: T.nilable(Integer),
                  one_way_drop_off_charges_currency: T.nilable(String),
                  renter_name: T.nilable(String),
                  weekly_rental_rate_amount: T.nilable(Integer),
                  weekly_rental_rate_currency: T.nilable(String)
                ).returns(T.attached_class)
              end
              def self.new(
                # Code indicating the vehicle's class.
                car_class_code:,
                # Date the customer picked up the car or, in the case of a no-show or pre-pay
                # transaction, the scheduled pick up date.
                checkout_date:,
                # Daily rate being charged for the vehicle.
                daily_rental_rate_amount:,
                # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the daily rental
                # rate.
                daily_rental_rate_currency:,
                # Number of days the vehicle was rented.
                days_rented:,
                # Additional charges (gas, late fee, etc.) being billed.
                extra_charges:,
                # Fuel charges for the vehicle.
                fuel_charges_amount:,
                # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the fuel charges
                # assessed.
                fuel_charges_currency:,
                # Any insurance being charged for the vehicle.
                insurance_charges_amount:,
                # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the insurance
                # charges assessed.
                insurance_charges_currency:,
                # An indicator that the cardholder is being billed for a reserved vehicle that was
                # not actually rented (that is, a "no-show" charge).
                no_show_indicator:,
                # Charges for returning the vehicle at a different location than where it was
                # picked up.
                one_way_drop_off_charges_amount:,
                # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the one-way
                # drop-off charges assessed.
                one_way_drop_off_charges_currency:,
                # Name of the person renting the vehicle.
                renter_name:,
                # Weekly rate being charged for the vehicle.
                weekly_rental_rate_amount:,
                # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the weekly
                # rental rate.
                weekly_rental_rate_currency:
              )
              end

              sig do
                override.returns(
                  {
                    car_class_code: T.nilable(String),
                    checkout_date: T.nilable(Date),
                    daily_rental_rate_amount: T.nilable(Integer),
                    daily_rental_rate_currency: T.nilable(String),
                    days_rented: T.nilable(Integer),
                    extra_charges:
                      T.nilable(
                        Increase::Transaction::Source::CardSettlement::PurchaseDetails::CarRental::ExtraCharges::TaggedSymbol
                      ),
                    fuel_charges_amount: T.nilable(Integer),
                    fuel_charges_currency: T.nilable(String),
                    insurance_charges_amount: T.nilable(Integer),
                    insurance_charges_currency: T.nilable(String),
                    no_show_indicator:
                      T.nilable(
                        Increase::Transaction::Source::CardSettlement::PurchaseDetails::CarRental::NoShowIndicator::TaggedSymbol
                      ),
                    one_way_drop_off_charges_amount: T.nilable(Integer),
                    one_way_drop_off_charges_currency: T.nilable(String),
                    renter_name: T.nilable(String),
                    weekly_rental_rate_amount: T.nilable(Integer),
                    weekly_rental_rate_currency: T.nilable(String)
                  }
                )
              end
              def to_hash
              end

              # Additional charges (gas, late fee, etc.) being billed.
              module ExtraCharges
                extend Increase::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Increase::Transaction::Source::CardSettlement::PurchaseDetails::CarRental::ExtraCharges
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                # No extra charge
                NO_EXTRA_CHARGE =
                  T.let(
                    :no_extra_charge,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::CarRental::ExtraCharges::TaggedSymbol
                  )

                # Gas
                GAS =
                  T.let(
                    :gas,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::CarRental::ExtraCharges::TaggedSymbol
                  )

                # Extra mileage
                EXTRA_MILEAGE =
                  T.let(
                    :extra_mileage,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::CarRental::ExtraCharges::TaggedSymbol
                  )

                # Late return
                LATE_RETURN =
                  T.let(
                    :late_return,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::CarRental::ExtraCharges::TaggedSymbol
                  )

                # One way service fee
                ONE_WAY_SERVICE_FEE =
                  T.let(
                    :one_way_service_fee,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::CarRental::ExtraCharges::TaggedSymbol
                  )

                # Parking violation
                PARKING_VIOLATION =
                  T.let(
                    :parking_violation,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::CarRental::ExtraCharges::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Increase::Transaction::Source::CardSettlement::PurchaseDetails::CarRental::ExtraCharges::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # An indicator that the cardholder is being billed for a reserved vehicle that was
              # not actually rented (that is, a "no-show" charge).
              module NoShowIndicator
                extend Increase::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Increase::Transaction::Source::CardSettlement::PurchaseDetails::CarRental::NoShowIndicator
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                # Not applicable
                NOT_APPLICABLE =
                  T.let(
                    :not_applicable,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::CarRental::NoShowIndicator::TaggedSymbol
                  )

                # No show for specialized vehicle
                NO_SHOW_FOR_SPECIALIZED_VEHICLE =
                  T.let(
                    :no_show_for_specialized_vehicle,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::CarRental::NoShowIndicator::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Increase::Transaction::Source::CardSettlement::PurchaseDetails::CarRental::NoShowIndicator::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end
            end

            class Fleet < Increase::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet,
                    Increase::Internal::AnyHash
                  )
                end

              # The fleet employee number.
              sig { returns(T.nilable(String)) }
              attr_accessor :employee_number

              # The quantity of fuel purchased, given as a string containing a decimal number in
              # the indicated unit of measure.
              sig { returns(T.nilable(String)) }
              attr_accessor :fuel_quantity

              # The type of fuel purchased.
              sig do
                returns(
                  T.nilable(
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )
                )
              end
              attr_accessor :fuel_type

              # The cost per unit of fuel in minor units.
              sig { returns(T.nilable(Integer)) }
              attr_accessor :fuel_unit_cost_amount

              # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the fuel unit
              # cost.
              sig { returns(T.nilable(String)) }
              attr_accessor :fuel_unit_cost_currency

              # The unit of measure for the fuel quantity.
              sig do
                returns(
                  T.nilable(
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelUnitOfMeasure::TaggedSymbol
                  )
                )
              end
              attr_accessor :fuel_unit_of_measure

              # The gross fuel price in minor units.
              sig { returns(T.nilable(Integer)) }
              attr_accessor :gross_fuel_price_amount

              # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the gross fuel
              # price.
              sig { returns(T.nilable(String)) }
              attr_accessor :gross_fuel_price_currency

              # The gross non-fuel price in minor units.
              sig { returns(T.nilable(Integer)) }
              attr_accessor :gross_non_fuel_price_amount

              # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the gross
              # non-fuel price.
              sig { returns(T.nilable(String)) }
              attr_accessor :gross_non_fuel_price_currency

              # The net fuel price in minor units.
              sig { returns(T.nilable(Integer)) }
              attr_accessor :net_fuel_price_amount

              # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the net fuel
              # price.
              sig { returns(T.nilable(String)) }
              attr_accessor :net_fuel_price_currency

              # The net non-fuel price in minor units.
              sig { returns(T.nilable(Integer)) }
              attr_accessor :net_non_fuel_price_amount

              # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the net non-fuel
              # price.
              sig { returns(T.nilable(String)) }
              attr_accessor :net_non_fuel_price_currency

              # The non-fuel products and services purchased, as reported by the merchant.
              sig do
                returns(
                  T.nilable(
                    T::Array[
                      Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                    ]
                  )
                )
              end
              attr_accessor :non_fuel_product_codes

              # The odometer reading reported by the merchant.
              sig { returns(T.nilable(Integer)) }
              attr_accessor :odometer_reading

              # The type of fleet purchase.
              sig do
                returns(
                  T.nilable(
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::PurchaseType::TaggedSymbol
                  )
                )
              end
              attr_accessor :purchase_type

              # The type of service provided.
              sig do
                returns(
                  T.nilable(
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::ServiceType::TaggedSymbol
                  )
                )
              end
              attr_accessor :service_type

              # The fleet trailer number.
              sig { returns(T.nilable(String)) }
              attr_accessor :trailer_number

              # Fields specific to fleet purchases.
              sig do
                params(
                  employee_number: T.nilable(String),
                  fuel_quantity: T.nilable(String),
                  fuel_type:
                    T.nilable(
                      Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::OrSymbol
                    ),
                  fuel_unit_cost_amount: T.nilable(Integer),
                  fuel_unit_cost_currency: T.nilable(String),
                  fuel_unit_of_measure:
                    T.nilable(
                      Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelUnitOfMeasure::OrSymbol
                    ),
                  gross_fuel_price_amount: T.nilable(Integer),
                  gross_fuel_price_currency: T.nilable(String),
                  gross_non_fuel_price_amount: T.nilable(Integer),
                  gross_non_fuel_price_currency: T.nilable(String),
                  net_fuel_price_amount: T.nilable(Integer),
                  net_fuel_price_currency: T.nilable(String),
                  net_non_fuel_price_amount: T.nilable(Integer),
                  net_non_fuel_price_currency: T.nilable(String),
                  non_fuel_product_codes:
                    T.nilable(
                      T::Array[
                        Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::OrSymbol
                      ]
                    ),
                  odometer_reading: T.nilable(Integer),
                  purchase_type:
                    T.nilable(
                      Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::PurchaseType::OrSymbol
                    ),
                  service_type:
                    T.nilable(
                      Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::ServiceType::OrSymbol
                    ),
                  trailer_number: T.nilable(String)
                ).returns(T.attached_class)
              end
              def self.new(
                # The fleet employee number.
                employee_number:,
                # The quantity of fuel purchased, given as a string containing a decimal number in
                # the indicated unit of measure.
                fuel_quantity:,
                # The type of fuel purchased.
                fuel_type:,
                # The cost per unit of fuel in minor units.
                fuel_unit_cost_amount:,
                # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the fuel unit
                # cost.
                fuel_unit_cost_currency:,
                # The unit of measure for the fuel quantity.
                fuel_unit_of_measure:,
                # The gross fuel price in minor units.
                gross_fuel_price_amount:,
                # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the gross fuel
                # price.
                gross_fuel_price_currency:,
                # The gross non-fuel price in minor units.
                gross_non_fuel_price_amount:,
                # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the gross
                # non-fuel price.
                gross_non_fuel_price_currency:,
                # The net fuel price in minor units.
                net_fuel_price_amount:,
                # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the net fuel
                # price.
                net_fuel_price_currency:,
                # The net non-fuel price in minor units.
                net_non_fuel_price_amount:,
                # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the net non-fuel
                # price.
                net_non_fuel_price_currency:,
                # The non-fuel products and services purchased, as reported by the merchant.
                non_fuel_product_codes:,
                # The odometer reading reported by the merchant.
                odometer_reading:,
                # The type of fleet purchase.
                purchase_type:,
                # The type of service provided.
                service_type:,
                # The fleet trailer number.
                trailer_number:
              )
              end

              sig do
                override.returns(
                  {
                    employee_number: T.nilable(String),
                    fuel_quantity: T.nilable(String),
                    fuel_type:
                      T.nilable(
                        Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                      ),
                    fuel_unit_cost_amount: T.nilable(Integer),
                    fuel_unit_cost_currency: T.nilable(String),
                    fuel_unit_of_measure:
                      T.nilable(
                        Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelUnitOfMeasure::TaggedSymbol
                      ),
                    gross_fuel_price_amount: T.nilable(Integer),
                    gross_fuel_price_currency: T.nilable(String),
                    gross_non_fuel_price_amount: T.nilable(Integer),
                    gross_non_fuel_price_currency: T.nilable(String),
                    net_fuel_price_amount: T.nilable(Integer),
                    net_fuel_price_currency: T.nilable(String),
                    net_non_fuel_price_amount: T.nilable(Integer),
                    net_non_fuel_price_currency: T.nilable(String),
                    non_fuel_product_codes:
                      T.nilable(
                        T::Array[
                          Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                        ]
                      ),
                    odometer_reading: T.nilable(Integer),
                    purchase_type:
                      T.nilable(
                        Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::PurchaseType::TaggedSymbol
                      ),
                    service_type:
                      T.nilable(
                        Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::ServiceType::TaggedSymbol
                      ),
                    trailer_number: T.nilable(String)
                  }
                )
              end
              def to_hash
              end

              # The type of fuel purchased.
              module FuelType
                extend Increase::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                # Regular
                REGULAR =
                  T.let(
                    :regular,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Mid or plus
                MID_OR_PLUS =
                  T.let(
                    :mid_or_plus,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Premium or super
                PREMIUM_OR_SUPER =
                  T.let(
                    :premium_or_super,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Mid or plus 2
                MID_OR_PLUS_2 =
                  T.let(
                    :mid_or_plus_2,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Premium or super 2
                PREMIUM_OR_SUPER_2 =
                  T.let(
                    :premium_or_super_2,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Regular ethanol 5% blend outside the United States
                REGULAR_ETHANOL_5_BLEND_NON_US =
                  T.let(
                    :regular_ethanol_5_blend_non_us,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Mid or plus ethanol 5% blend outside the United States
                MID_OR_PLUS_ETHANOL_5_BLEND_NON_US =
                  T.let(
                    :mid_or_plus_ethanol_5_blend_non_us,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Premium or super ethanol 5% blend outside the United States
                PREMIUM_OR_SUPER_ETHANOL_5_BLEND_NON_US =
                  T.let(
                    :premium_or_super_ethanol_5_blend_non_us,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Ethanol 7.7% blend
                ETHANOL_7_7_BLEND =
                  T.let(
                    :ethanol_7_7_blend,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Mid or plus 2 ethanol 5% blend outside the United States
                MID_OR_PLUS_2_ETHANOL_5_BLEND_NON_US =
                  T.let(
                    :mid_or_plus_2_ethanol_5_blend_non_us,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Green gasoline regular
                GREEN_GASOLINE_REGULAR =
                  T.let(
                    :green_gasoline_regular,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Green gasoline mid or plus
                GREEN_GASOLINE_MID_OR_PLUS =
                  T.let(
                    :green_gasoline_mid_or_plus,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Green gasoline premium or super
                GREEN_GASOLINE_PREMIUM_OR_SUPER =
                  T.let(
                    :green_gasoline_premium_or_super,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Regular diesel 2
                REGULAR_DIESEL_2 =
                  T.let(
                    :regular_diesel_2,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Premium diesel 2
                PREMIUM_DIESEL_2 =
                  T.let(
                    :premium_diesel_2,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Regular diesel 1
                REGULAR_DIESEL_1 =
                  T.let(
                    :regular_diesel_1,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Compressed natural gas
                COMPRESSED_NATURAL_GAS =
                  T.let(
                    :compressed_natural_gas,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Liquid propane gas
                LIQUID_PROPANE_GAS =
                  T.let(
                    :liquid_propane_gas,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Liquid natural gas
                LIQUID_NATURAL_GAS =
                  T.let(
                    :liquid_natural_gas,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # E85
                E85 =
                  T.let(
                    :e85,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Regular reformulated
                REGULAR_REFORMULATED =
                  T.let(
                    :regular_reformulated,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Mid or plus reformulated
                MID_OR_PLUS_REFORMULATED =
                  T.let(
                    :mid_or_plus_reformulated,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Premium or super reformulated
                PREMIUM_OR_SUPER_REFORMULATED =
                  T.let(
                    :premium_or_super_reformulated,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Mid or plus 2 reformulated
                MID_OR_PLUS_2_REFORMULATED =
                  T.let(
                    :mid_or_plus_2_reformulated,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Premium or super 2 reformulated
                PREMIUM_OR_SUPER_2_REFORMULATED =
                  T.let(
                    :premium_or_super_2_reformulated,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Diesel off-road 1/2 non-taxable
                DIESEL_OFF_ROAD_1_2_NON_TAXABLE =
                  T.let(
                    :diesel_off_road_1_2_non_taxable,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Diesel off-road non-taxable
                DIESEL_OFF_ROAD_NON_TAXABLE =
                  T.let(
                    :diesel_off_road_non_taxable,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Biodiesel blend off-road non-taxable
                BIODIESEL_BLEND_OFF_ROAD_NON_TAXABLE =
                  T.let(
                    :biodiesel_blend_off_road_non_taxable,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Racing fuel
                RACING_FUEL =
                  T.let(
                    :racing_fuel,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Mid or plus 2 ethanol 10% blend
                MID_OR_PLUS_2_ETHANOL_10_BLEND =
                  T.let(
                    :mid_or_plus_2_ethanol_10_blend,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Premium or super 2 ethanol 10% blend
                PREMIUM_OR_SUPER_2_ETHANOL_10_BLEND =
                  T.let(
                    :premium_or_super_2_ethanol_10_blend,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Mid or plus ethanol 2–15% blend
                MID_OR_PLUS_ETHANOL_2_15_BLEND =
                  T.let(
                    :mid_or_plus_ethanol_2_15_blend,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Premium or super ethanol 2–15% blend
                PREMIUM_OR_SUPER_ETHANOL_2_15_BLEND =
                  T.let(
                    :premium_or_super_ethanol_2_15_blend,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Premium or super 2 ethanol 5% blend outside the United States
                PREMIUM_OR_SUPER_2_ETHANOL_5_BLEND_NON_US =
                  T.let(
                    :premium_or_super_2_ethanol_5_blend_non_us,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Regular ethanol 10% blend
                REGULAR_ETHANOL_10_BLEND =
                  T.let(
                    :regular_ethanol_10_blend,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Mid or plus ethanol 10% blend
                MID_OR_PLUS_ETHANOL_10_BLEND =
                  T.let(
                    :mid_or_plus_ethanol_10_blend,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Premium or super ethanol 10% blend
                PREMIUM_OR_SUPER_ETHANOL_10_BLEND =
                  T.let(
                    :premium_or_super_ethanol_10_blend,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # B2 diesel blend 2% biodiesel
                B2_DIESEL_BLEND_2_BIODIESEL =
                  T.let(
                    :b2_diesel_blend_2_biodiesel,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # B5 diesel blend 5% biodiesel
                B5_DIESEL_BLEND_5_BIODIESEL =
                  T.let(
                    :b5_diesel_blend_5_biodiesel,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # B10 diesel blend 10% biodiesel
                B10_DIESEL_BLEND_10_BIODIESEL =
                  T.let(
                    :b10_diesel_blend_10_biodiesel,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # B11 diesel blend 11% biodiesel
                B11_DIESEL_BLEND_11_BIODIESEL =
                  T.let(
                    :b11_diesel_blend_11_biodiesel,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # B15 diesel blend 15% biodiesel
                B15_DIESEL_BLEND_15_BIODIESEL =
                  T.let(
                    :b15_diesel_blend_15_biodiesel,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # B20 diesel blend 20% biodiesel
                B20_DIESEL_BLEND_20_BIODIESEL =
                  T.let(
                    :b20_diesel_blend_20_biodiesel,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # B100 diesel blend 100% biodiesel
                B100_DIESEL_BLEND_100_BIODIESEL =
                  T.let(
                    :b100_diesel_blend_100_biodiesel,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # B1 diesel blend 1% biodiesel
                B1_DIESEL_BLEND_1_BIODIESEL =
                  T.let(
                    :b1_diesel_blend_1_biodiesel,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Additized diesel 2
                ADDITIZED_DIESEL_2 =
                  T.let(
                    :additized_diesel_2,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Additized diesel 3
                ADDITIZED_DIESEL_3 =
                  T.let(
                    :additized_diesel_3,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # B7 diesel blend 7% biodiesel outside the United States
                B7_DIESEL_BLEND_7_BIODIESEL_NON_US =
                  T.let(
                    :b7_diesel_blend_7_biodiesel_non_us,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # B7 premium diesel blend 7% biodiesel outside the United States
                B7_PREMIUM_DIESEL_BLEND_7_BIODIESEL_NON_US =
                  T.let(
                    :b7_premium_diesel_blend_7_biodiesel_non_us,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Renewable diesel R95 or greater
                RENEWABLE_DIESEL_R95_OR_GREATER =
                  T.let(
                    :renewable_diesel_r95_or_greater,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Renewable diesel biodiesel 6% to 20%
                RENEWABLE_DIESEL_BIODIESEL_6_TO_20 =
                  T.let(
                    :renewable_diesel_biodiesel_6_to_20,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Diesel exhaust fluid pump
                DIESEL_EXHAUST_FLUID_PUMP =
                  T.let(
                    :diesel_exhaust_fluid_pump,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Premium diesel 1
                PREMIUM_DIESEL_1 =
                  T.let(
                    :premium_diesel_1,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Regular ethanol 15% blend
                REGULAR_ETHANOL_15_BLEND =
                  T.let(
                    :regular_ethanol_15_blend,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Mid or plus ethanol 15% blend
                MID_OR_PLUS_ETHANOL_15_BLEND =
                  T.let(
                    :mid_or_plus_ethanol_15_blend,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Premium or super ethanol 15% blend
                PREMIUM_OR_SUPER_ETHANOL_15_BLEND =
                  T.let(
                    :premium_or_super_ethanol_15_blend,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Premium diesel blend less than 20% biodiesel
                PREMIUM_DIESEL_BLEND_LESS_THAN_20_BIODIESEL =
                  T.let(
                    :premium_diesel_blend_less_than_20_biodiesel,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Premium diesel blend 20% or more biodiesel
                PREMIUM_DIESEL_BLEND_20_OR_MORE_BIODIESEL =
                  T.let(
                    :premium_diesel_blend_20_or_more_biodiesel,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # B75 diesel blend 75% biodiesel
                B75_DIESEL_BLEND_75_BIODIESEL =
                  T.let(
                    :b75_diesel_blend_75_biodiesel,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # B99 diesel blend 99% biodiesel
                B99_DIESEL_BLEND_99_BIODIESEL =
                  T.let(
                    :b99_diesel_blend_99_biodiesel,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Reserved for preauthorization use only
                RESERVED_FOR_PREAUTHORIZATION_USE_ONLY =
                  T.let(
                    :reserved_for_preauthorization_use_only,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Undefined fuel reserved for proprietary use
                UNDEFINED_FUEL_RESERVED_FOR_PROPRIETARY_USE =
                  T.let(
                    :undefined_fuel_reserved_for_proprietary_use,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Miscellaneous fuel
                MISCELLANEOUS_FUEL =
                  T.let(
                    :miscellaneous_fuel,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Jet fuel
                JET_FUEL =
                  T.let(
                    :jet_fuel,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Aviation fuel regular
                AVIATION_FUEL_REGULAR =
                  T.let(
                    :aviation_fuel_regular,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Aviation fuel premium
                AVIATION_FUEL_PREMIUM =
                  T.let(
                    :aviation_fuel_premium,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Aviation fuel JP8
                AVIATION_FUEL_JP8 =
                  T.let(
                    :aviation_fuel_jp8,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Aviation fuel 4
                AVIATION_FUEL_4 =
                  T.let(
                    :aviation_fuel_4,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Aviation fuel 5
                AVIATION_FUEL_5 =
                  T.let(
                    :aviation_fuel_5,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Biojet diesel
                BIOJET_DIESEL =
                  T.let(
                    :biojet_diesel,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Aviation biofuel gasoline
                AVIATION_BIOFUEL_GASOLINE =
                  T.let(
                    :aviation_biofuel_gasoline,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Undefined aviation fuel reserved for proprietary use
                UNDEFINED_AVIATION_FUEL_RESERVED_FOR_PROPRIETARY_USE =
                  T.let(
                    :undefined_aviation_fuel_reserved_for_proprietary_use,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Miscellaneous aviation fuel
                MISCELLANEOUS_AVIATION_FUEL =
                  T.let(
                    :miscellaneous_aviation_fuel,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Marine fuel 1
                MARINE_FUEL_1 =
                  T.let(
                    :marine_fuel_1,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Marine fuel 2
                MARINE_FUEL_2 =
                  T.let(
                    :marine_fuel_2,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Marine fuel 3
                MARINE_FUEL_3 =
                  T.let(
                    :marine_fuel_3,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Marine fuel 4
                MARINE_FUEL_4 =
                  T.let(
                    :marine_fuel_4,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Marine fuel 5
                MARINE_FUEL_5 =
                  T.let(
                    :marine_fuel_5,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Marine other
                MARINE_OTHER =
                  T.let(
                    :marine_other,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Marine diesel
                MARINE_DIESEL =
                  T.let(
                    :marine_diesel,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Miscellaneous marine fuel
                MISCELLANEOUS_MARINE_FUEL =
                  T.let(
                    :miscellaneous_marine_fuel,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Kerosene low sulfur
                KEROSENE_LOW_SULFUR =
                  T.let(
                    :kerosene_low_sulfur,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # White gas
                WHITE_GAS =
                  T.let(
                    :white_gas,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Heating oil
                HEATING_OIL =
                  T.let(
                    :heating_oil,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Other fuel non-taxable
                OTHER_FUEL_NON_TAXABLE =
                  T.let(
                    :other_fuel_non_taxable,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Kerosene ultra low sulfur
                KEROSENE_ULTRA_LOW_SULFUR =
                  T.let(
                    :kerosene_ultra_low_sulfur,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Kerosene low sulfur non-taxable
                KEROSENE_LOW_SULFUR_NON_TAXABLE =
                  T.let(
                    :kerosene_low_sulfur_non_taxable,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Kerosene ultra low sulfur non-taxable
                KEROSENE_ULTRA_LOW_SULFUR_NON_TAXABLE =
                  T.let(
                    :kerosene_ultra_low_sulfur_non_taxable,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Electric vehicle charging level 1 110 volt
                ELECTRIC_VEHICLE_CHARGING_LEVEL_1_110_VOLT =
                  T.let(
                    :electric_vehicle_charging_level_1_110_volt,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Electric vehicle charging level 2 240 volt
                ELECTRIC_VEHICLE_CHARGING_LEVEL_2_240_VOLT =
                  T.let(
                    :electric_vehicle_charging_level_2_240_volt,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Electric vehicle charging level 3 480 volt
                ELECTRIC_VEHICLE_CHARGING_LEVEL_3_480_VOLT =
                  T.let(
                    :electric_vehicle_charging_level_3_480_volt,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Biodiesel blend 2% off-road non-taxable
                BIODIESEL_BLEND_2_OFF_ROAD_NON_TAXABLE =
                  T.let(
                    :biodiesel_blend_2_off_road_non_taxable,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Biodiesel blend 5% off-road non-taxable
                BIODIESEL_BLEND_5_OFF_ROAD_NON_TAXABLE =
                  T.let(
                    :biodiesel_blend_5_off_road_non_taxable,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Biodiesel blend 10% off-road non-taxable
                BIODIESEL_BLEND_10_OFF_ROAD_NON_TAXABLE =
                  T.let(
                    :biodiesel_blend_10_off_road_non_taxable,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Biodiesel blend 11% off-road non-taxable
                BIODIESEL_BLEND_11_OFF_ROAD_NON_TAXABLE =
                  T.let(
                    :biodiesel_blend_11_off_road_non_taxable,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Biodiesel blend 15% off-road non-taxable
                BIODIESEL_BLEND_15_OFF_ROAD_NON_TAXABLE =
                  T.let(
                    :biodiesel_blend_15_off_road_non_taxable,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Biodiesel blend 20% off-road non-taxable
                BIODIESEL_BLEND_20_OFF_ROAD_NON_TAXABLE =
                  T.let(
                    :biodiesel_blend_20_off_road_non_taxable,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Diesel 1 off-road non-taxable
                DIESEL_1_OFF_ROAD_NON_TAXABLE =
                  T.let(
                    :diesel_1_off_road_non_taxable,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Diesel 2 off-road non-taxable
                DIESEL_2_OFF_ROAD_NON_TAXABLE =
                  T.let(
                    :diesel_2_off_road_non_taxable,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Diesel 1 premium off-road non-taxable
                DIESEL_1_PREMIUM_OFF_ROAD_NON_TAXABLE =
                  T.let(
                    :diesel_1_premium_off_road_non_taxable,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Diesel 2 premium off-road non-taxable
                DIESEL_2_PREMIUM_OFF_ROAD_NON_TAXABLE =
                  T.let(
                    :diesel_2_premium_off_road_non_taxable,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Additive dosage
                ADDITIVE_DOSAGE =
                  T.let(
                    :additive_dosage,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Ethanol blends E16 to E84
                ETHANOL_BLENDS_E16_TO_E84 =
                  T.let(
                    :ethanol_blends_e16_to_e84,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Low octane unleaded
                LOW_OCTANE_UNLEADED =
                  T.let(
                    :low_octane_unleaded,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Blended diesel 1 and 2
                BLENDED_DIESEL_1_AND_2 =
                  T.let(
                    :blended_diesel_1_and_2,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Off-road regular non-taxable
                OFF_ROAD_REGULAR_NON_TAXABLE =
                  T.let(
                    :off_road_regular_non_taxable,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Off-road mid or plus non-taxable
                OFF_ROAD_MID_OR_PLUS_NON_TAXABLE =
                  T.let(
                    :off_road_mid_or_plus_non_taxable,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Off-road premium or super non-taxable
                OFF_ROAD_PREMIUM_OR_SUPER_NON_TAXABLE =
                  T.let(
                    :off_road_premium_or_super_non_taxable,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Off-road mid or plus 2 non-taxable
                OFF_ROAD_MID_OR_PLUS_2_NON_TAXABLE =
                  T.let(
                    :off_road_mid_or_plus_2_non_taxable,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Off-road premium or super 2 non-taxable
                OFF_ROAD_PREMIUM_OR_SUPER_2_NON_TAXABLE =
                  T.let(
                    :off_road_premium_or_super_2_non_taxable,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Recreational fuel 90 octane
                RECREATIONAL_FUEL_90_OCTANE =
                  T.let(
                    :recreational_fuel_90_octane,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Hydrogen H35
                HYDROGEN_H35 =
                  T.let(
                    :hydrogen_h35,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Hydrogen H70
                HYDROGEN_H70 =
                  T.let(
                    :hydrogen_h70,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Renewable diesel R95 or greater off-road non-taxable
                RENEWABLE_DIESEL_R95_OR_GREATER_OFF_ROAD_NON_TAXABLE =
                  T.let(
                    :renewable_diesel_r95_or_greater_off_road_non_taxable,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Biodiesel blend 1% off-road non-taxable
                BIODIESEL_BLEND_1_OFF_ROAD_NON_TAXABLE =
                  T.let(
                    :biodiesel_blend_1_off_road_non_taxable,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Biodiesel blend 75% off-road non-taxable
                BIODIESEL_BLEND_75_OFF_ROAD_NON_TAXABLE =
                  T.let(
                    :biodiesel_blend_75_off_road_non_taxable,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Biodiesel blend 99% off-road non-taxable
                BIODIESEL_BLEND_99_OFF_ROAD_NON_TAXABLE =
                  T.let(
                    :biodiesel_blend_99_off_road_non_taxable,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Biodiesel blend 100% off-road non-taxable
                BIODIESEL_BLEND_100_OFF_ROAD_NON_TAXABLE =
                  T.let(
                    :biodiesel_blend_100_off_road_non_taxable,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Renewable diesel biodiesel 6% to 20% off-road non-taxable
                RENEWABLE_DIESEL_BIODIESEL_6_TO_20_OFF_ROAD_NON_TAXABLE =
                  T.let(
                    :renewable_diesel_biodiesel_6_to_20_off_road_non_taxable,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Renewable diesel R25 hydrotreated vegetable oil 25% blend
                RENEWABLE_DIESEL_R25_HYDROTREATED_VEGETABLE_OIL_25_BLEND =
                  T.let(
                    :renewable_diesel_r25_hydrotreated_vegetable_oil_25_blend,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Electric vehicle charging level 4 800 volt
                ELECTRIC_VEHICLE_CHARGING_LEVEL_4_800_VOLT =
                  T.let(
                    :electric_vehicle_charging_level_4_800_volt,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Electric vehicle charging level 5 megawatt
                ELECTRIC_VEHICLE_CHARGING_LEVEL_5_MEGAWATT =
                  T.let(
                    :electric_vehicle_charging_level_5_megawatt,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Hydrotreated vegetable oil 100
                HYDROTREATED_VEGETABLE_OIL_100 =
                  T.let(
                    :hydrotreated_vegetable_oil_100,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Bio compressed natural gas
                BIO_COMPRESSED_NATURAL_GAS =
                  T.let(
                    :bio_compressed_natural_gas,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                # Miscellaneous other fuel
                MISCELLANEOUS_OTHER_FUEL =
                  T.let(
                    :miscellaneous_other_fuel,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelType::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # The unit of measure for the fuel quantity.
              module FuelUnitOfMeasure
                extend Increase::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelUnitOfMeasure
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                # Liter
                LITER =
                  T.let(
                    :liter,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelUnitOfMeasure::TaggedSymbol
                  )

                # US gallon
                US_GALLON =
                  T.let(
                    :us_gallon,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelUnitOfMeasure::TaggedSymbol
                  )

                # Imperial gallon
                IMPERIAL_GALLON =
                  T.let(
                    :imperial_gallon,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelUnitOfMeasure::TaggedSymbol
                  )

                # Kilogram
                KILOGRAM =
                  T.let(
                    :kilogram,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelUnitOfMeasure::TaggedSymbol
                  )

                # Pound
                POUND =
                  T.let(
                    :pound,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelUnitOfMeasure::TaggedSymbol
                  )

                # Charging minutes
                CHARGING_MINUTES =
                  T.let(
                    :charging_minutes,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelUnitOfMeasure::TaggedSymbol
                  )

                # Kilowatt hour
                KILOWATT_HOUR =
                  T.let(
                    :kilowatt_hour,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelUnitOfMeasure::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::FuelUnitOfMeasure::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              module NonFuelProductCode
                extend Increase::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                # Motor oil
                MOTOR_OIL =
                  T.let(
                    :motor_oil,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Oil change
                OIL_CHANGE =
                  T.let(
                    :oil_change,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Engine service
                ENGINE_SERVICE =
                  T.let(
                    :engine_service,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Transmission service
                TRANSMISSION_SERVICE =
                  T.let(
                    :transmission_service,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Brake service
                BRAKE_SERVICE =
                  T.let(
                    :brake_service,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Repairs
                REPAIRS =
                  T.let(
                    :repairs,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Tires, batteries, and accessories
                TIRES_BATTERIES_AND_ACCESSORIES =
                  T.let(
                    :tires_batteries_and_accessories,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Tires
                TIRES =
                  T.let(
                    :tires,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Batteries
                BATTERIES =
                  T.let(
                    :batteries,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Vehicle accessories
                VEHICLE_ACCESSORIES =
                  T.let(
                    :vehicle_accessories,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Vehicle glass
                VEHICLE_GLASS =
                  T.let(
                    :vehicle_glass,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Car wash
                CAR_WASH =
                  T.let(
                    :car_wash,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # De-icing
                DE_ICING =
                  T.let(
                    :de_icing,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Auxiliary power unit or aircraft jump seat
                AUXILIARY_POWER_UNIT_OR_AIRCRAFT_JUMP_SEAT =
                  T.let(
                    :auxiliary_power_unit_or_aircraft_jump_seat,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Hangar fee
                HANGAR_FEE =
                  T.let(
                    :hangar_fee,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Landing fee
                LANDING_FEE =
                  T.let(
                    :landing_fee,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Ramp fees
                RAMP_FEES =
                  T.let(
                    :ramp_fees,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Call out fee
                CALL_OUT_FEE =
                  T.let(
                    :call_out_fee,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Aircraft rental
                AIRCRAFT_RENTAL =
                  T.let(
                    :aircraft_rental,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Instruction fee
                INSTRUCTION_FEE =
                  T.let(
                    :instruction_fee,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Miscellaneous aviation products and services
                MISCELLANEOUS_AVIATION_PRODUCTS_SERVICES =
                  T.let(
                    :miscellaneous_aviation_products_services,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Flight planning fees
                FLIGHT_PLANNING_FEES =
                  T.let(
                    :flight_planning_fees,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Weather fees
                WEATHER_FEES =
                  T.let(
                    :weather_fees,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Charter fee
                CHARTER_FEE =
                  T.let(
                    :charter_fee,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Aircraft ground hauling
                AIRCRAFT_GROUND_HAULING =
                  T.let(
                    :aircraft_ground_hauling,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Communication fee
                COMMUNICATION_FEE =
                  T.let(
                    :communication_fee,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Aircraft cleaning
                AIRCRAFT_CLEANING =
                  T.let(
                    :aircraft_cleaning,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Cargo handling
                CARGO_HANDLING =
                  T.let(
                    :cargo_handling,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Aircraft accessories
                AIRCRAFT_ACCESSORIES =
                  T.let(
                    :aircraft_accessories,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Avionics
                AVIONICS =
                  T.let(
                    :avionics,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Aircraft maintenance
                AIRCRAFT_MAINTENANCE =
                  T.let(
                    :aircraft_maintenance,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Aircraft fuel additive
                AIRCRAFT_FUEL_ADDITIVE =
                  T.let(
                    :aircraft_fuel_additive,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Catering
                CATERING =
                  T.let(
                    :catering,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General health and beauty care
                GENERAL_HEALTH_BEAUTY_CARE =
                  T.let(
                    :general_health_beauty_care,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General grocery
                GENERAL_GROCERY =
                  T.let(
                    :general_grocery,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Soda
                SODA =
                  T.let(
                    :soda,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Alcoholic beer
                BEER_ALCOHOLIC =
                  T.let(
                    :beer_alcoholic,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General dairy
                GENERAL_DAIRY =
                  T.let(
                    :general_dairy,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Miscellaneous
                MISCELLANEOUS =
                  T.let(
                    :miscellaneous,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Sales tax
                SALES_TAX =
                  T.let(
                    :sales_tax,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Storage
                STORAGE =
                  T.let(
                    :storage,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Aircraft ground power unit
                AIRCRAFT_GROUND_POWER_UNIT =
                  T.let(
                    :aircraft_ground_power_unit,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Aircraft labor
                AIRCRAFT_LABOR =
                  T.let(
                    :aircraft_labor,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Aircraft work order
                AIRCRAFT_WORK_ORDER =
                  T.let(
                    :aircraft_work_order,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Aircraft service
                AIRCRAFT_SERVICE =
                  T.let(
                    :aircraft_service,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Transportation
                TRANSPORTATION =
                  T.let(
                    :transportation,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Flight plans and weather brief
                FLIGHT_PLANS_WEATHER_BRIEF =
                  T.let(
                    :flight_plans_weather_brief,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Pilot supplies
                PILOT_SUPPLIES =
                  T.let(
                    :pilot_supplies,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Aircraft parking fees
                AIRCRAFT_PARKING_FEES =
                  T.let(
                    :aircraft_parking_fees,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Aircraft tie down fees
                AIRCRAFT_TIE_DOWN_FEES =
                  T.let(
                    :aircraft_tie_down_fees,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Aircraft sanitation fees
                AIRCRAFT_SANITATION_FEES =
                  T.let(
                    :aircraft_sanitation_fees,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Aircraft parts
                AIRCRAFT_PARTS =
                  T.let(
                    :aircraft_parts,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Oxygen
                OXYGEN =
                  T.let(
                    :oxygen,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # De-fuel
                DE_FUEL =
                  T.let(
                    :de_fuel,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Re-service
                RE_SERVICE =
                  T.let(
                    :re_service,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Static dissipater additive
                STATIC_DISSIPATER_ADDITIVE =
                  T.let(
                    :static_dissipater_additive,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Corrosion inhibitor
                CORROSION_INHIBITOR =
                  T.let(
                    :corrosion_inhibitor,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Airport fees
                AIRPORT_FEES =
                  T.let(
                    :airport_fees,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Overtime fees
                OVERTIME_FEES =
                  T.let(
                    :overtime_fees,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # IT bladder
                IT_BLADDER =
                  T.let(
                    :it_bladder,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Ground equipment service fees
                GROUND_EQUIPMENT_SERVICE_FEES =
                  T.let(
                    :ground_equipment_service_fees,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Secure fees
                SECURE_FEES =
                  T.let(
                    :secure_fees,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Flow fee
                FLOW_FEE =
                  T.let(
                    :flow_fee,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General automotive merchandise
                GENERAL_AUTOMOTIVE_MERCHANDISE =
                  T.let(
                    :general_automotive_merchandise,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Oil filter
                OIL_FILTER =
                  T.let(
                    :oil_filter,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Work order
                WORK_ORDER =
                  T.let(
                    :work_order,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Antifreeze
                ANTI_FREEZE =
                  T.let(
                    :anti_freeze,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Washer fluid
                WASHER_FLUID =
                  T.let(
                    :washer_fluid,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Brake fluid
                BRAKE_FLUID =
                  T.let(
                    :brake_fluid,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Federal excise tax on tires
                FEDERAL_EXCISE_TAX_TIRES =
                  T.let(
                    :federal_excise_tax_tires,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Tire rotation
                TIRE_ROTATION =
                  T.let(
                    :tire_rotation,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Lube
                LUBE =
                  T.let(
                    :lube,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Inspection
                INSPECTION =
                  T.let(
                    :inspection,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Labor
                LABOR =
                  T.let(
                    :labor,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Towing
                TOWING =
                  T.let(
                    :towing,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Road service
                ROAD_SERVICE =
                  T.let(
                    :road_service,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Vehicle parts
                VEHICLE_PARTS =
                  T.let(
                    :vehicle_parts,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Preventative maintenance
                PREVENTATIVE_MAINTENANCE =
                  T.let(
                    :preventative_maintenance,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Air conditioning service
                AIR_CONDITIONING_SERVICE =
                  T.let(
                    :air_conditioning_service,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Exhaust service
                EXHAUST_SERVICE =
                  T.let(
                    :exhaust_service,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Body work
                BODY_WORK =
                  T.let(
                    :body_work,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Synthetic oil
                SYNTHETIC_OIL =
                  T.let(
                    :synthetic_oil,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Lamps
                LAMPS =
                  T.let(
                    :lamps,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Wipers
                WIPERS =
                  T.let(
                    :wipers,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Hoses
                HOSES =
                  T.let(
                    :hoses,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Tire-related services, such as wheel balancing and valve stems
                TIRE_RELATED_WHEEL_BALANCE_VALVE_STEM =
                  T.let(
                    :tire_related_wheel_balance_valve_stem,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Service package
                SERVICE_PACKAGE =
                  T.let(
                    :service_package,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Vehicle parking
                VEHICLE_PARKING =
                  T.let(
                    :vehicle_parking,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Truck tank cleaning
                TRUCK_TANK_CLEANING =
                  T.let(
                    :truck_tank_cleaning,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Other lubricants
                OTHER_LUBRICANTS =
                  T.let(
                    :other_lubricants,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Injected vehicle fuel additives or treatment
                VEHICLE_FUEL_ADDITIVES_TREATMENT_INJECTED =
                  T.let(
                    :vehicle_fuel_additives_treatment_injected,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Vehicle rental
                VEHICLE_RENTAL =
                  T.let(
                    :vehicle_rental,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Air filter
                AIR_FILTER =
                  T.let(
                    :air_filter,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Vehicle preparation
                VEHICLE_PREPARATION =
                  T.let(
                    :vehicle_preparation,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Fuel system
                FUEL_SYSTEM =
                  T.let(
                    :fuel_system,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Miscellaneous vehicle products and services
                MISCELLANEOUS_VEHICLE_PRODUCTS_SERVICES =
                  T.let(
                    :miscellaneous_vehicle_products_services,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General dispensed beverage
                GENERAL_DISPENSED_BEVERAGE =
                  T.let(
                    :general_dispensed_beverage,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Hot dispensed beverages
                HOT_DISPENSED_BEVERAGES =
                  T.let(
                    :hot_dispensed_beverages,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Cold dispensed beverages
                COLD_DISPENSED_BEVERAGES =
                  T.let(
                    :cold_dispensed_beverages,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Frozen dispensed beverages
                FROZEN_DISPENSED_BEVERAGES =
                  T.let(
                    :frozen_dispensed_beverages,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Other dispensed beverages
                OTHER_DISPENSED_BEVERAGES =
                  T.let(
                    :other_dispensed_beverages,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General snacks
                GENERAL_SNACKS =
                  T.let(
                    :general_snacks,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Salty snacks
                SALTY_SNACKS =
                  T.let(
                    :salty_snacks,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Alternative snacks
                ALTERNATIVE_SNACKS =
                  T.let(
                    :alternative_snacks,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Packaged sweet snacks
                SWEET_SNACKS_PACKAGED =
                  T.let(
                    :sweet_snacks_packaged,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General candy
                GENERAL_CANDY =
                  T.let(
                    :general_candy,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Fluid milk products
                FLUID_MILK_PRODUCTS =
                  T.let(
                    :fluid_milk_products,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Packaged ice cream and novelties
                PACKAGED_ICE_CREAM_NOVELTIES =
                  T.let(
                    :packaged_ice_cream_novelties,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Other dairy
                OTHER_DAIRY =
                  T.let(
                    :other_dairy,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Edible groceries
                GROCERIES_EDIBLE =
                  T.let(
                    :groceries_edible,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Non-edible groceries
                GROCERIES_NON_EDIBLE =
                  T.let(
                    :groceries_non_edible,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Perishable groceries
                GROCERIES_PERISHABLE =
                  T.let(
                    :groceries_perishable,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Packaged bread
                BREAD_PACKAGED =
                  T.let(
                    :bread_packaged,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Frozen foods
                FROZEN_FOODS =
                  T.let(
                    :frozen_foods,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General alcohol
                GENERAL_ALCOHOL =
                  T.let(
                    :general_alcohol,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Non-alcoholic beer
                BEER_NON_ALCOHOLIC =
                  T.let(
                    :beer_non_alcoholic,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Wine
                WINE =
                  T.let(
                    :wine,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Liquor
                LIQUOR =
                  T.let(
                    :liquor,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General deli
                GENERAL_DELI =
                  T.let(
                    :general_deli,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Packaged sandwiches and deli products
                PACKAGED_SANDWICHES_DELI_PRODUCTS =
                  T.let(
                    :packaged_sandwiches_deli_products,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Prepared foods
                PREPARED_FOODS =
                  T.let(
                    :prepared_foods,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Deli items
                DELI_ITEMS =
                  T.let(
                    :deli_items,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General food service
                GENERAL_FOODSERVICE =
                  T.let(
                    :general_foodservice,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General lottery
                GENERAL_LOTTERY =
                  T.let(
                    :general_lottery,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Instant lottery
                LOTTERY_INSTANT =
                  T.let(
                    :lottery_instant,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Online lottery
                LOTTERY_ONLINE =
                  T.let(
                    :lottery_online,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Other lottery
                LOTTERY_OTHER =
                  T.let(
                    :lottery_other,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General money order
                GENERAL_MONEY_ORDER =
                  T.let(
                    :general_money_order,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Vendor payment money order
                MONEY_ORDER_VENDOR_PAYMENT =
                  T.let(
                    :money_order_vendor_payment,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Payroll check money order
                MONEY_ORDER_PAYROLL_CHECK =
                  T.let(
                    :money_order_payroll_check,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Gift certificate money order
                MONEY_ORDER_GIFT_CERTIFICATE =
                  T.let(
                    :money_order_gift_certificate,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Refund check money order
                MONEY_ORDER_REFUND_CHECK =
                  T.let(
                    :money_order_refund_check,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Official check money order
                MONEY_ORDER_OFFICIAL_CHECK =
                  T.let(
                    :money_order_official_check,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Rebate check money order
                MONEY_ORDER_REBATE_CHECK =
                  T.let(
                    :money_order_rebate_check,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Dividend check money order
                MONEY_ORDER_DIVIDEND_CHECK =
                  T.let(
                    :money_order_dividend_check,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Utility check money order
                MONEY_ORDER_UTILITY_CHECK =
                  T.let(
                    :money_order_utility_check,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General store service
                GENERAL_STORE_SERVICE =
                  T.let(
                    :general_store_service,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Home delivery
                HOME_DELIVERY =
                  T.let(
                    :home_delivery,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Prepaid card purchase
                PREPAID_CARDS_PURCHASE =
                  T.let(
                    :prepaid_cards_purchase,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Prepaid card activation or recharge
                PREPAID_CARDS_ACTIVATION_RECHARGE =
                  T.let(
                    :prepaid_cards_activation_recharge,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Membership or loyalty
                MEMBERSHIP_LOYALTY =
                  T.let(
                    :membership_loyalty,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General publications
                GENERAL_PUBLICATIONS =
                  T.let(
                    :general_publications,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # PIN activation of a prepaid card
                PIN_ACTIVATE_PREPAID_CARD =
                  T.let(
                    :pin_activate_prepaid_card,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # PIN return of a prepaid card
                PIN_RETURN_PREPAID_CARD =
                  T.let(
                    :pin_return_prepaid_card,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Enable device or handset unlock
                ENABLE_DEVICE_HANDSET_UNLOCK =
                  T.let(
                    :enable_device_handset_unlock,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Disable device or handset lock
                DISABLE_DEVICE_HANDSET_LOCK =
                  T.let(
                    :disable_device_handset_lock,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Third-party prepaid card activation
                THIRD_PARTY_PREPAID_CARD_ACTIVATE =
                  T.let(
                    :third_party_prepaid_card_activate,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Third-party prepaid card reload
                THIRD_PARTY_PREPAID_CARD_RELOAD =
                  T.let(
                    :third_party_prepaid_card_reload,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Financial prepaid card activation
                FINANCIAL_PREPAID_CARD_ACTIVATE =
                  T.let(
                    :financial_prepaid_card_activate,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Financial prepaid card reload
                FINANCIAL_PREPAID_CARD_RELOAD =
                  T.let(
                    :financial_prepaid_card_reload,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Proprietary prepaid card activation
                PROPRIETARY_PREPAID_CARD_ACTIVATE =
                  T.let(
                    :proprietary_prepaid_card_activate,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Proprietary prepaid card reload
                PROPRIETARY_PREPAID_CARD_RELOAD =
                  T.let(
                    :proprietary_prepaid_card_reload,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General purpose card activation
                GENERAL_PURPOSE_ACTIVATE =
                  T.let(
                    :general_purpose_activate,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General purpose card reload
                GENERAL_PURPOSE_RELOAD =
                  T.let(
                    :general_purpose_reload,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Real-time recharge
                REAL_TIME_RECHARGE =
                  T.let(
                    :real_time_recharge,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Wireless real-time recharge
                WIRELESS_REAL_TIME_RECHARGE =
                  T.let(
                    :wireless_real_time_recharge,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Single payee bill pay
                SINGLE_PAYEE_BILL_PAY =
                  T.let(
                    :single_payee_bill_pay,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Multiple payee bill pay
                MULTIPLE_PAYEE_BILL_PAY =
                  T.let(
                    :multiple_payee_bill_pay,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Packaged diesel exhaust fluid
                PACKAGED_DIESEL_EXHAUST_FLUID =
                  T.let(
                    :packaged_diesel_exhaust_fluid,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Packaged B99 biodiesel
                PACKAGED_B99 =
                  T.let(
                    :packaged_b99,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Packaged B100 biodiesel
                PACKAGED_B100 =
                  T.let(
                    :packaged_b100,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Packaged additive
                PACKAGED_ADDITIVE =
                  T.let(
                    :packaged_additive,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Packaged kerosene
                PACKAGED_KEROSENE =
                  T.let(
                    :packaged_kerosene,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Packaged propane
                PACKAGED_PROPANE =
                  T.let(
                    :packaged_propane,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Miscellaneous packaged fuels
                MISCELLANEOUS_PACKAGED_FUELS =
                  T.let(
                    :miscellaneous_packaged_fuels,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Marine service
                MARINE_SERVICE =
                  T.let(
                    :marine_service,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Marine labor
                MARINE_LABOR =
                  T.let(
                    :marine_labor,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Marine work order
                MARINE_WORK_ORDER =
                  T.let(
                    :marine_work_order,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Launch fee
                LAUNCH_FEE =
                  T.let(
                    :launch_fee,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Slip rental
                SLIP_RENTAL =
                  T.let(
                    :slip_rental,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Miscellaneous marine products and services
                MISCELLANEOUS_MARINE_PRODUCTS_SERVICES =
                  T.let(
                    :miscellaneous_marine_products_services,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Scales
                SCALES =
                  T.let(
                    :scales,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Shower
                SHOWER =
                  T.let(
                    :shower,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Tire repair
                TIRE_REPAIR =
                  T.let(
                    :tire_repair,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Lodging
                LODGING =
                  T.let(
                    :lodging,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Wash out
                WASH_OUT =
                  T.let(
                    :wash_out,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Trailer wash
                TRAILER_WASH =
                  T.let(
                    :trailer_wash,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Recreational vehicle dump fee
                RECREATIONAL_VEHICLE_DUMP_FEE =
                  T.let(
                    :recreational_vehicle_dump_fee,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Electric vehicle charging fee
                ELECTRIC_VEHICLE_CHARGING_FEE =
                  T.let(
                    :electric_vehicle_charging_fee,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Electric vehicle battery exchanges
                ELECTRIC_VEHICLE_BATTERY_EXCHANGES =
                  T.let(
                    :electric_vehicle_battery_exchanges,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Toll payments
                TOLL_PAYMENTS =
                  T.let(
                    :toll_payments,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Self service car wash
                SELF_SERVICE_CAR_WASH =
                  T.let(
                    :self_service_car_wash,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Car care and detailing
                CAR_CARE_DETAILING =
                  T.let(
                    :car_care_detailing,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Cannabidiol
                CANNABIDIOL =
                  T.let(
                    :cannabidiol,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Discount
                DISCOUNT =
                  T.let(
                    :discount,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Coupon
                COUPON =
                  T.let(
                    :coupon,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Instant lottery pay out
                LOTTERY_PAY_OUT_INSTANT =
                  T.let(
                    :lottery_pay_out_instant,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Online lottery pay out
                LOTTERY_PAY_OUT_ONLINE =
                  T.let(
                    :lottery_pay_out_online,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Other lottery pay out
                LOTTERY_PAY_OUT_OTHER =
                  T.let(
                    :lottery_pay_out_other,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Split tender
                SPLIT_TENDER =
                  T.let(
                    :split_tender,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Tax discount or forgiven tax
                TAX_DISCOUNT_FORGIVEN =
                  T.let(
                    :tax_discount_forgiven,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Local discount
                LOCAL_DISCOUNT =
                  T.let(
                    :local_discount,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Point-of-sale loyalty reserved discount
                POINT_OF_SALE_LOYALTY_RESERVED_DISCOUNT =
                  T.let(
                    :point_of_sale_loyalty_reserved_discount,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Bottle deposit refund
                BOTTLE_DEPOSIT_REFUND =
                  T.let(
                    :bottle_deposit_refund,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Miscellaneous negative administrative item
                MISCELLANEOUS_NEGATIVE_ADMINISTRATIVE =
                  T.let(
                    :miscellaneous_negative_administrative,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Tax
                TAX =
                  T.let(
                    :tax,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Cash back
                CASH_BACK =
                  T.let(
                    :cash_back,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Cash back fee
                CASH_BACK_FEE =
                  T.let(
                    :cash_back_fee,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Fee
                FEE =
                  T.let(
                    :fee,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Miscellaneous aviation tax
                MISCELLANEOUS_AVIATION_TAX =
                  T.let(
                    :miscellaneous_aviation_tax,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Canadian Goods and Services Tax, Harmonized Sales Tax, or value-added tax
                CANADIAN_GOODS_AND_SERVICES_TAX_OR_HARMONIZED_SALES_TAX_OR_VALUE_ADDED_TAX =
                  T.let(
                    :canadian_goods_and_services_tax_or_harmonized_sales_tax_or_value_added_tax,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Canadian Provincial Sales Tax, Quebec Sales Tax, or value-added tax
                CANADIAN_PROVINCIAL_SALES_TAX_OR_QUEBEC_SALES_TAX_OR_VALUE_ADDED_TAX =
                  T.let(
                    :canadian_provincial_sales_tax_or_quebec_sales_tax_or_value_added_tax,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Canadian SWT rate
                SWT_RATE_CANADIAN =
                  T.let(
                    :swt_rate_canadian,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Jet fuel federal excise tax
                JET_FEDERAL_EXCISE_TAX =
                  T.let(
                    :jet_federal_excise_tax,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Aviation gasoline federal excise tax
                AVIATION_GASOLINE_FEDERAL_EXCISE_TAX =
                  T.let(
                    :aviation_gasoline_federal_excise_tax,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Charity
                CHARITY =
                  T.let(
                    :charity,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Gratuity
                GRATUITY =
                  T.let(
                    :gratuity,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Bottle deposit
                BOTTLE_DEPOSIT =
                  T.let(
                    :bottle_deposit,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Miscellaneous administrative item
                MISCELLANEOUS_ADMINISTRATIVE =
                  T.let(
                    :miscellaneous_administrative,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General merchandise
                GENERAL_MERCHANDISE =
                  T.let(
                    :general_merchandise,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General ice
                GENERAL_ICE =
                  T.let(
                    :general_ice,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General tobacco
                GENERAL_TOBACCO =
                  T.let(
                    :general_tobacco,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Cigarettes
                CIGARETTES =
                  T.let(
                    :cigarettes,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Other tobacco
                TOBACCO_OTHER =
                  T.let(
                    :tobacco_other,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General packaged beverage
                GENERAL_PACKAGED_BEVERAGE =
                  T.let(
                    :general_packaged_beverage,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Non-alcoholic packaged beverages
                PACKAGED_BEVERAGES_NON_ALCOHOLIC =
                  T.let(
                    :packaged_beverages_non_alcoholic,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Packaged juice
                PACKAGED_JUICE =
                  T.let(
                    :packaged_juice,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Other packaged beverages
                OTHER_PACKAGED_BEVERAGES =
                  T.let(
                    :other_packaged_beverages,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Unknown
                UNKNOWN =
                  T.let(
                    :unknown,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # The type of fleet purchase.
              module PurchaseType
                extend Increase::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::PurchaseType
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                # Fuel purchase
                FUEL_PURCHASE =
                  T.let(
                    :fuel_purchase,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::PurchaseType::TaggedSymbol
                  )

                # Non-fuel purchase
                NON_FUEL_PURCHASE =
                  T.let(
                    :non_fuel_purchase,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::PurchaseType::TaggedSymbol
                  )

                # Fuel and non-fuel purchase
                FUEL_AND_NON_FUEL_PURCHASE =
                  T.let(
                    :fuel_and_non_fuel_purchase,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::PurchaseType::TaggedSymbol
                  )

                # Fuel purchase with multiple fuel types
                FUEL_PURCHASE_WITH_MULTIPLE_FUEL_TYPES =
                  T.let(
                    :fuel_purchase_with_multiple_fuel_types,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::PurchaseType::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::PurchaseType::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # The type of service provided.
              module ServiceType
                extend Increase::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::ServiceType
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                # Full service
                FULL_SERVICE =
                  T.let(
                    :full_service,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::ServiceType::TaggedSymbol
                  )

                # Self service
                SELF_SERVICE =
                  T.let(
                    :self_service,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::ServiceType::TaggedSymbol
                  )

                # High speed dispense
                HIGH_SPEED_DISPENSE =
                  T.let(
                    :high_speed_dispense,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::ServiceType::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Increase::Transaction::Source::CardSettlement::PurchaseDetails::Fleet::ServiceType::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end
            end

            class Lodging < Increase::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Lodging,
                    Increase::Internal::AnyHash
                  )
                end

              # Date the customer checked in.
              sig { returns(T.nilable(Date)) }
              attr_accessor :check_in_date

              # Daily rate being charged for the room.
              sig { returns(T.nilable(Integer)) }
              attr_accessor :daily_room_rate_amount

              # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the daily room
              # rate.
              sig { returns(T.nilable(String)) }
              attr_accessor :daily_room_rate_currency

              # Additional charges (phone, late check-out, etc.) being billed.
              sig do
                returns(
                  T.nilable(
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Lodging::ExtraCharges::TaggedSymbol
                  )
                )
              end
              attr_accessor :extra_charges

              # Folio cash advances for the room.
              sig { returns(T.nilable(Integer)) }
              attr_accessor :folio_cash_advances_amount

              # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the folio cash
              # advances.
              sig { returns(T.nilable(String)) }
              attr_accessor :folio_cash_advances_currency

              # Food and beverage charges for the room.
              sig { returns(T.nilable(Integer)) }
              attr_accessor :food_beverage_charges_amount

              # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the food and
              # beverage charges.
              sig { returns(T.nilable(String)) }
              attr_accessor :food_beverage_charges_currency

              # Indicator that the cardholder is being billed for a reserved room that was not
              # actually used.
              sig do
                returns(
                  T.nilable(
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Lodging::NoShowIndicator::TaggedSymbol
                  )
                )
              end
              attr_accessor :no_show_indicator

              # Prepaid expenses being charged for the room.
              sig { returns(T.nilable(Integer)) }
              attr_accessor :prepaid_expenses_amount

              # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the prepaid
              # expenses.
              sig { returns(T.nilable(String)) }
              attr_accessor :prepaid_expenses_currency

              # Number of nights the room was rented.
              sig { returns(T.nilable(Integer)) }
              attr_accessor :room_nights

              # Total room tax being charged.
              sig { returns(T.nilable(Integer)) }
              attr_accessor :total_room_tax_amount

              # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the total room
              # tax.
              sig { returns(T.nilable(String)) }
              attr_accessor :total_room_tax_currency

              # Total tax being charged for the room.
              sig { returns(T.nilable(Integer)) }
              attr_accessor :total_tax_amount

              # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the total tax
              # assessed.
              sig { returns(T.nilable(String)) }
              attr_accessor :total_tax_currency

              # Fields specific to lodging.
              sig do
                params(
                  check_in_date: T.nilable(Date),
                  daily_room_rate_amount: T.nilable(Integer),
                  daily_room_rate_currency: T.nilable(String),
                  extra_charges:
                    T.nilable(
                      Increase::Transaction::Source::CardSettlement::PurchaseDetails::Lodging::ExtraCharges::OrSymbol
                    ),
                  folio_cash_advances_amount: T.nilable(Integer),
                  folio_cash_advances_currency: T.nilable(String),
                  food_beverage_charges_amount: T.nilable(Integer),
                  food_beverage_charges_currency: T.nilable(String),
                  no_show_indicator:
                    T.nilable(
                      Increase::Transaction::Source::CardSettlement::PurchaseDetails::Lodging::NoShowIndicator::OrSymbol
                    ),
                  prepaid_expenses_amount: T.nilable(Integer),
                  prepaid_expenses_currency: T.nilable(String),
                  room_nights: T.nilable(Integer),
                  total_room_tax_amount: T.nilable(Integer),
                  total_room_tax_currency: T.nilable(String),
                  total_tax_amount: T.nilable(Integer),
                  total_tax_currency: T.nilable(String)
                ).returns(T.attached_class)
              end
              def self.new(
                # Date the customer checked in.
                check_in_date:,
                # Daily rate being charged for the room.
                daily_room_rate_amount:,
                # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the daily room
                # rate.
                daily_room_rate_currency:,
                # Additional charges (phone, late check-out, etc.) being billed.
                extra_charges:,
                # Folio cash advances for the room.
                folio_cash_advances_amount:,
                # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the folio cash
                # advances.
                folio_cash_advances_currency:,
                # Food and beverage charges for the room.
                food_beverage_charges_amount:,
                # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the food and
                # beverage charges.
                food_beverage_charges_currency:,
                # Indicator that the cardholder is being billed for a reserved room that was not
                # actually used.
                no_show_indicator:,
                # Prepaid expenses being charged for the room.
                prepaid_expenses_amount:,
                # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the prepaid
                # expenses.
                prepaid_expenses_currency:,
                # Number of nights the room was rented.
                room_nights:,
                # Total room tax being charged.
                total_room_tax_amount:,
                # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the total room
                # tax.
                total_room_tax_currency:,
                # Total tax being charged for the room.
                total_tax_amount:,
                # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the total tax
                # assessed.
                total_tax_currency:
              )
              end

              sig do
                override.returns(
                  {
                    check_in_date: T.nilable(Date),
                    daily_room_rate_amount: T.nilable(Integer),
                    daily_room_rate_currency: T.nilable(String),
                    extra_charges:
                      T.nilable(
                        Increase::Transaction::Source::CardSettlement::PurchaseDetails::Lodging::ExtraCharges::TaggedSymbol
                      ),
                    folio_cash_advances_amount: T.nilable(Integer),
                    folio_cash_advances_currency: T.nilable(String),
                    food_beverage_charges_amount: T.nilable(Integer),
                    food_beverage_charges_currency: T.nilable(String),
                    no_show_indicator:
                      T.nilable(
                        Increase::Transaction::Source::CardSettlement::PurchaseDetails::Lodging::NoShowIndicator::TaggedSymbol
                      ),
                    prepaid_expenses_amount: T.nilable(Integer),
                    prepaid_expenses_currency: T.nilable(String),
                    room_nights: T.nilable(Integer),
                    total_room_tax_amount: T.nilable(Integer),
                    total_room_tax_currency: T.nilable(String),
                    total_tax_amount: T.nilable(Integer),
                    total_tax_currency: T.nilable(String)
                  }
                )
              end
              def to_hash
              end

              # Additional charges (phone, late check-out, etc.) being billed.
              module ExtraCharges
                extend Increase::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Increase::Transaction::Source::CardSettlement::PurchaseDetails::Lodging::ExtraCharges
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                # No extra charge
                NO_EXTRA_CHARGE =
                  T.let(
                    :no_extra_charge,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Lodging::ExtraCharges::TaggedSymbol
                  )

                # Restaurant
                RESTAURANT =
                  T.let(
                    :restaurant,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Lodging::ExtraCharges::TaggedSymbol
                  )

                # Gift shop
                GIFT_SHOP =
                  T.let(
                    :gift_shop,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Lodging::ExtraCharges::TaggedSymbol
                  )

                # Mini bar
                MINI_BAR =
                  T.let(
                    :mini_bar,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Lodging::ExtraCharges::TaggedSymbol
                  )

                # Telephone
                TELEPHONE =
                  T.let(
                    :telephone,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Lodging::ExtraCharges::TaggedSymbol
                  )

                # Other
                OTHER =
                  T.let(
                    :other,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Lodging::ExtraCharges::TaggedSymbol
                  )

                # Laundry
                LAUNDRY =
                  T.let(
                    :laundry,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Lodging::ExtraCharges::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Increase::Transaction::Source::CardSettlement::PurchaseDetails::Lodging::ExtraCharges::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # Indicator that the cardholder is being billed for a reserved room that was not
              # actually used.
              module NoShowIndicator
                extend Increase::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Increase::Transaction::Source::CardSettlement::PurchaseDetails::Lodging::NoShowIndicator
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                # Not applicable
                NOT_APPLICABLE =
                  T.let(
                    :not_applicable,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Lodging::NoShowIndicator::TaggedSymbol
                  )

                # No show
                NO_SHOW =
                  T.let(
                    :no_show,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Lodging::NoShowIndicator::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Increase::Transaction::Source::CardSettlement::PurchaseDetails::Lodging::NoShowIndicator::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end
            end

            # The format of the purchase identifier.
            module PurchaseIdentifierFormat
              extend Increase::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::PurchaseIdentifierFormat
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              # Free text
              FREE_TEXT =
                T.let(
                  :free_text,
                  Increase::Transaction::Source::CardSettlement::PurchaseDetails::PurchaseIdentifierFormat::TaggedSymbol
                )

              # Order number
              ORDER_NUMBER =
                T.let(
                  :order_number,
                  Increase::Transaction::Source::CardSettlement::PurchaseDetails::PurchaseIdentifierFormat::TaggedSymbol
                )

              # Rental agreement number
              RENTAL_AGREEMENT_NUMBER =
                T.let(
                  :rental_agreement_number,
                  Increase::Transaction::Source::CardSettlement::PurchaseDetails::PurchaseIdentifierFormat::TaggedSymbol
                )

              # Hotel folio number
              HOTEL_FOLIO_NUMBER =
                T.let(
                  :hotel_folio_number,
                  Increase::Transaction::Source::CardSettlement::PurchaseDetails::PurchaseIdentifierFormat::TaggedSymbol
                )

              # Invoice number
              INVOICE_NUMBER =
                T.let(
                  :invoice_number,
                  Increase::Transaction::Source::CardSettlement::PurchaseDetails::PurchaseIdentifierFormat::TaggedSymbol
                )

              # Visa Recurrent reference identifier
              VISA_RECURRENT_REFERENCE_IDENTIFIER =
                T.let(
                  :visa_recurrent_reference_identifier,
                  Increase::Transaction::Source::CardSettlement::PurchaseDetails::PurchaseIdentifierFormat::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::PurchaseIdentifierFormat::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end

            class Travel < Increase::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel,
                    Increase::Internal::AnyHash
                  )
                end

              # Ancillary purchases in addition to the airfare.
              sig do
                returns(
                  T.nilable(
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::Ancillary
                  )
                )
              end
              attr_reader :ancillary

              sig do
                params(
                  ancillary:
                    T.nilable(
                      Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::Ancillary::OrHash
                    )
                ).void
              end
              attr_writer :ancillary

              # Indicates the computerized reservation system used to book the ticket.
              sig { returns(T.nilable(String)) }
              attr_accessor :computerized_reservation_system

              # Indicates the reason for a credit to the cardholder.
              sig do
                returns(
                  T.nilable(
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::CreditReasonIndicator::TaggedSymbol
                  )
                )
              end
              attr_accessor :credit_reason_indicator

              # Date of departure.
              sig { returns(T.nilable(Date)) }
              attr_accessor :departure_date

              # Code for the originating city or airport.
              sig { returns(T.nilable(String)) }
              attr_accessor :origination_city_airport_code

              # Name of the passenger.
              sig { returns(T.nilable(String)) }
              attr_accessor :passenger_name

              # Indicates whether this ticket is non-refundable.
              sig do
                returns(
                  T.nilable(
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::RestrictedTicketIndicator::TaggedSymbol
                  )
                )
              end
              attr_accessor :restricted_ticket_indicator

              # Indicates why a ticket was changed.
              sig do
                returns(
                  T.nilable(
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::TicketChangeIndicator::TaggedSymbol
                  )
                )
              end
              attr_accessor :ticket_change_indicator

              # Ticket number.
              sig { returns(T.nilable(String)) }
              attr_accessor :ticket_number

              # Code for the travel agency if the ticket was issued by a travel agency.
              sig { returns(T.nilable(String)) }
              attr_accessor :travel_agency_code

              # Name of the travel agency if the ticket was issued by a travel agency.
              sig { returns(T.nilable(String)) }
              attr_accessor :travel_agency_name

              # Fields specific to each leg of the journey.
              sig do
                returns(
                  T.nilable(
                    T::Array[
                      Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::TripLeg
                    ]
                  )
                )
              end
              attr_accessor :trip_legs

              # Fields specific to travel.
              sig do
                params(
                  ancillary:
                    T.nilable(
                      Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::Ancillary::OrHash
                    ),
                  computerized_reservation_system: T.nilable(String),
                  credit_reason_indicator:
                    T.nilable(
                      Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::CreditReasonIndicator::OrSymbol
                    ),
                  departure_date: T.nilable(Date),
                  origination_city_airport_code: T.nilable(String),
                  passenger_name: T.nilable(String),
                  restricted_ticket_indicator:
                    T.nilable(
                      Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::RestrictedTicketIndicator::OrSymbol
                    ),
                  ticket_change_indicator:
                    T.nilable(
                      Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::TicketChangeIndicator::OrSymbol
                    ),
                  ticket_number: T.nilable(String),
                  travel_agency_code: T.nilable(String),
                  travel_agency_name: T.nilable(String),
                  trip_legs:
                    T.nilable(
                      T::Array[
                        Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::TripLeg::OrHash
                      ]
                    )
                ).returns(T.attached_class)
              end
              def self.new(
                # Ancillary purchases in addition to the airfare.
                ancillary:,
                # Indicates the computerized reservation system used to book the ticket.
                computerized_reservation_system:,
                # Indicates the reason for a credit to the cardholder.
                credit_reason_indicator:,
                # Date of departure.
                departure_date:,
                # Code for the originating city or airport.
                origination_city_airport_code:,
                # Name of the passenger.
                passenger_name:,
                # Indicates whether this ticket is non-refundable.
                restricted_ticket_indicator:,
                # Indicates why a ticket was changed.
                ticket_change_indicator:,
                # Ticket number.
                ticket_number:,
                # Code for the travel agency if the ticket was issued by a travel agency.
                travel_agency_code:,
                # Name of the travel agency if the ticket was issued by a travel agency.
                travel_agency_name:,
                # Fields specific to each leg of the journey.
                trip_legs:
              )
              end

              sig do
                override.returns(
                  {
                    ancillary:
                      T.nilable(
                        Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::Ancillary
                      ),
                    computerized_reservation_system: T.nilable(String),
                    credit_reason_indicator:
                      T.nilable(
                        Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::CreditReasonIndicator::TaggedSymbol
                      ),
                    departure_date: T.nilable(Date),
                    origination_city_airport_code: T.nilable(String),
                    passenger_name: T.nilable(String),
                    restricted_ticket_indicator:
                      T.nilable(
                        Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::RestrictedTicketIndicator::TaggedSymbol
                      ),
                    ticket_change_indicator:
                      T.nilable(
                        Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::TicketChangeIndicator::TaggedSymbol
                      ),
                    ticket_number: T.nilable(String),
                    travel_agency_code: T.nilable(String),
                    travel_agency_name: T.nilable(String),
                    trip_legs:
                      T.nilable(
                        T::Array[
                          Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::TripLeg
                        ]
                      )
                  }
                )
              end
              def to_hash
              end

              class Ancillary < Increase::Internal::Type::BaseModel
                OrHash =
                  T.type_alias do
                    T.any(
                      Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::Ancillary,
                      Increase::Internal::AnyHash
                    )
                  end

                # If this purchase has a connection or relationship to another purchase, such as a
                # baggage fee for a passenger transport ticket, this field should contain the
                # ticket document number for the other purchase.
                sig { returns(T.nilable(String)) }
                attr_accessor :connected_ticket_document_number

                # Indicates the reason for a credit to the cardholder.
                sig do
                  returns(
                    T.nilable(
                      Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::Ancillary::CreditReasonIndicator::TaggedSymbol
                    )
                  )
                end
                attr_accessor :credit_reason_indicator

                # Name of the passenger or description of the ancillary purchase.
                sig { returns(T.nilable(String)) }
                attr_accessor :passenger_name_or_description

                # Additional travel charges, such as baggage fees.
                sig do
                  returns(
                    T::Array[
                      Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::Ancillary::Service
                    ]
                  )
                end
                attr_accessor :services

                # Ticket document number.
                sig { returns(T.nilable(String)) }
                attr_accessor :ticket_document_number

                # Ancillary purchases in addition to the airfare.
                sig do
                  params(
                    connected_ticket_document_number: T.nilable(String),
                    credit_reason_indicator:
                      T.nilable(
                        Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::Ancillary::CreditReasonIndicator::OrSymbol
                      ),
                    passenger_name_or_description: T.nilable(String),
                    services:
                      T::Array[
                        Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::Ancillary::Service::OrHash
                      ],
                    ticket_document_number: T.nilable(String)
                  ).returns(T.attached_class)
                end
                def self.new(
                  # If this purchase has a connection or relationship to another purchase, such as a
                  # baggage fee for a passenger transport ticket, this field should contain the
                  # ticket document number for the other purchase.
                  connected_ticket_document_number:,
                  # Indicates the reason for a credit to the cardholder.
                  credit_reason_indicator:,
                  # Name of the passenger or description of the ancillary purchase.
                  passenger_name_or_description:,
                  # Additional travel charges, such as baggage fees.
                  services:,
                  # Ticket document number.
                  ticket_document_number:
                )
                end

                sig do
                  override.returns(
                    {
                      connected_ticket_document_number: T.nilable(String),
                      credit_reason_indicator:
                        T.nilable(
                          Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::Ancillary::CreditReasonIndicator::TaggedSymbol
                        ),
                      passenger_name_or_description: T.nilable(String),
                      services:
                        T::Array[
                          Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::Ancillary::Service
                        ],
                      ticket_document_number: T.nilable(String)
                    }
                  )
                end
                def to_hash
                end

                # Indicates the reason for a credit to the cardholder.
                module CreditReasonIndicator
                  extend Increase::Internal::Type::Enum

                  TaggedSymbol =
                    T.type_alias do
                      T.all(
                        Symbol,
                        Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::Ancillary::CreditReasonIndicator
                      )
                    end
                  OrSymbol = T.type_alias { T.any(Symbol, String) }

                  # No credit
                  NO_CREDIT =
                    T.let(
                      :no_credit,
                      Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::Ancillary::CreditReasonIndicator::TaggedSymbol
                    )

                  # Passenger transport ancillary purchase cancellation
                  PASSENGER_TRANSPORT_ANCILLARY_PURCHASE_CANCELLATION =
                    T.let(
                      :passenger_transport_ancillary_purchase_cancellation,
                      Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::Ancillary::CreditReasonIndicator::TaggedSymbol
                    )

                  # Airline ticket and passenger transport ancillary purchase cancellation
                  AIRLINE_TICKET_AND_PASSENGER_TRANSPORT_ANCILLARY_PURCHASE_CANCELLATION =
                    T.let(
                      :airline_ticket_and_passenger_transport_ancillary_purchase_cancellation,
                      Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::Ancillary::CreditReasonIndicator::TaggedSymbol
                    )

                  # Other
                  OTHER =
                    T.let(
                      :other,
                      Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::Ancillary::CreditReasonIndicator::TaggedSymbol
                    )

                  sig do
                    override.returns(
                      T::Array[
                        Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::Ancillary::CreditReasonIndicator::TaggedSymbol
                      ]
                    )
                  end
                  def self.values
                  end
                end

                class Service < Increase::Internal::Type::BaseModel
                  OrHash =
                    T.type_alias do
                      T.any(
                        Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::Ancillary::Service,
                        Increase::Internal::AnyHash
                      )
                    end

                  # Category of the ancillary service.
                  sig do
                    returns(
                      T.nilable(
                        Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::Ancillary::Service::Category::TaggedSymbol
                      )
                    )
                  end
                  attr_accessor :category

                  # Sub-category of the ancillary service, free-form.
                  sig { returns(T.nilable(String)) }
                  attr_accessor :sub_category

                  sig do
                    params(
                      category:
                        T.nilable(
                          Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::Ancillary::Service::Category::OrSymbol
                        ),
                      sub_category: T.nilable(String)
                    ).returns(T.attached_class)
                  end
                  def self.new(
                    # Category of the ancillary service.
                    category:,
                    # Sub-category of the ancillary service, free-form.
                    sub_category:
                  )
                  end

                  sig do
                    override.returns(
                      {
                        category:
                          T.nilable(
                            Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::Ancillary::Service::Category::TaggedSymbol
                          ),
                        sub_category: T.nilable(String)
                      }
                    )
                  end
                  def to_hash
                  end

                  # Category of the ancillary service.
                  module Category
                    extend Increase::Internal::Type::Enum

                    TaggedSymbol =
                      T.type_alias do
                        T.all(
                          Symbol,
                          Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::Ancillary::Service::Category
                        )
                      end
                    OrSymbol = T.type_alias { T.any(Symbol, String) }

                    # None
                    NONE =
                      T.let(
                        :none,
                        Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::Ancillary::Service::Category::TaggedSymbol
                      )

                    # Bundled service
                    BUNDLED_SERVICE =
                      T.let(
                        :bundled_service,
                        Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::Ancillary::Service::Category::TaggedSymbol
                      )

                    # Baggage fee
                    BAGGAGE_FEE =
                      T.let(
                        :baggage_fee,
                        Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::Ancillary::Service::Category::TaggedSymbol
                      )

                    # Change fee
                    CHANGE_FEE =
                      T.let(
                        :change_fee,
                        Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::Ancillary::Service::Category::TaggedSymbol
                      )

                    # Cargo
                    CARGO =
                      T.let(
                        :cargo,
                        Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::Ancillary::Service::Category::TaggedSymbol
                      )

                    # Carbon offset
                    CARBON_OFFSET =
                      T.let(
                        :carbon_offset,
                        Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::Ancillary::Service::Category::TaggedSymbol
                      )

                    # Frequent flyer
                    FREQUENT_FLYER =
                      T.let(
                        :frequent_flyer,
                        Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::Ancillary::Service::Category::TaggedSymbol
                      )

                    # Gift card
                    GIFT_CARD =
                      T.let(
                        :gift_card,
                        Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::Ancillary::Service::Category::TaggedSymbol
                      )

                    # Ground transport
                    GROUND_TRANSPORT =
                      T.let(
                        :ground_transport,
                        Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::Ancillary::Service::Category::TaggedSymbol
                      )

                    # In-flight entertainment
                    IN_FLIGHT_ENTERTAINMENT =
                      T.let(
                        :in_flight_entertainment,
                        Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::Ancillary::Service::Category::TaggedSymbol
                      )

                    # Lounge
                    LOUNGE =
                      T.let(
                        :lounge,
                        Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::Ancillary::Service::Category::TaggedSymbol
                      )

                    # Medical
                    MEDICAL =
                      T.let(
                        :medical,
                        Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::Ancillary::Service::Category::TaggedSymbol
                      )

                    # Meal beverage
                    MEAL_BEVERAGE =
                      T.let(
                        :meal_beverage,
                        Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::Ancillary::Service::Category::TaggedSymbol
                      )

                    # Other
                    OTHER =
                      T.let(
                        :other,
                        Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::Ancillary::Service::Category::TaggedSymbol
                      )

                    # Passenger assist fee
                    PASSENGER_ASSIST_FEE =
                      T.let(
                        :passenger_assist_fee,
                        Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::Ancillary::Service::Category::TaggedSymbol
                      )

                    # Pets
                    PETS =
                      T.let(
                        :pets,
                        Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::Ancillary::Service::Category::TaggedSymbol
                      )

                    # Seat fees
                    SEAT_FEES =
                      T.let(
                        :seat_fees,
                        Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::Ancillary::Service::Category::TaggedSymbol
                      )

                    # Standby
                    STANDBY =
                      T.let(
                        :standby,
                        Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::Ancillary::Service::Category::TaggedSymbol
                      )

                    # Service fee
                    SERVICE_FEE =
                      T.let(
                        :service_fee,
                        Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::Ancillary::Service::Category::TaggedSymbol
                      )

                    # Store
                    STORE =
                      T.let(
                        :store,
                        Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::Ancillary::Service::Category::TaggedSymbol
                      )

                    # Travel service
                    TRAVEL_SERVICE =
                      T.let(
                        :travel_service,
                        Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::Ancillary::Service::Category::TaggedSymbol
                      )

                    # Unaccompanied travel
                    UNACCOMPANIED_TRAVEL =
                      T.let(
                        :unaccompanied_travel,
                        Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::Ancillary::Service::Category::TaggedSymbol
                      )

                    # Upgrades
                    UPGRADES =
                      T.let(
                        :upgrades,
                        Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::Ancillary::Service::Category::TaggedSymbol
                      )

                    # Wi-fi
                    WIFI =
                      T.let(
                        :wifi,
                        Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::Ancillary::Service::Category::TaggedSymbol
                      )

                    sig do
                      override.returns(
                        T::Array[
                          Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::Ancillary::Service::Category::TaggedSymbol
                        ]
                      )
                    end
                    def self.values
                    end
                  end
                end
              end

              # Indicates the reason for a credit to the cardholder.
              module CreditReasonIndicator
                extend Increase::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::CreditReasonIndicator
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                # No credit
                NO_CREDIT =
                  T.let(
                    :no_credit,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::CreditReasonIndicator::TaggedSymbol
                  )

                # Passenger transport ancillary purchase cancellation
                PASSENGER_TRANSPORT_ANCILLARY_PURCHASE_CANCELLATION =
                  T.let(
                    :passenger_transport_ancillary_purchase_cancellation,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::CreditReasonIndicator::TaggedSymbol
                  )

                # Airline ticket and passenger transport ancillary purchase cancellation
                AIRLINE_TICKET_AND_PASSENGER_TRANSPORT_ANCILLARY_PURCHASE_CANCELLATION =
                  T.let(
                    :airline_ticket_and_passenger_transport_ancillary_purchase_cancellation,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::CreditReasonIndicator::TaggedSymbol
                  )

                # Airline ticket cancellation
                AIRLINE_TICKET_CANCELLATION =
                  T.let(
                    :airline_ticket_cancellation,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::CreditReasonIndicator::TaggedSymbol
                  )

                # Other
                OTHER =
                  T.let(
                    :other,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::CreditReasonIndicator::TaggedSymbol
                  )

                # Partial refund of airline ticket
                PARTIAL_REFUND_OF_AIRLINE_TICKET =
                  T.let(
                    :partial_refund_of_airline_ticket,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::CreditReasonIndicator::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::CreditReasonIndicator::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # Indicates whether this ticket is non-refundable.
              module RestrictedTicketIndicator
                extend Increase::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::RestrictedTicketIndicator
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                # No restrictions
                NO_RESTRICTIONS =
                  T.let(
                    :no_restrictions,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::RestrictedTicketIndicator::TaggedSymbol
                  )

                # Restricted non-refundable ticket
                RESTRICTED_NON_REFUNDABLE_TICKET =
                  T.let(
                    :restricted_non_refundable_ticket,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::RestrictedTicketIndicator::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::RestrictedTicketIndicator::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # Indicates why a ticket was changed.
              module TicketChangeIndicator
                extend Increase::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::TicketChangeIndicator
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                # None
                NONE =
                  T.let(
                    :none,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::TicketChangeIndicator::TaggedSymbol
                  )

                # Change to existing ticket
                CHANGE_TO_EXISTING_TICKET =
                  T.let(
                    :change_to_existing_ticket,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::TicketChangeIndicator::TaggedSymbol
                  )

                # New ticket
                NEW_TICKET =
                  T.let(
                    :new_ticket,
                    Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::TicketChangeIndicator::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::TicketChangeIndicator::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              class TripLeg < Increase::Internal::Type::BaseModel
                OrHash =
                  T.type_alias do
                    T.any(
                      Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::TripLeg,
                      Increase::Internal::AnyHash
                    )
                  end

                # Carrier code (e.g., United Airlines, Jet Blue, etc.).
                sig { returns(T.nilable(String)) }
                attr_accessor :carrier_code

                # Code for the destination city or airport.
                sig { returns(T.nilable(String)) }
                attr_accessor :destination_city_airport_code

                # Fare basis code.
                sig { returns(T.nilable(String)) }
                attr_accessor :fare_basis_code

                # Flight number.
                sig { returns(T.nilable(String)) }
                attr_accessor :flight_number

                # Service class (e.g., first class, business class, etc.).
                sig { returns(T.nilable(String)) }
                attr_accessor :service_class

                # Indicates whether a stopover is allowed on this ticket.
                sig do
                  returns(
                    T.nilable(
                      Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::TripLeg::StopOverCode::TaggedSymbol
                    )
                  )
                end
                attr_accessor :stop_over_code

                sig do
                  params(
                    carrier_code: T.nilable(String),
                    destination_city_airport_code: T.nilable(String),
                    fare_basis_code: T.nilable(String),
                    flight_number: T.nilable(String),
                    service_class: T.nilable(String),
                    stop_over_code:
                      T.nilable(
                        Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::TripLeg::StopOverCode::OrSymbol
                      )
                  ).returns(T.attached_class)
                end
                def self.new(
                  # Carrier code (e.g., United Airlines, Jet Blue, etc.).
                  carrier_code:,
                  # Code for the destination city or airport.
                  destination_city_airport_code:,
                  # Fare basis code.
                  fare_basis_code:,
                  # Flight number.
                  flight_number:,
                  # Service class (e.g., first class, business class, etc.).
                  service_class:,
                  # Indicates whether a stopover is allowed on this ticket.
                  stop_over_code:
                )
                end

                sig do
                  override.returns(
                    {
                      carrier_code: T.nilable(String),
                      destination_city_airport_code: T.nilable(String),
                      fare_basis_code: T.nilable(String),
                      flight_number: T.nilable(String),
                      service_class: T.nilable(String),
                      stop_over_code:
                        T.nilable(
                          Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::TripLeg::StopOverCode::TaggedSymbol
                        )
                    }
                  )
                end
                def to_hash
                end

                # Indicates whether a stopover is allowed on this ticket.
                module StopOverCode
                  extend Increase::Internal::Type::Enum

                  TaggedSymbol =
                    T.type_alias do
                      T.all(
                        Symbol,
                        Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::TripLeg::StopOverCode
                      )
                    end
                  OrSymbol = T.type_alias { T.any(Symbol, String) }

                  # None
                  NONE =
                    T.let(
                      :none,
                      Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::TripLeg::StopOverCode::TaggedSymbol
                    )

                  # Stop over allowed
                  STOP_OVER_ALLOWED =
                    T.let(
                      :stop_over_allowed,
                      Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::TripLeg::StopOverCode::TaggedSymbol
                    )

                  # Stop over not allowed
                  STOP_OVER_NOT_ALLOWED =
                    T.let(
                      :stop_over_not_allowed,
                      Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::TripLeg::StopOverCode::TaggedSymbol
                    )

                  sig do
                    override.returns(
                      T::Array[
                        Increase::Transaction::Source::CardSettlement::PurchaseDetails::Travel::TripLeg::StopOverCode::TaggedSymbol
                      ]
                    )
                  end
                  def self.values
                  end
                end
              end
            end
          end

          class SchemeFee < Increase::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Increase::Transaction::Source::CardSettlement::SchemeFee,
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
                Increase::Transaction::Source::CardSettlement::SchemeFee::Currency::TaggedSymbol
              )
            end
            attr_accessor :currency

            # The type of fee being assessed.
            sig do
              returns(
                Increase::Transaction::Source::CardSettlement::SchemeFee::FeeType::TaggedSymbol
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
                  Increase::Transaction::Source::CardSettlement::SchemeFee::Currency::OrSymbol,
                fee_type:
                  Increase::Transaction::Source::CardSettlement::SchemeFee::FeeType::OrSymbol,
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
                    Increase::Transaction::Source::CardSettlement::SchemeFee::Currency::TaggedSymbol,
                  fee_type:
                    Increase::Transaction::Source::CardSettlement::SchemeFee::FeeType::TaggedSymbol,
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
                    Increase::Transaction::Source::CardSettlement::SchemeFee::Currency
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              # US Dollar (USD)
              USD =
                T.let(
                  :USD,
                  Increase::Transaction::Source::CardSettlement::SchemeFee::Currency::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Increase::Transaction::Source::CardSettlement::SchemeFee::Currency::TaggedSymbol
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
                    Increase::Transaction::Source::CardSettlement::SchemeFee::FeeType
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              # International Service Assessment (ISA) single-currency is a fee assessed by the card network for cross-border transactions presented and settled in the same currency.
              VISA_INTERNATIONAL_SERVICE_ASSESSMENT_SINGLE_CURRENCY =
                T.let(
                  :visa_international_service_assessment_single_currency,
                  Increase::Transaction::Source::CardSettlement::SchemeFee::FeeType::TaggedSymbol
                )

              # International Service Assessment (ISA) cross-currency is a fee assessed by the card network for cross-border transactions presented and settled in different currencies.
              VISA_INTERNATIONAL_SERVICE_ASSESSMENT_CROSS_CURRENCY =
                T.let(
                  :visa_international_service_assessment_cross_currency,
                  Increase::Transaction::Source::CardSettlement::SchemeFee::FeeType::TaggedSymbol
                )

              # Activity and charges for Visa Settlement System processing for POS (Point-Of-Sale) authorization transactions. Authorization is the process of approving or declining the transaction amount specified. The fee is assessed to the Issuer.
              VISA_AUTHORIZATION_DOMESTIC_POINT_OF_SALE =
                T.let(
                  :visa_authorization_domestic_point_of_sale,
                  Increase::Transaction::Source::CardSettlement::SchemeFee::FeeType::TaggedSymbol
                )

              # Activity and charges for Visa Settlement System processing for POS (Point-Of-Sale) International authorization transactions. Authorization is the process of approving or declining the transaction amount specified. The fee is assessed to the Issuer.
              VISA_AUTHORIZATION_INTERNATIONAL_POINT_OF_SALE =
                T.let(
                  :visa_authorization_international_point_of_sale,
                  Increase::Transaction::Source::CardSettlement::SchemeFee::FeeType::TaggedSymbol
                )

              # Activity and charges for Visa Settlement System processing for Canada Region POS (Point-of-Sale) authorization transactions. Authorization is the process of approving or declining the transaction amount specified.
              VISA_AUTHORIZATION_CANADA_POINT_OF_SALE =
                T.let(
                  :visa_authorization_canada_point_of_sale,
                  Increase::Transaction::Source::CardSettlement::SchemeFee::FeeType::TaggedSymbol
                )

              # Activity only for Visa Settlement System authorization processing of POS (Point-Of-Sale) reversal transactions. Authorization reversal represents a VSS message that undoes the complete or partial actions of a previous authorization request.
              VISA_AUTHORIZATION_REVERSAL_POINT_OF_SALE =
                T.let(
                  :visa_authorization_reversal_point_of_sale,
                  Increase::Transaction::Source::CardSettlement::SchemeFee::FeeType::TaggedSymbol
                )

              # Activity only for Visa Settlement System authorization processing of POS (Point-Of-Sale) International reversal transactions. Authorization reversal represents a VSS message that undoes the complete or partial actions of a previous authorization request.
              VISA_AUTHORIZATION_REVERSAL_INTERNATIONAL_POINT_OF_SALE =
                T.let(
                  :visa_authorization_reversal_international_point_of_sale,
                  Increase::Transaction::Source::CardSettlement::SchemeFee::FeeType::TaggedSymbol
                )

              # A per Address Verification Service (AVS) result fee. Applies to all usable AVS result codes.
              VISA_AUTHORIZATION_ADDRESS_VERIFICATION_SERVICE =
                T.let(
                  :visa_authorization_address_verification_service,
                  Increase::Transaction::Source::CardSettlement::SchemeFee::FeeType::TaggedSymbol
                )

              # Advanced Authorization is a fraud detection tool that monitors and risk evaluates 100 percent of US VisaNet authorizations in real-time. Activity related to Purchase (includes Signature Authenticated Visa and PIN Authenticated Visa Debit (PAVD) transactions) and ATM transactions.
              VISA_ADVANCED_AUTHORIZATION =
                T.let(
                  :visa_advanced_authorization,
                  Increase::Transaction::Source::CardSettlement::SchemeFee::FeeType::TaggedSymbol
                )

              # Issuer Transactions Visa represents a charge based on total actual monthly processing (Visa transactions only) through a VisaNet Access Point (VAP). Charges are assessed to the processor for each VisaNet Access Point.
              VISA_MESSAGE_TRANSMISSION =
                T.let(
                  :visa_message_transmission,
                  Increase::Transaction::Source::CardSettlement::SchemeFee::FeeType::TaggedSymbol
                )

              # Activity, per inquiry, related to the domestic Issuer for Account Number Verification.
              VISA_ACCOUNT_VERIFICATION_DOMESTIC =
                T.let(
                  :visa_account_verification_domestic,
                  Increase::Transaction::Source::CardSettlement::SchemeFee::FeeType::TaggedSymbol
                )

              # Activity, per inquiry, related to the international Issuer for Account Number Verification.
              VISA_ACCOUNT_VERIFICATION_INTERNATIONAL =
                T.let(
                  :visa_account_verification_international,
                  Increase::Transaction::Source::CardSettlement::SchemeFee::FeeType::TaggedSymbol
                )

              # Activity, per inquiry, related to the US-Canada Issuer for Account Number Verification.
              VISA_ACCOUNT_VERIFICATION_CANADA =
                T.let(
                  :visa_account_verification_canada,
                  Increase::Transaction::Source::CardSettlement::SchemeFee::FeeType::TaggedSymbol
                )

              # The Corporate Acceptance Fee is charged to issuers and is based on the monthly sales volume on Commercial and Government Debit, Prepaid, Credit, Charge, or Deferred Debit card transactions.
              VISA_CORPORATE_ACCEPTANCE_FEE =
                T.let(
                  :visa_corporate_acceptance_fee,
                  Increase::Transaction::Source::CardSettlement::SchemeFee::FeeType::TaggedSymbol
                )

              # The Consumer Debit Acceptance Fee is charged to issuers and is based on the monthly sales volume of Consumer Debit or Prepaid card transactions. The cashback portion of a Debit and Prepaid card transaction is excluded from the sales volume calculation.
              VISA_CONSUMER_DEBIT_ACCEPTANCE_FEE =
                T.let(
                  :visa_consumer_debit_acceptance_fee,
                  Increase::Transaction::Source::CardSettlement::SchemeFee::FeeType::TaggedSymbol
                )

              # The Business Acceptance Fee is charged to issuers and is based on the monthly sales volume on Business Debit, Prepaid, Credit, Charge, or Deferred Debit card transactions. The cashback portion is included in the sales volume calculation with the exception of a Debit and Prepaid card transactions.
              VISA_BUSINESS_DEBIT_ACCEPTANCE_FEE =
                T.let(
                  :visa_business_debit_acceptance_fee,
                  Increase::Transaction::Source::CardSettlement::SchemeFee::FeeType::TaggedSymbol
                )

              # The Business Credit Acceptance Fee is charged to issuers and is based on the monthly sales volume on Business Credit card transactions.
              VISA_BUSINESS_CREDIT_ACCEPTANCE_FEE =
                T.let(
                  :visa_business_credit_acceptance_fee,
                  Increase::Transaction::Source::CardSettlement::SchemeFee::FeeType::TaggedSymbol
                )

              # The Purchasing Card Acceptance Fee is charged to issuers and is based on the monthly sales volume on Commercial and Government Debit, Prepaid, Credit, Charge, or Deferred Debit card transactions.
              VISA_PURCHASING_ACCEPTANCE_FEE =
                T.let(
                  :visa_purchasing_acceptance_fee,
                  Increase::Transaction::Source::CardSettlement::SchemeFee::FeeType::TaggedSymbol
                )

              # Activity and fees for the processing of a sales draft original for a purchase transaction.
              VISA_PURCHASE_DOMESTIC =
                T.let(
                  :visa_purchase_domestic,
                  Increase::Transaction::Source::CardSettlement::SchemeFee::FeeType::TaggedSymbol
                )

              # Activity and fees for the processing of an international sales draft original for a purchase transaction.
              VISA_PURCHASE_INTERNATIONAL =
                T.let(
                  :visa_purchase_international,
                  Increase::Transaction::Source::CardSettlement::SchemeFee::FeeType::TaggedSymbol
                )

              # Apple Pay Credit Product Token Purchase Original Transactions. This fee is billed by Visa on behalf of Apple Inc. for Apple Pay transactions.
              VISA_CREDIT_PURCHASE_TOKEN =
                T.let(
                  :visa_credit_purchase_token,
                  Increase::Transaction::Source::CardSettlement::SchemeFee::FeeType::TaggedSymbol
                )

              # Apple Pay Debit Product Token Purchase Original Transactions. This fee is billed by Visa on behalf of Apple Inc. for Apple Pay transactions.
              VISA_DEBIT_PURCHASE_TOKEN =
                T.let(
                  :visa_debit_purchase_token,
                  Increase::Transaction::Source::CardSettlement::SchemeFee::FeeType::TaggedSymbol
                )

              # A per transaction fee assessed for Base II financial draft - Issuer.
              VISA_CLEARING_TRANSMISSION =
                T.let(
                  :visa_clearing_transmission,
                  Increase::Transaction::Source::CardSettlement::SchemeFee::FeeType::TaggedSymbol
                )

              # Issuer charge for Non-Financial OCT/AFT Authorization 0100 and Declined Financial OCT/AFT 0200 transactions.
              VISA_DIRECT_AUTHORIZATION =
                T.let(
                  :visa_direct_authorization,
                  Increase::Transaction::Source::CardSettlement::SchemeFee::FeeType::TaggedSymbol
                )

              # Data processing charge for Visa Direct OCTs for all business application identifiers (BAIs) other than money transfer-bank initiated (BI). BASE II transactions.
              VISA_DIRECT_TRANSACTION_DOMESTIC =
                T.let(
                  :visa_direct_transaction_domestic,
                  Increase::Transaction::Source::CardSettlement::SchemeFee::FeeType::TaggedSymbol
                )

              # Issuer card service fee for Commercial Credit cards.
              VISA_SERVICE_COMMERCIAL_CREDIT =
                T.let(
                  :visa_service_commercial_credit,
                  Increase::Transaction::Source::CardSettlement::SchemeFee::FeeType::TaggedSymbol
                )

              # Issuer Advertising Service Fee for Commercial Credit cards.
              VISA_ADVERTISING_SERVICE_COMMERCIAL_CREDIT =
                T.let(
                  :visa_advertising_service_commercial_credit,
                  Increase::Transaction::Source::CardSettlement::SchemeFee::FeeType::TaggedSymbol
                )

              # Issuer Community Growth Acceleration Program Fee.
              VISA_COMMUNITY_GROWTH_ACCELERATION_PROGRAM =
                T.let(
                  :visa_community_growth_acceleration_program,
                  Increase::Transaction::Source::CardSettlement::SchemeFee::FeeType::TaggedSymbol
                )

              # Issuer Processing Guarantee for Commercial Credit cards.
              VISA_PROCESSING_GUARANTEE_COMMERCIAL_CREDIT =
                T.let(
                  :visa_processing_guarantee_commercial_credit,
                  Increase::Transaction::Source::CardSettlement::SchemeFee::FeeType::TaggedSymbol
                )

              # Activity and fees for the processing of an original cash withdrawal at a domestic ATM.
              VISA_ATM_CASH_WITHDRAWAL_DOMESTIC =
                T.let(
                  :visa_atm_cash_withdrawal_domestic,
                  Increase::Transaction::Source::CardSettlement::SchemeFee::FeeType::TaggedSymbol
                )

              # Activity and fees for the processing of an original cash withdrawal at an international ATM.
              VISA_ATM_CASH_WITHDRAWAL_INTERNATIONAL =
                T.let(
                  :visa_atm_cash_withdrawal_international,
                  Increase::Transaction::Source::CardSettlement::SchemeFee::FeeType::TaggedSymbol
                )

              # Activity and fees for the processing of an original deposit at a domestic ATM.
              VISA_ATM_CASH_DEPOSIT_DOMESTIC =
                T.let(
                  :visa_atm_cash_deposit_domestic,
                  Increase::Transaction::Source::CardSettlement::SchemeFee::FeeType::TaggedSymbol
                )

              # Pulse Switch Fee is a fee charged by the Pulse network for processing transactions on its network.
              PULSE_SWITCH_FEE =
                T.let(
                  :pulse_switch_fee,
                  Increase::Transaction::Source::CardSettlement::SchemeFee::FeeType::TaggedSymbol
                )

              # Pulse Switch Fee Credit is a credit of the Pulse Switch Fee charged for an authorization that was subsequently reversed in full.
              PULSE_SWITCH_FEE_CREDIT =
                T.let(
                  :pulse_switch_fee_credit,
                  Increase::Transaction::Source::CardSettlement::SchemeFee::FeeType::TaggedSymbol
                )

              # Pulse Tokenization Fee is a fee charged by the Pulse network for processing tokenized transactions on its network.
              PULSE_TOKENIZATION_FEE =
                T.let(
                  :pulse_tokenization_fee,
                  Increase::Transaction::Source::CardSettlement::SchemeFee::FeeType::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Increase::Transaction::Source::CardSettlement::SchemeFee::FeeType::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          class Surcharge < Increase::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Increase::Transaction::Source::CardSettlement::Surcharge,
                  Increase::Internal::AnyHash
                )
              end

            # The surcharge amount in the minor unit of the transaction's settlement currency.
            sig { returns(Integer) }
            attr_accessor :amount

            # The surcharge amount in the minor unit of the transaction's presentment
            # currency.
            sig { returns(Integer) }
            attr_accessor :presentment_amount

            # Surcharge amount details, if applicable. The amount is positive if the surcharge
            # is added to the overall transaction amount (surcharge), and negative if the
            # surcharge is deducted from the overall transaction amount (discount).
            sig do
              params(amount: Integer, presentment_amount: Integer).returns(
                T.attached_class
              )
            end
            def self.new(
              # The surcharge amount in the minor unit of the transaction's settlement currency.
              amount:,
              # The surcharge amount in the minor unit of the transaction's presentment
              # currency.
              presentment_amount:
            )
            end

            sig do
              override.returns({ amount: Integer, presentment_amount: Integer })
            end
            def to_hash
            end
          end

          # A constant representing the object's type. For this resource it will always be
          # `card_settlement`.
          module Type
            extend Increase::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Increase::Transaction::Source::CardSettlement::Type
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            CARD_SETTLEMENT =
              T.let(
                :card_settlement,
                Increase::Transaction::Source::CardSettlement::Type::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::Transaction::Source::CardSettlement::Type::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class CashbackPayment < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::Transaction::Source::CashbackPayment,
                Increase::Internal::AnyHash
              )
            end

          # The card on which the cashback was accrued.
          sig { returns(T.nilable(String)) }
          attr_accessor :accrued_on_card_id

          # The amount in the minor unit of the transaction's currency. For dollars, for
          # example, this is cents.
          sig { returns(Integer) }
          attr_accessor :amount

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the transaction
          # currency.
          sig do
            returns(
              Increase::Transaction::Source::CashbackPayment::Currency::TaggedSymbol
            )
          end
          attr_accessor :currency

          # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) time of the end of the
          # period this payment covers. This is the last second of the month, 23:59:59 UTC,
          # and the period includes it.
          sig { returns(Time) }
          attr_accessor :period_end

          # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) time of the start of the
          # period this payment covers. Periods are calendar months in UTC, so this is
          # midnight UTC on the first of the month.
          sig { returns(Time) }
          attr_accessor :period_start

          # A Cashback Payment object. This field will be present in the JSON response if
          # and only if `category` is equal to `cashback_payment`. A Cashback Payment
          # represents the cashback paid to a cardholder for a given period. Cashback is
          # usually paid monthly for the prior month's transactions.
          sig do
            params(
              accrued_on_card_id: T.nilable(String),
              amount: Integer,
              currency:
                Increase::Transaction::Source::CashbackPayment::Currency::OrSymbol,
              period_end: Time,
              period_start: Time
            ).returns(T.attached_class)
          end
          def self.new(
            # The card on which the cashback was accrued.
            accrued_on_card_id:,
            # The amount in the minor unit of the transaction's currency. For dollars, for
            # example, this is cents.
            amount:,
            # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the transaction
            # currency.
            currency:,
            # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) time of the end of the
            # period this payment covers. This is the last second of the month, 23:59:59 UTC,
            # and the period includes it.
            period_end:,
            # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) time of the start of the
            # period this payment covers. Periods are calendar months in UTC, so this is
            # midnight UTC on the first of the month.
            period_start:
          )
          end

          sig do
            override.returns(
              {
                accrued_on_card_id: T.nilable(String),
                amount: Integer,
                currency:
                  Increase::Transaction::Source::CashbackPayment::Currency::TaggedSymbol,
                period_end: Time,
                period_start: Time
              }
            )
          end
          def to_hash
          end

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the transaction
          # currency.
          module Currency
            extend Increase::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Increase::Transaction::Source::CashbackPayment::Currency
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            # US Dollar (USD)
            USD =
              T.let(
                :USD,
                Increase::Transaction::Source::CashbackPayment::Currency::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::Transaction::Source::CashbackPayment::Currency::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class CheckDepositAcceptance < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::Transaction::Source::CheckDepositAcceptance,
                Increase::Internal::AnyHash
              )
            end

          # The account number printed on the check. This is an account at the bank that
          # issued the check.
          sig { returns(String) }
          attr_accessor :account_number

          # The amount to be deposited in the minor unit of the transaction's currency. For
          # dollars, for example, this is cents.
          sig { returns(Integer) }
          attr_accessor :amount

          # An additional line of metadata printed on the check. This typically includes the
          # check number for business checks.
          sig { returns(T.nilable(String)) }
          attr_accessor :auxiliary_on_us

          # The ID of the Check Deposit that was accepted.
          sig { returns(String) }
          attr_accessor :check_deposit_id

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
          # transaction's currency.
          sig do
            returns(
              Increase::Transaction::Source::CheckDepositAcceptance::Currency::TaggedSymbol
            )
          end
          attr_accessor :currency

          # The routing number printed on the check. This is a routing number for the bank
          # that issued the check.
          sig { returns(String) }
          attr_accessor :routing_number

          # The check serial number, if present, for consumer checks. For business checks,
          # the serial number is usually in the `auxiliary_on_us` field.
          sig { returns(T.nilable(String)) }
          attr_accessor :serial_number

          # A Check Deposit Acceptance object. This field will be present in the JSON
          # response if and only if `category` is equal to `check_deposit_acceptance`. A
          # Check Deposit Acceptance is created when a Check Deposit is processed and its
          # details confirmed. Check Deposits may be returned by the receiving bank, which
          # will appear as a Check Deposit Return.
          sig do
            params(
              account_number: String,
              amount: Integer,
              auxiliary_on_us: T.nilable(String),
              check_deposit_id: String,
              currency:
                Increase::Transaction::Source::CheckDepositAcceptance::Currency::OrSymbol,
              routing_number: String,
              serial_number: T.nilable(String)
            ).returns(T.attached_class)
          end
          def self.new(
            # The account number printed on the check. This is an account at the bank that
            # issued the check.
            account_number:,
            # The amount to be deposited in the minor unit of the transaction's currency. For
            # dollars, for example, this is cents.
            amount:,
            # An additional line of metadata printed on the check. This typically includes the
            # check number for business checks.
            auxiliary_on_us:,
            # The ID of the Check Deposit that was accepted.
            check_deposit_id:,
            # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
            # transaction's currency.
            currency:,
            # The routing number printed on the check. This is a routing number for the bank
            # that issued the check.
            routing_number:,
            # The check serial number, if present, for consumer checks. For business checks,
            # the serial number is usually in the `auxiliary_on_us` field.
            serial_number:
          )
          end

          sig do
            override.returns(
              {
                account_number: String,
                amount: Integer,
                auxiliary_on_us: T.nilable(String),
                check_deposit_id: String,
                currency:
                  Increase::Transaction::Source::CheckDepositAcceptance::Currency::TaggedSymbol,
                routing_number: String,
                serial_number: T.nilable(String)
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
                  Increase::Transaction::Source::CheckDepositAcceptance::Currency
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            # US Dollar (USD)
            USD =
              T.let(
                :USD,
                Increase::Transaction::Source::CheckDepositAcceptance::Currency::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::Transaction::Source::CheckDepositAcceptance::Currency::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class CheckDepositReturn < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::Transaction::Source::CheckDepositReturn,
                Increase::Internal::AnyHash
              )
            end

          # The returned amount in USD cents.
          sig { returns(Integer) }
          attr_accessor :amount

          # The identifier of the Check Deposit that was returned.
          sig { returns(String) }
          attr_accessor :check_deposit_id

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
          # transaction's currency.
          sig do
            returns(
              Increase::Transaction::Source::CheckDepositReturn::Currency::TaggedSymbol
            )
          end
          attr_accessor :currency

          # Why this check was returned by the bank holding the account it was drawn
          # against.
          sig do
            returns(
              Increase::Transaction::Source::CheckDepositReturn::ReturnReason::TaggedSymbol
            )
          end
          attr_accessor :return_reason

          # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
          # the check deposit was returned.
          sig { returns(Time) }
          attr_accessor :returned_at

          # The identifier of the transaction that reversed the original check deposit
          # transaction.
          sig { returns(String) }
          attr_accessor :transaction_id

          # A Check Deposit Return object. This field will be present in the JSON response
          # if and only if `category` is equal to `check_deposit_return`. A Check Deposit
          # Return is created when a Check Deposit is returned by the bank holding the
          # account it was drawn against. Check Deposits may be returned for a variety of
          # reasons, including insufficient funds or a mismatched account number. Usually,
          # checks are returned within the first 7 days after the deposit is made.
          sig do
            params(
              amount: Integer,
              check_deposit_id: String,
              currency:
                Increase::Transaction::Source::CheckDepositReturn::Currency::OrSymbol,
              return_reason:
                Increase::Transaction::Source::CheckDepositReturn::ReturnReason::OrSymbol,
              returned_at: Time,
              transaction_id: String
            ).returns(T.attached_class)
          end
          def self.new(
            # The returned amount in USD cents.
            amount:,
            # The identifier of the Check Deposit that was returned.
            check_deposit_id:,
            # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
            # transaction's currency.
            currency:,
            # Why this check was returned by the bank holding the account it was drawn
            # against.
            return_reason:,
            # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
            # the check deposit was returned.
            returned_at:,
            # The identifier of the transaction that reversed the original check deposit
            # transaction.
            transaction_id:
          )
          end

          sig do
            override.returns(
              {
                amount: Integer,
                check_deposit_id: String,
                currency:
                  Increase::Transaction::Source::CheckDepositReturn::Currency::TaggedSymbol,
                return_reason:
                  Increase::Transaction::Source::CheckDepositReturn::ReturnReason::TaggedSymbol,
                returned_at: Time,
                transaction_id: String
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
                  Increase::Transaction::Source::CheckDepositReturn::Currency
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            # US Dollar (USD)
            USD =
              T.let(
                :USD,
                Increase::Transaction::Source::CheckDepositReturn::Currency::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::Transaction::Source::CheckDepositReturn::Currency::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          # Why this check was returned by the bank holding the account it was drawn
          # against.
          module ReturnReason
            extend Increase::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Increase::Transaction::Source::CheckDepositReturn::ReturnReason
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            # The check doesn't allow ACH conversion.
            ACH_CONVERSION_NOT_SUPPORTED =
              T.let(
                :ach_conversion_not_supported,
                Increase::Transaction::Source::CheckDepositReturn::ReturnReason::TaggedSymbol
              )

            # The account is closed. (Check21 return code `D`)
            CLOSED_ACCOUNT =
              T.let(
                :closed_account,
                Increase::Transaction::Source::CheckDepositReturn::ReturnReason::TaggedSymbol
              )

            # The check has already been deposited. (Check21 return code `Y`)
            DUPLICATE_SUBMISSION =
              T.let(
                :duplicate_submission,
                Increase::Transaction::Source::CheckDepositReturn::ReturnReason::TaggedSymbol
              )

            # Insufficient funds (Check21 return code `A`)
            INSUFFICIENT_FUNDS =
              T.let(
                :insufficient_funds,
                Increase::Transaction::Source::CheckDepositReturn::ReturnReason::TaggedSymbol
              )

            # No account was found matching the check details. (Check21 return code `E`)
            NO_ACCOUNT =
              T.let(
                :no_account,
                Increase::Transaction::Source::CheckDepositReturn::ReturnReason::TaggedSymbol
              )

            # The check was not authorized. (Check21 return code `Q`)
            NOT_AUTHORIZED =
              T.let(
                :not_authorized,
                Increase::Transaction::Source::CheckDepositReturn::ReturnReason::TaggedSymbol
              )

            # The check is too old. (Check21 return code `G`)
            STALE_DATED =
              T.let(
                :stale_dated,
                Increase::Transaction::Source::CheckDepositReturn::ReturnReason::TaggedSymbol
              )

            # The payment has been stopped by the account holder. (Check21 return code `C`)
            STOP_PAYMENT =
              T.let(
                :stop_payment,
                Increase::Transaction::Source::CheckDepositReturn::ReturnReason::TaggedSymbol
              )

            # The reason for the return is unknown.
            UNKNOWN_REASON =
              T.let(
                :unknown_reason,
                Increase::Transaction::Source::CheckDepositReturn::ReturnReason::TaggedSymbol
              )

            # The image doesn't match the details submitted.
            UNMATCHED_DETAILS =
              T.let(
                :unmatched_details,
                Increase::Transaction::Source::CheckDepositReturn::ReturnReason::TaggedSymbol
              )

            # The image could not be read. (Check21 return code `U`)
            UNREADABLE_IMAGE =
              T.let(
                :unreadable_image,
                Increase::Transaction::Source::CheckDepositReturn::ReturnReason::TaggedSymbol
              )

            # The check endorsement was irregular. (Check21 return code `J`)
            ENDORSEMENT_IRREGULAR =
              T.let(
                :endorsement_irregular,
                Increase::Transaction::Source::CheckDepositReturn::ReturnReason::TaggedSymbol
              )

            # The check present was either altered or fake. (Check21 return code `N`)
            ALTERED_OR_FICTITIOUS_ITEM =
              T.let(
                :altered_or_fictitious_item,
                Increase::Transaction::Source::CheckDepositReturn::ReturnReason::TaggedSymbol
              )

            # The account this check is drawn on is frozen. (Check21 return code `F`)
            FROZEN_OR_BLOCKED_ACCOUNT =
              T.let(
                :frozen_or_blocked_account,
                Increase::Transaction::Source::CheckDepositReturn::ReturnReason::TaggedSymbol
              )

            # The check is post dated. (Check21 return code `H`)
            POST_DATED =
              T.let(
                :post_dated,
                Increase::Transaction::Source::CheckDepositReturn::ReturnReason::TaggedSymbol
              )

            # The endorsement was missing. (Check21 return code `I`)
            ENDORSEMENT_MISSING =
              T.let(
                :endorsement_missing,
                Increase::Transaction::Source::CheckDepositReturn::ReturnReason::TaggedSymbol
              )

            # The check signature was missing. (Check21 return code `K`)
            SIGNATURE_MISSING =
              T.let(
                :signature_missing,
                Increase::Transaction::Source::CheckDepositReturn::ReturnReason::TaggedSymbol
              )

            # The bank suspects a stop payment will be placed. (Check21 return code `T`)
            STOP_PAYMENT_SUSPECT =
              T.let(
                :stop_payment_suspect,
                Increase::Transaction::Source::CheckDepositReturn::ReturnReason::TaggedSymbol
              )

            # The bank cannot read the image. (Check21 return code `U`)
            UNUSABLE_IMAGE =
              T.let(
                :unusable_image,
                Increase::Transaction::Source::CheckDepositReturn::ReturnReason::TaggedSymbol
              )

            # The check image fails the bank's security check. (Check21 return code `V`)
            IMAGE_FAILS_SECURITY_CHECK =
              T.let(
                :image_fails_security_check,
                Increase::Transaction::Source::CheckDepositReturn::ReturnReason::TaggedSymbol
              )

            # The bank cannot determine the amount. (Check21 return code `W`)
            CANNOT_DETERMINE_AMOUNT =
              T.let(
                :cannot_determine_amount,
                Increase::Transaction::Source::CheckDepositReturn::ReturnReason::TaggedSymbol
              )

            # The signature is inconsistent with prior signatures. (Check21 return code `L`)
            SIGNATURE_IRREGULAR =
              T.let(
                :signature_irregular,
                Increase::Transaction::Source::CheckDepositReturn::ReturnReason::TaggedSymbol
              )

            # The check is a non-cash item and cannot be drawn against the account. (Check21 return code `M`)
            NON_CASH_ITEM =
              T.let(
                :non_cash_item,
                Increase::Transaction::Source::CheckDepositReturn::ReturnReason::TaggedSymbol
              )

            # The bank is unable to process this check. (Check21 return code `O`)
            UNABLE_TO_PROCESS =
              T.let(
                :unable_to_process,
                Increase::Transaction::Source::CheckDepositReturn::ReturnReason::TaggedSymbol
              )

            # The check exceeds the bank or customer's limit. (Check21 return code `P`)
            ITEM_EXCEEDS_DOLLAR_LIMIT =
              T.let(
                :item_exceeds_dollar_limit,
                Increase::Transaction::Source::CheckDepositReturn::ReturnReason::TaggedSymbol
              )

            # The bank sold this account and no longer services this customer. (Check21 return code `R`)
            BRANCH_OR_ACCOUNT_SOLD =
              T.let(
                :branch_or_account_sold,
                Increase::Transaction::Source::CheckDepositReturn::ReturnReason::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::Transaction::Source::CheckDepositReturn::ReturnReason::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class CheckTransferDeposit < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::Transaction::Source::CheckTransferDeposit,
                Increase::Internal::AnyHash
              )
            end

          # The identifier of the API File object containing an image of the back of the
          # deposited check.
          sig { returns(T.nilable(String)) }
          attr_accessor :back_image_file_id

          # The American Bankers' Association (ABA) Routing Transit Number (RTN) for the
          # bank depositing this check. In some rare cases, this is not transmitted via
          # Check 21 and the value will be null.
          sig { returns(T.nilable(String)) }
          attr_accessor :bank_of_first_deposit_routing_number

          # The identifier of the Checkbook Check object that was deposited.
          sig { returns(T.nilable(String)) }
          attr_accessor :checkbook_check_id

          # When the check was deposited.
          sig { returns(Time) }
          attr_accessor :deposited_at

          # The identifier of the API File object containing an image of the front of the
          # deposited check.
          sig { returns(T.nilable(String)) }
          attr_accessor :front_image_file_id

          # The identifier of the Inbound Check Deposit object associated with this
          # transaction.
          sig { returns(T.nilable(String)) }
          attr_accessor :inbound_check_deposit_id

          # The identifier of the Transaction object created when the check was deposited.
          sig { returns(T.nilable(String)) }
          attr_accessor :transaction_id

          # The identifier of the Check Transfer object that was deposited.
          sig { returns(T.nilable(String)) }
          attr_accessor :transfer_id

          # A constant representing the object's type. For this resource it will always be
          # `check_transfer_deposit`.
          sig do
            returns(
              Increase::Transaction::Source::CheckTransferDeposit::Type::TaggedSymbol
            )
          end
          attr_accessor :type

          # A Check Transfer Deposit object. This field will be present in the JSON response
          # if and only if `category` is equal to `check_transfer_deposit`. An Inbound Check
          # is a check drawn on an Increase account that has been deposited by an external
          # bank account. These types of checks are not pre-registered.
          sig do
            params(
              back_image_file_id: T.nilable(String),
              bank_of_first_deposit_routing_number: T.nilable(String),
              checkbook_check_id: T.nilable(String),
              deposited_at: Time,
              front_image_file_id: T.nilable(String),
              inbound_check_deposit_id: T.nilable(String),
              transaction_id: T.nilable(String),
              transfer_id: T.nilable(String),
              type:
                Increase::Transaction::Source::CheckTransferDeposit::Type::OrSymbol
            ).returns(T.attached_class)
          end
          def self.new(
            # The identifier of the API File object containing an image of the back of the
            # deposited check.
            back_image_file_id:,
            # The American Bankers' Association (ABA) Routing Transit Number (RTN) for the
            # bank depositing this check. In some rare cases, this is not transmitted via
            # Check 21 and the value will be null.
            bank_of_first_deposit_routing_number:,
            # The identifier of the Checkbook Check object that was deposited.
            checkbook_check_id:,
            # When the check was deposited.
            deposited_at:,
            # The identifier of the API File object containing an image of the front of the
            # deposited check.
            front_image_file_id:,
            # The identifier of the Inbound Check Deposit object associated with this
            # transaction.
            inbound_check_deposit_id:,
            # The identifier of the Transaction object created when the check was deposited.
            transaction_id:,
            # The identifier of the Check Transfer object that was deposited.
            transfer_id:,
            # A constant representing the object's type. For this resource it will always be
            # `check_transfer_deposit`.
            type:
          )
          end

          sig do
            override.returns(
              {
                back_image_file_id: T.nilable(String),
                bank_of_first_deposit_routing_number: T.nilable(String),
                checkbook_check_id: T.nilable(String),
                deposited_at: Time,
                front_image_file_id: T.nilable(String),
                inbound_check_deposit_id: T.nilable(String),
                transaction_id: T.nilable(String),
                transfer_id: T.nilable(String),
                type:
                  Increase::Transaction::Source::CheckTransferDeposit::Type::TaggedSymbol
              }
            )
          end
          def to_hash
          end

          # A constant representing the object's type. For this resource it will always be
          # `check_transfer_deposit`.
          module Type
            extend Increase::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Increase::Transaction::Source::CheckTransferDeposit::Type
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            CHECK_TRANSFER_DEPOSIT =
              T.let(
                :check_transfer_deposit,
                Increase::Transaction::Source::CheckTransferDeposit::Type::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::Transaction::Source::CheckTransferDeposit::Type::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class FednowTransferAcknowledgement < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::Transaction::Source::FednowTransferAcknowledgement,
                Increase::Internal::AnyHash
              )
            end

          # The identifier of the FedNow Transfer that led to this Transaction.
          sig { returns(String) }
          attr_accessor :transfer_id

          # A FedNow Transfer Acknowledgement object. This field will be present in the JSON
          # response if and only if `category` is equal to
          # `fednow_transfer_acknowledgement`. A FedNow Transfer Acknowledgement is created
          # when a FedNow Transfer sent from Increase is acknowledged by the receiving bank.
          sig { params(transfer_id: String).returns(T.attached_class) }
          def self.new(
            # The identifier of the FedNow Transfer that led to this Transaction.
            transfer_id:
          )
          end

          sig { override.returns({ transfer_id: String }) }
          def to_hash
          end
        end

        class FednowTransferReturn < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::Transaction::Source::FednowTransferReturn,
                Increase::Internal::AnyHash
              )
            end

          # The returned amount in USD cents. This is always a positive number.
          sig { returns(Integer) }
          attr_accessor :amount

          # Additional information about the return provided by the recipient's bank.
          sig { returns(T.nilable(String)) }
          attr_accessor :return_reason_additional_information

          # The reason the transfer was returned as provided by the recipient's bank.
          sig do
            returns(
              Increase::Transaction::Source::FednowTransferReturn::ReturnReasonCode::TaggedSymbol
            )
          end
          attr_accessor :return_reason_code

          # The identifier of the FedNow Transfer that led to this Transaction.
          sig { returns(String) }
          attr_accessor :transfer_id

          # A FedNow Transfer Return object. This field will be present in the JSON response
          # if and only if `category` is equal to `fednow_transfer_return`. A FedNow
          # Transfer Return is created when a FedNow Transfer sent from Increase is returned
          # by the recipient's bank.
          sig do
            params(
              amount: Integer,
              return_reason_additional_information: T.nilable(String),
              return_reason_code:
                Increase::Transaction::Source::FednowTransferReturn::ReturnReasonCode::OrSymbol,
              transfer_id: String
            ).returns(T.attached_class)
          end
          def self.new(
            # The returned amount in USD cents. This is always a positive number.
            amount:,
            # Additional information about the return provided by the recipient's bank.
            return_reason_additional_information:,
            # The reason the transfer was returned as provided by the recipient's bank.
            return_reason_code:,
            # The identifier of the FedNow Transfer that led to this Transaction.
            transfer_id:
          )
          end

          sig do
            override.returns(
              {
                amount: Integer,
                return_reason_additional_information: T.nilable(String),
                return_reason_code:
                  Increase::Transaction::Source::FednowTransferReturn::ReturnReasonCode::TaggedSymbol,
                transfer_id: String
              }
            )
          end
          def to_hash
          end

          # The reason the transfer was returned as provided by the recipient's bank.
          module ReturnReasonCode
            extend Increase::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Increase::Transaction::Source::FednowTransferReturn::ReturnReasonCode
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            # The destination account is closed. Corresponds to the FedNow reason codes `AC04` and `AC07`.
            ACCOUNT_CLOSED =
              T.let(
                :account_closed,
                Increase::Transaction::Source::FednowTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # The destination account is currently blocked from receiving transactions. Corresponds to the FedNow reason code `AC06`.
            ACCOUNT_BLOCKED =
              T.let(
                :account_blocked,
                Increase::Transaction::Source::FednowTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # The recipient's bank was not a valid agent for this transfer. Corresponds to the FedNow reason codes `AC14` and `AGNT`.
            INVALID_AGENT =
              T.let(
                :invalid_agent,
                Increase::Transaction::Source::FednowTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # The destination account does not exist. Corresponds to the FedNow reason code `AC03`.
            INVALID_CREDITOR_ACCOUNT_NUMBER =
              T.let(
                :invalid_creditor_account_number,
                Increase::Transaction::Source::FednowTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # The destination account number was incorrect. Corresponds to the FedNow reason code `AC01`.
            INCORRECT_ACCOUNT_NUMBER =
              T.let(
                :incorrect_account_number,
                Increase::Transaction::Source::FednowTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # The destination account holder is deceased. Corresponds to the FedNow reason code `MD07`.
            END_CUSTOMER_DECEASED =
              T.let(
                :end_customer_deceased,
                Increase::Transaction::Source::FednowTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # The transfer was not permitted by the recipient's bank. Corresponds to the FedNow reason code `AG01`.
            TRANSACTION_FORBIDDEN =
              T.let(
                :transaction_forbidden,
                Increase::Transaction::Source::FednowTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # The transfer was returned for a regulatory reason at the recipient's bank. Corresponds to the FedNow reason code `RR04`.
            REGULATORY_REASON =
              T.let(
                :regulatory_reason,
                Increase::Transaction::Source::FednowTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # The transfer was reported as fraudulent. Corresponds to the FedNow reason code `FR01`.
            FRAUD =
              T.let(
                :fraud,
                Increase::Transaction::Source::FednowTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # The transfer duplicated another transfer. Corresponds to the FedNow reason codes `AM05` and `DUPL`.
            DUPLICATION =
              T.let(
                :duplication,
                Increase::Transaction::Source::FednowTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # The transfer amount was incorrect. Corresponds to the FedNow reason code `AM09`.
            WRONG_AMOUNT =
              T.let(
                :wrong_amount,
                Increase::Transaction::Source::FednowTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # The transfer was returned at the request of the recipient's customer. Corresponds to the FedNow reason code `CUST`.
            REQUESTED_BY_CUSTOMER =
              T.let(
                :requested_by_customer,
                Increase::Transaction::Source::FednowTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # The recipient's bank could not apply the funds. Corresponds to the FedNow reason code `RUTA`.
            UNABLE_TO_APPLY =
              T.let(
                :unable_to_apply,
                Increase::Transaction::Source::FednowTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # The recipient's bank did not specify a reason. Corresponds to the FedNow reason codes `MS02` and `MS03`.
            NOT_SPECIFIED =
              T.let(
                :not_specified,
                Increase::Transaction::Source::FednowTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # The reason is provided as narrative information in the additional information field. Corresponds to the FedNow reason code `NARR`.
            NARRATIVE =
              T.let(
                :narrative,
                Increase::Transaction::Source::FednowTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            # The transfer was returned for some other reason.
            OTHER =
              T.let(
                :other,
                Increase::Transaction::Source::FednowTransferReturn::ReturnReasonCode::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::Transaction::Source::FednowTransferReturn::ReturnReasonCode::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class FeePayment < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::Transaction::Source::FeePayment,
                Increase::Internal::AnyHash
              )
            end

          # The amount in the minor unit of the transaction's currency. For dollars, for
          # example, this is cents.
          sig { returns(Integer) }
          attr_accessor :amount

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the transaction
          # currency.
          sig do
            returns(
              Increase::Transaction::Source::FeePayment::Currency::TaggedSymbol
            )
          end
          attr_accessor :currency

          # The start of this payment's fee period, usually the first day of a month.
          sig { returns(Date) }
          attr_accessor :fee_period_start

          # The Program for which this fee was incurred.
          sig { returns(T.nilable(String)) }
          attr_accessor :program_id

          # A Fee Payment object. This field will be present in the JSON response if and
          # only if `category` is equal to `fee_payment`. A Fee Payment represents a payment
          # made to Increase.
          sig do
            params(
              amount: Integer,
              currency:
                Increase::Transaction::Source::FeePayment::Currency::OrSymbol,
              fee_period_start: Date,
              program_id: T.nilable(String)
            ).returns(T.attached_class)
          end
          def self.new(
            # The amount in the minor unit of the transaction's currency. For dollars, for
            # example, this is cents.
            amount:,
            # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the transaction
            # currency.
            currency:,
            # The start of this payment's fee period, usually the first day of a month.
            fee_period_start:,
            # The Program for which this fee was incurred.
            program_id:
          )
          end

          sig do
            override.returns(
              {
                amount: Integer,
                currency:
                  Increase::Transaction::Source::FeePayment::Currency::TaggedSymbol,
                fee_period_start: Date,
                program_id: T.nilable(String)
              }
            )
          end
          def to_hash
          end

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the transaction
          # currency.
          module Currency
            extend Increase::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Increase::Transaction::Source::FeePayment::Currency
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            # US Dollar (USD)
            USD =
              T.let(
                :USD,
                Increase::Transaction::Source::FeePayment::Currency::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::Transaction::Source::FeePayment::Currency::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class InboundACHTransfer < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::Transaction::Source::InboundACHTransfer,
                Increase::Internal::AnyHash
              )
            end

          # Additional information sent from the originator.
          sig do
            returns(
              T.nilable(
                Increase::Transaction::Source::InboundACHTransfer::Addenda
              )
            )
          end
          attr_reader :addenda

          sig do
            params(
              addenda:
                T.nilable(
                  Increase::Transaction::Source::InboundACHTransfer::Addenda::OrHash
                )
            ).void
          end
          attr_writer :addenda

          # The transfer amount in USD cents.
          sig { returns(Integer) }
          attr_accessor :amount

          # The description of the date of the transfer, usually in the format `YYMMDD`.
          sig { returns(T.nilable(String)) }
          attr_accessor :originator_company_descriptive_date

          # Data set by the originator.
          sig { returns(T.nilable(String)) }
          attr_accessor :originator_company_discretionary_data

          # An informational description of the transfer.
          sig { returns(String) }
          attr_accessor :originator_company_entry_description

          # An identifier for the originating company. This is generally, but not always, a
          # stable identifier across multiple transfers.
          sig { returns(String) }
          attr_accessor :originator_company_id

          # A name set by the originator to identify themselves.
          sig { returns(String) }
          attr_accessor :originator_company_name

          # The originator's identifier for the transfer recipient.
          sig { returns(T.nilable(String)) }
          attr_accessor :receiver_id_number

          # The name of the transfer recipient. This value is informational and not verified
          # by Increase.
          sig { returns(T.nilable(String)) }
          attr_accessor :receiver_name

          # A 15 digit number recorded in the Nacha file and available to both the
          # originating and receiving bank. Along with the amount, date, and originating
          # routing number, this can be used to identify the ACH transfer at either bank.
          # ACH trace numbers are not unique, but are
          # [used to correlate returns](https://increase.com/documentation/ach-returns#ach-returns).
          sig { returns(String) }
          attr_accessor :trace_number

          # The Inbound ACH Transfer's identifier.
          sig { returns(String) }
          attr_accessor :transfer_id

          # An Inbound ACH Transfer Intention object. This field will be present in the JSON
          # response if and only if `category` is equal to `inbound_ach_transfer`. An
          # Inbound ACH Transfer Intention is created when an ACH transfer is initiated at
          # another bank and received by Increase.
          sig do
            params(
              addenda:
                T.nilable(
                  Increase::Transaction::Source::InboundACHTransfer::Addenda::OrHash
                ),
              amount: Integer,
              originator_company_descriptive_date: T.nilable(String),
              originator_company_discretionary_data: T.nilable(String),
              originator_company_entry_description: String,
              originator_company_id: String,
              originator_company_name: String,
              receiver_id_number: T.nilable(String),
              receiver_name: T.nilable(String),
              trace_number: String,
              transfer_id: String
            ).returns(T.attached_class)
          end
          def self.new(
            # Additional information sent from the originator.
            addenda:,
            # The transfer amount in USD cents.
            amount:,
            # The description of the date of the transfer, usually in the format `YYMMDD`.
            originator_company_descriptive_date:,
            # Data set by the originator.
            originator_company_discretionary_data:,
            # An informational description of the transfer.
            originator_company_entry_description:,
            # An identifier for the originating company. This is generally, but not always, a
            # stable identifier across multiple transfers.
            originator_company_id:,
            # A name set by the originator to identify themselves.
            originator_company_name:,
            # The originator's identifier for the transfer recipient.
            receiver_id_number:,
            # The name of the transfer recipient. This value is informational and not verified
            # by Increase.
            receiver_name:,
            # A 15 digit number recorded in the Nacha file and available to both the
            # originating and receiving bank. Along with the amount, date, and originating
            # routing number, this can be used to identify the ACH transfer at either bank.
            # ACH trace numbers are not unique, but are
            # [used to correlate returns](https://increase.com/documentation/ach-returns#ach-returns).
            trace_number:,
            # The Inbound ACH Transfer's identifier.
            transfer_id:
          )
          end

          sig do
            override.returns(
              {
                addenda:
                  T.nilable(
                    Increase::Transaction::Source::InboundACHTransfer::Addenda
                  ),
                amount: Integer,
                originator_company_descriptive_date: T.nilable(String),
                originator_company_discretionary_data: T.nilable(String),
                originator_company_entry_description: String,
                originator_company_id: String,
                originator_company_name: String,
                receiver_id_number: T.nilable(String),
                receiver_name: T.nilable(String),
                trace_number: String,
                transfer_id: String
              }
            )
          end
          def to_hash
          end

          class Addenda < Increase::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Increase::Transaction::Source::InboundACHTransfer::Addenda,
                  Increase::Internal::AnyHash
                )
              end

            # The type of addendum.
            sig do
              returns(
                Increase::Transaction::Source::InboundACHTransfer::Addenda::Category::TaggedSymbol
              )
            end
            attr_accessor :category

            # Unstructured `payment_related_information` passed through by the originator.
            sig do
              returns(
                T.nilable(
                  Increase::Transaction::Source::InboundACHTransfer::Addenda::Freeform
                )
              )
            end
            attr_reader :freeform

            sig do
              params(
                freeform:
                  T.nilable(
                    Increase::Transaction::Source::InboundACHTransfer::Addenda::Freeform::OrHash
                  )
              ).void
            end
            attr_writer :freeform

            # Additional information sent from the originator.
            sig do
              params(
                category:
                  Increase::Transaction::Source::InboundACHTransfer::Addenda::Category::OrSymbol,
                freeform:
                  T.nilable(
                    Increase::Transaction::Source::InboundACHTransfer::Addenda::Freeform::OrHash
                  )
              ).returns(T.attached_class)
            end
            def self.new(
              # The type of addendum.
              category:,
              # Unstructured `payment_related_information` passed through by the originator.
              freeform:
            )
            end

            sig do
              override.returns(
                {
                  category:
                    Increase::Transaction::Source::InboundACHTransfer::Addenda::Category::TaggedSymbol,
                  freeform:
                    T.nilable(
                      Increase::Transaction::Source::InboundACHTransfer::Addenda::Freeform
                    )
                }
              )
            end
            def to_hash
            end

            # The type of addendum.
            module Category
              extend Increase::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    Increase::Transaction::Source::InboundACHTransfer::Addenda::Category
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              # Unstructured addendum.
              FREEFORM =
                T.let(
                  :freeform,
                  Increase::Transaction::Source::InboundACHTransfer::Addenda::Category::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Increase::Transaction::Source::InboundACHTransfer::Addenda::Category::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end

            class Freeform < Increase::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Increase::Transaction::Source::InboundACHTransfer::Addenda::Freeform,
                    Increase::Internal::AnyHash
                  )
                end

              # Each entry represents an addendum received from the originator.
              sig do
                returns(
                  T::Array[
                    Increase::Transaction::Source::InboundACHTransfer::Addenda::Freeform::Entry
                  ]
                )
              end
              attr_accessor :entries

              # Unstructured `payment_related_information` passed through by the originator.
              sig do
                params(
                  entries:
                    T::Array[
                      Increase::Transaction::Source::InboundACHTransfer::Addenda::Freeform::Entry::OrHash
                    ]
                ).returns(T.attached_class)
              end
              def self.new(
                # Each entry represents an addendum received from the originator.
                entries:
              )
              end

              sig do
                override.returns(
                  {
                    entries:
                      T::Array[
                        Increase::Transaction::Source::InboundACHTransfer::Addenda::Freeform::Entry
                      ]
                  }
                )
              end
              def to_hash
              end

              class Entry < Increase::Internal::Type::BaseModel
                OrHash =
                  T.type_alias do
                    T.any(
                      Increase::Transaction::Source::InboundACHTransfer::Addenda::Freeform::Entry,
                      Increase::Internal::AnyHash
                    )
                  end

                # The payment related information passed in the addendum.
                sig { returns(String) }
                attr_accessor :payment_related_information

                sig do
                  params(payment_related_information: String).returns(
                    T.attached_class
                  )
                end
                def self.new(
                  # The payment related information passed in the addendum.
                  payment_related_information:
                )
                end

                sig do
                  override.returns({ payment_related_information: String })
                end
                def to_hash
                end
              end
            end
          end
        end

        class InboundACHTransferReturnIntention < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::Transaction::Source::InboundACHTransferReturnIntention,
                Increase::Internal::AnyHash
              )
            end

          # The ID of the Inbound ACH Transfer that is being returned.
          sig { returns(String) }
          attr_accessor :inbound_ach_transfer_id

          # An Inbound ACH Transfer Return Intention object. This field will be present in
          # the JSON response if and only if `category` is equal to
          # `inbound_ach_transfer_return_intention`. An Inbound ACH Transfer Return
          # Intention is created when an ACH transfer is initiated at another bank and
          # returned by Increase.
          sig do
            params(inbound_ach_transfer_id: String).returns(T.attached_class)
          end
          def self.new(
            # The ID of the Inbound ACH Transfer that is being returned.
            inbound_ach_transfer_id:
          )
          end

          sig { override.returns({ inbound_ach_transfer_id: String }) }
          def to_hash
          end
        end

        class InboundCheckAdjustment < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::Transaction::Source::InboundCheckAdjustment,
                Increase::Internal::AnyHash
              )
            end

          # The ID of the transaction that was adjusted.
          sig { returns(String) }
          attr_accessor :adjusted_transaction_id

          # The amount of the check adjustment in USD cents. A positive amount is a credit
          # to your account and a negative amount is a debit.
          sig { returns(Integer) }
          attr_accessor :amount

          # The reason for the adjustment.
          sig do
            returns(
              Increase::Transaction::Source::InboundCheckAdjustment::Reason::TaggedSymbol
            )
          end
          attr_accessor :reason

          # An Inbound Check Adjustment object. This field will be present in the JSON
          # response if and only if `category` is equal to `inbound_check_adjustment`. An
          # Inbound Check Adjustment is created when Increase receives an adjustment for a
          # check or return deposited through Check 21.
          sig do
            params(
              adjusted_transaction_id: String,
              amount: Integer,
              reason:
                Increase::Transaction::Source::InboundCheckAdjustment::Reason::OrSymbol
            ).returns(T.attached_class)
          end
          def self.new(
            # The ID of the transaction that was adjusted.
            adjusted_transaction_id:,
            # The amount of the check adjustment in USD cents. A positive amount is a credit
            # to your account and a negative amount is a debit.
            amount:,
            # The reason for the adjustment.
            reason:
          )
          end

          sig do
            override.returns(
              {
                adjusted_transaction_id: String,
                amount: Integer,
                reason:
                  Increase::Transaction::Source::InboundCheckAdjustment::Reason::TaggedSymbol
              }
            )
          end
          def to_hash
          end

          # The reason for the adjustment.
          module Reason
            extend Increase::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Increase::Transaction::Source::InboundCheckAdjustment::Reason
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            # The return was initiated too late and the receiving institution has responded with a Late Return Claim.
            LATE_RETURN =
              T.let(
                :late_return,
                Increase::Transaction::Source::InboundCheckAdjustment::Reason::TaggedSymbol
              )

            # The check was deposited to the wrong payee and the depositing institution has reimbursed the funds with a Wrong Payee Credit.
            WRONG_PAYEE_CREDIT =
              T.let(
                :wrong_payee_credit,
                Increase::Transaction::Source::InboundCheckAdjustment::Reason::TaggedSymbol
              )

            # The check was deposited with a different amount than what was written on the check.
            ADJUSTED_AMOUNT =
              T.let(
                :adjusted_amount,
                Increase::Transaction::Source::InboundCheckAdjustment::Reason::TaggedSymbol
              )

            # The recipient was not able to process the check. This usually happens for e.g., low quality images.
            NON_CONFORMING_ITEM =
              T.let(
                :non_conforming_item,
                Increase::Transaction::Source::InboundCheckAdjustment::Reason::TaggedSymbol
              )

            # The check has already been deposited elsewhere and so this is a duplicate.
            PAID =
              T.let(
                :paid,
                Increase::Transaction::Source::InboundCheckAdjustment::Reason::TaggedSymbol
              )

            # A previous adjustment for the check was applied twice and the duplicate has been reversed.
            DUPLICATE_ENTRY =
              T.let(
                :duplicate_entry,
                Increase::Transaction::Source::InboundCheckAdjustment::Reason::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::Transaction::Source::InboundCheckAdjustment::Reason::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class InboundCheckDepositReturnIntention < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::Transaction::Source::InboundCheckDepositReturnIntention,
                Increase::Internal::AnyHash
              )
            end

          # The identifier of the Checkbook Check object that was deposited.
          sig { returns(T.nilable(String)) }
          attr_accessor :checkbook_check_id

          # The ID of the Inbound Check Deposit that is being returned.
          sig { returns(String) }
          attr_accessor :inbound_check_deposit_id

          # The identifier of the Check Transfer object that was deposited.
          sig { returns(T.nilable(String)) }
          attr_accessor :transfer_id

          # An Inbound Check Deposit Return Intention object. This field will be present in
          # the JSON response if and only if `category` is equal to
          # `inbound_check_deposit_return_intention`. An Inbound Check Deposit Return
          # Intention is created when Increase receives an Inbound Check and the User
          # requests that it be returned.
          sig do
            params(
              checkbook_check_id: T.nilable(String),
              inbound_check_deposit_id: String,
              transfer_id: T.nilable(String)
            ).returns(T.attached_class)
          end
          def self.new(
            # The identifier of the Checkbook Check object that was deposited.
            checkbook_check_id:,
            # The ID of the Inbound Check Deposit that is being returned.
            inbound_check_deposit_id:,
            # The identifier of the Check Transfer object that was deposited.
            transfer_id:
          )
          end

          sig do
            override.returns(
              {
                checkbook_check_id: T.nilable(String),
                inbound_check_deposit_id: String,
                transfer_id: T.nilable(String)
              }
            )
          end
          def to_hash
          end
        end

        class InboundFednowTransferConfirmation < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::Transaction::Source::InboundFednowTransferConfirmation,
                Increase::Internal::AnyHash
              )
            end

          # The identifier of the FedNow Transfer that led to this Transaction.
          sig { returns(String) }
          attr_accessor :transfer_id

          # An Inbound FedNow Transfer Confirmation object. This field will be present in
          # the JSON response if and only if `category` is equal to
          # `inbound_fednow_transfer_confirmation`. An Inbound FedNow Transfer Confirmation
          # is created when a FedNow transfer is initiated at another bank and received by
          # Increase.
          sig { params(transfer_id: String).returns(T.attached_class) }
          def self.new(
            # The identifier of the FedNow Transfer that led to this Transaction.
            transfer_id:
          )
          end

          sig { override.returns({ transfer_id: String }) }
          def to_hash
          end
        end

        class InboundFednowTransferReturnAcknowledgement < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::Transaction::Source::InboundFednowTransferReturnAcknowledgement,
                Increase::Internal::AnyHash
              )
            end

          # The identifier of the Inbound FedNow Transfer that was returned.
          sig { returns(String) }
          attr_accessor :inbound_fednow_transfer_id

          # The reason for the return.
          sig do
            returns(
              Increase::Transaction::Source::InboundFednowTransferReturnAcknowledgement::Reason::TaggedSymbol
            )
          end
          attr_accessor :reason

          # An Inbound FedNow Transfer Return Acknowledgement object. This field will be
          # present in the JSON response if and only if `category` is equal to
          # `inbound_fednow_transfer_return_acknowledgement`. An Inbound FedNow Transfer
          # Return Acknowledgement is created when a return of an Inbound FedNow Transfer
          # has been accepted and settled by the FedNow Service.
          sig do
            params(
              inbound_fednow_transfer_id: String,
              reason:
                Increase::Transaction::Source::InboundFednowTransferReturnAcknowledgement::Reason::OrSymbol
            ).returns(T.attached_class)
          end
          def self.new(
            # The identifier of the Inbound FedNow Transfer that was returned.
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
                  Increase::Transaction::Source::InboundFednowTransferReturnAcknowledgement::Reason::TaggedSymbol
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
                  Increase::Transaction::Source::InboundFednowTransferReturnAcknowledgement::Reason
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            # The inbound FedNow transfer was a duplicate. Corresponds to the FedNow reason code `DUPL`.
            DUPLICATE =
              T.let(
                :duplicate,
                Increase::Transaction::Source::InboundFednowTransferReturnAcknowledgement::Reason::TaggedSymbol
              )

            # The recipient of the inbound FedNow transfer requested the funds be returned to the sender. Corresponds to the FedNow reason code `CUST`.
            CREDITOR_REQUEST =
              T.let(
                :creditor_request,
                Increase::Transaction::Source::InboundFednowTransferReturnAcknowledgement::Reason::TaggedSymbol
              )

            # The inbound FedNow transfer was for the wrong amount. Corresponds to the FedNow reason code `AM09`.
            WRONG_AMOUNT =
              T.let(
                :wrong_amount,
                Increase::Transaction::Source::InboundFednowTransferReturnAcknowledgement::Reason::TaggedSymbol
              )

            # The recipient of the inbound FedNow transfer was not owed the funds. Corresponds to the FedNow reason code `UPAY`.
            UNDUE_PAYMENT =
              T.let(
                :undue_payment,
                Increase::Transaction::Source::InboundFednowTransferReturnAcknowledgement::Reason::TaggedSymbol
              )

            # The inbound FedNow transfer was determined to be fraudulent. Corresponds to the FedNow reason code `FR01`, and reports the fraud to the Federal Reserve and the sending bank.
            FRAUD =
              T.let(
                :fraud,
                Increase::Transaction::Source::InboundFednowTransferReturnAcknowledgement::Reason::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::Transaction::Source::InboundFednowTransferReturnAcknowledgement::Reason::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class InboundRealTimePaymentsTransferConfirmation < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::Transaction::Source::InboundRealTimePaymentsTransferConfirmation,
                Increase::Internal::AnyHash
              )
            end

          # The amount in the minor unit of the transfer's currency. For dollars, for
          # example, this is cents.
          sig { returns(Integer) }
          attr_accessor :amount

          # The name the sender of the transfer specified as the recipient of the transfer.
          sig { returns(String) }
          attr_accessor :creditor_name

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code of the transfer's
          # currency. This will always be "USD" for a Real-Time Payments transfer.
          sig do
            returns(
              Increase::Transaction::Source::InboundRealTimePaymentsTransferConfirmation::Currency::TaggedSymbol
            )
          end
          attr_accessor :currency

          # The account number of the account that sent the transfer.
          sig { returns(String) }
          attr_accessor :debtor_account_number

          # The name provided by the sender of the transfer.
          sig { returns(String) }
          attr_accessor :debtor_name

          # The routing number of the account that sent the transfer.
          sig { returns(String) }
          attr_accessor :debtor_routing_number

          # The Real-Time Payments network identification of the transfer.
          sig { returns(String) }
          attr_accessor :transaction_identification

          # The identifier of the Real-Time Payments Transfer that led to this Transaction.
          sig { returns(String) }
          attr_accessor :transfer_id

          # Additional information included with the transfer.
          sig { returns(T.nilable(String)) }
          attr_accessor :unstructured_remittance_information

          # An Inbound Real-Time Payments Transfer Confirmation object. This field will be
          # present in the JSON response if and only if `category` is equal to
          # `inbound_real_time_payments_transfer_confirmation`. An Inbound Real-Time
          # Payments Transfer Confirmation is created when a Real-Time Payments transfer is
          # initiated at another bank and received by Increase.
          sig do
            params(
              amount: Integer,
              creditor_name: String,
              currency:
                Increase::Transaction::Source::InboundRealTimePaymentsTransferConfirmation::Currency::OrSymbol,
              debtor_account_number: String,
              debtor_name: String,
              debtor_routing_number: String,
              transaction_identification: String,
              transfer_id: String,
              unstructured_remittance_information: T.nilable(String)
            ).returns(T.attached_class)
          end
          def self.new(
            # The amount in the minor unit of the transfer's currency. For dollars, for
            # example, this is cents.
            amount:,
            # The name the sender of the transfer specified as the recipient of the transfer.
            creditor_name:,
            # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code of the transfer's
            # currency. This will always be "USD" for a Real-Time Payments transfer.
            currency:,
            # The account number of the account that sent the transfer.
            debtor_account_number:,
            # The name provided by the sender of the transfer.
            debtor_name:,
            # The routing number of the account that sent the transfer.
            debtor_routing_number:,
            # The Real-Time Payments network identification of the transfer.
            transaction_identification:,
            # The identifier of the Real-Time Payments Transfer that led to this Transaction.
            transfer_id:,
            # Additional information included with the transfer.
            unstructured_remittance_information:
          )
          end

          sig do
            override.returns(
              {
                amount: Integer,
                creditor_name: String,
                currency:
                  Increase::Transaction::Source::InboundRealTimePaymentsTransferConfirmation::Currency::TaggedSymbol,
                debtor_account_number: String,
                debtor_name: String,
                debtor_routing_number: String,
                transaction_identification: String,
                transfer_id: String,
                unstructured_remittance_information: T.nilable(String)
              }
            )
          end
          def to_hash
          end

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code of the transfer's
          # currency. This will always be "USD" for a Real-Time Payments transfer.
          module Currency
            extend Increase::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Increase::Transaction::Source::InboundRealTimePaymentsTransferConfirmation::Currency
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            # US Dollar (USD)
            USD =
              T.let(
                :USD,
                Increase::Transaction::Source::InboundRealTimePaymentsTransferConfirmation::Currency::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::Transaction::Source::InboundRealTimePaymentsTransferConfirmation::Currency::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class InboundWireReversal < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::Transaction::Source::InboundWireReversal,
                Increase::Internal::AnyHash
              )
            end

          # The amount that was reversed in USD cents.
          sig { returns(Integer) }
          attr_accessor :amount

          # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
          # the reversal was created.
          sig { returns(Time) }
          attr_accessor :created_at

          # The debtor's routing number.
          sig { returns(T.nilable(String)) }
          attr_accessor :debtor_routing_number

          # The description on the reversal message from Fedwire, set by the reversing bank.
          sig { returns(String) }
          attr_accessor :description

          # The Fedwire cycle date for the wire reversal. The "Fedwire day" begins at 9:00
          # PM Eastern Time on the evening before the `cycle date`.
          sig { returns(Date) }
          attr_accessor :input_cycle_date

          # The Fedwire transaction identifier.
          sig { returns(String) }
          attr_accessor :input_message_accountability_data

          # The Fedwire sequence number.
          sig { returns(String) }
          attr_accessor :input_sequence_number

          # The Fedwire input source identifier.
          sig { returns(String) }
          attr_accessor :input_source

          # The sending bank's identifier for the reversal.
          sig { returns(T.nilable(String)) }
          attr_accessor :instruction_identification

          # Additional information about the reason for the reversal.
          sig { returns(T.nilable(String)) }
          attr_accessor :return_reason_additional_information

          # A code provided by the sending bank giving a reason for the reversal. The common
          # return reason codes are
          # [documented here](/documentation/wire-reversals#reversal-reason-codes).
          sig { returns(T.nilable(String)) }
          attr_accessor :return_reason_code

          # An Increase-generated description of the `return_reason_code`.
          sig { returns(T.nilable(String)) }
          attr_accessor :return_reason_code_description

          # The ID for the Transaction associated with the transfer reversal.
          sig { returns(String) }
          attr_accessor :transaction_id

          # The ID for the Wire Transfer that is being reversed.
          sig { returns(String) }
          attr_accessor :wire_transfer_id

          # An Inbound Wire Reversal object. This field will be present in the JSON response
          # if and only if `category` is equal to `inbound_wire_reversal`. An Inbound Wire
          # Reversal represents a reversal of a wire transfer that was initiated via
          # Increase. The other bank is sending the money back. This most often happens when
          # the original destination account details were incorrect.
          sig do
            params(
              amount: Integer,
              created_at: Time,
              debtor_routing_number: T.nilable(String),
              description: String,
              input_cycle_date: Date,
              input_message_accountability_data: String,
              input_sequence_number: String,
              input_source: String,
              instruction_identification: T.nilable(String),
              return_reason_additional_information: T.nilable(String),
              return_reason_code: T.nilable(String),
              return_reason_code_description: T.nilable(String),
              transaction_id: String,
              wire_transfer_id: String
            ).returns(T.attached_class)
          end
          def self.new(
            # The amount that was reversed in USD cents.
            amount:,
            # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
            # the reversal was created.
            created_at:,
            # The debtor's routing number.
            debtor_routing_number:,
            # The description on the reversal message from Fedwire, set by the reversing bank.
            description:,
            # The Fedwire cycle date for the wire reversal. The "Fedwire day" begins at 9:00
            # PM Eastern Time on the evening before the `cycle date`.
            input_cycle_date:,
            # The Fedwire transaction identifier.
            input_message_accountability_data:,
            # The Fedwire sequence number.
            input_sequence_number:,
            # The Fedwire input source identifier.
            input_source:,
            # The sending bank's identifier for the reversal.
            instruction_identification:,
            # Additional information about the reason for the reversal.
            return_reason_additional_information:,
            # A code provided by the sending bank giving a reason for the reversal. The common
            # return reason codes are
            # [documented here](/documentation/wire-reversals#reversal-reason-codes).
            return_reason_code:,
            # An Increase-generated description of the `return_reason_code`.
            return_reason_code_description:,
            # The ID for the Transaction associated with the transfer reversal.
            transaction_id:,
            # The ID for the Wire Transfer that is being reversed.
            wire_transfer_id:
          )
          end

          sig do
            override.returns(
              {
                amount: Integer,
                created_at: Time,
                debtor_routing_number: T.nilable(String),
                description: String,
                input_cycle_date: Date,
                input_message_accountability_data: String,
                input_sequence_number: String,
                input_source: String,
                instruction_identification: T.nilable(String),
                return_reason_additional_information: T.nilable(String),
                return_reason_code: T.nilable(String),
                return_reason_code_description: T.nilable(String),
                transaction_id: String,
                wire_transfer_id: String
              }
            )
          end
          def to_hash
          end
        end

        class InboundWireTransfer < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::Transaction::Source::InboundWireTransfer,
                Increase::Internal::AnyHash
              )
            end

          # The amount in USD cents.
          sig { returns(Integer) }
          attr_accessor :amount

          # A free-form address field set by the sender.
          sig { returns(T.nilable(String)) }
          attr_accessor :creditor_address_line1

          # A free-form address field set by the sender.
          sig { returns(T.nilable(String)) }
          attr_accessor :creditor_address_line2

          # A free-form address field set by the sender.
          sig { returns(T.nilable(String)) }
          attr_accessor :creditor_address_line3

          # A name set by the sender.
          sig { returns(T.nilable(String)) }
          attr_accessor :creditor_name

          # A free-form address field set by the sender.
          sig { returns(T.nilable(String)) }
          attr_accessor :debtor_address_line1

          # A free-form address field set by the sender.
          sig { returns(T.nilable(String)) }
          attr_accessor :debtor_address_line2

          # A free-form address field set by the sender.
          sig { returns(T.nilable(String)) }
          attr_accessor :debtor_address_line3

          # A name set by the sender.
          sig { returns(T.nilable(String)) }
          attr_accessor :debtor_name

          # An Increase-constructed description of the transfer.
          sig { returns(String) }
          attr_accessor :description

          # A free-form reference string set by the sender, to help identify the transfer.
          sig { returns(T.nilable(String)) }
          attr_accessor :end_to_end_identification

          # A unique identifier available to the originating and receiving banks, commonly
          # abbreviated as IMAD. It is created when the wire is submitted to the Fedwire
          # service and is helpful when debugging wires with the originating bank.
          sig { returns(T.nilable(String)) }
          attr_accessor :input_message_accountability_data

          # The American Bankers' Association (ABA) routing number of the bank that sent the
          # wire.
          sig { returns(T.nilable(String)) }
          attr_accessor :instructing_agent_routing_number

          # A free-form instruction for the receiving bank set by the sender.
          sig { returns(T.nilable(String)) }
          attr_accessor :instruction_for_creditor_agent

          # The sending bank's identifier for the wire transfer.
          sig { returns(T.nilable(String)) }
          attr_accessor :instruction_identification

          # The reason for the wire transfer, as set by the sender.
          sig { returns(T.nilable(String)) }
          attr_accessor :purpose

          # The ID of the Inbound Wire Transfer object that resulted in this Transaction.
          sig { returns(String) }
          attr_accessor :transfer_id

          # The Unique End-to-end Transaction Reference
          # ([UETR](https://www.swift.com/payments/what-unique-end-end-transaction-reference-uetr))
          # of the transfer.
          sig { returns(T.nilable(String)) }
          attr_accessor :unique_end_to_end_transaction_reference

          # A free-form message set by the sender.
          sig { returns(T.nilable(String)) }
          attr_accessor :unstructured_remittance_information

          # An Inbound Wire Transfer Intention object. This field will be present in the
          # JSON response if and only if `category` is equal to `inbound_wire_transfer`. An
          # Inbound Wire Transfer Intention is created when a wire transfer is initiated at
          # another bank and received by Increase.
          sig do
            params(
              amount: Integer,
              creditor_address_line1: T.nilable(String),
              creditor_address_line2: T.nilable(String),
              creditor_address_line3: T.nilable(String),
              creditor_name: T.nilable(String),
              debtor_address_line1: T.nilable(String),
              debtor_address_line2: T.nilable(String),
              debtor_address_line3: T.nilable(String),
              debtor_name: T.nilable(String),
              description: String,
              end_to_end_identification: T.nilable(String),
              input_message_accountability_data: T.nilable(String),
              instructing_agent_routing_number: T.nilable(String),
              instruction_for_creditor_agent: T.nilable(String),
              instruction_identification: T.nilable(String),
              purpose: T.nilable(String),
              transfer_id: String,
              unique_end_to_end_transaction_reference: T.nilable(String),
              unstructured_remittance_information: T.nilable(String)
            ).returns(T.attached_class)
          end
          def self.new(
            # The amount in USD cents.
            amount:,
            # A free-form address field set by the sender.
            creditor_address_line1:,
            # A free-form address field set by the sender.
            creditor_address_line2:,
            # A free-form address field set by the sender.
            creditor_address_line3:,
            # A name set by the sender.
            creditor_name:,
            # A free-form address field set by the sender.
            debtor_address_line1:,
            # A free-form address field set by the sender.
            debtor_address_line2:,
            # A free-form address field set by the sender.
            debtor_address_line3:,
            # A name set by the sender.
            debtor_name:,
            # An Increase-constructed description of the transfer.
            description:,
            # A free-form reference string set by the sender, to help identify the transfer.
            end_to_end_identification:,
            # A unique identifier available to the originating and receiving banks, commonly
            # abbreviated as IMAD. It is created when the wire is submitted to the Fedwire
            # service and is helpful when debugging wires with the originating bank.
            input_message_accountability_data:,
            # The American Bankers' Association (ABA) routing number of the bank that sent the
            # wire.
            instructing_agent_routing_number:,
            # A free-form instruction for the receiving bank set by the sender.
            instruction_for_creditor_agent:,
            # The sending bank's identifier for the wire transfer.
            instruction_identification:,
            # The reason for the wire transfer, as set by the sender.
            purpose:,
            # The ID of the Inbound Wire Transfer object that resulted in this Transaction.
            transfer_id:,
            # The Unique End-to-end Transaction Reference
            # ([UETR](https://www.swift.com/payments/what-unique-end-end-transaction-reference-uetr))
            # of the transfer.
            unique_end_to_end_transaction_reference:,
            # A free-form message set by the sender.
            unstructured_remittance_information:
          )
          end

          sig do
            override.returns(
              {
                amount: Integer,
                creditor_address_line1: T.nilable(String),
                creditor_address_line2: T.nilable(String),
                creditor_address_line3: T.nilable(String),
                creditor_name: T.nilable(String),
                debtor_address_line1: T.nilable(String),
                debtor_address_line2: T.nilable(String),
                debtor_address_line3: T.nilable(String),
                debtor_name: T.nilable(String),
                description: String,
                end_to_end_identification: T.nilable(String),
                input_message_accountability_data: T.nilable(String),
                instructing_agent_routing_number: T.nilable(String),
                instruction_for_creditor_agent: T.nilable(String),
                instruction_identification: T.nilable(String),
                purpose: T.nilable(String),
                transfer_id: String,
                unique_end_to_end_transaction_reference: T.nilable(String),
                unstructured_remittance_information: T.nilable(String)
              }
            )
          end
          def to_hash
          end
        end

        class InboundWireTransferReversal < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::Transaction::Source::InboundWireTransferReversal,
                Increase::Internal::AnyHash
              )
            end

          # The ID of the Inbound Wire Transfer that is being reversed.
          sig { returns(String) }
          attr_accessor :inbound_wire_transfer_id

          # An Inbound Wire Transfer Reversal Intention object. This field will be present
          # in the JSON response if and only if `category` is equal to
          # `inbound_wire_transfer_reversal`. An Inbound Wire Transfer Reversal Intention is
          # created when Increase has received a wire and the User requests that it be
          # reversed.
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

        class InterestPayment < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::Transaction::Source::InterestPayment,
                Increase::Internal::AnyHash
              )
            end

          # The account on which the interest was accrued.
          sig { returns(String) }
          attr_accessor :accrued_on_account_id

          # The amount in the minor unit of the transaction's currency. For dollars, for
          # example, this is cents.
          sig { returns(Integer) }
          attr_accessor :amount

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the transaction
          # currency.
          sig do
            returns(
              Increase::Transaction::Source::InterestPayment::Currency::TaggedSymbol
            )
          end
          attr_accessor :currency

          # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) time of the end of the
          # period this payment covers. This is the last second of the month, 23:59:59 UTC,
          # and the period includes it.
          sig { returns(Time) }
          attr_accessor :period_end

          # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) time of the start of the
          # period this payment covers. Periods are calendar months in UTC, so this is
          # midnight UTC on the first of the month.
          sig { returns(Time) }
          attr_accessor :period_start

          # An Interest Payment object. This field will be present in the JSON response if
          # and only if `category` is equal to `interest_payment`. An Interest Payment
          # represents a payment of interest on an account. Interest is usually paid
          # monthly.
          sig do
            params(
              accrued_on_account_id: String,
              amount: Integer,
              currency:
                Increase::Transaction::Source::InterestPayment::Currency::OrSymbol,
              period_end: Time,
              period_start: Time
            ).returns(T.attached_class)
          end
          def self.new(
            # The account on which the interest was accrued.
            accrued_on_account_id:,
            # The amount in the minor unit of the transaction's currency. For dollars, for
            # example, this is cents.
            amount:,
            # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the transaction
            # currency.
            currency:,
            # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) time of the end of the
            # period this payment covers. This is the last second of the month, 23:59:59 UTC,
            # and the period includes it.
            period_end:,
            # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) time of the start of the
            # period this payment covers. Periods are calendar months in UTC, so this is
            # midnight UTC on the first of the month.
            period_start:
          )
          end

          sig do
            override.returns(
              {
                accrued_on_account_id: String,
                amount: Integer,
                currency:
                  Increase::Transaction::Source::InterestPayment::Currency::TaggedSymbol,
                period_end: Time,
                period_start: Time
              }
            )
          end
          def to_hash
          end

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the transaction
          # currency.
          module Currency
            extend Increase::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Increase::Transaction::Source::InterestPayment::Currency
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            # US Dollar (USD)
            USD =
              T.let(
                :USD,
                Increase::Transaction::Source::InterestPayment::Currency::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::Transaction::Source::InterestPayment::Currency::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class InternalSource < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::Transaction::Source::InternalSource,
                Increase::Internal::AnyHash
              )
            end

          # The amount in the minor unit of the transaction's currency. For dollars, for
          # example, this is cents.
          sig { returns(Integer) }
          attr_accessor :amount

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the transaction
          # currency.
          sig do
            returns(
              Increase::Transaction::Source::InternalSource::Currency::TaggedSymbol
            )
          end
          attr_accessor :currency

          # An Internal Source is a transaction between you and Increase. This describes the
          # reason for the transaction.
          sig do
            returns(
              Increase::Transaction::Source::InternalSource::Reason::TaggedSymbol
            )
          end
          attr_accessor :reason

          # An Internal Source object. This field will be present in the JSON response if
          # and only if `category` is equal to `internal_source`. A transaction between the
          # user and Increase. See the `reason` attribute for more information.
          sig do
            params(
              amount: Integer,
              currency:
                Increase::Transaction::Source::InternalSource::Currency::OrSymbol,
              reason:
                Increase::Transaction::Source::InternalSource::Reason::OrSymbol
            ).returns(T.attached_class)
          end
          def self.new(
            # The amount in the minor unit of the transaction's currency. For dollars, for
            # example, this is cents.
            amount:,
            # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the transaction
            # currency.
            currency:,
            # An Internal Source is a transaction between you and Increase. This describes the
            # reason for the transaction.
            reason:
          )
          end

          sig do
            override.returns(
              {
                amount: Integer,
                currency:
                  Increase::Transaction::Source::InternalSource::Currency::TaggedSymbol,
                reason:
                  Increase::Transaction::Source::InternalSource::Reason::TaggedSymbol
              }
            )
          end
          def to_hash
          end

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the transaction
          # currency.
          module Currency
            extend Increase::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Increase::Transaction::Source::InternalSource::Currency
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            # US Dollar (USD)
            USD =
              T.let(
                :USD,
                Increase::Transaction::Source::InternalSource::Currency::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::Transaction::Source::InternalSource::Currency::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          # An Internal Source is a transaction between you and Increase. This describes the
          # reason for the transaction.
          module Reason
            extend Increase::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Increase::Transaction::Source::InternalSource::Reason
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            # Account closure
            ACCOUNT_CLOSURE =
              T.let(
                :account_closure,
                Increase::Transaction::Source::InternalSource::Reason::TaggedSymbol
              )

            # Account revenue payment distribution
            ACCOUNT_REVENUE_PAYMENT_DISTRIBUTION =
              T.let(
                :account_revenue_payment_distribution,
                Increase::Transaction::Source::InternalSource::Reason::TaggedSymbol
              )

            # Bank-drawn check
            BANK_DRAWN_CHECK =
              T.let(
                :bank_drawn_check,
                Increase::Transaction::Source::InternalSource::Reason::TaggedSymbol
              )

            # Bank-drawn check credit
            BANK_DRAWN_CHECK_CREDIT =
              T.let(
                :bank_drawn_check_credit,
                Increase::Transaction::Source::InternalSource::Reason::TaggedSymbol
              )

            # Bank migration
            BANK_MIGRATION =
              T.let(
                :bank_migration,
                Increase::Transaction::Source::InternalSource::Reason::TaggedSymbol
              )

            # Check adjustment
            CHECK_ADJUSTMENT =
              T.let(
                :check_adjustment,
                Increase::Transaction::Source::InternalSource::Reason::TaggedSymbol
              )

            # Collection payment
            COLLECTION_PAYMENT =
              T.let(
                :collection_payment,
                Increase::Transaction::Source::InternalSource::Reason::TaggedSymbol
              )

            # Collection receivable
            COLLECTION_RECEIVABLE =
              T.let(
                :collection_receivable,
                Increase::Transaction::Source::InternalSource::Reason::TaggedSymbol
              )

            # Dishonored ACH return
            DISHONORED_ACH_RETURN =
              T.let(
                :dishonored_ach_return,
                Increase::Transaction::Source::InternalSource::Reason::TaggedSymbol
              )

            # Empyreal adjustment
            EMPYREAL_ADJUSTMENT =
              T.let(
                :empyreal_adjustment,
                Increase::Transaction::Source::InternalSource::Reason::TaggedSymbol
              )

            # Error
            ERROR =
              T.let(
                :error,
                Increase::Transaction::Source::InternalSource::Reason::TaggedSymbol
              )

            # Error correction
            ERROR_CORRECTION =
              T.let(
                :error_correction,
                Increase::Transaction::Source::InternalSource::Reason::TaggedSymbol
              )

            # Fees
            FEES =
              T.let(
                :fees,
                Increase::Transaction::Source::InternalSource::Reason::TaggedSymbol
              )

            # General ledger transfer
            GENERAL_LEDGER_TRANSFER =
              T.let(
                :general_ledger_transfer,
                Increase::Transaction::Source::InternalSource::Reason::TaggedSymbol
              )

            # Interest
            INTEREST =
              T.let(
                :interest,
                Increase::Transaction::Source::InternalSource::Reason::TaggedSymbol
              )

            # Negative balance forgiveness
            NEGATIVE_BALANCE_FORGIVENESS =
              T.let(
                :negative_balance_forgiveness,
                Increase::Transaction::Source::InternalSource::Reason::TaggedSymbol
              )

            # Sample funds
            SAMPLE_FUNDS =
              T.let(
                :sample_funds,
                Increase::Transaction::Source::InternalSource::Reason::TaggedSymbol
              )

            # Sample funds return
            SAMPLE_FUNDS_RETURN =
              T.let(
                :sample_funds_return,
                Increase::Transaction::Source::InternalSource::Reason::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::Transaction::Source::InternalSource::Reason::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class LoanDistribution < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::Transaction::Source::LoanDistribution,
                Increase::Internal::AnyHash
              )
            end

          # The Loan Distribution identifier.
          sig { returns(String) }
          attr_accessor :id

          # The amount of the distribution in the minor unit of the currency. For dollars,
          # this is cents.
          sig { returns(Integer) }
          attr_accessor :amount

          # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
          # the Loan Distribution was created.
          sig { returns(Time) }
          attr_accessor :created_at

          # The identifier of the Account the funds were distributed to.
          sig { returns(String) }
          attr_accessor :destination_account_id

          # The identifier of the loan Account the distribution relates to.
          sig { returns(String) }
          attr_accessor :loan_account_id

          # The identifier of the Transaction created on the destination Account.
          sig { returns(T.nilable(String)) }
          attr_accessor :transaction_id

          # A constant representing the object's type. For this resource it will always be
          # `loan_distribution`.
          sig do
            returns(
              Increase::Transaction::Source::LoanDistribution::Type::TaggedSymbol
            )
          end
          attr_accessor :type

          # A Loan Distribution object. This field will be present in the JSON response if
          # and only if `category` is equal to `loan_distribution`. A Loan Distribution
          # returns collected funds on purchased receivables to the owner of those
          # receivables.
          sig do
            params(
              id: String,
              amount: Integer,
              created_at: Time,
              destination_account_id: String,
              loan_account_id: String,
              transaction_id: T.nilable(String),
              type:
                Increase::Transaction::Source::LoanDistribution::Type::OrSymbol
            ).returns(T.attached_class)
          end
          def self.new(
            # The Loan Distribution identifier.
            id:,
            # The amount of the distribution in the minor unit of the currency. For dollars,
            # this is cents.
            amount:,
            # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
            # the Loan Distribution was created.
            created_at:,
            # The identifier of the Account the funds were distributed to.
            destination_account_id:,
            # The identifier of the loan Account the distribution relates to.
            loan_account_id:,
            # The identifier of the Transaction created on the destination Account.
            transaction_id:,
            # A constant representing the object's type. For this resource it will always be
            # `loan_distribution`.
            type:
          )
          end

          sig do
            override.returns(
              {
                id: String,
                amount: Integer,
                created_at: Time,
                destination_account_id: String,
                loan_account_id: String,
                transaction_id: T.nilable(String),
                type:
                  Increase::Transaction::Source::LoanDistribution::Type::TaggedSymbol
              }
            )
          end
          def to_hash
          end

          # A constant representing the object's type. For this resource it will always be
          # `loan_distribution`.
          module Type
            extend Increase::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Increase::Transaction::Source::LoanDistribution::Type
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            LOAN_DISTRIBUTION =
              T.let(
                :loan_distribution,
                Increase::Transaction::Source::LoanDistribution::Type::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::Transaction::Source::LoanDistribution::Type::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class LoanPurchase < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::Transaction::Source::LoanPurchase,
                Increase::Internal::AnyHash
              )
            end

          # The identifier of the Loan Purchase Offer that was purchased.
          sig { returns(String) }
          attr_accessor :loan_purchase_offer_id

          # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
          # the Loan Purchase Offer was purchased.
          sig { returns(Time) }
          attr_accessor :purchased_at

          # The identifier of the Account that funded the purchase.
          sig { returns(String) }
          attr_accessor :source_account_id

          # The identifier of the Transaction created on the source Account.
          sig { returns(String) }
          attr_accessor :transaction_id

          # A Loan Purchase Offer Purchase object. This field will be present in the JSON
          # response if and only if `category` is equal to `loan_purchase`. A Loan Purchase
          # Offer Purchase is created when a Loan Purchase Offer is purchased. Increase
          # moves the funds out of the source Account.
          sig do
            params(
              loan_purchase_offer_id: String,
              purchased_at: Time,
              source_account_id: String,
              transaction_id: String
            ).returns(T.attached_class)
          end
          def self.new(
            # The identifier of the Loan Purchase Offer that was purchased.
            loan_purchase_offer_id:,
            # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
            # the Loan Purchase Offer was purchased.
            purchased_at:,
            # The identifier of the Account that funded the purchase.
            source_account_id:,
            # The identifier of the Transaction created on the source Account.
            transaction_id:
          )
          end

          sig do
            override.returns(
              {
                loan_purchase_offer_id: String,
                purchased_at: Time,
                source_account_id: String,
                transaction_id: String
              }
            )
          end
          def to_hash
          end
        end

        class Other < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::Transaction::Source::Other,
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

        class RealTimePaymentsTransferAcknowledgement < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::Transaction::Source::RealTimePaymentsTransferAcknowledgement,
                Increase::Internal::AnyHash
              )
            end

          # The destination account number.
          sig { returns(String) }
          attr_accessor :account_number

          # The transfer amount in USD cents.
          sig { returns(Integer) }
          attr_accessor :amount

          # The American Bankers' Association (ABA) Routing Transit Number (RTN).
          sig { returns(String) }
          attr_accessor :routing_number

          # The identifier of the Real-Time Payments Transfer that led to this Transaction.
          sig { returns(String) }
          attr_accessor :transfer_id

          # Unstructured information that will show on the recipient's bank statement.
          sig { returns(String) }
          attr_accessor :unstructured_remittance_information

          # A Real-Time Payments Transfer Acknowledgement object. This field will be present
          # in the JSON response if and only if `category` is equal to
          # `real_time_payments_transfer_acknowledgement`. A Real-Time Payments Transfer
          # Acknowledgement is created when a Real-Time Payments Transfer sent from Increase
          # is acknowledged by the receiving bank.
          sig do
            params(
              account_number: String,
              amount: Integer,
              routing_number: String,
              transfer_id: String,
              unstructured_remittance_information: String
            ).returns(T.attached_class)
          end
          def self.new(
            # The destination account number.
            account_number:,
            # The transfer amount in USD cents.
            amount:,
            # The American Bankers' Association (ABA) Routing Transit Number (RTN).
            routing_number:,
            # The identifier of the Real-Time Payments Transfer that led to this Transaction.
            transfer_id:,
            # Unstructured information that will show on the recipient's bank statement.
            unstructured_remittance_information:
          )
          end

          sig do
            override.returns(
              {
                account_number: String,
                amount: Integer,
                routing_number: String,
                transfer_id: String,
                unstructured_remittance_information: String
              }
            )
          end
          def to_hash
          end
        end

        class SampleFunds < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::Transaction::Source::SampleFunds,
                Increase::Internal::AnyHash
              )
            end

          # Where the sample funds came from.
          sig { returns(String) }
          attr_accessor :originator

          # A Sample Funds object. This field will be present in the JSON response if and
          # only if `category` is equal to `sample_funds`. Sample funds for testing
          # purposes.
          sig { params(originator: String).returns(T.attached_class) }
          def self.new(
            # Where the sample funds came from.
            originator:
          )
          end

          sig { override.returns({ originator: String }) }
          def to_hash
          end
        end

        class SepaInstantTransferAcceptance < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::Transaction::Source::SepaInstantTransferAcceptance,
                Increase::Internal::AnyHash
              )
            end

          # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
          # the recipient's bank accepted the transfer.
          sig { returns(Time) }
          attr_accessor :accepted_at

          # The transfer amount in USD cents.
          sig { returns(Integer) }
          attr_accessor :settlement_amount

          # A SEPA Instant Transfer Acceptance object. This field will be present in the
          # JSON response if and only if `category` is equal to
          # `sepa_instant_transfer_acceptance`. A SEPA Instant Transfer Acceptance is
          # created when a SEPA Instant Transfer sent from Increase is accepted by the
          # recipient's bank.
          sig do
            params(accepted_at: Time, settlement_amount: Integer).returns(
              T.attached_class
            )
          end
          def self.new(
            # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
            # the recipient's bank accepted the transfer.
            accepted_at:,
            # The transfer amount in USD cents.
            settlement_amount:
          )
          end

          sig do
            override.returns({ accepted_at: Time, settlement_amount: Integer })
          end
          def to_hash
          end
        end

        class SwiftTransferIntention < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::Transaction::Source::SwiftTransferIntention,
                Increase::Internal::AnyHash
              )
            end

          # The identifier of the Swift Transfer that led to this Transaction.
          sig { returns(String) }
          attr_accessor :transfer_id

          # A Swift Transfer Intention object. This field will be present in the JSON
          # response if and only if `category` is equal to `swift_transfer_intention`. A
          # Swift Transfer initiated via Increase.
          sig { params(transfer_id: String).returns(T.attached_class) }
          def self.new(
            # The identifier of the Swift Transfer that led to this Transaction.
            transfer_id:
          )
          end

          sig { override.returns({ transfer_id: String }) }
          def to_hash
          end
        end

        class SwiftTransferReturn < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::Transaction::Source::SwiftTransferReturn,
                Increase::Internal::AnyHash
              )
            end

          # The identifier of the Swift Transfer that led to this Transaction.
          sig { returns(String) }
          attr_accessor :transfer_id

          # A Swift Transfer Return object. This field will be present in the JSON response
          # if and only if `category` is equal to `swift_transfer_return`. A Swift Transfer
          # Return is created when a Swift Transfer is returned by the receiving bank.
          sig { params(transfer_id: String).returns(T.attached_class) }
          def self.new(
            # The identifier of the Swift Transfer that led to this Transaction.
            transfer_id:
          )
          end

          sig { override.returns({ transfer_id: String }) }
          def to_hash
          end
        end

        class UkFasterPaymentSystemTransferAcceptance < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::Transaction::Source::UkFasterPaymentSystemTransferAcceptance,
                Increase::Internal::AnyHash
              )
            end

          # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
          # the recipient's bank accepted the transfer.
          sig { returns(Time) }
          attr_accessor :accepted_at

          # The transfer amount in USD cents.
          sig { returns(Integer) }
          attr_accessor :settlement_amount

          # An UK Faster Payment System Transfer Acceptance object. This field will be
          # present in the JSON response if and only if `category` is equal to
          # `uk_faster_payment_system_transfer_acceptance`. A UK Faster Payment System
          # Transfer Acceptance is created when a UK Faster Payment System Transfer sent
          # from Increase is accepted by the recipient's bank.
          sig do
            params(accepted_at: Time, settlement_amount: Integer).returns(
              T.attached_class
            )
          end
          def self.new(
            # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
            # the recipient's bank accepted the transfer.
            accepted_at:,
            # The transfer amount in USD cents.
            settlement_amount:
          )
          end

          sig do
            override.returns({ accepted_at: Time, settlement_amount: Integer })
          end
          def to_hash
          end
        end

        class UkFasterPaymentSystemTransferReturn < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::Transaction::Source::UkFasterPaymentSystemTransferReturn,
                Increase::Internal::AnyHash
              )
            end

          # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
          # the recipient's bank returned the transfer.
          sig { returns(Time) }
          attr_accessor :returned_at

          # The returned amount in USD cents.
          sig { returns(Integer) }
          attr_accessor :settlement_amount

          # An UK Faster Payment System Transfer Return object. This field will be present
          # in the JSON response if and only if `category` is equal to
          # `uk_faster_payment_system_transfer_return`. A UK Faster Payment System Transfer
          # Return is created when a UK Faster Payment System Transfer sent from Increase is
          # returned by the recipient's bank after it was accepted.
          sig do
            params(returned_at: Time, settlement_amount: Integer).returns(
              T.attached_class
            )
          end
          def self.new(
            # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
            # the recipient's bank returned the transfer.
            returned_at:,
            # The returned amount in USD cents.
            settlement_amount:
          )
          end

          sig do
            override.returns({ returned_at: Time, settlement_amount: Integer })
          end
          def to_hash
          end
        end

        class WireTransferIntention < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::Transaction::Source::WireTransferIntention,
                Increase::Internal::AnyHash
              )
            end

          # The destination account number.
          sig { returns(String) }
          attr_accessor :account_number

          # The transfer amount in USD cents.
          sig { returns(Integer) }
          attr_accessor :amount

          # The message that will show on the recipient's bank statement.
          sig { returns(String) }
          attr_accessor :message_to_recipient

          # The American Bankers' Association (ABA) Routing Transit Number (RTN).
          sig { returns(String) }
          attr_accessor :routing_number

          # The identifier of the Wire Transfer that led to this Transaction.
          sig { returns(String) }
          attr_accessor :transfer_id

          # A Wire Transfer Intention object. This field will be present in the JSON
          # response if and only if `category` is equal to `wire_transfer_intention`. A Wire
          # Transfer initiated via Increase and sent to a different bank.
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
            # The destination account number.
            account_number:,
            # The transfer amount in USD cents.
            amount:,
            # The message that will show on the recipient's bank statement.
            message_to_recipient:,
            # The American Bankers' Association (ABA) Routing Transit Number (RTN).
            routing_number:,
            # The identifier of the Wire Transfer that led to this Transaction.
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

      # A constant representing the object's type. For this resource it will always be
      # `transaction`.
      module Type
        extend Increase::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias { T.all(Symbol, Increase::Transaction::Type) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        TRANSACTION =
          T.let(:transaction, Increase::Transaction::Type::TaggedSymbol)

        sig do
          override.returns(T::Array[Increase::Transaction::Type::TaggedSymbol])
        end
        def self.values
        end
      end
    end
  end
end
