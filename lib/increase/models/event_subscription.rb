# frozen_string_literal: true

module Increase
  module Models
    # @see Increase::Resources::EventSubscriptions#create
    class EventSubscription < Increase::Internal::Type::BaseModel
      # @!attribute id
      #   The event subscription identifier.
      #
      #   @return [String]
      required :id, String

      # @!attribute created_at
      #   The time the event subscription was created.
      #
      #   @return [Time]
      required :created_at, Time

      # @!attribute idempotency_key
      #   The idempotency key you chose for this object. This value is unique across
      #   Increase and is used to ensure that a request is only processed once. Learn more
      #   about [idempotency](https://increase.com/documentation/idempotency-keys).
      #
      #   @return [String, nil]
      required :idempotency_key, String, nil?: true

      # @!attribute oauth_connection_id
      #   If specified, this subscription will only receive webhooks for Events associated
      #   with this OAuth Connection.
      #
      #   @return [String, nil]
      required :oauth_connection_id, String, nil?: true

      # @!attribute selected_event_categories
      #   If specified, this subscription will only receive webhooks for Events with the
      #   specified `category`.
      #
      #   @return [Array<Increase::Models::EventSubscription::SelectedEventCategory>, nil]
      required :selected_event_categories,
               -> { Increase::Internal::Type::ArrayOf[Increase::EventSubscription::SelectedEventCategory] },
               nil?: true

      # @!attribute status
      #   This indicates if we'll send notifications to this subscription.
      #
      #   @return [Symbol, Increase::Models::EventSubscription::Status]
      required :status, enum: -> { Increase::EventSubscription::Status }

      # @!attribute type
      #   A constant representing the object's type. For this resource it will always be
      #   `event_subscription`.
      #
      #   @return [Symbol, Increase::Models::EventSubscription::Type]
      required :type, enum: -> { Increase::EventSubscription::Type }

      # @!attribute url
      #   The webhook url where we'll send notifications.
      #
      #   @return [String]
      required :url, String

      # @!method initialize(id:, created_at:, idempotency_key:, oauth_connection_id:, selected_event_categories:, status:, type:, url:)
      #   Webhooks are event notifications we send to you by HTTPS POST requests. Event
      #   Subscriptions are how you configure your application to listen for them. You can
      #   create an Event Subscription through your
      #   [developer dashboard](https://dashboard.increase.com/developers/webhooks) or the
      #   API. For more information, see our
      #   [webhooks guide](https://increase.com/documentation/webhooks).
      #
      #   @param id [String] The event subscription identifier.
      #
      #   @param created_at [Time] The time the event subscription was created.
      #
      #   @param idempotency_key [String, nil]
      #     The idempotency key you chose for this object. This value is unique across
      #     Increase and is used to ensure that a request is only processed once. Learn more
      #     about [idempotency](https://increase.com/documentation/idempotency-keys).
      #
      #   @param oauth_connection_id [String, nil]
      #     If specified, this subscription will only receive webhooks for Events associated
      #     with this OAuth Connection.
      #
      #   @param selected_event_categories [Array<Increase::Models::EventSubscription::SelectedEventCategory>, nil]
      #     If specified, this subscription will only receive webhooks for Events with the
      #     specified `category`.
      #
      #   @param status [Symbol, Increase::Models::EventSubscription::Status]
      #     This indicates if we'll send notifications to this subscription.
      #
      #   @param type [Symbol, Increase::Models::EventSubscription::Type]
      #     A constant representing the object's type. For this resource it will always be
      #     `event_subscription`.
      #
      #   @param url [String] The webhook url where we'll send notifications.

      class SelectedEventCategory < Increase::Internal::Type::BaseModel
        # @!attribute event_category
        #   The category of the Event.
        #
        #   @return [Symbol, Increase::Models::EventSubscription::SelectedEventCategory::EventCategory, nil]
        required :event_category,
                 enum: -> { Increase::EventSubscription::SelectedEventCategory::EventCategory },
                 nil?: true

        # @!method initialize(event_category:)
        #   @param event_category [Symbol, Increase::Models::EventSubscription::SelectedEventCategory::EventCategory, nil]
        #     The category of the Event.

        # The category of the Event.
        #
        # @see Increase::Models::EventSubscription::SelectedEventCategory#event_category
        module EventCategory
          extend Increase::Internal::Type::Enum

          # Occurs whenever an Account is created.
          ACCOUNT_CREATED = :"account.created"

          # Occurs whenever an Account is updated.
          ACCOUNT_UPDATED = :"account.updated"

          # Occurs whenever an Account Number is created.
          ACCOUNT_NUMBER_CREATED = :"account_number.created"

          # Occurs whenever an Account Number is updated.
          ACCOUNT_NUMBER_UPDATED = :"account_number.updated"

          # Occurs whenever an Account Statement is created.
          ACCOUNT_STATEMENT_CREATED = :"account_statement.created"

          # Occurs whenever an Account Transfer is created.
          ACCOUNT_TRANSFER_CREATED = :"account_transfer.created"

          # Occurs whenever an Account Transfer is updated.
          ACCOUNT_TRANSFER_UPDATED = :"account_transfer.updated"

          # Occurs whenever an ACH Prenotification is created.
          ACH_PRENOTIFICATION_CREATED = :"ach_prenotification.created"

          # Occurs whenever an ACH Prenotification is updated.
          ACH_PRENOTIFICATION_UPDATED = :"ach_prenotification.updated"

          # Occurs whenever an ACH Transfer is created.
          ACH_TRANSFER_CREATED = :"ach_transfer.created"

          # Occurs whenever an ACH Transfer is updated.
          ACH_TRANSFER_UPDATED = :"ach_transfer.updated"

          # Occurs whenever a Blockchain Address is created.
          BLOCKCHAIN_ADDRESS_CREATED = :"blockchain_address.created"

          # Occurs whenever a Blockchain Address is updated.
          BLOCKCHAIN_ADDRESS_UPDATED = :"blockchain_address.updated"

          # Occurs whenever a Blockchain Off-Ramp Transfer is created.
          BLOCKCHAIN_OFFRAMP_TRANSFER_CREATED = :"blockchain_offramp_transfer.created"

          # Occurs whenever a Blockchain Off-Ramp Transfer is updated.
          BLOCKCHAIN_OFFRAMP_TRANSFER_UPDATED = :"blockchain_offramp_transfer.updated"

          # Occurs whenever a Blockchain On-Ramp Transfer is created.
          BLOCKCHAIN_ONRAMP_TRANSFER_CREATED = :"blockchain_onramp_transfer.created"

          # Occurs whenever a Blockchain On-Ramp Transfer is updated.
          BLOCKCHAIN_ONRAMP_TRANSFER_UPDATED = :"blockchain_onramp_transfer.updated"

          # Occurs whenever a Bookkeeping Account is created.
          BOOKKEEPING_ACCOUNT_CREATED = :"bookkeeping_account.created"

          # Occurs whenever a Bookkeeping Account is updated.
          BOOKKEEPING_ACCOUNT_UPDATED = :"bookkeeping_account.updated"

          # Occurs whenever a Bookkeeping Entry Set is created.
          BOOKKEEPING_ENTRY_SET_UPDATED = :"bookkeeping_entry_set.updated"

          # Occurs whenever a Card is created.
          CARD_CREATED = :"card.created"

          # Occurs whenever a Card is updated.
          CARD_UPDATED = :"card.updated"

          # Occurs whenever a Card Dispute is created.
          CARD_DISPUTE_CREATED = :"card_dispute.created"

          # Occurs whenever a Card Dispute is updated.
          CARD_DISPUTE_UPDATED = :"card_dispute.updated"

          # Occurs whenever a Card Payment is created.
          CARD_PAYMENT_CREATED = :"card_payment.created"

          # Occurs whenever a Card Payment is updated.
          CARD_PAYMENT_UPDATED = :"card_payment.updated"

          # Occurs whenever a Card Profile is created.
          CARD_PROFILE_CREATED = :"card_profile.created"

          # Occurs whenever a Card Profile is updated.
          CARD_PROFILE_UPDATED = :"card_profile.updated"

          # Occurs whenever a Card Purchase Supplement is created.
          CARD_PURCHASE_SUPPLEMENT_CREATED = :"card_purchase_supplement.created"

          # Occurs whenever a Card Push Transfer is created.
          CARD_PUSH_TRANSFER_CREATED = :"card_push_transfer.created"

          # Occurs whenever a Card Push Transfer is updated.
          CARD_PUSH_TRANSFER_UPDATED = :"card_push_transfer.updated"

          # Occurs whenever a Card Validation is created.
          CARD_VALIDATION_CREATED = :"card_validation.created"

          # Occurs whenever a Card Validation is updated.
          CARD_VALIDATION_UPDATED = :"card_validation.updated"

          # Occurs whenever a Check Deposit is created.
          CHECK_DEPOSIT_CREATED = :"check_deposit.created"

          # Occurs whenever a Check Deposit is updated.
          CHECK_DEPOSIT_UPDATED = :"check_deposit.updated"

          # Occurs whenever a Check Transfer is created.
          CHECK_TRANSFER_CREATED = :"check_transfer.created"

          # Occurs whenever a Check Transfer is updated.
          CHECK_TRANSFER_UPDATED = :"check_transfer.updated"

          # Occurs whenever a Checkbook is created.
          CHECKBOOK_CREATED = :"checkbook.created"

          # Occurs whenever a Checkbook is updated.
          CHECKBOOK_UPDATED = :"checkbook.updated"

          # Occurs whenever a Declined Transaction is created.
          DECLINED_TRANSACTION_CREATED = :"declined_transaction.created"

          # Occurs whenever a Digital Card Profile is created.
          DIGITAL_CARD_PROFILE_CREATED = :"digital_card_profile.created"

          # Occurs whenever a Digital Card Profile is updated.
          DIGITAL_CARD_PROFILE_UPDATED = :"digital_card_profile.updated"

          # Occurs whenever a Digital Wallet Token is created.
          DIGITAL_WALLET_TOKEN_CREATED = :"digital_wallet_token.created"

          # Occurs whenever a Digital Wallet Token is updated.
          DIGITAL_WALLET_TOKEN_UPDATED = :"digital_wallet_token.updated"

          # Occurs whenever a Digital Wallet Token Request is created.
          DIGITAL_WALLET_TOKEN_REQUEST_CREATED = :"digital_wallet_token_request.created"

          # Occurs whenever an Entity is created.
          ENTITY_CREATED = :"entity.created"

          # Occurs whenever an Entity is updated.
          ENTITY_UPDATED = :"entity.updated"

          # Occurs whenever an Event Subscription is created.
          EVENT_SUBSCRIPTION_CREATED = :"event_subscription.created"

          # Occurs whenever an Event Subscription is updated.
          EVENT_SUBSCRIPTION_UPDATED = :"event_subscription.updated"

          # Occurs whenever an Export is created.
          EXPORT_CREATED = :"export.created"

          # Occurs whenever an Export is updated.
          EXPORT_UPDATED = :"export.updated"

          # Occurs whenever an External Account is created.
          EXTERNAL_ACCOUNT_CREATED = :"external_account.created"

          # Occurs whenever an External Account is updated.
          EXTERNAL_ACCOUNT_UPDATED = :"external_account.updated"

          # Occurs whenever a FedNow Transfer is created.
          FEDNOW_TRANSFER_CREATED = :"fednow_transfer.created"

          # Occurs whenever a FedNow Transfer is updated.
          FEDNOW_TRANSFER_UPDATED = :"fednow_transfer.updated"

          # Occurs whenever a File is created.
          FILE_CREATED = :"file.created"

          # Increase may send webhooks with this category to see if a webhook endpoint is working properly.
          GROUP_HEARTBEAT = :"group.heartbeat"

          # Occurs whenever a Group is updated.
          GROUP_UPDATED = :"group.updated"

          # Occurs whenever an Inbound ACH Transfer is created.
          INBOUND_ACH_TRANSFER_CREATED = :"inbound_ach_transfer.created"

          # Occurs whenever an Inbound ACH Transfer is updated.
          INBOUND_ACH_TRANSFER_UPDATED = :"inbound_ach_transfer.updated"

          # Occurs whenever an Inbound ACH Transfer Return is created.
          INBOUND_ACH_TRANSFER_RETURN_CREATED = :"inbound_ach_transfer_return.created"

          # Occurs whenever an Inbound ACH Transfer Return is updated.
          INBOUND_ACH_TRANSFER_RETURN_UPDATED = :"inbound_ach_transfer_return.updated"

          # Occurs whenever an Inbound Check Deposit is created.
          INBOUND_CHECK_DEPOSIT_CREATED = :"inbound_check_deposit.created"

          # Occurs whenever an Inbound Check Deposit is updated.
          INBOUND_CHECK_DEPOSIT_UPDATED = :"inbound_check_deposit.updated"

          # Occurs whenever an Inbound FedNow Transfer is created.
          INBOUND_FEDNOW_TRANSFER_CREATED = :"inbound_fednow_transfer.created"

          # Occurs whenever an Inbound FedNow Transfer is updated.
          INBOUND_FEDNOW_TRANSFER_UPDATED = :"inbound_fednow_transfer.updated"

          # Occurs whenever an Inbound Mail Item is created.
          INBOUND_MAIL_ITEM_CREATED = :"inbound_mail_item.created"

          # Occurs whenever an Inbound Mail Item is updated.
          INBOUND_MAIL_ITEM_UPDATED = :"inbound_mail_item.updated"

          # Occurs whenever an Inbound Real-Time Payments Request for Payment is created.
          INBOUND_REAL_TIME_PAYMENTS_REQUEST_FOR_PAYMENT_CREATED =
            :"inbound_real_time_payments_request_for_payment.created"

          # Occurs whenever an Inbound Real-Time Payments Request for Payment is updated.
          INBOUND_REAL_TIME_PAYMENTS_REQUEST_FOR_PAYMENT_UPDATED =
            :"inbound_real_time_payments_request_for_payment.updated"

          # Occurs whenever an Inbound Real-Time Payments Transfer is created.
          INBOUND_REAL_TIME_PAYMENTS_TRANSFER_CREATED = :"inbound_real_time_payments_transfer.created"

          # Occurs whenever an Inbound Real-Time Payments Transfer is updated.
          INBOUND_REAL_TIME_PAYMENTS_TRANSFER_UPDATED = :"inbound_real_time_payments_transfer.updated"

          # Occurs whenever an Inbound Wire Drawdown Request is created.
          INBOUND_WIRE_DRAWDOWN_REQUEST_CREATED = :"inbound_wire_drawdown_request.created"

          # Occurs whenever an Inbound Wire Transfer is created.
          INBOUND_WIRE_TRANSFER_CREATED = :"inbound_wire_transfer.created"

          # Occurs whenever an Inbound Wire Transfer is updated.
          INBOUND_WIRE_TRANSFER_UPDATED = :"inbound_wire_transfer.updated"

          # Occurs whenever an Interest Rate Plan is created.
          INTEREST_RATE_PLAN_CREATED = :"interest_rate_plan.created"

          # Occurs whenever an Interest Rate Plan is updated.
          INTEREST_RATE_PLAN_UPDATED = :"interest_rate_plan.updated"

          # Occurs whenever an IntraFi Account Enrollment is created.
          INTRAFI_ACCOUNT_ENROLLMENT_CREATED = :"intrafi_account_enrollment.created"

          # Occurs whenever an IntraFi Account Enrollment is updated.
          INTRAFI_ACCOUNT_ENROLLMENT_UPDATED = :"intrafi_account_enrollment.updated"

          # Occurs whenever an IntraFi Exclusion is created.
          INTRAFI_EXCLUSION_CREATED = :"intrafi_exclusion.created"

          # Occurs whenever an IntraFi Exclusion is updated.
          INTRAFI_EXCLUSION_UPDATED = :"intrafi_exclusion.updated"

          # Occurs whenever a Loan Application is created.
          LOAN_APPLICATION_CREATED = :"loan_application.created"

          # Occurs whenever a Loan Application is updated.
          LOAN_APPLICATION_UPDATED = :"loan_application.updated"

          # Occurs whenever a Loan Distribution is created.
          LOAN_DISTRIBUTION_CREATED = :"loan_distribution.created"

          # Occurs whenever a Loan Draw is created.
          LOAN_DRAW_CREATED = :"loan_draw.created"

          # Occurs whenever a Loan Hold is created.
          LOAN_HOLD_CREATED = :"loan_hold.created"

          # Occurs whenever a Loan Hold is updated.
          LOAN_HOLD_UPDATED = :"loan_hold.updated"

          # Occurs whenever a Loan Obligation is created.
          LOAN_OBLIGATION_CREATED = :"loan_obligation.created"

          # Occurs whenever a Loan Offer is created.
          LOAN_OFFER_CREATED = :"loan_offer.created"

          # Occurs whenever a Loan Offer is updated.
          LOAN_OFFER_UPDATED = :"loan_offer.updated"

          # Occurs whenever a Loan Payment is created.
          LOAN_PAYMENT_CREATED = :"loan_payment.created"

          # Occurs whenever a Loan Purchase Offer is created.
          LOAN_PURCHASE_OFFER_CREATED = :"loan_purchase_offer.created"

          # Occurs whenever a Loan Purchase Offer is updated.
          LOAN_PURCHASE_OFFER_UPDATED = :"loan_purchase_offer.updated"

          # Occurs whenever a Loan Statement is created.
          LOAN_STATEMENT_CREATED = :"loan_statement.created"

          # Occurs whenever a Lockbox is created.
          LOCKBOX_CREATED = :"lockbox.created"

          # Occurs whenever a Lockbox is updated.
          LOCKBOX_UPDATED = :"lockbox.updated"

          # Occurs whenever a Lockbox Address is created.
          LOCKBOX_ADDRESS_CREATED = :"lockbox_address.created"

          # Occurs whenever a Lockbox Address is updated.
          LOCKBOX_ADDRESS_UPDATED = :"lockbox_address.updated"

          # Occurs whenever an OAuth Connection is created.
          OAUTH_CONNECTION_CREATED = :"oauth_connection.created"

          # Occurs whenever an OAuth Connection is deactivated.
          OAUTH_CONNECTION_DEACTIVATED = :"oauth_connection.deactivated"

          # Occurs whenever a Pending Transaction is created.
          PENDING_TRANSACTION_CREATED = :"pending_transaction.created"

          # Occurs whenever a Pending Transaction is updated.
          PENDING_TRANSACTION_UPDATED = :"pending_transaction.updated"

          # Occurs whenever a Physical Card is created.
          PHYSICAL_CARD_CREATED = :"physical_card.created"

          # Occurs whenever a Physical Card is updated.
          PHYSICAL_CARD_UPDATED = :"physical_card.updated"

          # Occurs whenever a Physical Card Profile is created.
          PHYSICAL_CARD_PROFILE_CREATED = :"physical_card_profile.created"

          # Occurs whenever a Physical Card Profile is updated.
          PHYSICAL_CARD_PROFILE_UPDATED = :"physical_card_profile.updated"

          # Occurs whenever a Physical Check is created.
          PHYSICAL_CHECK_CREATED = :"physical_check.created"

          # Occurs whenever a Physical Check is updated.
          PHYSICAL_CHECK_UPDATED = :"physical_check.updated"

          # Occurs whenever a Plaid Processor Token is created.
          PLAID_PROCESSOR_TOKEN_CREATED = :"plaid_processor_token.created"

          # Occurs whenever a Program is created.
          PROGRAM_CREATED = :"program.created"

          # Occurs whenever a Program is updated.
          PROGRAM_UPDATED = :"program.updated"

          # Occurs whenever a Proof of Authorization Request is created.
          PROOF_OF_AUTHORIZATION_REQUEST_CREATED = :"proof_of_authorization_request.created"

          # Occurs whenever a Proof of Authorization Request is updated.
          PROOF_OF_AUTHORIZATION_REQUEST_UPDATED = :"proof_of_authorization_request.updated"

          # Occurs whenever a Real-Time Decision is created in response to 3DS authentication challenges.
          REAL_TIME_DECISION_CARD_AUTHENTICATION_CHALLENGE_REQUESTED =
            :"real_time_decision.card_authentication_challenge_requested"

          # Occurs whenever a Real-Time Decision is created in response to 3DS authentication.
          REAL_TIME_DECISION_CARD_AUTHENTICATION_REQUESTED = :"real_time_decision.card_authentication_requested"

          # Occurs whenever a Real-Time Decision is created in response to a card authorization.
          REAL_TIME_DECISION_CARD_AUTHORIZATION_REQUESTED = :"real_time_decision.card_authorization_requested"

          # Occurs whenever a Real-Time Decision is created in response to a card balance inquiry.
          REAL_TIME_DECISION_CARD_BALANCE_INQUIRY_REQUESTED = :"real_time_decision.card_balance_inquiry_requested"

          # Occurs whenever a Real-Time Decision is created in response to a digital wallet requiring two-factor authentication.
          REAL_TIME_DECISION_DIGITAL_WALLET_AUTHENTICATION_REQUESTED =
            :"real_time_decision.digital_wallet_authentication_requested"

          # Occurs whenever a Real-Time Decision is created in response to a digital wallet provisioning attempt.
          REAL_TIME_DECISION_DIGITAL_WALLET_TOKEN_REQUESTED = :"real_time_decision.digital_wallet_token_requested"

          # Occurs whenever a Real-Time Payments Request for Payment is created.
          REAL_TIME_PAYMENTS_REQUEST_FOR_PAYMENT_CREATED = :"real_time_payments_request_for_payment.created"

          # Occurs whenever a Real-Time Payments Request for Payment is updated.
          REAL_TIME_PAYMENTS_REQUEST_FOR_PAYMENT_UPDATED = :"real_time_payments_request_for_payment.updated"

          # Occurs whenever a Real-Time Payments Transfer is created.
          REAL_TIME_PAYMENTS_TRANSFER_CREATED = :"real_time_payments_transfer.created"

          # Occurs whenever a Real-Time Payments Transfer is updated.
          REAL_TIME_PAYMENTS_TRANSFER_UPDATED = :"real_time_payments_transfer.updated"

          # Occurs whenever a Security Audit Log is created.
          SECURITY_AUDIT_LOG_CREATED = :"security_audit_log.created"

          # Occurs whenever a SEPA Instant Transfer is created.
          SEPA_INSTANT_TRANSFER_CREATED = :"sepa_instant_transfer.created"

          # Occurs whenever a SEPA Instant Transfer is updated.
          SEPA_INSTANT_TRANSFER_UPDATED = :"sepa_instant_transfer.updated"

          # Occurs whenever a Swift Transfer is created.
          SWIFT_TRANSFER_CREATED = :"swift_transfer.created"

          # Occurs whenever a Swift Transfer is updated.
          SWIFT_TRANSFER_UPDATED = :"swift_transfer.updated"

          # Occurs whenever a Transaction is created.
          TRANSACTION_CREATED = :"transaction.created"

          # Occurs whenever a UK Faster Payment System Transfer is created.
          UK_FASTER_PAYMENT_SYSTEM_TRANSFER_CREATED = :"uk_faster_payment_system_transfer.created"

          # Occurs whenever a UK Faster Payment System Transfer is updated.
          UK_FASTER_PAYMENT_SYSTEM_TRANSFER_UPDATED = :"uk_faster_payment_system_transfer.updated"

          # Occurs whenever a Wire Drawdown Request is created.
          WIRE_DRAWDOWN_REQUEST_CREATED = :"wire_drawdown_request.created"

          # Occurs whenever a Wire Drawdown Request is updated.
          WIRE_DRAWDOWN_REQUEST_UPDATED = :"wire_drawdown_request.updated"

          # Occurs whenever a Wire Transfer is created.
          WIRE_TRANSFER_CREATED = :"wire_transfer.created"

          # Occurs whenever a Wire Transfer is updated.
          WIRE_TRANSFER_UPDATED = :"wire_transfer.updated"

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end

      # This indicates if we'll send notifications to this subscription.
      #
      # @see Increase::Models::EventSubscription#status
      module Status
        extend Increase::Internal::Type::Enum

        # The subscription is active and Events will be delivered normally.
        ACTIVE = :active

        # The subscription is temporarily disabled and Events will not be delivered.
        DISABLED = :disabled

        # The subscription is permanently disabled and Events will not be delivered.
        DELETED = :deleted

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # A constant representing the object's type. For this resource it will always be
      # `event_subscription`.
      #
      # @see Increase::Models::EventSubscription#type
      module Type
        extend Increase::Internal::Type::Enum

        EVENT_SUBSCRIPTION = :event_subscription

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
