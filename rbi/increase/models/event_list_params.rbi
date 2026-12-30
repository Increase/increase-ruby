# typed: strong

module Increase
  module Models
    class EventListParams < Increase::Internal::Type::BaseModel
      extend Increase::Internal::Type::RequestParameters::Converter
      include Increase::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(Increase::EventListParams, Increase::Internal::AnyHash)
        end

      # Filter Events to those belonging to the object with the provided identifier.
      sig { returns(T.nilable(String)) }
      attr_reader :associated_object_id

      sig { params(associated_object_id: String).void }
      attr_writer :associated_object_id

      sig { returns(T.nilable(Increase::EventListParams::Category)) }
      attr_reader :category

      sig { params(category: Increase::EventListParams::Category::OrHash).void }
      attr_writer :category

      sig { returns(T.nilable(Increase::EventListParams::CreatedAt)) }
      attr_reader :created_at

      sig do
        params(created_at: Increase::EventListParams::CreatedAt::OrHash).void
      end
      attr_writer :created_at

      # Return the page of entries after this one.
      sig { returns(T.nilable(String)) }
      attr_reader :cursor

      sig { params(cursor: String).void }
      attr_writer :cursor

      # Limit the size of the list that is returned. The default is 100 objects and the
      # maximum is 1,000.
      #
      # Defaults to `100`.
      sig { returns(T.nilable(Integer)) }
      attr_reader :limit

      sig { params(limit: Integer).void }
      attr_writer :limit

      sig { returns(T.nilable(Increase::EventListParams::OrderBy)) }
      attr_reader :order_by

      sig { params(order_by: Increase::EventListParams::OrderBy::OrHash).void }
      attr_writer :order_by

      sig do
        params(
          associated_object_id: String,
          category: Increase::EventListParams::Category::OrHash,
          created_at: Increase::EventListParams::CreatedAt::OrHash,
          cursor: String,
          limit: Integer,
          order_by: Increase::EventListParams::OrderBy::OrHash,
          request_options: Increase::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # Filter Events to those belonging to the object with the provided identifier.
        associated_object_id: nil,
        category: nil,
        created_at: nil,
        # Return the page of entries after this one.
        cursor: nil,
        # Limit the size of the list that is returned. The default is 100 objects and the
        # maximum is 1,000.
        #
        # Defaults to `100`.
        limit: nil,
        order_by: nil,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            associated_object_id: String,
            category: Increase::EventListParams::Category,
            created_at: Increase::EventListParams::CreatedAt,
            cursor: String,
            limit: Integer,
            order_by: Increase::EventListParams::OrderBy,
            request_options: Increase::RequestOptions
          }
        )
      end
      def to_hash
      end

      class Category < Increase::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Increase::EventListParams::Category,
              Increase::Internal::AnyHash
            )
          end

        # Filter Events for those with the specified category or categories. For GET
        # requests, this should be encoded as a comma-delimited string, such as
        # `?in=one,two,three`.
        sig do
          returns(
            T.nilable(
              T::Array[Increase::EventListParams::Category::In::OrSymbol]
            )
          )
        end
        attr_reader :in_

        sig do
          params(
            in_: T::Array[Increase::EventListParams::Category::In::OrSymbol]
          ).void
        end
        attr_writer :in_

        sig do
          params(
            in_: T::Array[Increase::EventListParams::Category::In::OrSymbol]
          ).returns(T.attached_class)
        end
        def self.new(
          # Filter Events for those with the specified category or categories. For GET
          # requests, this should be encoded as a comma-delimited string, such as
          # `?in=one,two,three`.
          in_: nil
        )
        end

        sig do
          override.returns(
            { in_: T::Array[Increase::EventListParams::Category::In::OrSymbol] }
          )
        end
        def to_hash
        end

        module In
          extend Increase::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, Increase::EventListParams::Category::In)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          # Occurs whenever an Account is created.
          ACCOUNT_CREATED =
            T.let(
              :"account.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever an Account is updated.
          ACCOUNT_UPDATED =
            T.let(
              :"account.updated",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever an Account Number is created.
          ACCOUNT_NUMBER_CREATED =
            T.let(
              :"account_number.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever an Account Number is updated.
          ACCOUNT_NUMBER_UPDATED =
            T.let(
              :"account_number.updated",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever an Account Statement is created.
          ACCOUNT_STATEMENT_CREATED =
            T.let(
              :"account_statement.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever an Account Transfer is created.
          ACCOUNT_TRANSFER_CREATED =
            T.let(
              :"account_transfer.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever an Account Transfer is updated.
          ACCOUNT_TRANSFER_UPDATED =
            T.let(
              :"account_transfer.updated",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever an ACH Prenotification is created.
          ACH_PRENOTIFICATION_CREATED =
            T.let(
              :"ach_prenotification.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever an ACH Prenotification is updated.
          ACH_PRENOTIFICATION_UPDATED =
            T.let(
              :"ach_prenotification.updated",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever an ACH Transfer is created.
          ACH_TRANSFER_CREATED =
            T.let(
              :"ach_transfer.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever an ACH Transfer is updated.
          ACH_TRANSFER_UPDATED =
            T.let(
              :"ach_transfer.updated",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Blockchain Address is created.
          BLOCKCHAIN_ADDRESS_CREATED =
            T.let(
              :"blockchain_address.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Blockchain Address is updated.
          BLOCKCHAIN_ADDRESS_UPDATED =
            T.let(
              :"blockchain_address.updated",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Blockchain Off-Ramp Transfer is created.
          BLOCKCHAIN_OFFRAMP_TRANSFER_CREATED =
            T.let(
              :"blockchain_offramp_transfer.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Blockchain Off-Ramp Transfer is updated.
          BLOCKCHAIN_OFFRAMP_TRANSFER_UPDATED =
            T.let(
              :"blockchain_offramp_transfer.updated",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Blockchain On-Ramp Transfer is created.
          BLOCKCHAIN_ONRAMP_TRANSFER_CREATED =
            T.let(
              :"blockchain_onramp_transfer.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Blockchain On-Ramp Transfer is updated.
          BLOCKCHAIN_ONRAMP_TRANSFER_UPDATED =
            T.let(
              :"blockchain_onramp_transfer.updated",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Bookkeeping Account is created.
          BOOKKEEPING_ACCOUNT_CREATED =
            T.let(
              :"bookkeeping_account.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Bookkeeping Account is updated.
          BOOKKEEPING_ACCOUNT_UPDATED =
            T.let(
              :"bookkeeping_account.updated",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Bookkeeping Entry Set is created.
          BOOKKEEPING_ENTRY_SET_UPDATED =
            T.let(
              :"bookkeeping_entry_set.updated",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Card is created.
          CARD_CREATED =
            T.let(
              :"card.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Card is updated.
          CARD_UPDATED =
            T.let(
              :"card.updated",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Card Payment is created.
          CARD_PAYMENT_CREATED =
            T.let(
              :"card_payment.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Card Payment is updated.
          CARD_PAYMENT_UPDATED =
            T.let(
              :"card_payment.updated",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Card Purchase Supplement is created.
          CARD_PURCHASE_SUPPLEMENT_CREATED =
            T.let(
              :"card_purchase_supplement.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Card Profile is created.
          CARD_PROFILE_CREATED =
            T.let(
              :"card_profile.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Card Profile is updated.
          CARD_PROFILE_UPDATED =
            T.let(
              :"card_profile.updated",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Card Dispute is created.
          CARD_DISPUTE_CREATED =
            T.let(
              :"card_dispute.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Card Dispute is updated.
          CARD_DISPUTE_UPDATED =
            T.let(
              :"card_dispute.updated",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Check Deposit is created.
          CHECK_DEPOSIT_CREATED =
            T.let(
              :"check_deposit.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Check Deposit is updated.
          CHECK_DEPOSIT_UPDATED =
            T.let(
              :"check_deposit.updated",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Check Transfer is created.
          CHECK_TRANSFER_CREATED =
            T.let(
              :"check_transfer.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Check Transfer is updated.
          CHECK_TRANSFER_UPDATED =
            T.let(
              :"check_transfer.updated",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Declined Transaction is created.
          DECLINED_TRANSACTION_CREATED =
            T.let(
              :"declined_transaction.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Digital Card Profile is created.
          DIGITAL_CARD_PROFILE_CREATED =
            T.let(
              :"digital_card_profile.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Digital Card Profile is updated.
          DIGITAL_CARD_PROFILE_UPDATED =
            T.let(
              :"digital_card_profile.updated",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Digital Wallet Token is created.
          DIGITAL_WALLET_TOKEN_CREATED =
            T.let(
              :"digital_wallet_token.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Digital Wallet Token is updated.
          DIGITAL_WALLET_TOKEN_UPDATED =
            T.let(
              :"digital_wallet_token.updated",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Digital Wallet Token Request is created.
          DIGITAL_WALLET_TOKEN_REQUEST_CREATED =
            T.let(
              :"digital_wallet_token_request.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever an Entity is created.
          ENTITY_CREATED =
            T.let(
              :"entity.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever an Entity is updated.
          ENTITY_UPDATED =
            T.let(
              :"entity.updated",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever an Event Subscription is created.
          EVENT_SUBSCRIPTION_CREATED =
            T.let(
              :"event_subscription.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever an Event Subscription is updated.
          EVENT_SUBSCRIPTION_UPDATED =
            T.let(
              :"event_subscription.updated",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever an Export is created.
          EXPORT_CREATED =
            T.let(
              :"export.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever an Export is updated.
          EXPORT_UPDATED =
            T.let(
              :"export.updated",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever an External Account is created.
          EXTERNAL_ACCOUNT_CREATED =
            T.let(
              :"external_account.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever an External Account is updated.
          EXTERNAL_ACCOUNT_UPDATED =
            T.let(
              :"external_account.updated",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a FedNow Transfer is created.
          FEDNOW_TRANSFER_CREATED =
            T.let(
              :"fednow_transfer.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a FedNow Transfer is updated.
          FEDNOW_TRANSFER_UPDATED =
            T.let(
              :"fednow_transfer.updated",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a File is created.
          FILE_CREATED =
            T.let(
              :"file.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Group is updated.
          GROUP_UPDATED =
            T.let(
              :"group.updated",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Increase may send webhooks with this category to see if a webhook endpoint is working properly.
          GROUP_HEARTBEAT =
            T.let(
              :"group.heartbeat",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever an Inbound ACH Transfer is created.
          INBOUND_ACH_TRANSFER_CREATED =
            T.let(
              :"inbound_ach_transfer.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever an Inbound ACH Transfer is updated.
          INBOUND_ACH_TRANSFER_UPDATED =
            T.let(
              :"inbound_ach_transfer.updated",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever an Inbound ACH Transfer Return is created.
          INBOUND_ACH_TRANSFER_RETURN_CREATED =
            T.let(
              :"inbound_ach_transfer_return.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever an Inbound ACH Transfer Return is updated.
          INBOUND_ACH_TRANSFER_RETURN_UPDATED =
            T.let(
              :"inbound_ach_transfer_return.updated",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever an Inbound Check Deposit is created.
          INBOUND_CHECK_DEPOSIT_CREATED =
            T.let(
              :"inbound_check_deposit.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever an Inbound Check Deposit is updated.
          INBOUND_CHECK_DEPOSIT_UPDATED =
            T.let(
              :"inbound_check_deposit.updated",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever an Inbound FedNow Transfer is created.
          INBOUND_FEDNOW_TRANSFER_CREATED =
            T.let(
              :"inbound_fednow_transfer.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever an Inbound FedNow Transfer is updated.
          INBOUND_FEDNOW_TRANSFER_UPDATED =
            T.let(
              :"inbound_fednow_transfer.updated",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever an Inbound Mail Item is created.
          INBOUND_MAIL_ITEM_CREATED =
            T.let(
              :"inbound_mail_item.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever an Inbound Mail Item is updated.
          INBOUND_MAIL_ITEM_UPDATED =
            T.let(
              :"inbound_mail_item.updated",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever an Inbound Real-Time Payments Request for Payment is created.
          INBOUND_REAL_TIME_PAYMENTS_REQUEST_FOR_PAYMENT_CREATED =
            T.let(
              :"inbound_real_time_payments_request_for_payment.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever an Inbound Real-Time Payments Request for Payment is updated.
          INBOUND_REAL_TIME_PAYMENTS_REQUEST_FOR_PAYMENT_UPDATED =
            T.let(
              :"inbound_real_time_payments_request_for_payment.updated",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever an Inbound Real-Time Payments Transfer is created.
          INBOUND_REAL_TIME_PAYMENTS_TRANSFER_CREATED =
            T.let(
              :"inbound_real_time_payments_transfer.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever an Inbound Real-Time Payments Transfer is updated.
          INBOUND_REAL_TIME_PAYMENTS_TRANSFER_UPDATED =
            T.let(
              :"inbound_real_time_payments_transfer.updated",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever an Inbound Wire Drawdown Request is created.
          INBOUND_WIRE_DRAWDOWN_REQUEST_CREATED =
            T.let(
              :"inbound_wire_drawdown_request.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever an Inbound Wire Transfer is created.
          INBOUND_WIRE_TRANSFER_CREATED =
            T.let(
              :"inbound_wire_transfer.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever an Inbound Wire Transfer is updated.
          INBOUND_WIRE_TRANSFER_UPDATED =
            T.let(
              :"inbound_wire_transfer.updated",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever an Interest Rate Plan is created.
          INTEREST_RATE_PLAN_CREATED =
            T.let(
              :"interest_rate_plan.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever an Interest Rate Plan is updated.
          INTEREST_RATE_PLAN_UPDATED =
            T.let(
              :"interest_rate_plan.updated",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever an IntraFi Account Enrollment is created.
          INTRAFI_ACCOUNT_ENROLLMENT_CREATED =
            T.let(
              :"intrafi_account_enrollment.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever an IntraFi Account Enrollment is updated.
          INTRAFI_ACCOUNT_ENROLLMENT_UPDATED =
            T.let(
              :"intrafi_account_enrollment.updated",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever an IntraFi Exclusion is created.
          INTRAFI_EXCLUSION_CREATED =
            T.let(
              :"intrafi_exclusion.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever an IntraFi Exclusion is updated.
          INTRAFI_EXCLUSION_UPDATED =
            T.let(
              :"intrafi_exclusion.updated",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Loan Application is created.
          LOAN_APPLICATION_CREATED =
            T.let(
              :"loan_application.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Loan Application is updated.
          LOAN_APPLICATION_UPDATED =
            T.let(
              :"loan_application.updated",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Loan Distribution is created.
          LOAN_DISTRIBUTION_CREATED =
            T.let(
              :"loan_distribution.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Loan Draw is created.
          LOAN_DRAW_CREATED =
            T.let(
              :"loan_draw.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Loan Hold is created.
          LOAN_HOLD_CREATED =
            T.let(
              :"loan_hold.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Loan Hold is updated.
          LOAN_HOLD_UPDATED =
            T.let(
              :"loan_hold.updated",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Loan Obligation is created.
          LOAN_OBLIGATION_CREATED =
            T.let(
              :"loan_obligation.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Loan Offer is created.
          LOAN_OFFER_CREATED =
            T.let(
              :"loan_offer.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Loan Offer is updated.
          LOAN_OFFER_UPDATED =
            T.let(
              :"loan_offer.updated",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Loan Payment is created.
          LOAN_PAYMENT_CREATED =
            T.let(
              :"loan_payment.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Loan Purchase Offer is created.
          LOAN_PURCHASE_OFFER_CREATED =
            T.let(
              :"loan_purchase_offer.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Loan Purchase Offer is updated.
          LOAN_PURCHASE_OFFER_UPDATED =
            T.let(
              :"loan_purchase_offer.updated",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Loan Statement is created.
          LOAN_STATEMENT_CREATED =
            T.let(
              :"loan_statement.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Lockbox is created.
          LOCKBOX_CREATED =
            T.let(
              :"lockbox.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Lockbox is updated.
          LOCKBOX_UPDATED =
            T.let(
              :"lockbox.updated",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Lockbox Address is created.
          LOCKBOX_ADDRESS_CREATED =
            T.let(
              :"lockbox_address.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Lockbox Address is updated.
          LOCKBOX_ADDRESS_UPDATED =
            T.let(
              :"lockbox_address.updated",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever an OAuth Connection is created.
          OAUTH_CONNECTION_CREATED =
            T.let(
              :"oauth_connection.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever an OAuth Connection is deactivated.
          OAUTH_CONNECTION_DEACTIVATED =
            T.let(
              :"oauth_connection.deactivated",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Card Push Transfer is created.
          CARD_PUSH_TRANSFER_CREATED =
            T.let(
              :"card_push_transfer.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Card Push Transfer is updated.
          CARD_PUSH_TRANSFER_UPDATED =
            T.let(
              :"card_push_transfer.updated",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Card Validation is created.
          CARD_VALIDATION_CREATED =
            T.let(
              :"card_validation.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Card Validation is updated.
          CARD_VALIDATION_UPDATED =
            T.let(
              :"card_validation.updated",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Pending Transaction is created.
          PENDING_TRANSACTION_CREATED =
            T.let(
              :"pending_transaction.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Pending Transaction is updated.
          PENDING_TRANSACTION_UPDATED =
            T.let(
              :"pending_transaction.updated",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Physical Card is created.
          PHYSICAL_CARD_CREATED =
            T.let(
              :"physical_card.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Physical Card is updated.
          PHYSICAL_CARD_UPDATED =
            T.let(
              :"physical_card.updated",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Physical Card Profile is created.
          PHYSICAL_CARD_PROFILE_CREATED =
            T.let(
              :"physical_card_profile.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Physical Card Profile is updated.
          PHYSICAL_CARD_PROFILE_UPDATED =
            T.let(
              :"physical_card_profile.updated",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Physical Check is created.
          PHYSICAL_CHECK_CREATED =
            T.let(
              :"physical_check.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Physical Check is updated.
          PHYSICAL_CHECK_UPDATED =
            T.let(
              :"physical_check.updated",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Plaid Processor Token is created.
          PLAID_PROCESSOR_TOKEN_CREATED =
            T.let(
              :"plaid_processor_token.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Checkbook is created.
          CHECKBOOK_CREATED =
            T.let(
              :"checkbook.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Checkbook is updated.
          CHECKBOOK_UPDATED =
            T.let(
              :"checkbook.updated",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Program is created.
          PROGRAM_CREATED =
            T.let(
              :"program.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Program is updated.
          PROGRAM_UPDATED =
            T.let(
              :"program.updated",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Proof of Authorization Request is created.
          PROOF_OF_AUTHORIZATION_REQUEST_CREATED =
            T.let(
              :"proof_of_authorization_request.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Proof of Authorization Request is updated.
          PROOF_OF_AUTHORIZATION_REQUEST_UPDATED =
            T.let(
              :"proof_of_authorization_request.updated",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Real-Time Decision is created in response to a card authorization.
          REAL_TIME_DECISION_CARD_AUTHORIZATION_REQUESTED =
            T.let(
              :"real_time_decision.card_authorization_requested",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Real-Time Decision is created in response to a card balance inquiry.
          REAL_TIME_DECISION_CARD_BALANCE_INQUIRY_REQUESTED =
            T.let(
              :"real_time_decision.card_balance_inquiry_requested",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Real-Time Decision is created in response to a digital wallet provisioning attempt.
          REAL_TIME_DECISION_DIGITAL_WALLET_TOKEN_REQUESTED =
            T.let(
              :"real_time_decision.digital_wallet_token_requested",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Real-Time Decision is created in response to a digital wallet requiring two-factor authentication.
          REAL_TIME_DECISION_DIGITAL_WALLET_AUTHENTICATION_REQUESTED =
            T.let(
              :"real_time_decision.digital_wallet_authentication_requested",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Real-Time Decision is created in response to 3DS authentication.
          REAL_TIME_DECISION_CARD_AUTHENTICATION_REQUESTED =
            T.let(
              :"real_time_decision.card_authentication_requested",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Real-Time Decision is created in response to 3DS authentication challenges.
          REAL_TIME_DECISION_CARD_AUTHENTICATION_CHALLENGE_REQUESTED =
            T.let(
              :"real_time_decision.card_authentication_challenge_requested",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Real-Time Payments Transfer is created.
          REAL_TIME_PAYMENTS_TRANSFER_CREATED =
            T.let(
              :"real_time_payments_transfer.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Real-Time Payments Transfer is updated.
          REAL_TIME_PAYMENTS_TRANSFER_UPDATED =
            T.let(
              :"real_time_payments_transfer.updated",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Real-Time Payments Request for Payment is created.
          REAL_TIME_PAYMENTS_REQUEST_FOR_PAYMENT_CREATED =
            T.let(
              :"real_time_payments_request_for_payment.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Real-Time Payments Request for Payment is updated.
          REAL_TIME_PAYMENTS_REQUEST_FOR_PAYMENT_UPDATED =
            T.let(
              :"real_time_payments_request_for_payment.updated",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a SEPA Instant Transfer is created.
          SEPA_INSTANT_TRANSFER_CREATED =
            T.let(
              :"sepa_instant_transfer.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a SEPA Instant Transfer is updated.
          SEPA_INSTANT_TRANSFER_UPDATED =
            T.let(
              :"sepa_instant_transfer.updated",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Security Audit Log is created.
          SECURITY_AUDIT_LOG_CREATED =
            T.let(
              :"security_audit_log.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Swift Transfer is created.
          SWIFT_TRANSFER_CREATED =
            T.let(
              :"swift_transfer.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Swift Transfer is updated.
          SWIFT_TRANSFER_UPDATED =
            T.let(
              :"swift_transfer.updated",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Transaction is created.
          TRANSACTION_CREATED =
            T.let(
              :"transaction.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a UK Faster Payment System Transfer is created.
          UK_FASTER_PAYMENT_SYSTEM_TRANSFER_CREATED =
            T.let(
              :"uk_faster_payment_system_transfer.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a UK Faster Payment System Transfer is updated.
          UK_FASTER_PAYMENT_SYSTEM_TRANSFER_UPDATED =
            T.let(
              :"uk_faster_payment_system_transfer.updated",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Wire Drawdown Request is created.
          WIRE_DRAWDOWN_REQUEST_CREATED =
            T.let(
              :"wire_drawdown_request.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Wire Drawdown Request is updated.
          WIRE_DRAWDOWN_REQUEST_UPDATED =
            T.let(
              :"wire_drawdown_request.updated",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Wire Transfer is created.
          WIRE_TRANSFER_CREATED =
            T.let(
              :"wire_transfer.created",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          # Occurs whenever a Wire Transfer is updated.
          WIRE_TRANSFER_UPDATED =
            T.let(
              :"wire_transfer.updated",
              Increase::EventListParams::Category::In::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[Increase::EventListParams::Category::In::TaggedSymbol]
            )
          end
          def self.values
          end
        end
      end

      class CreatedAt < Increase::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Increase::EventListParams::CreatedAt,
              Increase::Internal::AnyHash
            )
          end

        # Return results after this [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601)
        # timestamp.
        sig { returns(T.nilable(Time)) }
        attr_reader :after

        sig { params(after: Time).void }
        attr_writer :after

        # Return results before this [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601)
        # timestamp.
        sig { returns(T.nilable(Time)) }
        attr_reader :before

        sig { params(before: Time).void }
        attr_writer :before

        # Return results on or after this
        # [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) timestamp.
        sig { returns(T.nilable(Time)) }
        attr_reader :on_or_after

        sig { params(on_or_after: Time).void }
        attr_writer :on_or_after

        # Return results on or before this
        # [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) timestamp.
        sig { returns(T.nilable(Time)) }
        attr_reader :on_or_before

        sig { params(on_or_before: Time).void }
        attr_writer :on_or_before

        sig do
          params(
            after: Time,
            before: Time,
            on_or_after: Time,
            on_or_before: Time
          ).returns(T.attached_class)
        end
        def self.new(
          # Return results after this [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601)
          # timestamp.
          after: nil,
          # Return results before this [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601)
          # timestamp.
          before: nil,
          # Return results on or after this
          # [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) timestamp.
          on_or_after: nil,
          # Return results on or before this
          # [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) timestamp.
          on_or_before: nil
        )
        end

        sig do
          override.returns(
            { after: Time, before: Time, on_or_after: Time, on_or_before: Time }
          )
        end
        def to_hash
        end
      end

      class OrderBy < Increase::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Increase::EventListParams::OrderBy,
              Increase::Internal::AnyHash
            )
          end

        # The direction to order in.
        #
        # Defaults to `ascending`.
        sig do
          returns(
            T.nilable(Increase::EventListParams::OrderBy::Direction::OrSymbol)
          )
        end
        attr_reader :direction

        sig do
          params(
            direction: Increase::EventListParams::OrderBy::Direction::OrSymbol
          ).void
        end
        attr_writer :direction

        # The field to order by.
        sig do
          returns(
            T.nilable(Increase::EventListParams::OrderBy::Field::OrSymbol)
          )
        end
        attr_reader :field

        sig do
          params(
            field: Increase::EventListParams::OrderBy::Field::OrSymbol
          ).void
        end
        attr_writer :field

        sig do
          params(
            direction: Increase::EventListParams::OrderBy::Direction::OrSymbol,
            field: Increase::EventListParams::OrderBy::Field::OrSymbol
          ).returns(T.attached_class)
        end
        def self.new(
          # The direction to order in.
          #
          # Defaults to `ascending`.
          direction: nil,
          # The field to order by.
          field: nil
        )
        end

        sig do
          override.returns(
            {
              direction:
                Increase::EventListParams::OrderBy::Direction::OrSymbol,
              field: Increase::EventListParams::OrderBy::Field::OrSymbol
            }
          )
        end
        def to_hash
        end

        # The direction to order in.
        #
        # Defaults to `ascending`.
        module Direction
          extend Increase::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, Increase::EventListParams::OrderBy::Direction)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          # Ascending in value.
          ASCENDING =
            T.let(
              :ascending,
              Increase::EventListParams::OrderBy::Direction::TaggedSymbol
            )

          # Descending in value.
          DESCENDING =
            T.let(
              :descending,
              Increase::EventListParams::OrderBy::Direction::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Increase::EventListParams::OrderBy::Direction::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        # The field to order by.
        module Field
          extend Increase::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, Increase::EventListParams::OrderBy::Field)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          # The time the Event was created.
          CREATED_AT =
            T.let(
              :created_at,
              Increase::EventListParams::OrderBy::Field::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[Increase::EventListParams::OrderBy::Field::TaggedSymbol]
            )
          end
          def self.values
          end
        end
      end
    end
  end
end
