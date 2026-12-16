# frozen_string_literal: true

module Increase
  module Models
    # @see Increase::Resources::CheckTransfers#create
    class CheckTransferCreateParams < Increase::Internal::Type::BaseModel
      extend Increase::Internal::Type::RequestParameters::Converter
      include Increase::Internal::Type::RequestParameters

      # @!attribute account_id
      #   The identifier for the account that will send the transfer.
      #
      #   @return [String]
      required :account_id, String

      # @!attribute amount
      #   The transfer amount in USD cents.
      #
      #   @return [Integer]
      required :amount, Integer

      # @!attribute fulfillment_method
      #   Whether Increase will print and mail the check or if you will do it yourself.
      #
      #   @return [Symbol, Increase::Models::CheckTransferCreateParams::FulfillmentMethod]
      required :fulfillment_method, enum: -> { Increase::CheckTransferCreateParams::FulfillmentMethod }

      # @!attribute source_account_number_id
      #   The identifier of the Account Number from which to send the transfer and print
      #   on the check.
      #
      #   @return [String]
      required :source_account_number_id, String

      # @!attribute balance_check
      #   How the account's available balance should be checked. If omitted, the default
      #   behavior is `balance_check: full`.
      #
      #   @return [Symbol, Increase::Models::CheckTransferCreateParams::BalanceCheck, nil]
      optional :balance_check, enum: -> { Increase::CheckTransferCreateParams::BalanceCheck }

      # @!attribute check_number
      #   The check number Increase should use for the check. This should not contain
      #   leading zeroes and must be unique across the `source_account_number`. If this is
      #   omitted, Increase will generate a check number for you.
      #
      #   @return [String, nil]
      optional :check_number, String

      # @!attribute physical_check
      #   Details relating to the physical check that Increase will print and mail. This
      #   is required if `fulfillment_method` is equal to `physical_check`. It must not be
      #   included if any other `fulfillment_method` is provided.
      #
      #   @return [Increase::Models::CheckTransferCreateParams::PhysicalCheck, nil]
      optional :physical_check, -> { Increase::CheckTransferCreateParams::PhysicalCheck }

      # @!attribute require_approval
      #   Whether the transfer requires explicit approval via the dashboard or API.
      #
      #   @return [Boolean, nil]
      optional :require_approval, Increase::Internal::Type::Boolean

      # @!attribute third_party
      #   Details relating to the custom fulfillment you will perform. This is required if
      #   `fulfillment_method` is equal to `third_party`. It must not be included if any
      #   other `fulfillment_method` is provided.
      #
      #   @return [Increase::Models::CheckTransferCreateParams::ThirdParty, nil]
      optional :third_party, -> { Increase::CheckTransferCreateParams::ThirdParty }

      # @!attribute valid_until_date
      #   If provided, the check will be valid on or before this date. After this date,
      #   the check transfer will be automatically stopped and deposits will not be
      #   accepted. For checks printed by Increase, this date is included on the check as
      #   its expiration.
      #
      #   @return [Date, nil]
      optional :valid_until_date, Date

      # @!method initialize(account_id:, amount:, fulfillment_method:, source_account_number_id:, balance_check: nil, check_number: nil, physical_check: nil, require_approval: nil, third_party: nil, valid_until_date: nil, request_options: {})
      #   @param account_id [String] The identifier for the account that will send the transfer.
      #
      #   @param amount [Integer] The transfer amount in USD cents.
      #
      #   @param fulfillment_method [Symbol, Increase::Models::CheckTransferCreateParams::FulfillmentMethod]
      #     Whether Increase will print and mail the check or if you will do it yourself.
      #
      #   @param source_account_number_id [String]
      #     The identifier of the Account Number from which to send the transfer and print
      #     on the check.
      #
      #   @param balance_check [Symbol, Increase::Models::CheckTransferCreateParams::BalanceCheck]
      #     How the account's available balance should be checked. If omitted, the default
      #     behavior is `balance_check: full`.
      #
      #   @param check_number [String]
      #     The check number Increase should use for the check. This should not contain
      #     leading zeroes and must be unique across the `source_account_number`. If this is
      #     omitted, Increase will generate a check number for you.
      #
      #   @param physical_check [Increase::Models::CheckTransferCreateParams::PhysicalCheck]
      #     Details relating to the physical check that Increase will print and mail. This
      #     is required if `fulfillment_method` is equal to `physical_check`. It must not be
      #     included if any other `fulfillment_method` is provided.
      #
      #   @param require_approval [Boolean]
      #     Whether the transfer requires explicit approval via the dashboard or API.
      #
      #   @param third_party [Increase::Models::CheckTransferCreateParams::ThirdParty]
      #     Details relating to the custom fulfillment you will perform. This is required if
      #     `fulfillment_method` is equal to `third_party`. It must not be included if any
      #     other `fulfillment_method` is provided.
      #
      #   @param valid_until_date [Date]
      #     If provided, the check will be valid on or before this date. After this date,
      #     the check transfer will be automatically stopped and deposits will not be
      #     accepted. For checks printed by Increase, this date is included on the check as
      #     its expiration.
      #
      #   @param request_options [Increase::RequestOptions, Hash{Symbol=>Object}]

      # Whether Increase will print and mail the check or if you will do it yourself.
      module FulfillmentMethod
        extend Increase::Internal::Type::Enum

        # Increase will print and mail a physical check.
        PHYSICAL_CHECK = :physical_check

        # Increase will not print a check; you are responsible for printing and mailing a check with the provided account number, routing number, check number, and amount.
        THIRD_PARTY = :third_party

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # How the account's available balance should be checked. If omitted, the default
      # behavior is `balance_check: full`.
      module BalanceCheck
        extend Increase::Internal::Type::Enum

        # The available balance of the account must be at least the amount of the check, and a Pending Transaction will be created for the full amount. This is the default behavior if `balance_check` is omitted.
        FULL = :full

        # No balance check will performed when the check transfer is initiated. A zero-dollar Pending Transaction will be created. The balance will still be checked when the Inbound Check Deposit is created.
        NONE = :none

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      class PhysicalCheck < Increase::Internal::Type::BaseModel
        # @!attribute mailing_address
        #   Details for where Increase will mail the check. When `physical_check_batch_id`
        #   is set, the address must match the Physical Check Batch.
        #
        #   @return [Increase::Models::CheckTransferCreateParams::PhysicalCheck::MailingAddress]
        required :mailing_address, -> { Increase::CheckTransferCreateParams::PhysicalCheck::MailingAddress }

        # @!attribute memo
        #   The descriptor that will be printed on the memo field on the check.
        #
        #   @return [String]
        required :memo, String

        # @!attribute payee
        #   Identifies who the check is payable to. Each element represents a line. The
        #   lines are printed in the Pay to the Order Of section of the check. Up to 4 lines
        #   can be provided.
        #
        #   @return [Array<Increase::Models::CheckTransferCreateParams::PhysicalCheck::Payee>]
        required :payee,
                 -> { Increase::Internal::Type::ArrayOf[Increase::CheckTransferCreateParams::PhysicalCheck::Payee] }

        # @!attribute payer
        #   Identifies who is paying the check. Each element represents a line. The lines
        #   are printed in the top-left corner of the check. Up to 4 lines can be provided.
        #
        #   @return [Array<Increase::Models::CheckTransferCreateParams::PhysicalCheck::Payer>]
        required :payer,
                 -> { Increase::Internal::Type::ArrayOf[Increase::CheckTransferCreateParams::PhysicalCheck::Payer] }

        # @!attribute attachment_file_id
        #   The ID of a File to be attached to the check. This must have
        #   `purpose: check_attachment`. For details on pricing and restrictions, see
        #   https://increase.com/documentation/originating-checks#printing-checks .
        #
        #   @return [String, nil]
        optional :attachment_file_id, String

        # @!attribute check_voucher_image_file_id
        #   The ID of a File to be used as the check voucher image. This must have
        #   `purpose: check_voucher_image`. For details on pricing and restrictions, see
        #   https://increase.com/documentation/originating-checks#printing-checks .
        #
        #   @return [String, nil]
        optional :check_voucher_image_file_id, String

        # @!attribute note
        #   A few paragraphs of text printed on the letter included with the check. It can
        #   contain at most 22 lines. Paragraphs will wrap at about 120 characters, but
        #   depending on your exact message, it might be slightly more or slightly less.
        #
        #   @return [String, nil]
        optional :note, String

        # @!attribute physical_check_batch_id
        #   The identifier of the Physical Check Batch to mail this check as a part of.
        #
        #   @return [String, nil]
        optional :physical_check_batch_id, String

        # @!attribute return_address
        #   Details for where the courier will return the check to if it is unable to be
        #   delivered. Defaults to an Increase-owned address that will mark checks as
        #   delivery failed and shred them.
        #
        #   @return [Increase::Models::CheckTransferCreateParams::PhysicalCheck::ReturnAddress, nil]
        optional :return_address, -> { Increase::CheckTransferCreateParams::PhysicalCheck::ReturnAddress }

        # @!attribute return_address_name
        #   A custom name to print above the default return address. Cannot be provided
        #   together with `return_address`.
        #
        #   @return [String, nil]
        optional :return_address_name, String

        # @!attribute shipping_method
        #   How to ship the check. For details on pricing, timing, and restrictions, see
        #   https://increase.com/documentation/originating-checks#printing-checks .
        #
        #   @return [Symbol, Increase::Models::CheckTransferCreateParams::PhysicalCheck::ShippingMethod, nil]
        optional :shipping_method, enum: -> { Increase::CheckTransferCreateParams::PhysicalCheck::ShippingMethod }

        # @!attribute signature
        #   The signature that will appear on the check. If not provided, the check will be
        #   printed with 'No Signature Required'. At most one of `text` and `image_file_id`
        #   may be provided.
        #
        #   @return [Increase::Models::CheckTransferCreateParams::PhysicalCheck::Signature, nil]
        optional :signature, -> { Increase::CheckTransferCreateParams::PhysicalCheck::Signature }

        # @!method initialize(mailing_address:, memo:, payee:, payer:, attachment_file_id: nil, check_voucher_image_file_id: nil, note: nil, physical_check_batch_id: nil, return_address: nil, return_address_name: nil, shipping_method: nil, signature: nil)
        #   Details relating to the physical check that Increase will print and mail. This
        #   is required if `fulfillment_method` is equal to `physical_check`. It must not be
        #   included if any other `fulfillment_method` is provided.
        #
        #   @param mailing_address [Increase::Models::CheckTransferCreateParams::PhysicalCheck::MailingAddress]
        #     Details for where Increase will mail the check. When `physical_check_batch_id`
        #     is set, the address must match the Physical Check Batch.
        #
        #   @param memo [String] The descriptor that will be printed on the memo field on the check.
        #
        #   @param payee [Array<Increase::Models::CheckTransferCreateParams::PhysicalCheck::Payee>]
        #     Identifies who the check is payable to. Each element represents a line. The
        #     lines are printed in the Pay to the Order Of section of the check. Up to 4 lines
        #     can be provided.
        #
        #   @param payer [Array<Increase::Models::CheckTransferCreateParams::PhysicalCheck::Payer>]
        #     Identifies who is paying the check. Each element represents a line. The lines
        #     are printed in the top-left corner of the check. Up to 4 lines can be provided.
        #
        #   @param attachment_file_id [String]
        #     The ID of a File to be attached to the check. This must have
        #     `purpose: check_attachment`. For details on pricing and restrictions, see
        #     https://increase.com/documentation/originating-checks#printing-checks .
        #
        #   @param check_voucher_image_file_id [String]
        #     The ID of a File to be used as the check voucher image. This must have
        #     `purpose: check_voucher_image`. For details on pricing and restrictions, see
        #     https://increase.com/documentation/originating-checks#printing-checks .
        #
        #   @param note [String]
        #     A few paragraphs of text printed on the letter included with the check. It can
        #     contain at most 22 lines. Paragraphs will wrap at about 120 characters, but
        #     depending on your exact message, it might be slightly more or slightly less.
        #
        #   @param physical_check_batch_id [String]
        #     The identifier of the Physical Check Batch to mail this check as a part of.
        #
        #   @param return_address [Increase::Models::CheckTransferCreateParams::PhysicalCheck::ReturnAddress]
        #     Details for where the courier will return the check to if it is unable to be
        #     delivered. Defaults to an Increase-owned address that will mark checks as
        #     delivery failed and shred them.
        #
        #   @param return_address_name [String]
        #     A custom name to print above the default return address. Cannot be provided
        #     together with `return_address`.
        #
        #   @param shipping_method [Symbol, Increase::Models::CheckTransferCreateParams::PhysicalCheck::ShippingMethod]
        #     How to ship the check. For details on pricing, timing, and restrictions, see
        #     https://increase.com/documentation/originating-checks#printing-checks .
        #
        #   @param signature [Increase::Models::CheckTransferCreateParams::PhysicalCheck::Signature]
        #     The signature that will appear on the check. If not provided, the check will be
        #     printed with 'No Signature Required'. At most one of `text` and `image_file_id`
        #     may be provided.

        # @see Increase::Models::CheckTransferCreateParams::PhysicalCheck#mailing_address
        class MailingAddress < Increase::Internal::Type::BaseModel
          # @!attribute city
          #   The city component of the check's destination address.
          #
          #   @return [String]
          required :city, String

          # @!attribute line1
          #   The first line of the address component of the check's destination address.
          #
          #   @return [String]
          required :line1, String

          # @!attribute name
          #   The name component of the check's destination address.
          #
          #   @return [String]
          required :name, String

          # @!attribute postal_code
          #   The postal code component of the check's destination address.
          #
          #   @return [String]
          required :postal_code, String

          # @!attribute state
          #   The US state component of the check's destination address.
          #
          #   @return [String]
          required :state, String

          # @!attribute line2
          #   The second line of the address component of the check's destination address.
          #
          #   @return [String, nil]
          optional :line2, String

          # @!attribute phone
          #   The phone number to associate with the check's destination address. The phone
          #   number is only used when `shipping_method` is `fedex_overnight` and will be
          #   supplied to FedEx to be used in case of delivery issues.
          #
          #   @return [String, nil]
          optional :phone, String

          # @!method initialize(city:, line1:, name:, postal_code:, state:, line2: nil, phone: nil)
          #   Details for where Increase will mail the check. When `physical_check_batch_id`
          #   is set, the address must match the Physical Check Batch.
          #
          #   @param city [String] The city component of the check's destination address.
          #
          #   @param line1 [String] The first line of the address component of the check's destination address.
          #
          #   @param name [String] The name component of the check's destination address.
          #
          #   @param postal_code [String] The postal code component of the check's destination address.
          #
          #   @param state [String] The US state component of the check's destination address.
          #
          #   @param line2 [String] The second line of the address component of the check's destination address.
          #
          #   @param phone [String]
          #     The phone number to associate with the check's destination address. The phone
          #     number is only used when `shipping_method` is `fedex_overnight` and will be
          #     supplied to FedEx to be used in case of delivery issues.
        end

        class Payee < Increase::Internal::Type::BaseModel
          # @!attribute contents
          #   The contents of the line. The content will not wrap.
          #
          #   @return [String]
          required :contents, String

          # @!method initialize(contents:)
          #   @param contents [String] The contents of the line. The content will not wrap.
        end

        class Payer < Increase::Internal::Type::BaseModel
          # @!attribute contents
          #   The contents of the line. The content will not wrap.
          #
          #   @return [String]
          required :contents, String

          # @!method initialize(contents:)
          #   @param contents [String] The contents of the line. The content will not wrap.
        end

        # @see Increase::Models::CheckTransferCreateParams::PhysicalCheck#return_address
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

          # @!attribute name
          #   The name of the return address.
          #
          #   @return [String]
          required :name, String

          # @!attribute postal_code
          #   The postal code of the return address.
          #
          #   @return [String]
          required :postal_code, String

          # @!attribute state
          #   The US state of the return address.
          #
          #   @return [String]
          required :state, String

          # @!attribute line2
          #   The second line of the return address.
          #
          #   @return [String, nil]
          optional :line2, String

          # @!attribute phone
          #   The phone number to associate with the shipper. The phone number is only used
          #   when `shipping_method` is `fedex_overnight` and will be supplied to FedEx to be
          #   used in case of delivery issues.
          #
          #   @return [String, nil]
          optional :phone, String

          # @!method initialize(city:, line1:, name:, postal_code:, state:, line2: nil, phone: nil)
          #   Details for where the courier will return the check to if it is unable to be
          #   delivered. Defaults to an Increase-owned address that will mark checks as
          #   delivery failed and shred them.
          #
          #   @param city [String] The city of the return address.
          #
          #   @param line1 [String] The first line of the return address.
          #
          #   @param name [String] The name of the return address.
          #
          #   @param postal_code [String] The postal code of the return address.
          #
          #   @param state [String] The US state of the return address.
          #
          #   @param line2 [String] The second line of the return address.
          #
          #   @param phone [String]
          #     The phone number to associate with the shipper. The phone number is only used
          #     when `shipping_method` is `fedex_overnight` and will be supplied to FedEx to be
          #     used in case of delivery issues.
        end

        # How to ship the check. For details on pricing, timing, and restrictions, see
        # https://increase.com/documentation/originating-checks#printing-checks .
        #
        # @see Increase::Models::CheckTransferCreateParams::PhysicalCheck#shipping_method
        module ShippingMethod
          extend Increase::Internal::Type::Enum

          # USPS First Class
          USPS_FIRST_CLASS = :usps_first_class

          # FedEx Overnight
          FEDEX_OVERNIGHT = :fedex_overnight

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see Increase::Models::CheckTransferCreateParams::PhysicalCheck#signature
        class Signature < Increase::Internal::Type::BaseModel
          # @!attribute image_file_id
          #   The ID of a File containing a PNG of the signature. This must have
          #   `purpose: check_signature` and be a 1320x120 pixel PNG.
          #
          #   @return [String, nil]
          optional :image_file_id, String

          # @!attribute text
          #   The text that will appear as the signature on the check in cursive font.
          #
          #   @return [String, nil]
          optional :text, String

          # @!method initialize(image_file_id: nil, text: nil)
          #   The signature that will appear on the check. If not provided, the check will be
          #   printed with 'No Signature Required'. At most one of `text` and `image_file_id`
          #   may be provided.
          #
          #   @param image_file_id [String]
          #     The ID of a File containing a PNG of the signature. This must have
          #     `purpose: check_signature` and be a 1320x120 pixel PNG.
          #
          #   @param text [String] The text that will appear as the signature on the check in cursive font.
        end
      end

      class ThirdParty < Increase::Internal::Type::BaseModel
        # @!attribute recipient_name
        #   The pay-to name you will print on the check. If provided, this is used for
        #   [Positive Pay](/documentation/positive-pay). If this is omitted, Increase will
        #   be unable to validate the payer name when the check is deposited.
        #
        #   @return [String, nil]
        optional :recipient_name, String

        # @!method initialize(recipient_name: nil)
        #   Details relating to the custom fulfillment you will perform. This is required if
        #   `fulfillment_method` is equal to `third_party`. It must not be included if any
        #   other `fulfillment_method` is provided.
        #
        #   @param recipient_name [String]
        #     The pay-to name you will print on the check. If provided, this is used for
        #     [Positive Pay](/documentation/positive-pay). If this is omitted, Increase will
        #     be unable to validate the payer name when the check is deposited.
      end
    end
  end
end
