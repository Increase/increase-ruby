# frozen_string_literal: true

module Increase
  module Models
    # @see Increase::Resources::Events#list
    class EventListParams < Increase::Internal::Type::BaseModel
      extend Increase::Internal::Type::RequestParameters::Converter
      include Increase::Internal::Type::RequestParameters

      # @!attribute associated_object_id
      #   Filter Events to those belonging to the object with the provided identifier.
      #
      #   @return [String, nil]
      optional :associated_object_id, String

      # @!attribute category
      #
      #   @return [Increase::Models::EventListParams::Category, nil]
      optional :category, -> { Increase::EventListParams::Category }

      # @!attribute created_at
      #
      #   @return [Increase::Models::EventListParams::CreatedAt, nil]
      optional :created_at, -> { Increase::EventListParams::CreatedAt }

      # @!attribute cursor
      #   Return the page of entries after this one.
      #
      #   @return [String, nil]
      optional :cursor, String

      # @!attribute limit
      #   Limit the size of the list that is returned. The default is 100 objects and the
      #   maximum is 1,000.
      #
      #   Defaults to `100`.
      #
      #   @return [Integer, nil]
      optional :limit, Integer

      # @!attribute order_by
      #
      #   @return [Increase::Models::EventListParams::OrderBy, nil]
      optional :order_by, -> { Increase::EventListParams::OrderBy }

      # @!method initialize(associated_object_id: nil, category: nil, created_at: nil, cursor: nil, limit: nil, order_by: nil, request_options: {})
      #   @param associated_object_id [String]
      #     Filter Events to those belonging to the object with the provided identifier.
      #
      #   @param category [Increase::Models::EventListParams::Category]
      #
      #   @param created_at [Increase::Models::EventListParams::CreatedAt]
      #
      #   @param cursor [String] Return the page of entries after this one.
      #
      #   @param limit [Integer]
      #     Limit the size of the list that is returned. The default is 100 objects and the
      #     maximum is 1,000.
      #
      #     Defaults to `100`.
      #
      #   @param order_by [Increase::Models::EventListParams::OrderBy]
      #
      #   @param request_options [Increase::RequestOptions, Hash{Symbol=>Object}]

      class Category < Increase::Internal::Type::BaseModel
        # @!attribute in_
        #   Filter Events for those with the specified category or categories. For GET
        #   requests, this should be encoded as a comma-delimited string, such as
        #   `?in=one,two,three`.
        #
        #   @return [Array<Symbol, Increase::Models::EventListParams::Category::In>, nil]
        optional :in_,
                 -> { Increase::Internal::Type::ArrayOf[enum: Increase::EventListParams::Category::In] },
                 api_name: :in

        # @!method initialize(in_: nil)
        #   @param in_ [Array<Symbol, Increase::Models::EventListParams::Category::In>]
        #     Filter Events for those with the specified category or categories. For GET
        #     requests, this should be encoded as a comma-delimited string, such as
        #     `?in=one,two,three`.

        module In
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

      class CreatedAt < Increase::Internal::Type::BaseModel
        # @!attribute after
        #   Return results after this [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601)
        #   timestamp.
        #
        #   @return [Time, nil]
        optional :after, Time

        # @!attribute before
        #   Return results before this [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601)
        #   timestamp.
        #
        #   @return [Time, nil]
        optional :before, Time

        # @!attribute on_or_after
        #   Return results on or after this
        #   [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) timestamp.
        #
        #   @return [Time, nil]
        optional :on_or_after, Time

        # @!attribute on_or_before
        #   Return results on or before this
        #   [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) timestamp.
        #
        #   @return [Time, nil]
        optional :on_or_before, Time

        # @!method initialize(after: nil, before: nil, on_or_after: nil, on_or_before: nil)
        #   @param after [Time]
        #     Return results after this [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601)
        #     timestamp.
        #
        #   @param before [Time]
        #     Return results before this [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601)
        #     timestamp.
        #
        #   @param on_or_after [Time]
        #     Return results on or after this
        #     [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) timestamp.
        #
        #   @param on_or_before [Time]
        #     Return results on or before this
        #     [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) timestamp.
      end

      class OrderBy < Increase::Internal::Type::BaseModel
        # @!attribute direction
        #   The direction to order in.
        #
        #   Defaults to `ascending`.
        #
        #   @return [Symbol, Increase::Models::EventListParams::OrderBy::Direction, nil]
        optional :direction, enum: -> { Increase::EventListParams::OrderBy::Direction }

        # @!attribute field
        #   The field to order by.
        #
        #   @return [Symbol, Increase::Models::EventListParams::OrderBy::Field, nil]
        optional :field, enum: -> { Increase::EventListParams::OrderBy::Field }

        # @!method initialize(direction: nil, field: nil)
        #   @param direction [Symbol, Increase::Models::EventListParams::OrderBy::Direction]
        #     The direction to order in.
        #
        #     Defaults to `ascending`.
        #
        #   @param field [Symbol, Increase::Models::EventListParams::OrderBy::Field] The field to order by.

        # The direction to order in.
        #
        # Defaults to `ascending`.
        #
        # @see Increase::Models::EventListParams::OrderBy#direction
        module Direction
          extend Increase::Internal::Type::Enum

          # Ascending in value.
          ASCENDING = :ascending

          # Descending in value.
          DESCENDING = :descending

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # The field to order by.
        #
        # @see Increase::Models::EventListParams::OrderBy#field
        module Field
          extend Increase::Internal::Type::Enum

          # The time the Event was created.
          CREATED_AT = :created_at

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end
  end
end
