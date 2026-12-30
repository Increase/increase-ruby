# typed: strong

module Increase
  module Models
    class EventSubscription < Increase::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Increase::EventSubscription, Increase::Internal::AnyHash)
        end

      # The event subscription identifier.
      sig { returns(String) }
      attr_accessor :id

      # The time the event subscription was created.
      sig { returns(Time) }
      attr_accessor :created_at

      # The idempotency key you chose for this object. This value is unique across
      # Increase and is used to ensure that a request is only processed once. Learn more
      # about [idempotency](https://increase.com/documentation/idempotency-keys).
      sig { returns(T.nilable(String)) }
      attr_accessor :idempotency_key

      # If specified, this subscription will only receive webhooks for Events associated
      # with this OAuth Connection.
      sig { returns(T.nilable(String)) }
      attr_accessor :oauth_connection_id

      # If specified, this subscription will only receive webhooks for Events with the
      # specified `category`.
      sig do
        returns(
          T.nilable(
            T::Array[Increase::EventSubscription::SelectedEventCategory]
          )
        )
      end
      attr_accessor :selected_event_categories

      # This indicates if we'll send notifications to this subscription.
      sig { returns(Increase::EventSubscription::Status::TaggedSymbol) }
      attr_accessor :status

      # A constant representing the object's type. For this resource it will always be
      # `event_subscription`.
      sig { returns(Increase::EventSubscription::Type::TaggedSymbol) }
      attr_accessor :type

      # The webhook url where we'll send notifications.
      sig { returns(String) }
      attr_accessor :url

      # Webhooks are event notifications we send to you by HTTPS POST requests. Event
      # Subscriptions are how you configure your application to listen for them. You can
      # create an Event Subscription through your
      # [developer dashboard](https://dashboard.increase.com/developers/webhooks) or the
      # API. For more information, see our
      # [webhooks guide](https://increase.com/documentation/webhooks).
      sig do
        params(
          id: String,
          created_at: Time,
          idempotency_key: T.nilable(String),
          oauth_connection_id: T.nilable(String),
          selected_event_categories:
            T.nilable(
              T::Array[
                Increase::EventSubscription::SelectedEventCategory::OrHash
              ]
            ),
          status: Increase::EventSubscription::Status::OrSymbol,
          type: Increase::EventSubscription::Type::OrSymbol,
          url: String
        ).returns(T.attached_class)
      end
      def self.new(
        # The event subscription identifier.
        id:,
        # The time the event subscription was created.
        created_at:,
        # The idempotency key you chose for this object. This value is unique across
        # Increase and is used to ensure that a request is only processed once. Learn more
        # about [idempotency](https://increase.com/documentation/idempotency-keys).
        idempotency_key:,
        # If specified, this subscription will only receive webhooks for Events associated
        # with this OAuth Connection.
        oauth_connection_id:,
        # If specified, this subscription will only receive webhooks for Events with the
        # specified `category`.
        selected_event_categories:,
        # This indicates if we'll send notifications to this subscription.
        status:,
        # A constant representing the object's type. For this resource it will always be
        # `event_subscription`.
        type:,
        # The webhook url where we'll send notifications.
        url:
      )
      end

      sig do
        override.returns(
          {
            id: String,
            created_at: Time,
            idempotency_key: T.nilable(String),
            oauth_connection_id: T.nilable(String),
            selected_event_categories:
              T.nilable(
                T::Array[Increase::EventSubscription::SelectedEventCategory]
              ),
            status: Increase::EventSubscription::Status::TaggedSymbol,
            type: Increase::EventSubscription::Type::TaggedSymbol,
            url: String
          }
        )
      end
      def to_hash
      end

      class SelectedEventCategory < Increase::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Increase::EventSubscription::SelectedEventCategory,
              Increase::Internal::AnyHash
            )
          end

        # The category of the Event.
        sig do
          returns(
            T.nilable(
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )
          )
        end
        attr_accessor :event_category

        sig do
          params(
            event_category:
              T.nilable(
                Increase::EventSubscription::SelectedEventCategory::EventCategory::OrSymbol
              )
          ).returns(T.attached_class)
        end
        def self.new(
          # The category of the Event.
          event_category:
        )
        end

        sig do
          override.returns(
            {
              event_category:
                T.nilable(
                  Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
                )
            }
          )
        end
        def to_hash
        end

        # The category of the Event.
        module EventCategory
          extend Increase::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Increase::EventSubscription::SelectedEventCategory::EventCategory
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          # Occurs whenever an Account is created.
          ACCOUNT_CREATED =
            T.let(
              :"account.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever an Account is updated.
          ACCOUNT_UPDATED =
            T.let(
              :"account.updated",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever an Account Number is created.
          ACCOUNT_NUMBER_CREATED =
            T.let(
              :"account_number.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever an Account Number is updated.
          ACCOUNT_NUMBER_UPDATED =
            T.let(
              :"account_number.updated",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever an Account Statement is created.
          ACCOUNT_STATEMENT_CREATED =
            T.let(
              :"account_statement.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever an Account Transfer is created.
          ACCOUNT_TRANSFER_CREATED =
            T.let(
              :"account_transfer.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever an Account Transfer is updated.
          ACCOUNT_TRANSFER_UPDATED =
            T.let(
              :"account_transfer.updated",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever an ACH Prenotification is created.
          ACH_PRENOTIFICATION_CREATED =
            T.let(
              :"ach_prenotification.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever an ACH Prenotification is updated.
          ACH_PRENOTIFICATION_UPDATED =
            T.let(
              :"ach_prenotification.updated",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever an ACH Transfer is created.
          ACH_TRANSFER_CREATED =
            T.let(
              :"ach_transfer.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever an ACH Transfer is updated.
          ACH_TRANSFER_UPDATED =
            T.let(
              :"ach_transfer.updated",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Blockchain Address is created.
          BLOCKCHAIN_ADDRESS_CREATED =
            T.let(
              :"blockchain_address.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Blockchain Address is updated.
          BLOCKCHAIN_ADDRESS_UPDATED =
            T.let(
              :"blockchain_address.updated",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Blockchain Off-Ramp Transfer is created.
          BLOCKCHAIN_OFFRAMP_TRANSFER_CREATED =
            T.let(
              :"blockchain_offramp_transfer.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Blockchain Off-Ramp Transfer is updated.
          BLOCKCHAIN_OFFRAMP_TRANSFER_UPDATED =
            T.let(
              :"blockchain_offramp_transfer.updated",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Blockchain On-Ramp Transfer is created.
          BLOCKCHAIN_ONRAMP_TRANSFER_CREATED =
            T.let(
              :"blockchain_onramp_transfer.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Blockchain On-Ramp Transfer is updated.
          BLOCKCHAIN_ONRAMP_TRANSFER_UPDATED =
            T.let(
              :"blockchain_onramp_transfer.updated",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Bookkeeping Account is created.
          BOOKKEEPING_ACCOUNT_CREATED =
            T.let(
              :"bookkeeping_account.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Bookkeeping Account is updated.
          BOOKKEEPING_ACCOUNT_UPDATED =
            T.let(
              :"bookkeeping_account.updated",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Bookkeeping Entry Set is created.
          BOOKKEEPING_ENTRY_SET_UPDATED =
            T.let(
              :"bookkeeping_entry_set.updated",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Card is created.
          CARD_CREATED =
            T.let(
              :"card.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Card is updated.
          CARD_UPDATED =
            T.let(
              :"card.updated",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Card Payment is created.
          CARD_PAYMENT_CREATED =
            T.let(
              :"card_payment.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Card Payment is updated.
          CARD_PAYMENT_UPDATED =
            T.let(
              :"card_payment.updated",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Card Purchase Supplement is created.
          CARD_PURCHASE_SUPPLEMENT_CREATED =
            T.let(
              :"card_purchase_supplement.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Card Profile is created.
          CARD_PROFILE_CREATED =
            T.let(
              :"card_profile.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Card Profile is updated.
          CARD_PROFILE_UPDATED =
            T.let(
              :"card_profile.updated",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Card Dispute is created.
          CARD_DISPUTE_CREATED =
            T.let(
              :"card_dispute.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Card Dispute is updated.
          CARD_DISPUTE_UPDATED =
            T.let(
              :"card_dispute.updated",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Check Deposit is created.
          CHECK_DEPOSIT_CREATED =
            T.let(
              :"check_deposit.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Check Deposit is updated.
          CHECK_DEPOSIT_UPDATED =
            T.let(
              :"check_deposit.updated",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Check Transfer is created.
          CHECK_TRANSFER_CREATED =
            T.let(
              :"check_transfer.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Check Transfer is updated.
          CHECK_TRANSFER_UPDATED =
            T.let(
              :"check_transfer.updated",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Declined Transaction is created.
          DECLINED_TRANSACTION_CREATED =
            T.let(
              :"declined_transaction.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Digital Card Profile is created.
          DIGITAL_CARD_PROFILE_CREATED =
            T.let(
              :"digital_card_profile.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Digital Card Profile is updated.
          DIGITAL_CARD_PROFILE_UPDATED =
            T.let(
              :"digital_card_profile.updated",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Digital Wallet Token is created.
          DIGITAL_WALLET_TOKEN_CREATED =
            T.let(
              :"digital_wallet_token.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Digital Wallet Token is updated.
          DIGITAL_WALLET_TOKEN_UPDATED =
            T.let(
              :"digital_wallet_token.updated",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Digital Wallet Token Request is created.
          DIGITAL_WALLET_TOKEN_REQUEST_CREATED =
            T.let(
              :"digital_wallet_token_request.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever an Entity is created.
          ENTITY_CREATED =
            T.let(
              :"entity.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever an Entity is updated.
          ENTITY_UPDATED =
            T.let(
              :"entity.updated",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever an Event Subscription is created.
          EVENT_SUBSCRIPTION_CREATED =
            T.let(
              :"event_subscription.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever an Event Subscription is updated.
          EVENT_SUBSCRIPTION_UPDATED =
            T.let(
              :"event_subscription.updated",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever an Export is created.
          EXPORT_CREATED =
            T.let(
              :"export.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever an Export is updated.
          EXPORT_UPDATED =
            T.let(
              :"export.updated",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever an External Account is created.
          EXTERNAL_ACCOUNT_CREATED =
            T.let(
              :"external_account.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever an External Account is updated.
          EXTERNAL_ACCOUNT_UPDATED =
            T.let(
              :"external_account.updated",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a FedNow Transfer is created.
          FEDNOW_TRANSFER_CREATED =
            T.let(
              :"fednow_transfer.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a FedNow Transfer is updated.
          FEDNOW_TRANSFER_UPDATED =
            T.let(
              :"fednow_transfer.updated",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a File is created.
          FILE_CREATED =
            T.let(
              :"file.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Group is updated.
          GROUP_UPDATED =
            T.let(
              :"group.updated",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Increase may send webhooks with this category to see if a webhook endpoint is working properly.
          GROUP_HEARTBEAT =
            T.let(
              :"group.heartbeat",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever an Inbound ACH Transfer is created.
          INBOUND_ACH_TRANSFER_CREATED =
            T.let(
              :"inbound_ach_transfer.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever an Inbound ACH Transfer is updated.
          INBOUND_ACH_TRANSFER_UPDATED =
            T.let(
              :"inbound_ach_transfer.updated",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever an Inbound ACH Transfer Return is created.
          INBOUND_ACH_TRANSFER_RETURN_CREATED =
            T.let(
              :"inbound_ach_transfer_return.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever an Inbound ACH Transfer Return is updated.
          INBOUND_ACH_TRANSFER_RETURN_UPDATED =
            T.let(
              :"inbound_ach_transfer_return.updated",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever an Inbound Check Deposit is created.
          INBOUND_CHECK_DEPOSIT_CREATED =
            T.let(
              :"inbound_check_deposit.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever an Inbound Check Deposit is updated.
          INBOUND_CHECK_DEPOSIT_UPDATED =
            T.let(
              :"inbound_check_deposit.updated",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever an Inbound FedNow Transfer is created.
          INBOUND_FEDNOW_TRANSFER_CREATED =
            T.let(
              :"inbound_fednow_transfer.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever an Inbound FedNow Transfer is updated.
          INBOUND_FEDNOW_TRANSFER_UPDATED =
            T.let(
              :"inbound_fednow_transfer.updated",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever an Inbound Mail Item is created.
          INBOUND_MAIL_ITEM_CREATED =
            T.let(
              :"inbound_mail_item.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever an Inbound Mail Item is updated.
          INBOUND_MAIL_ITEM_UPDATED =
            T.let(
              :"inbound_mail_item.updated",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever an Inbound Real-Time Payments Request for Payment is created.
          INBOUND_REAL_TIME_PAYMENTS_REQUEST_FOR_PAYMENT_CREATED =
            T.let(
              :"inbound_real_time_payments_request_for_payment.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever an Inbound Real-Time Payments Request for Payment is updated.
          INBOUND_REAL_TIME_PAYMENTS_REQUEST_FOR_PAYMENT_UPDATED =
            T.let(
              :"inbound_real_time_payments_request_for_payment.updated",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever an Inbound Real-Time Payments Transfer is created.
          INBOUND_REAL_TIME_PAYMENTS_TRANSFER_CREATED =
            T.let(
              :"inbound_real_time_payments_transfer.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever an Inbound Real-Time Payments Transfer is updated.
          INBOUND_REAL_TIME_PAYMENTS_TRANSFER_UPDATED =
            T.let(
              :"inbound_real_time_payments_transfer.updated",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever an Inbound Wire Drawdown Request is created.
          INBOUND_WIRE_DRAWDOWN_REQUEST_CREATED =
            T.let(
              :"inbound_wire_drawdown_request.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever an Inbound Wire Transfer is created.
          INBOUND_WIRE_TRANSFER_CREATED =
            T.let(
              :"inbound_wire_transfer.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever an Inbound Wire Transfer is updated.
          INBOUND_WIRE_TRANSFER_UPDATED =
            T.let(
              :"inbound_wire_transfer.updated",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever an Interest Rate Plan is created.
          INTEREST_RATE_PLAN_CREATED =
            T.let(
              :"interest_rate_plan.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever an Interest Rate Plan is updated.
          INTEREST_RATE_PLAN_UPDATED =
            T.let(
              :"interest_rate_plan.updated",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever an IntraFi Account Enrollment is created.
          INTRAFI_ACCOUNT_ENROLLMENT_CREATED =
            T.let(
              :"intrafi_account_enrollment.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever an IntraFi Account Enrollment is updated.
          INTRAFI_ACCOUNT_ENROLLMENT_UPDATED =
            T.let(
              :"intrafi_account_enrollment.updated",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever an IntraFi Exclusion is created.
          INTRAFI_EXCLUSION_CREATED =
            T.let(
              :"intrafi_exclusion.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever an IntraFi Exclusion is updated.
          INTRAFI_EXCLUSION_UPDATED =
            T.let(
              :"intrafi_exclusion.updated",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Loan Application is created.
          LOAN_APPLICATION_CREATED =
            T.let(
              :"loan_application.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Loan Application is updated.
          LOAN_APPLICATION_UPDATED =
            T.let(
              :"loan_application.updated",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Loan Distribution is created.
          LOAN_DISTRIBUTION_CREATED =
            T.let(
              :"loan_distribution.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Loan Draw is created.
          LOAN_DRAW_CREATED =
            T.let(
              :"loan_draw.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Loan Hold is created.
          LOAN_HOLD_CREATED =
            T.let(
              :"loan_hold.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Loan Hold is updated.
          LOAN_HOLD_UPDATED =
            T.let(
              :"loan_hold.updated",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Loan Obligation is created.
          LOAN_OBLIGATION_CREATED =
            T.let(
              :"loan_obligation.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Loan Offer is created.
          LOAN_OFFER_CREATED =
            T.let(
              :"loan_offer.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Loan Offer is updated.
          LOAN_OFFER_UPDATED =
            T.let(
              :"loan_offer.updated",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Loan Payment is created.
          LOAN_PAYMENT_CREATED =
            T.let(
              :"loan_payment.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Loan Purchase Offer is created.
          LOAN_PURCHASE_OFFER_CREATED =
            T.let(
              :"loan_purchase_offer.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Loan Purchase Offer is updated.
          LOAN_PURCHASE_OFFER_UPDATED =
            T.let(
              :"loan_purchase_offer.updated",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Loan Statement is created.
          LOAN_STATEMENT_CREATED =
            T.let(
              :"loan_statement.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Lockbox is created.
          LOCKBOX_CREATED =
            T.let(
              :"lockbox.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Lockbox is updated.
          LOCKBOX_UPDATED =
            T.let(
              :"lockbox.updated",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Lockbox Address is created.
          LOCKBOX_ADDRESS_CREATED =
            T.let(
              :"lockbox_address.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Lockbox Address is updated.
          LOCKBOX_ADDRESS_UPDATED =
            T.let(
              :"lockbox_address.updated",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever an OAuth Connection is created.
          OAUTH_CONNECTION_CREATED =
            T.let(
              :"oauth_connection.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever an OAuth Connection is deactivated.
          OAUTH_CONNECTION_DEACTIVATED =
            T.let(
              :"oauth_connection.deactivated",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Card Push Transfer is created.
          CARD_PUSH_TRANSFER_CREATED =
            T.let(
              :"card_push_transfer.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Card Push Transfer is updated.
          CARD_PUSH_TRANSFER_UPDATED =
            T.let(
              :"card_push_transfer.updated",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Card Validation is created.
          CARD_VALIDATION_CREATED =
            T.let(
              :"card_validation.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Card Validation is updated.
          CARD_VALIDATION_UPDATED =
            T.let(
              :"card_validation.updated",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Pending Transaction is created.
          PENDING_TRANSACTION_CREATED =
            T.let(
              :"pending_transaction.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Pending Transaction is updated.
          PENDING_TRANSACTION_UPDATED =
            T.let(
              :"pending_transaction.updated",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Physical Card is created.
          PHYSICAL_CARD_CREATED =
            T.let(
              :"physical_card.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Physical Card is updated.
          PHYSICAL_CARD_UPDATED =
            T.let(
              :"physical_card.updated",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Physical Card Profile is created.
          PHYSICAL_CARD_PROFILE_CREATED =
            T.let(
              :"physical_card_profile.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Physical Card Profile is updated.
          PHYSICAL_CARD_PROFILE_UPDATED =
            T.let(
              :"physical_card_profile.updated",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Physical Check is created.
          PHYSICAL_CHECK_CREATED =
            T.let(
              :"physical_check.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Physical Check is updated.
          PHYSICAL_CHECK_UPDATED =
            T.let(
              :"physical_check.updated",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Plaid Processor Token is created.
          PLAID_PROCESSOR_TOKEN_CREATED =
            T.let(
              :"plaid_processor_token.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Checkbook is created.
          CHECKBOOK_CREATED =
            T.let(
              :"checkbook.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Checkbook is updated.
          CHECKBOOK_UPDATED =
            T.let(
              :"checkbook.updated",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Program is created.
          PROGRAM_CREATED =
            T.let(
              :"program.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Program is updated.
          PROGRAM_UPDATED =
            T.let(
              :"program.updated",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Proof of Authorization Request is created.
          PROOF_OF_AUTHORIZATION_REQUEST_CREATED =
            T.let(
              :"proof_of_authorization_request.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Proof of Authorization Request is updated.
          PROOF_OF_AUTHORIZATION_REQUEST_UPDATED =
            T.let(
              :"proof_of_authorization_request.updated",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Real-Time Decision is created in response to a card authorization.
          REAL_TIME_DECISION_CARD_AUTHORIZATION_REQUESTED =
            T.let(
              :"real_time_decision.card_authorization_requested",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Real-Time Decision is created in response to a card balance inquiry.
          REAL_TIME_DECISION_CARD_BALANCE_INQUIRY_REQUESTED =
            T.let(
              :"real_time_decision.card_balance_inquiry_requested",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Real-Time Decision is created in response to a digital wallet provisioning attempt.
          REAL_TIME_DECISION_DIGITAL_WALLET_TOKEN_REQUESTED =
            T.let(
              :"real_time_decision.digital_wallet_token_requested",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Real-Time Decision is created in response to a digital wallet requiring two-factor authentication.
          REAL_TIME_DECISION_DIGITAL_WALLET_AUTHENTICATION_REQUESTED =
            T.let(
              :"real_time_decision.digital_wallet_authentication_requested",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Real-Time Decision is created in response to 3DS authentication.
          REAL_TIME_DECISION_CARD_AUTHENTICATION_REQUESTED =
            T.let(
              :"real_time_decision.card_authentication_requested",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Real-Time Decision is created in response to 3DS authentication challenges.
          REAL_TIME_DECISION_CARD_AUTHENTICATION_CHALLENGE_REQUESTED =
            T.let(
              :"real_time_decision.card_authentication_challenge_requested",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Real-Time Payments Transfer is created.
          REAL_TIME_PAYMENTS_TRANSFER_CREATED =
            T.let(
              :"real_time_payments_transfer.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Real-Time Payments Transfer is updated.
          REAL_TIME_PAYMENTS_TRANSFER_UPDATED =
            T.let(
              :"real_time_payments_transfer.updated",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Real-Time Payments Request for Payment is created.
          REAL_TIME_PAYMENTS_REQUEST_FOR_PAYMENT_CREATED =
            T.let(
              :"real_time_payments_request_for_payment.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Real-Time Payments Request for Payment is updated.
          REAL_TIME_PAYMENTS_REQUEST_FOR_PAYMENT_UPDATED =
            T.let(
              :"real_time_payments_request_for_payment.updated",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a SEPA Instant Transfer is created.
          SEPA_INSTANT_TRANSFER_CREATED =
            T.let(
              :"sepa_instant_transfer.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a SEPA Instant Transfer is updated.
          SEPA_INSTANT_TRANSFER_UPDATED =
            T.let(
              :"sepa_instant_transfer.updated",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Security Audit Log is created.
          SECURITY_AUDIT_LOG_CREATED =
            T.let(
              :"security_audit_log.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Swift Transfer is created.
          SWIFT_TRANSFER_CREATED =
            T.let(
              :"swift_transfer.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Swift Transfer is updated.
          SWIFT_TRANSFER_UPDATED =
            T.let(
              :"swift_transfer.updated",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Transaction is created.
          TRANSACTION_CREATED =
            T.let(
              :"transaction.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a UK Faster Payment System Transfer is created.
          UK_FASTER_PAYMENT_SYSTEM_TRANSFER_CREATED =
            T.let(
              :"uk_faster_payment_system_transfer.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a UK Faster Payment System Transfer is updated.
          UK_FASTER_PAYMENT_SYSTEM_TRANSFER_UPDATED =
            T.let(
              :"uk_faster_payment_system_transfer.updated",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Wire Drawdown Request is created.
          WIRE_DRAWDOWN_REQUEST_CREATED =
            T.let(
              :"wire_drawdown_request.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Wire Drawdown Request is updated.
          WIRE_DRAWDOWN_REQUEST_UPDATED =
            T.let(
              :"wire_drawdown_request.updated",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Wire Transfer is created.
          WIRE_TRANSFER_CREATED =
            T.let(
              :"wire_transfer.created",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          # Occurs whenever a Wire Transfer is updated.
          WIRE_TRANSFER_UPDATED =
            T.let(
              :"wire_transfer.updated",
              Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Increase::EventSubscription::SelectedEventCategory::EventCategory::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end
      end

      # This indicates if we'll send notifications to this subscription.
      module Status
        extend Increase::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias { T.all(Symbol, Increase::EventSubscription::Status) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        # The subscription is active and Events will be delivered normally.
        ACTIVE =
          T.let(:active, Increase::EventSubscription::Status::TaggedSymbol)

        # The subscription is temporarily disabled and Events will not be delivered.
        DISABLED =
          T.let(:disabled, Increase::EventSubscription::Status::TaggedSymbol)

        # The subscription is permanently disabled and Events will not be delivered.
        DELETED =
          T.let(:deleted, Increase::EventSubscription::Status::TaggedSymbol)

        sig do
          override.returns(
            T::Array[Increase::EventSubscription::Status::TaggedSymbol]
          )
        end
        def self.values
        end
      end

      # A constant representing the object's type. For this resource it will always be
      # `event_subscription`.
      module Type
        extend Increase::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias { T.all(Symbol, Increase::EventSubscription::Type) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        EVENT_SUBSCRIPTION =
          T.let(
            :event_subscription,
            Increase::EventSubscription::Type::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[Increase::EventSubscription::Type::TaggedSymbol]
          )
        end
        def self.values
        end
      end
    end
  end
end
