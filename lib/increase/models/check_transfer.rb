# frozen_string_literal: true

module Increase
  module Models
    # @see Increase::Resources::CheckTransfers#create
    class CheckTransfer < Increase::Internal::Type::BaseModel
      # @!attribute id
      #   The Check transfer's identifier.
      #
      #   @return [String]
      required :id, String

      # @!attribute account_id
      #   The identifier of the Account from which funds will be transferred.
      #
      #   @return [String]
      required :account_id, String

      # @!attribute account_number
      #   The account number printed on the check.
      #
      #   @return [String]
      required :account_number, String

      # @!attribute amount
      #   The transfer amount in USD cents.
      #
      #   @return [Integer]
      required :amount, Integer

      # @!attribute approval
      #   If your account requires approvals for transfers and the transfer was approved,
      #   this will contain details of the approval.
      #
      #   @return [Increase::Models::CheckTransfer::Approval, nil]
      required :approval, -> { Increase::CheckTransfer::Approval }, nil?: true

      # @!attribute approved_inbound_check_deposit_id
      #   If the Check Transfer was successfully deposited, this will contain the
      #   identifier of the Inbound Check Deposit object with details of the deposit. The
      #   Inbound Check Deposit object will have information about any associated
      #   Transactions for this Check Transfer.
      #
      #   @return [String, nil]
      required :approved_inbound_check_deposit_id, String, nil?: true

      # @!attribute balance_check
      #   How the account's available balance should be checked.
      #
      #   @return [Symbol, Increase::Models::CheckTransfer::BalanceCheck, nil]
      required :balance_check, enum: -> { Increase::CheckTransfer::BalanceCheck }, nil?: true

      # @!attribute cancellation
      #   If your account requires approvals for transfers and the transfer was not
      #   approved, this will contain details of the cancellation.
      #
      #   @return [Increase::Models::CheckTransfer::Cancellation, nil]
      required :cancellation, -> { Increase::CheckTransfer::Cancellation }, nil?: true

      # @!attribute check_number
      #   The check number printed on the check.
      #
      #   @return [String]
      required :check_number, String

      # @!attribute created_at
      #   The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
      #   the transfer was created.
      #
      #   @return [Time]
      required :created_at, Time

      # @!attribute created_by
      #   What object created the transfer, either via the API or the dashboard.
      #
      #   @return [Increase::Models::CheckTransfer::CreatedBy, nil]
      required :created_by, -> { Increase::CheckTransfer::CreatedBy }, nil?: true

      # @!attribute currency
      #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the check's
      #   currency.
      #
      #   @return [Symbol, Increase::Models::CheckTransfer::Currency]
      required :currency, enum: -> { Increase::CheckTransfer::Currency }

      # @!attribute fulfillment_method
      #   Whether Increase will print and mail the check or if you will do it yourself.
      #
      #   @return [Symbol, Increase::Models::CheckTransfer::FulfillmentMethod]
      required :fulfillment_method, enum: -> { Increase::CheckTransfer::FulfillmentMethod }

      # @!attribute idempotency_key
      #   The idempotency key you chose for this object. This value is unique across
      #   Increase and is used to ensure that a request is only processed once. Learn more
      #   about [idempotency](https://increase.com/documentation/idempotency-keys).
      #
      #   @return [String, nil]
      required :idempotency_key, String, nil?: true

      # @!attribute mailing
      #   Once the check has been mailed, this will contain details about the shipment.
      #   Only available when `fulfillment_method` is equal to `physical_check`.
      #
      #   @return [Increase::Models::CheckTransfer::Mailing, nil]
      required :mailing, -> { Increase::CheckTransfer::Mailing }, nil?: true

      # @!attribute pending_transaction_id
      #   The ID for the pending transaction representing the transfer. A pending
      #   transaction is created when the transfer
      #   [requires approval](https://increase.com/documentation/transfer-approvals#transfer-approvals)
      #   by someone else in your organization.
      #
      #   @return [String, nil]
      required :pending_transaction_id, String, nil?: true

      # @!attribute physical_check
      #   Details relating to the physical check that Increase will print and mail. Will
      #   be present if and only if `fulfillment_method` is equal to `physical_check`.
      #
      #   @return [Increase::Models::CheckTransfer::PhysicalCheck, nil]
      required :physical_check, -> { Increase::CheckTransfer::PhysicalCheck }, nil?: true

      # @!attribute returned_to_sender
      #   If the check cannot be delivered and is returned to an Increase-managed return
      #   address, this will contain additional details.
      #
      #   @return [Increase::Models::CheckTransfer::ReturnedToSender, nil]
      required :returned_to_sender, -> { Increase::CheckTransfer::ReturnedToSender }, nil?: true

      # @!attribute routing_number
      #   The routing number printed on the check.
      #
      #   @return [String]
      required :routing_number, String

      # @!attribute source_account_number_id
      #   The identifier of the Account Number from which to send the transfer and print
      #   on the check.
      #
      #   @return [String, nil]
      required :source_account_number_id, String, nil?: true

      # @!attribute status
      #   The lifecycle status of the transfer.
      #
      #   @return [Symbol, Increase::Models::CheckTransfer::Status]
      required :status, enum: -> { Increase::CheckTransfer::Status }

      # @!attribute stop_payment_request
      #   After a stop-payment is requested on the check, this will contain supplemental
      #   details.
      #
      #   @return [Increase::Models::CheckTransfer::StopPaymentRequest, nil]
      required :stop_payment_request, -> { Increase::CheckTransfer::StopPaymentRequest }, nil?: true

      # @!attribute submission
      #   Once the check has been submitted to our printer, this will contain details
      #   about the submission. Only available when `fulfillment_method` is equal to
      #   `physical_check`.
      #
      #   @return [Increase::Models::CheckTransfer::Submission, nil]
      required :submission, -> { Increase::CheckTransfer::Submission }, nil?: true

      # @!attribute third_party
      #   Details relating to the custom fulfillment you will perform. Will be present if
      #   and only if `fulfillment_method` is equal to `third_party`.
      #
      #   @return [Increase::Models::CheckTransfer::ThirdParty, nil]
      required :third_party, -> { Increase::CheckTransfer::ThirdParty }, nil?: true

      # @!attribute type
      #   A constant representing the object's type. For this resource it will always be
      #   `check_transfer`.
      #
      #   @return [Symbol, Increase::Models::CheckTransfer::Type]
      required :type, enum: -> { Increase::CheckTransfer::Type }

      # @!attribute valid_until_date
      #   If set, the check will be valid on or before this date. After this date, the
      #   check transfer will be automatically stopped and deposits will not be accepted.
      #   For checks printed by Increase, this date is included on the check as its
      #   expiration.
      #
      #   @return [Date, nil]
      required :valid_until_date, Date, nil?: true

      # @!method initialize(id:, account_id:, account_number:, amount:, approval:, approved_inbound_check_deposit_id:, balance_check:, cancellation:, check_number:, created_at:, created_by:, currency:, fulfillment_method:, idempotency_key:, mailing:, pending_transaction_id:, physical_check:, returned_to_sender:, routing_number:, source_account_number_id:, status:, stop_payment_request:, submission:, third_party:, type:, valid_until_date:)
      #   Check Transfers move funds from your Increase account by mailing a physical
      #   check.
      #
      #   @param id [String] The Check transfer's identifier.
      #
      #   @param account_id [String] The identifier of the Account from which funds will be transferred.
      #
      #   @param account_number [String] The account number printed on the check.
      #
      #   @param amount [Integer] The transfer amount in USD cents.
      #
      #   @param approval [Increase::Models::CheckTransfer::Approval, nil]
      #     If your account requires approvals for transfers and the transfer was approved,
      #     this will contain details of the approval.
      #
      #   @param approved_inbound_check_deposit_id [String, nil]
      #     If the Check Transfer was successfully deposited, this will contain the
      #     identifier of the Inbound Check Deposit object with details of the deposit. The
      #     Inbound Check Deposit object will have information about any associated
      #     Transactions for this Check Transfer.
      #
      #   @param balance_check [Symbol, Increase::Models::CheckTransfer::BalanceCheck, nil]
      #     How the account's available balance should be checked.
      #
      #   @param cancellation [Increase::Models::CheckTransfer::Cancellation, nil]
      #     If your account requires approvals for transfers and the transfer was not
      #     approved, this will contain details of the cancellation.
      #
      #   @param check_number [String] The check number printed on the check.
      #
      #   @param created_at [Time]
      #     The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
      #     the transfer was created.
      #
      #   @param created_by [Increase::Models::CheckTransfer::CreatedBy, nil]
      #     What object created the transfer, either via the API or the dashboard.
      #
      #   @param currency [Symbol, Increase::Models::CheckTransfer::Currency]
      #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the check's
      #     currency.
      #
      #   @param fulfillment_method [Symbol, Increase::Models::CheckTransfer::FulfillmentMethod]
      #     Whether Increase will print and mail the check or if you will do it yourself.
      #
      #   @param idempotency_key [String, nil]
      #     The idempotency key you chose for this object. This value is unique across
      #     Increase and is used to ensure that a request is only processed once. Learn more
      #     about [idempotency](https://increase.com/documentation/idempotency-keys).
      #
      #   @param mailing [Increase::Models::CheckTransfer::Mailing, nil]
      #     Once the check has been mailed, this will contain details about the shipment.
      #     Only available when `fulfillment_method` is equal to `physical_check`.
      #
      #   @param pending_transaction_id [String, nil]
      #     The ID for the pending transaction representing the transfer. A pending
      #     transaction is created when the transfer
      #     [requires approval](https://increase.com/documentation/transfer-approvals#transfer-approvals)
      #     by someone else in your organization.
      #
      #   @param physical_check [Increase::Models::CheckTransfer::PhysicalCheck, nil]
      #     Details relating to the physical check that Increase will print and mail. Will
      #     be present if and only if `fulfillment_method` is equal to `physical_check`.
      #
      #   @param returned_to_sender [Increase::Models::CheckTransfer::ReturnedToSender, nil]
      #     If the check cannot be delivered and is returned to an Increase-managed return
      #     address, this will contain additional details.
      #
      #   @param routing_number [String] The routing number printed on the check.
      #
      #   @param source_account_number_id [String, nil]
      #     The identifier of the Account Number from which to send the transfer and print
      #     on the check.
      #
      #   @param status [Symbol, Increase::Models::CheckTransfer::Status] The lifecycle status of the transfer.
      #
      #   @param stop_payment_request [Increase::Models::CheckTransfer::StopPaymentRequest, nil]
      #     After a stop-payment is requested on the check, this will contain supplemental
      #     details.
      #
      #   @param submission [Increase::Models::CheckTransfer::Submission, nil]
      #     Once the check has been submitted to our printer, this will contain details
      #     about the submission. Only available when `fulfillment_method` is equal to
      #     `physical_check`.
      #
      #   @param third_party [Increase::Models::CheckTransfer::ThirdParty, nil]
      #     Details relating to the custom fulfillment you will perform. Will be present if
      #     and only if `fulfillment_method` is equal to `third_party`.
      #
      #   @param type [Symbol, Increase::Models::CheckTransfer::Type]
      #     A constant representing the object's type. For this resource it will always be
      #     `check_transfer`.
      #
      #   @param valid_until_date [Date, nil]
      #     If set, the check will be valid on or before this date. After this date, the
      #     check transfer will be automatically stopped and deposits will not be accepted.
      #     For checks printed by Increase, this date is included on the check as its
      #     expiration.

      # @see Increase::Models::CheckTransfer#approval
      class Approval < Increase::Internal::Type::BaseModel
        # @!attribute approved_at
        #   The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
        #   the transfer was approved.
        #
        #   @return [Time]
        required :approved_at, Time

        # @!attribute approved_by
        #   If the Transfer was approved by a user in the dashboard, the email address of
        #   that user.
        #
        #   @return [String, nil]
        required :approved_by, String, nil?: true

        # @!method initialize(approved_at:, approved_by:)
        #   If your account requires approvals for transfers and the transfer was approved,
        #   this will contain details of the approval.
        #
        #   @param approved_at [Time]
        #     The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
        #     the transfer was approved.
        #
        #   @param approved_by [String, nil]
        #     If the Transfer was approved by a user in the dashboard, the email address of
        #     that user.
      end

      # How the account's available balance should be checked.
      #
      # @see Increase::Models::CheckTransfer#balance_check
      module BalanceCheck
        extend Increase::Internal::Type::Enum

        # The available balance of the account must be at least the amount of the check, and a Pending Transaction will be created for the full amount. This is the default behavior if `balance_check` is omitted.
        FULL = :full

        # No balance check will performed when the check transfer is initiated. A zero-dollar Pending Transaction will be created. The balance will still be checked when the Inbound Check Deposit is created.
        NONE = :none

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # @see Increase::Models::CheckTransfer#cancellation
      class Cancellation < Increase::Internal::Type::BaseModel
        # @!attribute canceled_at
        #   The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
        #   the Transfer was canceled.
        #
        #   @return [Time]
        required :canceled_at, Time

        # @!attribute canceled_by
        #   If the Transfer was canceled by a user in the dashboard, the email address of
        #   that user.
        #
        #   @return [String, nil]
        required :canceled_by, String, nil?: true

        # @!method initialize(canceled_at:, canceled_by:)
        #   If your account requires approvals for transfers and the transfer was not
        #   approved, this will contain details of the cancellation.
        #
        #   @param canceled_at [Time]
        #     The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
        #     the Transfer was canceled.
        #
        #   @param canceled_by [String, nil]
        #     If the Transfer was canceled by a user in the dashboard, the email address of
        #     that user.
      end

      # @see Increase::Models::CheckTransfer#created_by
      class CreatedBy < Increase::Internal::Type::BaseModel
        # @!attribute category
        #   The type of object that created this transfer.
        #
        #   @return [Symbol, Increase::Models::CheckTransfer::CreatedBy::Category]
        required :category, enum: -> { Increase::CheckTransfer::CreatedBy::Category }

        # @!attribute api_key
        #   If present, details about the API key that created the transfer.
        #
        #   @return [Increase::Models::CheckTransfer::CreatedBy::APIKey, nil]
        optional :api_key, -> { Increase::CheckTransfer::CreatedBy::APIKey }, nil?: true

        # @!attribute oauth_application
        #   If present, details about the OAuth Application that created the transfer.
        #
        #   @return [Increase::Models::CheckTransfer::CreatedBy::OAuthApplication, nil]
        optional :oauth_application, -> { Increase::CheckTransfer::CreatedBy::OAuthApplication }, nil?: true

        # @!attribute user
        #   If present, details about the User that created the transfer.
        #
        #   @return [Increase::Models::CheckTransfer::CreatedBy::User, nil]
        optional :user, -> { Increase::CheckTransfer::CreatedBy::User }, nil?: true

        # @!method initialize(category:, api_key: nil, oauth_application: nil, user: nil)
        #   What object created the transfer, either via the API or the dashboard.
        #
        #   @param category [Symbol, Increase::Models::CheckTransfer::CreatedBy::Category]
        #     The type of object that created this transfer.
        #
        #   @param api_key [Increase::Models::CheckTransfer::CreatedBy::APIKey, nil]
        #     If present, details about the API key that created the transfer.
        #
        #   @param oauth_application [Increase::Models::CheckTransfer::CreatedBy::OAuthApplication, nil]
        #     If present, details about the OAuth Application that created the transfer.
        #
        #   @param user [Increase::Models::CheckTransfer::CreatedBy::User, nil]
        #     If present, details about the User that created the transfer.

        # The type of object that created this transfer.
        #
        # @see Increase::Models::CheckTransfer::CreatedBy#category
        module Category
          extend Increase::Internal::Type::Enum

          # An API key. Details will be under the `api_key` object.
          API_KEY = :api_key

          # An OAuth application you connected to Increase. Details will be under the `oauth_application` object.
          OAUTH_APPLICATION = :oauth_application

          # A User in the Increase dashboard. Details will be under the `user` object.
          USER = :user

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see Increase::Models::CheckTransfer::CreatedBy#api_key
        class APIKey < Increase::Internal::Type::BaseModel
          # @!attribute description
          #   The description set for the API key when it was created.
          #
          #   @return [String, nil]
          required :description, String, nil?: true

          # @!method initialize(description:)
          #   If present, details about the API key that created the transfer.
          #
          #   @param description [String, nil] The description set for the API key when it was created.
        end

        # @see Increase::Models::CheckTransfer::CreatedBy#oauth_application
        class OAuthApplication < Increase::Internal::Type::BaseModel
          # @!attribute name
          #   The name of the OAuth Application.
          #
          #   @return [String]
          required :name, String

          # @!method initialize(name:)
          #   If present, details about the OAuth Application that created the transfer.
          #
          #   @param name [String] The name of the OAuth Application.
        end

        # @see Increase::Models::CheckTransfer::CreatedBy#user
        class User < Increase::Internal::Type::BaseModel
          # @!attribute email
          #   The email address of the User.
          #
          #   @return [String]
          required :email, String

          # @!method initialize(email:)
          #   If present, details about the User that created the transfer.
          #
          #   @param email [String] The email address of the User.
        end
      end

      # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the check's
      # currency.
      #
      # @see Increase::Models::CheckTransfer#currency
      module Currency
        extend Increase::Internal::Type::Enum

        # US Dollar (USD)
        USD = :USD

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # Whether Increase will print and mail the check or if you will do it yourself.
      #
      # @see Increase::Models::CheckTransfer#fulfillment_method
      module FulfillmentMethod
        extend Increase::Internal::Type::Enum

        # Increase will print and mail a physical check.
        PHYSICAL_CHECK = :physical_check

        # Increase will not print a check; you are responsible for printing and mailing a check with the provided account number, routing number, check number, and amount.
        THIRD_PARTY = :third_party

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # @see Increase::Models::CheckTransfer#mailing
      class Mailing < Increase::Internal::Type::BaseModel
        # @!attribute mailed_at
        #   The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
        #   the check was mailed.
        #
        #   @return [Time]
        required :mailed_at, Time

        # @!method initialize(mailed_at:)
        #   Once the check has been mailed, this will contain details about the shipment.
        #   Only available when `fulfillment_method` is equal to `physical_check`.
        #
        #   @param mailed_at [Time]
        #     The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
        #     the check was mailed.
      end

      # @see Increase::Models::CheckTransfer#physical_check
      class PhysicalCheck < Increase::Internal::Type::BaseModel
        # @!attribute attachment_file_id
        #   The ID of the file for the check attachment.
        #
        #   @return [String, nil]
        required :attachment_file_id, String, nil?: true

        # @!attribute check_voucher_image_file_id
        #   The ID of the file for the check voucher image.
        #
        #   @return [String, nil]
        required :check_voucher_image_file_id, String, nil?: true

        # @!attribute mailing_address
        #   Details for where Increase will mail the check.
        #
        #   @return [Increase::Models::CheckTransfer::PhysicalCheck::MailingAddress]
        required :mailing_address, -> { Increase::CheckTransfer::PhysicalCheck::MailingAddress }

        # @!attribute memo
        #   The descriptor that will be printed on the memo field on the check.
        #
        #   @return [String, nil]
        required :memo, String, nil?: true

        # @!attribute note
        #   The descriptor that will be printed on the letter included with the check.
        #
        #   @return [String, nil]
        required :note, String, nil?: true

        # @!attribute payee
        #   Identifies who the check is payable to. Each element represents a line. The
        #   lines are printed in the Pay to the Order Of section of the check.
        #
        #   @return [Array<Increase::Models::CheckTransfer::PhysicalCheck::Payee>]
        required :payee, -> { Increase::Internal::Type::ArrayOf[Increase::CheckTransfer::PhysicalCheck::Payee] }

        # @!attribute payer
        #   Identifies who is paying the check. Each element represents a line. The lines
        #   are printed in the top-left corner of the check.
        #
        #   @return [Array<Increase::Models::CheckTransfer::PhysicalCheck::Payer>]
        required :payer, -> { Increase::Internal::Type::ArrayOf[Increase::CheckTransfer::PhysicalCheck::Payer] }

        # @!attribute physical_check_batch_id
        #   The identifier of the Physical Check Batch that this check is a part of.
        #
        #   @return [String, nil]
        required :physical_check_batch_id, String, nil?: true

        # @!attribute return_address
        #   The return address to be printed on the check.
        #
        #   @return [Increase::Models::CheckTransfer::PhysicalCheck::ReturnAddress]
        required :return_address, -> { Increase::CheckTransfer::PhysicalCheck::ReturnAddress }

        # @!attribute return_address_name
        #   A custom name printed above the Increase-managed return address.
        #
        #   @return [String, nil]
        required :return_address_name, String, nil?: true

        # @!attribute shipping_method
        #   The shipping method for the check.
        #
        #   @return [Symbol, Increase::Models::CheckTransfer::PhysicalCheck::ShippingMethod]
        required :shipping_method, enum: -> { Increase::CheckTransfer::PhysicalCheck::ShippingMethod }

        # @!attribute signature
        #   The signature that will appear on the check.
        #
        #   @return [Increase::Models::CheckTransfer::PhysicalCheck::Signature]
        required :signature, -> { Increase::CheckTransfer::PhysicalCheck::Signature }

        # @!attribute tracking_updates
        #   Tracking updates relating to the physical check's delivery. Sorted by
        #   `created_at` in ascending order.
        #
        #   @return [Array<Increase::Models::CheckTransfer::PhysicalCheck::TrackingUpdate>]
        required :tracking_updates,
                 -> { Increase::Internal::Type::ArrayOf[Increase::CheckTransfer::PhysicalCheck::TrackingUpdate] }

        # @!method initialize(attachment_file_id:, check_voucher_image_file_id:, mailing_address:, memo:, note:, payee:, payer:, physical_check_batch_id:, return_address:, return_address_name:, shipping_method:, signature:, tracking_updates:)
        #   Details relating to the physical check that Increase will print and mail. Will
        #   be present if and only if `fulfillment_method` is equal to `physical_check`.
        #
        #   @param attachment_file_id [String, nil] The ID of the file for the check attachment.
        #
        #   @param check_voucher_image_file_id [String, nil] The ID of the file for the check voucher image.
        #
        #   @param mailing_address [Increase::Models::CheckTransfer::PhysicalCheck::MailingAddress]
        #     Details for where Increase will mail the check.
        #
        #   @param memo [String, nil] The descriptor that will be printed on the memo field on the check.
        #
        #   @param note [String, nil] The descriptor that will be printed on the letter included with the check.
        #
        #   @param payee [Array<Increase::Models::CheckTransfer::PhysicalCheck::Payee>]
        #     Identifies who the check is payable to. Each element represents a line. The
        #     lines are printed in the Pay to the Order Of section of the check.
        #
        #   @param payer [Array<Increase::Models::CheckTransfer::PhysicalCheck::Payer>]
        #     Identifies who is paying the check. Each element represents a line. The lines
        #     are printed in the top-left corner of the check.
        #
        #   @param physical_check_batch_id [String, nil]
        #     The identifier of the Physical Check Batch that this check is a part of.
        #
        #   @param return_address [Increase::Models::CheckTransfer::PhysicalCheck::ReturnAddress]
        #     The return address to be printed on the check.
        #
        #   @param return_address_name [String, nil] A custom name printed above the Increase-managed return address.
        #
        #   @param shipping_method [Symbol, Increase::Models::CheckTransfer::PhysicalCheck::ShippingMethod]
        #     The shipping method for the check.
        #
        #   @param signature [Increase::Models::CheckTransfer::PhysicalCheck::Signature]
        #     The signature that will appear on the check.
        #
        #   @param tracking_updates [Array<Increase::Models::CheckTransfer::PhysicalCheck::TrackingUpdate>]
        #     Tracking updates relating to the physical check's delivery. Sorted by
        #     `created_at` in ascending order.

        # @see Increase::Models::CheckTransfer::PhysicalCheck#mailing_address
        class MailingAddress < Increase::Internal::Type::BaseModel
          # @!attribute city
          #   The city of the check's destination.
          #
          #   @return [String]
          required :city, String

          # @!attribute line1
          #   The street address of the check's destination.
          #
          #   @return [String]
          required :line1, String

          # @!attribute line2
          #   The second line of the address of the check's destination.
          #
          #   @return [String, nil]
          required :line2, String, nil?: true

          # @!attribute name
          #   The name component of the check's mailing address.
          #
          #   @return [String]
          required :name, String

          # @!attribute phone
          #   The phone number to be used in case of delivery issues at the check's mailing
          #   address. Only used for FedEx overnight shipping.
          #
          #   @return [String, nil]
          required :phone, String, nil?: true

          # @!attribute postal_code
          #   The postal code of the check's destination.
          #
          #   @return [String]
          required :postal_code, String

          # @!attribute state
          #   The state of the check's destination.
          #
          #   @return [String]
          required :state, String

          # @!method initialize(city:, line1:, line2:, name:, phone:, postal_code:, state:)
          #   Details for where Increase will mail the check.
          #
          #   @param city [String] The city of the check's destination.
          #
          #   @param line1 [String] The street address of the check's destination.
          #
          #   @param line2 [String, nil] The second line of the address of the check's destination.
          #
          #   @param name [String] The name component of the check's mailing address.
          #
          #   @param phone [String, nil]
          #     The phone number to be used in case of delivery issues at the check's mailing
          #     address. Only used for FedEx overnight shipping.
          #
          #   @param postal_code [String] The postal code of the check's destination.
          #
          #   @param state [String] The state of the check's destination.
        end

        class Payee < Increase::Internal::Type::BaseModel
          # @!attribute contents
          #   The contents of the line.
          #
          #   @return [String]
          required :contents, String

          # @!method initialize(contents:)
          #   @param contents [String] The contents of the line.
        end

        class Payer < Increase::Internal::Type::BaseModel
          # @!attribute contents
          #   The contents of the line.
          #
          #   @return [String]
          required :contents, String

          # @!method initialize(contents:)
          #   @param contents [String] The contents of the line.
        end

        # @see Increase::Models::CheckTransfer::PhysicalCheck#return_address
        class ReturnAddress < Increase::Internal::Type::BaseModel
          # @!attribute city
          #   The city of the return address.
          #
          #   @return [String]
          required :city, String

          # @!attribute line1
          #   The first line of the return address.
          #
          #   @return [String]
          required :line1, String

          # @!attribute line2
          #   The second line of the return address.
          #
          #   @return [String, nil]
          required :line2, String, nil?: true

          # @!attribute name
          #   The name component of the check's return address.
          #
          #   @return [String]
          required :name, String

          # @!attribute phone
          #   The shipper's phone number to be used in case of delivery issues. Only used for
          #   FedEx overnight shipping.
          #
          #   @return [String, nil]
          required :phone, String, nil?: true

          # @!attribute postal_code
          #   The postal code of the return address.
          #
          #   @return [String]
          required :postal_code, String

          # @!attribute state
          #   The state of the return address.
          #
          #   @return [String]
          required :state, String

          # @!method initialize(city:, line1:, line2:, name:, phone:, postal_code:, state:)
          #   The return address to be printed on the check.
          #
          #   @param city [String] The city of the return address.
          #
          #   @param line1 [String] The first line of the return address.
          #
          #   @param line2 [String, nil] The second line of the return address.
          #
          #   @param name [String] The name component of the check's return address.
          #
          #   @param phone [String, nil]
          #     The shipper's phone number to be used in case of delivery issues. Only used for
          #     FedEx overnight shipping.
          #
          #   @param postal_code [String] The postal code of the return address.
          #
          #   @param state [String] The state of the return address.
        end

        # The shipping method for the check.
        #
        # @see Increase::Models::CheckTransfer::PhysicalCheck#shipping_method
        module ShippingMethod
          extend Increase::Internal::Type::Enum

          # USPS First Class
          USPS_FIRST_CLASS = :usps_first_class

          # FedEx Overnight
          FEDEX_OVERNIGHT = :fedex_overnight

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see Increase::Models::CheckTransfer::PhysicalCheck#signature
        class Signature < Increase::Internal::Type::BaseModel
          # @!attribute image_file_id
          #   The ID of a File containing a PNG of the signature.
          #
          #   @return [String, nil]
          required :image_file_id, String, nil?: true

          # @!attribute text
          #   The text that will appear as the signature on the check in cursive font.
          #
          #   @return [String, nil]
          required :text, String, nil?: true

          # @!method initialize(image_file_id:, text:)
          #   The signature that will appear on the check.
          #
          #   @param image_file_id [String, nil] The ID of a File containing a PNG of the signature.
          #
          #   @param text [String, nil] The text that will appear as the signature on the check in cursive font.
        end

        class TrackingUpdate < Increase::Internal::Type::BaseModel
          # @!attribute carrier_estimated_delivery_at
          #   The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time when the
          #   carrier expects the check to be delivered.
          #
          #   @return [Time, nil]
          required :carrier_estimated_delivery_at, Time, nil?: true

          # @!attribute category
          #   The type of tracking event.
          #
          #   @return [Symbol, Increase::Models::CheckTransfer::PhysicalCheck::TrackingUpdate::Category]
          required :category, enum: -> { Increase::CheckTransfer::PhysicalCheck::TrackingUpdate::Category }

          # @!attribute country
          #   The ISO 3166-1 alpha-2 country code for the country where the event took place.
          #
          #   @return [String]
          required :country, String

          # @!attribute created_at
          #   The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
          #   the tracking event took place.
          #
          #   @return [Time]
          required :created_at, Time

          # @!attribute postal_code
          #   The postal code where the event took place.
          #
          #   @return [String]
          required :postal_code, String

          # @!method initialize(carrier_estimated_delivery_at:, category:, country:, created_at:, postal_code:)
          #   @param carrier_estimated_delivery_at [Time, nil]
          #     The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time when the
          #     carrier expects the check to be delivered.
          #
          #   @param category [Symbol, Increase::Models::CheckTransfer::PhysicalCheck::TrackingUpdate::Category]
          #     The type of tracking event.
          #
          #   @param country [String] The ISO 3166-1 alpha-2 country code for the country where the event took place.
          #
          #   @param created_at [Time]
          #     The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
          #     the tracking event took place.
          #
          #   @param postal_code [String] The postal code where the event took place.

          # The type of tracking event.
          #
          # @see Increase::Models::CheckTransfer::PhysicalCheck::TrackingUpdate#category
          module Category
            extend Increase::Internal::Type::Enum

            # The check is in transit.
            IN_TRANSIT = :in_transit

            # The check has been processed for delivery.
            PROCESSED_FOR_DELIVERY = :processed_for_delivery

            # The check has been delivered. Note that some couriers track delivery status based on driver location data rather than an explicit scan. While uncommon, a single check may have more than one delivered event.
            DELIVERED = :delivered

            # There is an issue preventing delivery. The delivery will be attempted again if possible. If the issue cannot be resolved, the check will be rerouted to the return address.
            DELIVERY_ISSUE = :delivery_issue

            # The check has been rerouted to the return address.
            RETURNING_TO_SENDER = :returning_to_sender

            # The check has been delivered to the return address.
            RETURNED_TO_SENDER = :returned_to_sender

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end
      end

      # @see Increase::Models::CheckTransfer#returned_to_sender
      class ReturnedToSender < Increase::Internal::Type::BaseModel
        # @!attribute scan_file_id
        #   A scan of the returned check and its envelope. Occasionally, this will include
        #   information related to a forwarding address or alternate instructions to process
        #   the payment.
        #
        #   @return [String]
        required :scan_file_id, String

        # @!method initialize(scan_file_id:)
        #   If the check cannot be delivered and is returned to an Increase-managed return
        #   address, this will contain additional details.
        #
        #   @param scan_file_id [String]
        #     A scan of the returned check and its envelope. Occasionally, this will include
        #     information related to a forwarding address or alternate instructions to process
        #     the payment.
      end

      # The lifecycle status of the transfer.
      #
      # @see Increase::Models::CheckTransfer#status
      module Status
        extend Increase::Internal::Type::Enum

        # The transfer is awaiting approval.
        PENDING_APPROVAL = :pending_approval

        # The transfer has been canceled.
        CANCELED = :canceled

        # The transfer is waiting for its Physical Check Batch to be completed.
        PENDING_BATCH_COMPLETING = :pending_batch_completing

        # The transfer is pending submission.
        PENDING_SUBMISSION = :pending_submission

        # The transfer is pending review by Increase.
        PENDING_REVIEWING = :pending_reviewing

        # The transfer requires attention from an Increase operator.
        REQUIRES_ATTENTION = :requires_attention

        # The transfer has been rejected.
        REJECTED = :rejected

        # The check is queued for mailing.
        PENDING_MAILING = :pending_mailing

        # The check has been mailed.
        MAILED = :mailed

        # The check has been deposited.
        DEPOSITED = :deposited

        # A stop-payment was requested for this check.
        STOPPED = :stopped

        # The transfer has been returned.
        RETURNED = :returned

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # @see Increase::Models::CheckTransfer#stop_payment_request
      class StopPaymentRequest < Increase::Internal::Type::BaseModel
        # @!attribute reason
        #   The reason why this transfer was stopped.
        #
        #   @return [Symbol, Increase::Models::CheckTransfer::StopPaymentRequest::Reason]
        required :reason, enum: -> { Increase::CheckTransfer::StopPaymentRequest::Reason }

        # @!attribute requested_at
        #   The time the stop-payment was requested.
        #
        #   @return [Time]
        required :requested_at, Time

        # @!attribute transfer_id
        #   The ID of the check transfer that was stopped.
        #
        #   @return [String]
        required :transfer_id, String

        # @!attribute type
        #   A constant representing the object's type. For this resource it will always be
        #   `check_transfer_stop_payment_request`.
        #
        #   @return [Symbol, Increase::Models::CheckTransfer::StopPaymentRequest::Type]
        required :type, enum: -> { Increase::CheckTransfer::StopPaymentRequest::Type }

        # @!method initialize(reason:, requested_at:, transfer_id:, type:)
        #   After a stop-payment is requested on the check, this will contain supplemental
        #   details.
        #
        #   @param reason [Symbol, Increase::Models::CheckTransfer::StopPaymentRequest::Reason]
        #     The reason why this transfer was stopped.
        #
        #   @param requested_at [Time] The time the stop-payment was requested.
        #
        #   @param transfer_id [String] The ID of the check transfer that was stopped.
        #
        #   @param type [Symbol, Increase::Models::CheckTransfer::StopPaymentRequest::Type]
        #     A constant representing the object's type. For this resource it will always be
        #     `check_transfer_stop_payment_request`.

        # The reason why this transfer was stopped.
        #
        # @see Increase::Models::CheckTransfer::StopPaymentRequest#reason
        module Reason
          extend Increase::Internal::Type::Enum

          # The check could not be delivered.
          MAIL_DELIVERY_FAILED = :mail_delivery_failed

          # The check was canceled by an Increase operator who will provide details out-of-band.
          REJECTED_BY_INCREASE = :rejected_by_increase

          # The check was not authorized.
          NOT_AUTHORIZED = :not_authorized

          # The check was stopped for `valid_until_date` being in the past.
          VALID_UNTIL_DATE_PASSED = :valid_until_date_passed

          # The check was stopped for another reason.
          UNKNOWN = :unknown

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # A constant representing the object's type. For this resource it will always be
        # `check_transfer_stop_payment_request`.
        #
        # @see Increase::Models::CheckTransfer::StopPaymentRequest#type
        module Type
          extend Increase::Internal::Type::Enum

          CHECK_TRANSFER_STOP_PAYMENT_REQUEST = :check_transfer_stop_payment_request

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end

      # @see Increase::Models::CheckTransfer#submission
      class Submission < Increase::Internal::Type::BaseModel
        # @!attribute preview_file_id
        #   The ID of the file corresponding to an image of the check that was mailed, if
        #   available.
        #
        #   @return [String, nil]
        required :preview_file_id, String, nil?: true

        # @!attribute submitted_address
        #   The address we submitted to the printer. This is what is physically printed on
        #   the check.
        #
        #   @return [Increase::Models::CheckTransfer::Submission::SubmittedAddress]
        required :submitted_address, -> { Increase::CheckTransfer::Submission::SubmittedAddress }

        # @!attribute submitted_at
        #   When this check was submitted to our check printer.
        #
        #   @return [Time]
        required :submitted_at, Time

        # @!attribute tracking_number
        #   The tracking number for the check shipment.
        #
        #   @return [String, nil]
        required :tracking_number, String, nil?: true

        # @!method initialize(preview_file_id:, submitted_address:, submitted_at:, tracking_number:)
        #   Once the check has been submitted to our printer, this will contain details
        #   about the submission. Only available when `fulfillment_method` is equal to
        #   `physical_check`.
        #
        #   @param preview_file_id [String, nil]
        #     The ID of the file corresponding to an image of the check that was mailed, if
        #     available.
        #
        #   @param submitted_address [Increase::Models::CheckTransfer::Submission::SubmittedAddress]
        #     The address we submitted to the printer. This is what is physically printed on
        #     the check.
        #
        #   @param submitted_at [Time] When this check was submitted to our check printer.
        #
        #   @param tracking_number [String, nil] The tracking number for the check shipment.

        # @see Increase::Models::CheckTransfer::Submission#submitted_address
        class SubmittedAddress < Increase::Internal::Type::BaseModel
          # @!attribute city
          #   The submitted address city.
          #
          #   @return [String]
          required :city, String

          # @!attribute line1
          #   The submitted address line 1.
          #
          #   @return [String]
          required :line1, String

          # @!attribute line2
          #   The submitted address line 2.
          #
          #   @return [String, nil]
          required :line2, String, nil?: true

          # @!attribute recipient_name
          #   The submitted recipient name.
          #
          #   @return [String]
          required :recipient_name, String

          # @!attribute state
          #   The submitted address state.
          #
          #   @return [String]
          required :state, String

          # @!attribute zip
          #   The submitted address zip.
          #
          #   @return [String]
          required :zip, String

          # @!method initialize(city:, line1:, line2:, recipient_name:, state:, zip:)
          #   The address we submitted to the printer. This is what is physically printed on
          #   the check.
          #
          #   @param city [String] The submitted address city.
          #
          #   @param line1 [String] The submitted address line 1.
          #
          #   @param line2 [String, nil] The submitted address line 2.
          #
          #   @param recipient_name [String] The submitted recipient name.
          #
          #   @param state [String] The submitted address state.
          #
          #   @param zip [String] The submitted address zip.
        end
      end

      # @see Increase::Models::CheckTransfer#third_party
      class ThirdParty < Increase::Internal::Type::BaseModel
        # @!attribute recipient_name
        #   The name that you will print on the check.
        #
        #   @return [String, nil]
        required :recipient_name, String, nil?: true

        # @!method initialize(recipient_name:)
        #   Details relating to the custom fulfillment you will perform. Will be present if
        #   and only if `fulfillment_method` is equal to `third_party`.
        #
        #   @param recipient_name [String, nil] The name that you will print on the check.
      end

      # A constant representing the object's type. For this resource it will always be
      # `check_transfer`.
      #
      # @see Increase::Models::CheckTransfer#type
      module Type
        extend Increase::Internal::Type::Enum

        CHECK_TRANSFER = :check_transfer

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
