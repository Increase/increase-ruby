# typed: strong

module Increase
  module Models
    class CheckTransferCreateParams < Increase::Internal::Type::BaseModel
      extend Increase::Internal::Type::RequestParameters::Converter
      include Increase::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(
            Increase::CheckTransferCreateParams,
            Increase::Internal::AnyHash
          )
        end

      # The identifier for the account that will send the transfer.
      sig { returns(String) }
      attr_accessor :account_id

      # The transfer amount in USD cents.
      sig { returns(Integer) }
      attr_accessor :amount

      # Whether Increase will print and mail the check or if you will do it yourself.
      sig do
        returns(
          Increase::CheckTransferCreateParams::FulfillmentMethod::OrSymbol
        )
      end
      attr_accessor :fulfillment_method

      # The identifier of the Account Number from which to send the transfer and print
      # on the check.
      sig { returns(String) }
      attr_accessor :source_account_number_id

      # How the account's available balance should be checked. If omitted, the default
      # behavior is `balance_check: full`.
      sig do
        returns(
          T.nilable(Increase::CheckTransferCreateParams::BalanceCheck::OrSymbol)
        )
      end
      attr_reader :balance_check

      sig do
        params(
          balance_check:
            Increase::CheckTransferCreateParams::BalanceCheck::OrSymbol
        ).void
      end
      attr_writer :balance_check

      # The check number Increase should use for the check. This should not contain
      # leading zeroes and must be unique across the `source_account_number`. If this is
      # omitted, Increase will generate a check number for you.
      sig { returns(T.nilable(String)) }
      attr_reader :check_number

      sig { params(check_number: String).void }
      attr_writer :check_number

      # Details relating to the physical check that Increase will print and mail. This
      # is required if `fulfillment_method` is equal to `physical_check`. It must not be
      # included if any other `fulfillment_method` is provided.
      sig do
        returns(T.nilable(Increase::CheckTransferCreateParams::PhysicalCheck))
      end
      attr_reader :physical_check

      sig do
        params(
          physical_check:
            Increase::CheckTransferCreateParams::PhysicalCheck::OrHash
        ).void
      end
      attr_writer :physical_check

      # Whether the transfer requires explicit approval via the dashboard or API.
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :require_approval

      sig { params(require_approval: T::Boolean).void }
      attr_writer :require_approval

      # Details relating to the custom fulfillment you will perform. This is required if
      # `fulfillment_method` is equal to `third_party`. It must not be included if any
      # other `fulfillment_method` is provided.
      sig do
        returns(T.nilable(Increase::CheckTransferCreateParams::ThirdParty))
      end
      attr_reader :third_party

      sig do
        params(
          third_party: Increase::CheckTransferCreateParams::ThirdParty::OrHash
        ).void
      end
      attr_writer :third_party

      # If provided, the check will be valid on or before this date. After this date,
      # the check transfer will be automatically stopped and deposits will not be
      # accepted. For checks printed by Increase, this date is included on the check as
      # its expiration.
      sig { returns(T.nilable(Date)) }
      attr_reader :valid_until_date

      sig { params(valid_until_date: Date).void }
      attr_writer :valid_until_date

      sig do
        params(
          account_id: String,
          amount: Integer,
          fulfillment_method:
            Increase::CheckTransferCreateParams::FulfillmentMethod::OrSymbol,
          source_account_number_id: String,
          balance_check:
            Increase::CheckTransferCreateParams::BalanceCheck::OrSymbol,
          check_number: String,
          physical_check:
            Increase::CheckTransferCreateParams::PhysicalCheck::OrHash,
          require_approval: T::Boolean,
          third_party: Increase::CheckTransferCreateParams::ThirdParty::OrHash,
          valid_until_date: Date,
          request_options: Increase::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # The identifier for the account that will send the transfer.
        account_id:,
        # The transfer amount in USD cents.
        amount:,
        # Whether Increase will print and mail the check or if you will do it yourself.
        fulfillment_method:,
        # The identifier of the Account Number from which to send the transfer and print
        # on the check.
        source_account_number_id:,
        # How the account's available balance should be checked. If omitted, the default
        # behavior is `balance_check: full`.
        balance_check: nil,
        # The check number Increase should use for the check. This should not contain
        # leading zeroes and must be unique across the `source_account_number`. If this is
        # omitted, Increase will generate a check number for you.
        check_number: nil,
        # Details relating to the physical check that Increase will print and mail. This
        # is required if `fulfillment_method` is equal to `physical_check`. It must not be
        # included if any other `fulfillment_method` is provided.
        physical_check: nil,
        # Whether the transfer requires explicit approval via the dashboard or API.
        require_approval: nil,
        # Details relating to the custom fulfillment you will perform. This is required if
        # `fulfillment_method` is equal to `third_party`. It must not be included if any
        # other `fulfillment_method` is provided.
        third_party: nil,
        # If provided, the check will be valid on or before this date. After this date,
        # the check transfer will be automatically stopped and deposits will not be
        # accepted. For checks printed by Increase, this date is included on the check as
        # its expiration.
        valid_until_date: nil,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            account_id: String,
            amount: Integer,
            fulfillment_method:
              Increase::CheckTransferCreateParams::FulfillmentMethod::OrSymbol,
            source_account_number_id: String,
            balance_check:
              Increase::CheckTransferCreateParams::BalanceCheck::OrSymbol,
            check_number: String,
            physical_check: Increase::CheckTransferCreateParams::PhysicalCheck,
            require_approval: T::Boolean,
            third_party: Increase::CheckTransferCreateParams::ThirdParty,
            valid_until_date: Date,
            request_options: Increase::RequestOptions
          }
        )
      end
      def to_hash
      end

      # Whether Increase will print and mail the check or if you will do it yourself.
      module FulfillmentMethod
        extend Increase::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(
              Symbol,
              Increase::CheckTransferCreateParams::FulfillmentMethod
            )
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        # Increase will print and mail a physical check.
        PHYSICAL_CHECK =
          T.let(
            :physical_check,
            Increase::CheckTransferCreateParams::FulfillmentMethod::TaggedSymbol
          )

        # Increase will not print a check; you are responsible for printing and mailing a check with the provided account number, routing number, check number, and amount.
        THIRD_PARTY =
          T.let(
            :third_party,
            Increase::CheckTransferCreateParams::FulfillmentMethod::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              Increase::CheckTransferCreateParams::FulfillmentMethod::TaggedSymbol
            ]
          )
        end
        def self.values
        end
      end

      # How the account's available balance should be checked. If omitted, the default
      # behavior is `balance_check: full`.
      module BalanceCheck
        extend Increase::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, Increase::CheckTransferCreateParams::BalanceCheck)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        # The available balance of the account must be at least the amount of the check, and a Pending Transaction will be created for the full amount. This is the default behavior if `balance_check` is omitted.
        FULL =
          T.let(
            :full,
            Increase::CheckTransferCreateParams::BalanceCheck::TaggedSymbol
          )

        # No balance check will performed when the check transfer is initiated. A zero-dollar Pending Transaction will be created. The balance will still be checked when the Inbound Check Deposit is created.
        NONE =
          T.let(
            :none,
            Increase::CheckTransferCreateParams::BalanceCheck::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              Increase::CheckTransferCreateParams::BalanceCheck::TaggedSymbol
            ]
          )
        end
        def self.values
        end
      end

      class PhysicalCheck < Increase::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Increase::CheckTransferCreateParams::PhysicalCheck,
              Increase::Internal::AnyHash
            )
          end

        # Details for where Increase will mail the check. When `physical_check_batch_id`
        # is set, the address must match the Physical Check Batch.
        sig do
          returns(
            Increase::CheckTransferCreateParams::PhysicalCheck::MailingAddress
          )
        end
        attr_reader :mailing_address

        sig do
          params(
            mailing_address:
              Increase::CheckTransferCreateParams::PhysicalCheck::MailingAddress::OrHash
          ).void
        end
        attr_writer :mailing_address

        # The descriptor that will be printed on the memo field on the check.
        sig { returns(String) }
        attr_accessor :memo

        # Identifies who the check is payable to. Each element represents a line. The
        # lines are printed in the Pay to the Order Of section of the check. Up to 4 lines
        # can be provided.
        sig do
          returns(
            T::Array[Increase::CheckTransferCreateParams::PhysicalCheck::Payee]
          )
        end
        attr_accessor :payee

        # Identifies who is paying the check. Each element represents a line. The lines
        # are printed in the top-left corner of the check. Up to 4 lines can be provided.
        sig do
          returns(
            T::Array[Increase::CheckTransferCreateParams::PhysicalCheck::Payer]
          )
        end
        attr_accessor :payer

        # The ID of a File to be attached to the check. This must have
        # `purpose: check_attachment`. For details on pricing and restrictions, see
        # https://increase.com/documentation/originating-checks#printing-checks .
        sig { returns(T.nilable(String)) }
        attr_reader :attachment_file_id

        sig { params(attachment_file_id: String).void }
        attr_writer :attachment_file_id

        # The ID of a File to be used as the check voucher image. This must have
        # `purpose: check_voucher_image`. For details on pricing and restrictions, see
        # https://increase.com/documentation/originating-checks#printing-checks .
        sig { returns(T.nilable(String)) }
        attr_reader :check_voucher_image_file_id

        sig { params(check_voucher_image_file_id: String).void }
        attr_writer :check_voucher_image_file_id

        # A few paragraphs of text printed on the letter included with the check. It can
        # contain at most 22 lines. Paragraphs will wrap at about 120 characters, but
        # depending on your exact message, it might be slightly more or slightly less.
        sig { returns(T.nilable(String)) }
        attr_reader :note

        sig { params(note: String).void }
        attr_writer :note

        # The identifier of the Physical Check Batch to mail this check as a part of.
        sig { returns(T.nilable(String)) }
        attr_reader :physical_check_batch_id

        sig { params(physical_check_batch_id: String).void }
        attr_writer :physical_check_batch_id

        # Details for where the courier will return the check to if it is unable to be
        # delivered. Defaults to an Increase-owned address that will mark checks as
        # delivery failed and shred them.
        sig do
          returns(
            T.nilable(
              Increase::CheckTransferCreateParams::PhysicalCheck::ReturnAddress
            )
          )
        end
        attr_reader :return_address

        sig do
          params(
            return_address:
              Increase::CheckTransferCreateParams::PhysicalCheck::ReturnAddress::OrHash
          ).void
        end
        attr_writer :return_address

        # A custom name to print above the default return address. Cannot be provided
        # together with `return_address`.
        sig { returns(T.nilable(String)) }
        attr_reader :return_address_name

        sig { params(return_address_name: String).void }
        attr_writer :return_address_name

        # How to ship the check. For details on pricing, timing, and restrictions, see
        # https://increase.com/documentation/originating-checks#printing-checks .
        sig do
          returns(
            T.nilable(
              Increase::CheckTransferCreateParams::PhysicalCheck::ShippingMethod::OrSymbol
            )
          )
        end
        attr_reader :shipping_method

        sig do
          params(
            shipping_method:
              Increase::CheckTransferCreateParams::PhysicalCheck::ShippingMethod::OrSymbol
          ).void
        end
        attr_writer :shipping_method

        # The signature that will appear on the check. If not provided, the check will be
        # printed with 'No Signature Required'. At most one of `text` and `image_file_id`
        # may be provided.
        sig do
          returns(
            T.nilable(
              Increase::CheckTransferCreateParams::PhysicalCheck::Signature
            )
          )
        end
        attr_reader :signature

        sig do
          params(
            signature:
              Increase::CheckTransferCreateParams::PhysicalCheck::Signature::OrHash
          ).void
        end
        attr_writer :signature

        # Details relating to the physical check that Increase will print and mail. This
        # is required if `fulfillment_method` is equal to `physical_check`. It must not be
        # included if any other `fulfillment_method` is provided.
        sig do
          params(
            mailing_address:
              Increase::CheckTransferCreateParams::PhysicalCheck::MailingAddress::OrHash,
            memo: String,
            payee:
              T::Array[
                Increase::CheckTransferCreateParams::PhysicalCheck::Payee::OrHash
              ],
            payer:
              T::Array[
                Increase::CheckTransferCreateParams::PhysicalCheck::Payer::OrHash
              ],
            attachment_file_id: String,
            check_voucher_image_file_id: String,
            note: String,
            physical_check_batch_id: String,
            return_address:
              Increase::CheckTransferCreateParams::PhysicalCheck::ReturnAddress::OrHash,
            return_address_name: String,
            shipping_method:
              Increase::CheckTransferCreateParams::PhysicalCheck::ShippingMethod::OrSymbol,
            signature:
              Increase::CheckTransferCreateParams::PhysicalCheck::Signature::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          # Details for where Increase will mail the check. When `physical_check_batch_id`
          # is set, the address must match the Physical Check Batch.
          mailing_address:,
          # The descriptor that will be printed on the memo field on the check.
          memo:,
          # Identifies who the check is payable to. Each element represents a line. The
          # lines are printed in the Pay to the Order Of section of the check. Up to 4 lines
          # can be provided.
          payee:,
          # Identifies who is paying the check. Each element represents a line. The lines
          # are printed in the top-left corner of the check. Up to 4 lines can be provided.
          payer:,
          # The ID of a File to be attached to the check. This must have
          # `purpose: check_attachment`. For details on pricing and restrictions, see
          # https://increase.com/documentation/originating-checks#printing-checks .
          attachment_file_id: nil,
          # The ID of a File to be used as the check voucher image. This must have
          # `purpose: check_voucher_image`. For details on pricing and restrictions, see
          # https://increase.com/documentation/originating-checks#printing-checks .
          check_voucher_image_file_id: nil,
          # A few paragraphs of text printed on the letter included with the check. It can
          # contain at most 22 lines. Paragraphs will wrap at about 120 characters, but
          # depending on your exact message, it might be slightly more or slightly less.
          note: nil,
          # The identifier of the Physical Check Batch to mail this check as a part of.
          physical_check_batch_id: nil,
          # Details for where the courier will return the check to if it is unable to be
          # delivered. Defaults to an Increase-owned address that will mark checks as
          # delivery failed and shred them.
          return_address: nil,
          # A custom name to print above the default return address. Cannot be provided
          # together with `return_address`.
          return_address_name: nil,
          # How to ship the check. For details on pricing, timing, and restrictions, see
          # https://increase.com/documentation/originating-checks#printing-checks .
          shipping_method: nil,
          # The signature that will appear on the check. If not provided, the check will be
          # printed with 'No Signature Required'. At most one of `text` and `image_file_id`
          # may be provided.
          signature: nil
        )
        end

        sig do
          override.returns(
            {
              mailing_address:
                Increase::CheckTransferCreateParams::PhysicalCheck::MailingAddress,
              memo: String,
              payee:
                T::Array[
                  Increase::CheckTransferCreateParams::PhysicalCheck::Payee
                ],
              payer:
                T::Array[
                  Increase::CheckTransferCreateParams::PhysicalCheck::Payer
                ],
              attachment_file_id: String,
              check_voucher_image_file_id: String,
              note: String,
              physical_check_batch_id: String,
              return_address:
                Increase::CheckTransferCreateParams::PhysicalCheck::ReturnAddress,
              return_address_name: String,
              shipping_method:
                Increase::CheckTransferCreateParams::PhysicalCheck::ShippingMethod::OrSymbol,
              signature:
                Increase::CheckTransferCreateParams::PhysicalCheck::Signature
            }
          )
        end
        def to_hash
        end

        class MailingAddress < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::CheckTransferCreateParams::PhysicalCheck::MailingAddress,
                Increase::Internal::AnyHash
              )
            end

          # The city component of the check's destination address.
          sig { returns(String) }
          attr_accessor :city

          # The first line of the address component of the check's destination address.
          sig { returns(String) }
          attr_accessor :line1

          # The name component of the check's destination address.
          sig { returns(String) }
          attr_accessor :name

          # The postal code component of the check's destination address.
          sig { returns(String) }
          attr_accessor :postal_code

          # The US state component of the check's destination address.
          sig { returns(String) }
          attr_accessor :state

          # The second line of the address component of the check's destination address.
          sig { returns(T.nilable(String)) }
          attr_reader :line2

          sig { params(line2: String).void }
          attr_writer :line2

          # The phone number to associate with the check's destination address. The phone
          # number is only used when `shipping_method` is `fedex_overnight` and will be
          # supplied to FedEx to be used in case of delivery issues.
          sig { returns(T.nilable(String)) }
          attr_reader :phone

          sig { params(phone: String).void }
          attr_writer :phone

          # Details for where Increase will mail the check. When `physical_check_batch_id`
          # is set, the address must match the Physical Check Batch.
          sig do
            params(
              city: String,
              line1: String,
              name: String,
              postal_code: String,
              state: String,
              line2: String,
              phone: String
            ).returns(T.attached_class)
          end
          def self.new(
            # The city component of the check's destination address.
            city:,
            # The first line of the address component of the check's destination address.
            line1:,
            # The name component of the check's destination address.
            name:,
            # The postal code component of the check's destination address.
            postal_code:,
            # The US state component of the check's destination address.
            state:,
            # The second line of the address component of the check's destination address.
            line2: nil,
            # The phone number to associate with the check's destination address. The phone
            # number is only used when `shipping_method` is `fedex_overnight` and will be
            # supplied to FedEx to be used in case of delivery issues.
            phone: nil
          )
          end

          sig do
            override.returns(
              {
                city: String,
                line1: String,
                name: String,
                postal_code: String,
                state: String,
                line2: String,
                phone: String
              }
            )
          end
          def to_hash
          end
        end

        class Payee < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::CheckTransferCreateParams::PhysicalCheck::Payee,
                Increase::Internal::AnyHash
              )
            end

          # The contents of the line. The content will not wrap.
          sig { returns(String) }
          attr_accessor :contents

          sig { params(contents: String).returns(T.attached_class) }
          def self.new(
            # The contents of the line. The content will not wrap.
            contents:
          )
          end

          sig { override.returns({ contents: String }) }
          def to_hash
          end
        end

        class Payer < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::CheckTransferCreateParams::PhysicalCheck::Payer,
                Increase::Internal::AnyHash
              )
            end

          # The contents of the line. The content will not wrap.
          sig { returns(String) }
          attr_accessor :contents

          sig { params(contents: String).returns(T.attached_class) }
          def self.new(
            # The contents of the line. The content will not wrap.
            contents:
          )
          end

          sig { override.returns({ contents: String }) }
          def to_hash
          end
        end

        class ReturnAddress < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::CheckTransferCreateParams::PhysicalCheck::ReturnAddress,
                Increase::Internal::AnyHash
              )
            end

          # The city of the return address.
          sig { returns(String) }
          attr_accessor :city

          # The first line of the return address.
          sig { returns(String) }
          attr_accessor :line1

          # The name of the return address.
          sig { returns(String) }
          attr_accessor :name

          # The postal code of the return address.
          sig { returns(String) }
          attr_accessor :postal_code

          # The US state of the return address.
          sig { returns(String) }
          attr_accessor :state

          # The second line of the return address.
          sig { returns(T.nilable(String)) }
          attr_reader :line2

          sig { params(line2: String).void }
          attr_writer :line2

          # The phone number to associate with the shipper. The phone number is only used
          # when `shipping_method` is `fedex_overnight` and will be supplied to FedEx to be
          # used in case of delivery issues.
          sig { returns(T.nilable(String)) }
          attr_reader :phone

          sig { params(phone: String).void }
          attr_writer :phone

          # Details for where the courier will return the check to if it is unable to be
          # delivered. Defaults to an Increase-owned address that will mark checks as
          # delivery failed and shred them.
          sig do
            params(
              city: String,
              line1: String,
              name: String,
              postal_code: String,
              state: String,
              line2: String,
              phone: String
            ).returns(T.attached_class)
          end
          def self.new(
            # The city of the return address.
            city:,
            # The first line of the return address.
            line1:,
            # The name of the return address.
            name:,
            # The postal code of the return address.
            postal_code:,
            # The US state of the return address.
            state:,
            # The second line of the return address.
            line2: nil,
            # The phone number to associate with the shipper. The phone number is only used
            # when `shipping_method` is `fedex_overnight` and will be supplied to FedEx to be
            # used in case of delivery issues.
            phone: nil
          )
          end

          sig do
            override.returns(
              {
                city: String,
                line1: String,
                name: String,
                postal_code: String,
                state: String,
                line2: String,
                phone: String
              }
            )
          end
          def to_hash
          end
        end

        # How to ship the check. For details on pricing, timing, and restrictions, see
        # https://increase.com/documentation/originating-checks#printing-checks .
        module ShippingMethod
          extend Increase::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Increase::CheckTransferCreateParams::PhysicalCheck::ShippingMethod
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          # USPS First Class
          USPS_FIRST_CLASS =
            T.let(
              :usps_first_class,
              Increase::CheckTransferCreateParams::PhysicalCheck::ShippingMethod::TaggedSymbol
            )

          # FedEx Overnight
          FEDEX_OVERNIGHT =
            T.let(
              :fedex_overnight,
              Increase::CheckTransferCreateParams::PhysicalCheck::ShippingMethod::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Increase::CheckTransferCreateParams::PhysicalCheck::ShippingMethod::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        class Signature < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::CheckTransferCreateParams::PhysicalCheck::Signature,
                Increase::Internal::AnyHash
              )
            end

          # The ID of a File containing a PNG of the signature. This must have
          # `purpose: check_signature` and be a 1320x120 pixel PNG.
          sig { returns(T.nilable(String)) }
          attr_reader :image_file_id

          sig { params(image_file_id: String).void }
          attr_writer :image_file_id

          # The text that will appear as the signature on the check in cursive font.
          sig { returns(T.nilable(String)) }
          attr_reader :text

          sig { params(text: String).void }
          attr_writer :text

          # The signature that will appear on the check. If not provided, the check will be
          # printed with 'No Signature Required'. At most one of `text` and `image_file_id`
          # may be provided.
          sig do
            params(image_file_id: String, text: String).returns(
              T.attached_class
            )
          end
          def self.new(
            # The ID of a File containing a PNG of the signature. This must have
            # `purpose: check_signature` and be a 1320x120 pixel PNG.
            image_file_id: nil,
            # The text that will appear as the signature on the check in cursive font.
            text: nil
          )
          end

          sig { override.returns({ image_file_id: String, text: String }) }
          def to_hash
          end
        end
      end

      class ThirdParty < Increase::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Increase::CheckTransferCreateParams::ThirdParty,
              Increase::Internal::AnyHash
            )
          end

        # The pay-to name you will print on the check. If provided, this is used for
        # [Positive Pay](/documentation/positive-pay). If this is omitted, Increase will
        # be unable to validate the payer name when the check is deposited.
        sig { returns(T.nilable(String)) }
        attr_reader :recipient_name

        sig { params(recipient_name: String).void }
        attr_writer :recipient_name

        # Details relating to the custom fulfillment you will perform. This is required if
        # `fulfillment_method` is equal to `third_party`. It must not be included if any
        # other `fulfillment_method` is provided.
        sig { params(recipient_name: String).returns(T.attached_class) }
        def self.new(
          # The pay-to name you will print on the check. If provided, this is used for
          # [Positive Pay](/documentation/positive-pay). If this is omitted, Increase will
          # be unable to validate the payer name when the check is deposited.
          recipient_name: nil
        )
        end

        sig { override.returns({ recipient_name: String }) }
        def to_hash
        end
      end
    end
  end
end
