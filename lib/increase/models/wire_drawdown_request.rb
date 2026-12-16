# frozen_string_literal: true

module Increase
  module Models
    # @see Increase::Resources::WireDrawdownRequests#create
    class WireDrawdownRequest < Increase::Internal::Type::BaseModel
      # @!attribute id
      #   The Wire drawdown request identifier.
      #
      #   @return [String]
      required :id, String

      # @!attribute account_id
      #   The Account to which the debtor—the recipient of this request—is being requested
      #   to send funds.
      #
      #   @return [String]
      required :account_id, String

      # @!attribute account_number_id
      #   The Account Number to which the debtor—the recipient of this request—is being
      #   requested to send funds.
      #
      #   @return [String]
      required :account_number_id, String

      # @!attribute amount
      #   The amount being requested in cents.
      #
      #   @return [Integer]
      required :amount, Integer

      # @!attribute created_at
      #   The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
      #   the wire drawdown request was created.
      #
      #   @return [Time]
      required :created_at, Time

      # @!attribute creditor_address
      #   The creditor's address.
      #
      #   @return [Increase::Models::WireDrawdownRequest::CreditorAddress]
      required :creditor_address, -> { Increase::WireDrawdownRequest::CreditorAddress }

      # @!attribute creditor_name
      #   The creditor's name.
      #
      #   @return [String]
      required :creditor_name, String

      # @!attribute currency
      #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the amount being
      #   requested. Will always be "USD".
      #
      #   @return [String]
      required :currency, String

      # @!attribute debtor_account_number
      #   The debtor's account number.
      #
      #   @return [String]
      required :debtor_account_number, String

      # @!attribute debtor_address
      #   The debtor's address.
      #
      #   @return [Increase::Models::WireDrawdownRequest::DebtorAddress]
      required :debtor_address, -> { Increase::WireDrawdownRequest::DebtorAddress }

      # @!attribute debtor_external_account_id
      #   The debtor's external account identifier.
      #
      #   @return [String, nil]
      required :debtor_external_account_id, String, nil?: true

      # @!attribute debtor_name
      #   The debtor's name.
      #
      #   @return [String]
      required :debtor_name, String

      # @!attribute debtor_routing_number
      #   The debtor's routing number.
      #
      #   @return [String]
      required :debtor_routing_number, String

      # @!attribute end_to_end_identification
      #   A free-form reference string set by the sender, to be mirrored back in the
      #   subsequent wire transfer.
      #
      #   @return [String, nil]
      required :end_to_end_identification, String, nil?: true

      # @!attribute fulfillment_inbound_wire_transfer_id
      #   If the recipient fulfills the drawdown request by sending funds, then this will
      #   be the identifier of the corresponding Inbound Wire Transfer.
      #
      #   @return [String, nil]
      required :fulfillment_inbound_wire_transfer_id, String, nil?: true

      # @!attribute idempotency_key
      #   The idempotency key you chose for this object. This value is unique across
      #   Increase and is used to ensure that a request is only processed once. Learn more
      #   about [idempotency](https://increase.com/documentation/idempotency-keys).
      #
      #   @return [String, nil]
      required :idempotency_key, String, nil?: true

      # @!attribute refusal
      #   If the debtor refuses the drawdown request, this will contain supplemental
      #   details.
      #
      #   @return [Increase::Models::WireDrawdownRequest::Refusal, nil]
      required :refusal, -> { Increase::WireDrawdownRequest::Refusal }, nil?: true

      # @!attribute status
      #   The lifecycle status of the drawdown request.
      #
      #   @return [Symbol, Increase::Models::WireDrawdownRequest::Status]
      required :status, enum: -> { Increase::WireDrawdownRequest::Status }

      # @!attribute submission
      #   After the drawdown request is submitted to Fedwire, this will contain
      #   supplemental details.
      #
      #   @return [Increase::Models::WireDrawdownRequest::Submission, nil]
      required :submission, -> { Increase::WireDrawdownRequest::Submission }, nil?: true

      # @!attribute type
      #   A constant representing the object's type. For this resource it will always be
      #   `wire_drawdown_request`.
      #
      #   @return [Symbol, Increase::Models::WireDrawdownRequest::Type]
      required :type, enum: -> { Increase::WireDrawdownRequest::Type }

      # @!attribute unique_end_to_end_transaction_reference
      #   The unique end-to-end transaction reference
      #   ([UETR](https://www.swift.com/payments/what-unique-end-end-transaction-reference-uetr))
      #   of the drawdown request.
      #
      #   @return [String, nil]
      required :unique_end_to_end_transaction_reference, String, nil?: true

      # @!attribute unstructured_remittance_information
      #   Remittance information the debtor will see as part of the drawdown request.
      #
      #   @return [String]
      required :unstructured_remittance_information, String

      # @!method initialize(id:, account_id:, account_number_id:, amount:, created_at:, creditor_address:, creditor_name:, currency:, debtor_account_number:, debtor_address:, debtor_external_account_id:, debtor_name:, debtor_routing_number:, end_to_end_identification:, fulfillment_inbound_wire_transfer_id:, idempotency_key:, refusal:, status:, submission:, type:, unique_end_to_end_transaction_reference:, unstructured_remittance_information:)
      #   Wire drawdown requests enable you to request that someone else send you a wire.
      #   Because there is nuance to making sure your counterparty's bank processes these
      #   correctly, we ask that you reach out to
      #   [support@increase.com](mailto:support@increase.com) to enable this feature so we
      #   can help you plan your integration. For more information, see our
      #   [Wire Drawdown Requests documentation](/documentation/wire-drawdown-requests).
      #
      #   @param id [String] The Wire drawdown request identifier.
      #
      #   @param account_id [String]
      #     The Account to which the debtor—the recipient of this request—is being requested
      #     to send funds.
      #
      #   @param account_number_id [String]
      #     The Account Number to which the debtor—the recipient of this request—is being
      #     requested to send funds.
      #
      #   @param amount [Integer] The amount being requested in cents.
      #
      #   @param created_at [Time]
      #     The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
      #     the wire drawdown request was created.
      #
      #   @param creditor_address [Increase::Models::WireDrawdownRequest::CreditorAddress] The creditor's address.
      #
      #   @param creditor_name [String] The creditor's name.
      #
      #   @param currency [String]
      #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the amount being
      #     requested. Will always be "USD".
      #
      #   @param debtor_account_number [String] The debtor's account number.
      #
      #   @param debtor_address [Increase::Models::WireDrawdownRequest::DebtorAddress] The debtor's address.
      #
      #   @param debtor_external_account_id [String, nil] The debtor's external account identifier.
      #
      #   @param debtor_name [String] The debtor's name.
      #
      #   @param debtor_routing_number [String] The debtor's routing number.
      #
      #   @param end_to_end_identification [String, nil]
      #     A free-form reference string set by the sender, to be mirrored back in the
      #     subsequent wire transfer.
      #
      #   @param fulfillment_inbound_wire_transfer_id [String, nil]
      #     If the recipient fulfills the drawdown request by sending funds, then this will
      #     be the identifier of the corresponding Inbound Wire Transfer.
      #
      #   @param idempotency_key [String, nil]
      #     The idempotency key you chose for this object. This value is unique across
      #     Increase and is used to ensure that a request is only processed once. Learn more
      #     about [idempotency](https://increase.com/documentation/idempotency-keys).
      #
      #   @param refusal [Increase::Models::WireDrawdownRequest::Refusal, nil]
      #     If the debtor refuses the drawdown request, this will contain supplemental
      #     details.
      #
      #   @param status [Symbol, Increase::Models::WireDrawdownRequest::Status]
      #     The lifecycle status of the drawdown request.
      #
      #   @param submission [Increase::Models::WireDrawdownRequest::Submission, nil]
      #     After the drawdown request is submitted to Fedwire, this will contain
      #     supplemental details.
      #
      #   @param type [Symbol, Increase::Models::WireDrawdownRequest::Type]
      #     A constant representing the object's type. For this resource it will always be
      #     `wire_drawdown_request`.
      #
      #   @param unique_end_to_end_transaction_reference [String, nil]
      #     The unique end-to-end transaction reference
      #     ([UETR](https://www.swift.com/payments/what-unique-end-end-transaction-reference-uetr))
      #     of the drawdown request.
      #
      #   @param unstructured_remittance_information [String]
      #     Remittance information the debtor will see as part of the drawdown request.

      # @see Increase::Models::WireDrawdownRequest#creditor_address
      class CreditorAddress < Increase::Internal::Type::BaseModel
        # @!attribute city
        #   The city, district, town, or village of the address.
        #
        #   @return [String]
        required :city, String

        # @!attribute country
        #   The two-letter
        #   [ISO 3166-1 alpha-2](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2) code for
        #   the country of the address.
        #
        #   @return [String]
        required :country, String

        # @!attribute line1
        #   The first line of the address.
        #
        #   @return [String]
        required :line1, String

        # @!attribute line2
        #   The second line of the address.
        #
        #   @return [String, nil]
        required :line2, String, nil?: true

        # @!attribute postal_code
        #   The postal code of the address.
        #
        #   @return [String, nil]
        required :postal_code, String, nil?: true

        # @!attribute state
        #   The address state.
        #
        #   @return [String, nil]
        required :state, String, nil?: true

        # @!method initialize(city:, country:, line1:, line2:, postal_code:, state:)
        #   The creditor's address.
        #
        #   @param city [String] The city, district, town, or village of the address.
        #
        #   @param country [String]
        #     The two-letter
        #     [ISO 3166-1 alpha-2](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2) code for
        #     the country of the address.
        #
        #   @param line1 [String] The first line of the address.
        #
        #   @param line2 [String, nil] The second line of the address.
        #
        #   @param postal_code [String, nil] The postal code of the address.
        #
        #   @param state [String, nil] The address state.
      end

      # @see Increase::Models::WireDrawdownRequest#debtor_address
      class DebtorAddress < Increase::Internal::Type::BaseModel
        # @!attribute city
        #   The city, district, town, or village of the address.
        #
        #   @return [String]
        required :city, String

        # @!attribute country
        #   The two-letter
        #   [ISO 3166-1 alpha-2](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2) code for
        #   the country of the address.
        #
        #   @return [String]
        required :country, String

        # @!attribute line1
        #   The first line of the address.
        #
        #   @return [String]
        required :line1, String

        # @!attribute line2
        #   The second line of the address.
        #
        #   @return [String, nil]
        required :line2, String, nil?: true

        # @!attribute postal_code
        #   The postal code of the address.
        #
        #   @return [String, nil]
        required :postal_code, String, nil?: true

        # @!attribute state
        #   The address state.
        #
        #   @return [String, nil]
        required :state, String, nil?: true

        # @!method initialize(city:, country:, line1:, line2:, postal_code:, state:)
        #   The debtor's address.
        #
        #   @param city [String] The city, district, town, or village of the address.
        #
        #   @param country [String]
        #     The two-letter
        #     [ISO 3166-1 alpha-2](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2) code for
        #     the country of the address.
        #
        #   @param line1 [String] The first line of the address.
        #
        #   @param line2 [String, nil] The second line of the address.
        #
        #   @param postal_code [String, nil] The postal code of the address.
        #
        #   @param state [String, nil] The address state.
      end

      # @see Increase::Models::WireDrawdownRequest#refusal
      class Refusal < Increase::Internal::Type::BaseModel
        # @!attribute refusal_reason_additional_information
        #   Additional information about the refusal provided by the debtor bank. This is
        #   typically present when the `refusal_reason_code` is `narrative`.
        #
        #   @return [String, nil]
        required :refusal_reason_additional_information, String, nil?: true

        # @!attribute refusal_reason_code
        #   The reason the wire drawdown request was refused as provided by the debtor bank.
        #
        #   @return [Symbol, Increase::Models::WireDrawdownRequest::Refusal::RefusalReasonCode]
        required :refusal_reason_code, enum: -> { Increase::WireDrawdownRequest::Refusal::RefusalReasonCode }

        # @!attribute refused_at
        #   The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
        #   the wire drawdown request was refused.
        #
        #   @return [Time]
        required :refused_at, Time

        # @!method initialize(refusal_reason_additional_information:, refusal_reason_code:, refused_at:)
        #   If the debtor refuses the drawdown request, this will contain supplemental
        #   details.
        #
        #   @param refusal_reason_additional_information [String, nil]
        #     Additional information about the refusal provided by the debtor bank. This is
        #     typically present when the `refusal_reason_code` is `narrative`.
        #
        #   @param refusal_reason_code [Symbol, Increase::Models::WireDrawdownRequest::Refusal::RefusalReasonCode]
        #     The reason the wire drawdown request was refused as provided by the debtor bank.
        #
        #   @param refused_at [Time]
        #     The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
        #     the wire drawdown request was refused.

        # The reason the wire drawdown request was refused as provided by the debtor bank.
        #
        # @see Increase::Models::WireDrawdownRequest::Refusal#refusal_reason_code
        module RefusalReasonCode
          extend Increase::Internal::Type::Enum

          # The debtor's account number is invalid or missing. Corresponds to the Fedwire reason code `AC02`.
          INVALID_DEBTOR_ACCOUNT_NUMBER = :invalid_debtor_account_number

          # The debtor account does not allow drawdown requests. Corresponds to the Fedwire reason code `AG01`.
          TRANSACTION_FORBIDDEN = :transaction_forbidden

          # The debtor account cannot be debited for a generic reason. Corresponds to the Fedwire reason code `AG07`.
          UNSUCCESSFUL_DIRECT_DEBIT = :unsuccessful_direct_debit

          # The debtor's identification is inconsistent with the debtor account number. Corresponds to the Fedwire reason code `BE01`.
          INCONSISTENT_WITH_END_CUSTOMER = :inconsistent_with_end_customer

          # The reason is provided as narrative information in the additional information field. Corresponds to the Fedwire reason code `NARR`.
          NARRATIVE = :narrative

          # Some other error or issue has occurred.
          OTHER = :other

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end

      # The lifecycle status of the drawdown request.
      #
      # @see Increase::Models::WireDrawdownRequest#status
      module Status
        extend Increase::Internal::Type::Enum

        # The drawdown request is queued to be submitted to Fedwire.
        PENDING_SUBMISSION = :pending_submission

        # The drawdown request has been sent and the recipient should respond in some way.
        PENDING_RESPONSE = :pending_response

        # The drawdown request has been fulfilled by the recipient.
        FULFILLED = :fulfilled

        # The drawdown request has been refused by the recipient.
        REFUSED = :refused

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # @see Increase::Models::WireDrawdownRequest#submission
      class Submission < Increase::Internal::Type::BaseModel
        # @!attribute input_message_accountability_data
        #   The input message accountability data (IMAD) uniquely identifying the submission
        #   with Fedwire.
        #
        #   @return [String]
        required :input_message_accountability_data, String

        # @!method initialize(input_message_accountability_data:)
        #   After the drawdown request is submitted to Fedwire, this will contain
        #   supplemental details.
        #
        #   @param input_message_accountability_data [String]
        #     The input message accountability data (IMAD) uniquely identifying the submission
        #     with Fedwire.
      end

      # A constant representing the object's type. For this resource it will always be
      # `wire_drawdown_request`.
      #
      # @see Increase::Models::WireDrawdownRequest#type
      module Type
        extend Increase::Internal::Type::Enum

        WIRE_DRAWDOWN_REQUEST = :wire_drawdown_request

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
