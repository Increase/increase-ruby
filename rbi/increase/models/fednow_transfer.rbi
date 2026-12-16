# typed: strong

module Increase
  module Models
    class FednowTransfer < Increase::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Increase::FednowTransfer, Increase::Internal::AnyHash)
        end

      # The FedNow Transfer's identifier.
      sig { returns(String) }
      attr_accessor :id

      # The Account from which the transfer was sent.
      sig { returns(String) }
      attr_accessor :account_id

      # The destination account number.
      sig { returns(String) }
      attr_accessor :account_number

      # If the transfer is acknowledged by the recipient bank, this will contain
      # supplemental details.
      sig { returns(T.nilable(Increase::FednowTransfer::Acknowledgement)) }
      attr_reader :acknowledgement

      sig do
        params(
          acknowledgement:
            T.nilable(Increase::FednowTransfer::Acknowledgement::OrHash)
        ).void
      end
      attr_writer :acknowledgement

      # The transfer amount in USD cents.
      sig { returns(Integer) }
      attr_accessor :amount

      # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
      # the transfer was created.
      sig { returns(Time) }
      attr_accessor :created_at

      # What object created the transfer, either via the API or the dashboard.
      sig { returns(T.nilable(Increase::FednowTransfer::CreatedBy)) }
      attr_reader :created_by

      sig do
        params(
          created_by: T.nilable(Increase::FednowTransfer::CreatedBy::OrHash)
        ).void
      end
      attr_writer :created_by

      # The creditor's address.
      sig { returns(T.nilable(Increase::FednowTransfer::CreditorAddress)) }
      attr_reader :creditor_address

      sig do
        params(
          creditor_address:
            T.nilable(Increase::FednowTransfer::CreditorAddress::OrHash)
        ).void
      end
      attr_writer :creditor_address

      # The name of the transfer's recipient. This is set by the sender when creating
      # the transfer.
      sig { returns(String) }
      attr_accessor :creditor_name

      # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the transfer's
      # currency. For FedNow transfers this is always equal to `USD`.
      sig { returns(Increase::FednowTransfer::Currency::TaggedSymbol) }
      attr_accessor :currency

      # The debtor's address.
      sig { returns(T.nilable(Increase::FednowTransfer::DebtorAddress)) }
      attr_reader :debtor_address

      sig do
        params(
          debtor_address:
            T.nilable(Increase::FednowTransfer::DebtorAddress::OrHash)
        ).void
      end
      attr_writer :debtor_address

      # The name of the transfer's sender. If not provided, defaults to the name of the
      # account's entity.
      sig { returns(String) }
      attr_accessor :debtor_name

      # A free-form reference string set by the sender, to help identify the transfer.
      sig { returns(T.nilable(String)) }
      attr_accessor :end_to_end_identification

      # The identifier of the External Account the transfer was made to, if any.
      sig { returns(T.nilable(String)) }
      attr_accessor :external_account_id

      # The idempotency key you chose for this object. This value is unique across
      # Increase and is used to ensure that a request is only processed once. Learn more
      # about [idempotency](https://increase.com/documentation/idempotency-keys).
      sig { returns(T.nilable(String)) }
      attr_accessor :idempotency_key

      # The ID for the pending transaction representing the transfer.
      sig { returns(T.nilable(String)) }
      attr_accessor :pending_transaction_id

      # If the transfer is rejected by FedNow or the destination financial institution,
      # this will contain supplemental details.
      sig { returns(T.nilable(Increase::FednowTransfer::Rejection)) }
      attr_reader :rejection

      sig do
        params(
          rejection: T.nilable(Increase::FednowTransfer::Rejection::OrHash)
        ).void
      end
      attr_writer :rejection

      # If the transfer is returned by the recipient's bank, this will contain details
      # of each return. FedNow allows returning part of a transfer, so a transfer can be
      # returned more than once.
      sig { returns(T::Array[Increase::FednowTransfer::Return]) }
      attr_accessor :returns

      # The destination American Bankers' Association (ABA) Routing Transit Number
      # (RTN).
      sig { returns(String) }
      attr_accessor :routing_number

      # The Account Number the recipient will see as having sent the transfer.
      sig { returns(String) }
      attr_accessor :source_account_number_id

      # The lifecycle status of the transfer.
      sig { returns(Increase::FednowTransfer::Status::TaggedSymbol) }
      attr_accessor :status

      # After the transfer is submitted to FedNow, this will contain supplemental
      # details.
      sig { returns(T.nilable(Increase::FednowTransfer::Submission)) }
      attr_reader :submission

      sig do
        params(
          submission: T.nilable(Increase::FednowTransfer::Submission::OrHash)
        ).void
      end
      attr_writer :submission

      # The Transaction funding the transfer once it is complete.
      sig { returns(T.nilable(String)) }
      attr_accessor :transaction_id

      # A constant representing the object's type. For this resource it will always be
      # `fednow_transfer`.
      sig { returns(Increase::FednowTransfer::Type::TaggedSymbol) }
      attr_accessor :type

      # The Unique End-to-end Transaction Reference
      # ([UETR](https://www.swift.com/payments/what-unique-end-end-transaction-reference-uetr))
      # of the transfer.
      sig { returns(String) }
      attr_accessor :unique_end_to_end_transaction_reference

      # Unstructured information that will show on the recipient's bank statement.
      sig { returns(String) }
      attr_accessor :unstructured_remittance_information

      # FedNow transfers move funds, within seconds, between your Increase account and
      # any other account supporting FedNow.
      sig do
        params(
          id: String,
          account_id: String,
          account_number: String,
          acknowledgement:
            T.nilable(Increase::FednowTransfer::Acknowledgement::OrHash),
          amount: Integer,
          created_at: Time,
          created_by: T.nilable(Increase::FednowTransfer::CreatedBy::OrHash),
          creditor_address:
            T.nilable(Increase::FednowTransfer::CreditorAddress::OrHash),
          creditor_name: String,
          currency: Increase::FednowTransfer::Currency::OrSymbol,
          debtor_address:
            T.nilable(Increase::FednowTransfer::DebtorAddress::OrHash),
          debtor_name: String,
          end_to_end_identification: T.nilable(String),
          external_account_id: T.nilable(String),
          idempotency_key: T.nilable(String),
          pending_transaction_id: T.nilable(String),
          rejection: T.nilable(Increase::FednowTransfer::Rejection::OrHash),
          returns: T::Array[Increase::FednowTransfer::Return::OrHash],
          routing_number: String,
          source_account_number_id: String,
          status: Increase::FednowTransfer::Status::OrSymbol,
          submission: T.nilable(Increase::FednowTransfer::Submission::OrHash),
          transaction_id: T.nilable(String),
          type: Increase::FednowTransfer::Type::OrSymbol,
          unique_end_to_end_transaction_reference: String,
          unstructured_remittance_information: String
        ).returns(T.attached_class)
      end
      def self.new(
        # The FedNow Transfer's identifier.
        id:,
        # The Account from which the transfer was sent.
        account_id:,
        # The destination account number.
        account_number:,
        # If the transfer is acknowledged by the recipient bank, this will contain
        # supplemental details.
        acknowledgement:,
        # The transfer amount in USD cents.
        amount:,
        # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
        # the transfer was created.
        created_at:,
        # What object created the transfer, either via the API or the dashboard.
        created_by:,
        # The creditor's address.
        creditor_address:,
        # The name of the transfer's recipient. This is set by the sender when creating
        # the transfer.
        creditor_name:,
        # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the transfer's
        # currency. For FedNow transfers this is always equal to `USD`.
        currency:,
        # The debtor's address.
        debtor_address:,
        # The name of the transfer's sender. If not provided, defaults to the name of the
        # account's entity.
        debtor_name:,
        # A free-form reference string set by the sender, to help identify the transfer.
        end_to_end_identification:,
        # The identifier of the External Account the transfer was made to, if any.
        external_account_id:,
        # The idempotency key you chose for this object. This value is unique across
        # Increase and is used to ensure that a request is only processed once. Learn more
        # about [idempotency](https://increase.com/documentation/idempotency-keys).
        idempotency_key:,
        # The ID for the pending transaction representing the transfer.
        pending_transaction_id:,
        # If the transfer is rejected by FedNow or the destination financial institution,
        # this will contain supplemental details.
        rejection:,
        # If the transfer is returned by the recipient's bank, this will contain details
        # of each return. FedNow allows returning part of a transfer, so a transfer can be
        # returned more than once.
        returns:,
        # The destination American Bankers' Association (ABA) Routing Transit Number
        # (RTN).
        routing_number:,
        # The Account Number the recipient will see as having sent the transfer.
        source_account_number_id:,
        # The lifecycle status of the transfer.
        status:,
        # After the transfer is submitted to FedNow, this will contain supplemental
        # details.
        submission:,
        # The Transaction funding the transfer once it is complete.
        transaction_id:,
        # A constant representing the object's type. For this resource it will always be
        # `fednow_transfer`.
        type:,
        # The Unique End-to-end Transaction Reference
        # ([UETR](https://www.swift.com/payments/what-unique-end-end-transaction-reference-uetr))
        # of the transfer.
        unique_end_to_end_transaction_reference:,
        # Unstructured information that will show on the recipient's bank statement.
        unstructured_remittance_information:
      )
      end

      sig do
        override.returns(
          {
            id: String,
            account_id: String,
            account_number: String,
            acknowledgement:
              T.nilable(Increase::FednowTransfer::Acknowledgement),
            amount: Integer,
            created_at: Time,
            created_by: T.nilable(Increase::FednowTransfer::CreatedBy),
            creditor_address:
              T.nilable(Increase::FednowTransfer::CreditorAddress),
            creditor_name: String,
            currency: Increase::FednowTransfer::Currency::TaggedSymbol,
            debtor_address: T.nilable(Increase::FednowTransfer::DebtorAddress),
            debtor_name: String,
            end_to_end_identification: T.nilable(String),
            external_account_id: T.nilable(String),
            idempotency_key: T.nilable(String),
            pending_transaction_id: T.nilable(String),
            rejection: T.nilable(Increase::FednowTransfer::Rejection),
            returns: T::Array[Increase::FednowTransfer::Return],
            routing_number: String,
            source_account_number_id: String,
            status: Increase::FednowTransfer::Status::TaggedSymbol,
            submission: T.nilable(Increase::FednowTransfer::Submission),
            transaction_id: T.nilable(String),
            type: Increase::FednowTransfer::Type::TaggedSymbol,
            unique_end_to_end_transaction_reference: String,
            unstructured_remittance_information: String
          }
        )
      end
      def to_hash
      end

      class Acknowledgement < Increase::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Increase::FednowTransfer::Acknowledgement,
              Increase::Internal::AnyHash
            )
          end

        # When the transfer was acknowledged.
        sig { returns(Time) }
        attr_accessor :acknowledged_at

        # If the transfer is acknowledged by the recipient bank, this will contain
        # supplemental details.
        sig { params(acknowledged_at: Time).returns(T.attached_class) }
        def self.new(
          # When the transfer was acknowledged.
          acknowledged_at:
        )
        end

        sig { override.returns({ acknowledged_at: Time }) }
        def to_hash
        end
      end

      class CreatedBy < Increase::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Increase::FednowTransfer::CreatedBy,
              Increase::Internal::AnyHash
            )
          end

        # The type of object that created this transfer.
        sig do
          returns(Increase::FednowTransfer::CreatedBy::Category::TaggedSymbol)
        end
        attr_accessor :category

        # If present, details about the API key that created the transfer.
        sig { returns(T.nilable(Increase::FednowTransfer::CreatedBy::APIKey)) }
        attr_reader :api_key

        sig do
          params(
            api_key:
              T.nilable(Increase::FednowTransfer::CreatedBy::APIKey::OrHash)
          ).void
        end
        attr_writer :api_key

        # If present, details about the OAuth Application that created the transfer.
        sig do
          returns(
            T.nilable(Increase::FednowTransfer::CreatedBy::OAuthApplication)
          )
        end
        attr_reader :oauth_application

        sig do
          params(
            oauth_application:
              T.nilable(
                Increase::FednowTransfer::CreatedBy::OAuthApplication::OrHash
              )
          ).void
        end
        attr_writer :oauth_application

        # If present, details about the User that created the transfer.
        sig { returns(T.nilable(Increase::FednowTransfer::CreatedBy::User)) }
        attr_reader :user

        sig do
          params(
            user: T.nilable(Increase::FednowTransfer::CreatedBy::User::OrHash)
          ).void
        end
        attr_writer :user

        # What object created the transfer, either via the API or the dashboard.
        sig do
          params(
            category: Increase::FednowTransfer::CreatedBy::Category::OrSymbol,
            api_key:
              T.nilable(Increase::FednowTransfer::CreatedBy::APIKey::OrHash),
            oauth_application:
              T.nilable(
                Increase::FednowTransfer::CreatedBy::OAuthApplication::OrHash
              ),
            user: T.nilable(Increase::FednowTransfer::CreatedBy::User::OrHash)
          ).returns(T.attached_class)
        end
        def self.new(
          # The type of object that created this transfer.
          category:,
          # If present, details about the API key that created the transfer.
          api_key: nil,
          # If present, details about the OAuth Application that created the transfer.
          oauth_application: nil,
          # If present, details about the User that created the transfer.
          user: nil
        )
        end

        sig do
          override.returns(
            {
              category:
                Increase::FednowTransfer::CreatedBy::Category::TaggedSymbol,
              api_key: T.nilable(Increase::FednowTransfer::CreatedBy::APIKey),
              oauth_application:
                T.nilable(
                  Increase::FednowTransfer::CreatedBy::OAuthApplication
                ),
              user: T.nilable(Increase::FednowTransfer::CreatedBy::User)
            }
          )
        end
        def to_hash
        end

        # The type of object that created this transfer.
        module Category
          extend Increase::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, Increase::FednowTransfer::CreatedBy::Category)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          # An API key. Details will be under the `api_key` object.
          API_KEY =
            T.let(
              :api_key,
              Increase::FednowTransfer::CreatedBy::Category::TaggedSymbol
            )

          # An OAuth application you connected to Increase. Details will be under the `oauth_application` object.
          OAUTH_APPLICATION =
            T.let(
              :oauth_application,
              Increase::FednowTransfer::CreatedBy::Category::TaggedSymbol
            )

          # A User in the Increase dashboard. Details will be under the `user` object.
          USER =
            T.let(
              :user,
              Increase::FednowTransfer::CreatedBy::Category::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Increase::FednowTransfer::CreatedBy::Category::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        class APIKey < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::FednowTransfer::CreatedBy::APIKey,
                Increase::Internal::AnyHash
              )
            end

          # The description set for the API key when it was created.
          sig { returns(T.nilable(String)) }
          attr_accessor :description

          # If present, details about the API key that created the transfer.
          sig do
            params(description: T.nilable(String)).returns(T.attached_class)
          end
          def self.new(
            # The description set for the API key when it was created.
            description:
          )
          end

          sig { override.returns({ description: T.nilable(String) }) }
          def to_hash
          end
        end

        class OAuthApplication < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::FednowTransfer::CreatedBy::OAuthApplication,
                Increase::Internal::AnyHash
              )
            end

          # The name of the OAuth Application.
          sig { returns(String) }
          attr_accessor :name

          # If present, details about the OAuth Application that created the transfer.
          sig { params(name: String).returns(T.attached_class) }
          def self.new(
            # The name of the OAuth Application.
            name:
          )
          end

          sig { override.returns({ name: String }) }
          def to_hash
          end
        end

        class User < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::FednowTransfer::CreatedBy::User,
                Increase::Internal::AnyHash
              )
            end

          # The email address of the User.
          sig { returns(String) }
          attr_accessor :email

          # If present, details about the User that created the transfer.
          sig { params(email: String).returns(T.attached_class) }
          def self.new(
            # The email address of the User.
            email:
          )
          end

          sig { override.returns({ email: String }) }
          def to_hash
          end
        end
      end

      class CreditorAddress < Increase::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Increase::FednowTransfer::CreditorAddress,
              Increase::Internal::AnyHash
            )
          end

        # The city, district, town, or village of the address.
        sig { returns(T.nilable(String)) }
        attr_accessor :city

        # The ISO 3166, Alpha-2 country code.
        sig { returns(T.nilable(String)) }
        attr_accessor :country

        # The first line of the address.
        sig { returns(T.nilable(String)) }
        attr_accessor :line1

        # The postal code of the address.
        sig { returns(T.nilable(String)) }
        attr_accessor :postal_code

        # The state, province, or other subdivision of the address.
        sig { returns(T.nilable(String)) }
        attr_accessor :state

        # The creditor's address.
        sig do
          params(
            city: T.nilable(String),
            country: T.nilable(String),
            line1: T.nilable(String),
            postal_code: T.nilable(String),
            state: T.nilable(String)
          ).returns(T.attached_class)
        end
        def self.new(
          # The city, district, town, or village of the address.
          city:,
          # The ISO 3166, Alpha-2 country code.
          country:,
          # The first line of the address.
          line1:,
          # The postal code of the address.
          postal_code:,
          # The state, province, or other subdivision of the address.
          state:
        )
        end

        sig do
          override.returns(
            {
              city: T.nilable(String),
              country: T.nilable(String),
              line1: T.nilable(String),
              postal_code: T.nilable(String),
              state: T.nilable(String)
            }
          )
        end
        def to_hash
        end
      end

      # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the transfer's
      # currency. For FedNow transfers this is always equal to `USD`.
      module Currency
        extend Increase::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias { T.all(Symbol, Increase::FednowTransfer::Currency) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        # US Dollar (USD)
        USD = T.let(:USD, Increase::FednowTransfer::Currency::TaggedSymbol)

        sig do
          override.returns(
            T::Array[Increase::FednowTransfer::Currency::TaggedSymbol]
          )
        end
        def self.values
        end
      end

      class DebtorAddress < Increase::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Increase::FednowTransfer::DebtorAddress,
              Increase::Internal::AnyHash
            )
          end

        # The city, district, town, or village of the address.
        sig { returns(T.nilable(String)) }
        attr_accessor :city

        # The ISO 3166, Alpha-2 country code.
        sig { returns(T.nilable(String)) }
        attr_accessor :country

        # The first line of the address.
        sig { returns(T.nilable(String)) }
        attr_accessor :line1

        # The postal code of the address.
        sig { returns(T.nilable(String)) }
        attr_accessor :postal_code

        # The state, province, or other subdivision of the address.
        sig { returns(T.nilable(String)) }
        attr_accessor :state

        # The debtor's address.
        sig do
          params(
            city: T.nilable(String),
            country: T.nilable(String),
            line1: T.nilable(String),
            postal_code: T.nilable(String),
            state: T.nilable(String)
          ).returns(T.attached_class)
        end
        def self.new(
          # The city, district, town, or village of the address.
          city:,
          # The ISO 3166, Alpha-2 country code.
          country:,
          # The first line of the address.
          line1:,
          # The postal code of the address.
          postal_code:,
          # The state, province, or other subdivision of the address.
          state:
        )
        end

        sig do
          override.returns(
            {
              city: T.nilable(String),
              country: T.nilable(String),
              line1: T.nilable(String),
              postal_code: T.nilable(String),
              state: T.nilable(String)
            }
          )
        end
        def to_hash
        end
      end

      class Rejection < Increase::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Increase::FednowTransfer::Rejection,
              Increase::Internal::AnyHash
            )
          end

        # Additional information about the rejection provided by the recipient bank.
        sig { returns(T.nilable(String)) }
        attr_accessor :reject_reason_additional_information

        # The reason the transfer was rejected as provided by the recipient bank or the
        # FedNow network.
        sig do
          returns(
            Increase::FednowTransfer::Rejection::RejectReasonCode::TaggedSymbol
          )
        end
        attr_accessor :reject_reason_code

        # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
        # the transfer was rejected.
        sig { returns(T.nilable(Time)) }
        attr_accessor :rejected_at

        # If the transfer is rejected by FedNow or the destination financial institution,
        # this will contain supplemental details.
        sig do
          params(
            reject_reason_additional_information: T.nilable(String),
            reject_reason_code:
              Increase::FednowTransfer::Rejection::RejectReasonCode::OrSymbol,
            rejected_at: T.nilable(Time)
          ).returns(T.attached_class)
        end
        def self.new(
          # Additional information about the rejection provided by the recipient bank.
          reject_reason_additional_information:,
          # The reason the transfer was rejected as provided by the recipient bank or the
          # FedNow network.
          reject_reason_code:,
          # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
          # the transfer was rejected.
          rejected_at:
        )
        end

        sig do
          override.returns(
            {
              reject_reason_additional_information: T.nilable(String),
              reject_reason_code:
                Increase::FednowTransfer::Rejection::RejectReasonCode::TaggedSymbol,
              rejected_at: T.nilable(Time)
            }
          )
        end
        def to_hash
        end

        # The reason the transfer was rejected as provided by the recipient bank or the
        # FedNow network.
        module RejectReasonCode
          extend Increase::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Increase::FednowTransfer::Rejection::RejectReasonCode
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          # The destination account is closed. Corresponds to the FedNow reason code `AC04`.
          ACCOUNT_CLOSED =
            T.let(
              :account_closed,
              Increase::FednowTransfer::Rejection::RejectReasonCode::TaggedSymbol
            )

          # The destination account is currently blocked from receiving transactions. Corresponds to the FedNow reason code `AC06`.
          ACCOUNT_BLOCKED =
            T.let(
              :account_blocked,
              Increase::FednowTransfer::Rejection::RejectReasonCode::TaggedSymbol
            )

          # The destination account is ineligible to receive FedNow transfers. Corresponds to the FedNow reason code `AC14`.
          INVALID_CREDITOR_ACCOUNT_TYPE =
            T.let(
              :invalid_creditor_account_type,
              Increase::FednowTransfer::Rejection::RejectReasonCode::TaggedSymbol
            )

          # The destination account does not exist. Corresponds to the FedNow reason code `AC03`.
          INVALID_CREDITOR_ACCOUNT_NUMBER =
            T.let(
              :invalid_creditor_account_number,
              Increase::FednowTransfer::Rejection::RejectReasonCode::TaggedSymbol
            )

          # The destination routing number is invalid. Corresponds to the FedNow reason code `RC04`.
          INVALID_CREDITOR_FINANCIAL_INSTITUTION_IDENTIFIER =
            T.let(
              :invalid_creditor_financial_institution_identifier,
              Increase::FednowTransfer::Rejection::RejectReasonCode::TaggedSymbol
            )

          # The destination account holder is deceased. Corresponds to the FedNow reason code `MD07`.
          END_CUSTOMER_DECEASED =
            T.let(
              :end_customer_deceased,
              Increase::FednowTransfer::Rejection::RejectReasonCode::TaggedSymbol
            )

          # The reason is provided as narrative information in the additional information field. Corresponds to the FedNow reason code `NARR`.
          NARRATIVE =
            T.let(
              :narrative,
              Increase::FednowTransfer::Rejection::RejectReasonCode::TaggedSymbol
            )

          # FedNow transfers are not allowed to the destination account. Corresponds to the FedNow reason code `AG01`.
          TRANSACTION_FORBIDDEN =
            T.let(
              :transaction_forbidden,
              Increase::FednowTransfer::Rejection::RejectReasonCode::TaggedSymbol
            )

          # FedNow transfers are not enabled for the destination account. Corresponds to the FedNow reason code `AG03`.
          TRANSACTION_TYPE_NOT_SUPPORTED =
            T.let(
              :transaction_type_not_supported,
              Increase::FednowTransfer::Rejection::RejectReasonCode::TaggedSymbol
            )

          # The amount is higher than the recipient is authorized to send or receive. Corresponds to the FedNow reason code `E990`.
          AMOUNT_EXCEEDS_BANK_LIMITS =
            T.let(
              :amount_exceeds_bank_limits,
              Increase::FednowTransfer::Rejection::RejectReasonCode::TaggedSymbol
            )

          # The creditor's address is required, but missing or invalid. Corresponds to the FedNow reason code `BE04`.
          INVALID_CREDITOR_ADDRESS =
            T.let(
              :invalid_creditor_address,
              Increase::FednowTransfer::Rejection::RejectReasonCode::TaggedSymbol
            )

          # The debtor's address is required, but missing or invalid. Corresponds to the FedNow reason code `BE07`.
          INVALID_DEBTOR_ADDRESS =
            T.let(
              :invalid_debtor_address,
              Increase::FednowTransfer::Rejection::RejectReasonCode::TaggedSymbol
            )

          # There was a timeout processing the transfer. Corresponds to the FedNow reason code `E997`.
          TIMEOUT =
            T.let(
              :timeout,
              Increase::FednowTransfer::Rejection::RejectReasonCode::TaggedSymbol
            )

          # The destination financial institution is currently signed off of FedNow. Corresponds to the FedNow reason code `E998`.
          INSTRUCTED_AGENT_SIGNED_OFF =
            T.let(
              :instructed_agent_signed_off,
              Increase::FednowTransfer::Rejection::RejectReasonCode::TaggedSymbol
            )

          # The transfer was rejected due to an internal Increase issue. We have been notified.
          PROCESSING_ERROR =
            T.let(
              :processing_error,
              Increase::FednowTransfer::Rejection::RejectReasonCode::TaggedSymbol
            )

          # Some other error or issue has occurred.
          OTHER =
            T.let(
              :other,
              Increase::FednowTransfer::Rejection::RejectReasonCode::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Increase::FednowTransfer::Rejection::RejectReasonCode::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end
      end

      class Return < Increase::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(Increase::FednowTransfer::Return, Increase::Internal::AnyHash)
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
            Increase::FednowTransfer::Return::ReturnReasonCode::TaggedSymbol
          )
        end
        attr_accessor :return_reason_code

        # The identifier of the FedNow Transfer that led to this Transaction.
        sig { returns(String) }
        attr_accessor :transfer_id

        # A FedNow Transfer Return is created when a FedNow Transfer sent from Increase is
        # returned by the recipient's bank.
        sig do
          params(
            amount: Integer,
            return_reason_additional_information: T.nilable(String),
            return_reason_code:
              Increase::FednowTransfer::Return::ReturnReasonCode::OrSymbol,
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
                Increase::FednowTransfer::Return::ReturnReasonCode::TaggedSymbol,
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
              T.all(Symbol, Increase::FednowTransfer::Return::ReturnReasonCode)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          # The destination account is closed. Corresponds to the FedNow reason codes `AC04` and `AC07`.
          ACCOUNT_CLOSED =
            T.let(
              :account_closed,
              Increase::FednowTransfer::Return::ReturnReasonCode::TaggedSymbol
            )

          # The destination account is currently blocked from receiving transactions. Corresponds to the FedNow reason code `AC06`.
          ACCOUNT_BLOCKED =
            T.let(
              :account_blocked,
              Increase::FednowTransfer::Return::ReturnReasonCode::TaggedSymbol
            )

          # The recipient's bank was not a valid agent for this transfer. Corresponds to the FedNow reason codes `AC14` and `AGNT`.
          INVALID_AGENT =
            T.let(
              :invalid_agent,
              Increase::FednowTransfer::Return::ReturnReasonCode::TaggedSymbol
            )

          # The destination account does not exist. Corresponds to the FedNow reason code `AC03`.
          INVALID_CREDITOR_ACCOUNT_NUMBER =
            T.let(
              :invalid_creditor_account_number,
              Increase::FednowTransfer::Return::ReturnReasonCode::TaggedSymbol
            )

          # The destination account number was incorrect. Corresponds to the FedNow reason code `AC01`.
          INCORRECT_ACCOUNT_NUMBER =
            T.let(
              :incorrect_account_number,
              Increase::FednowTransfer::Return::ReturnReasonCode::TaggedSymbol
            )

          # The destination account holder is deceased. Corresponds to the FedNow reason code `MD07`.
          END_CUSTOMER_DECEASED =
            T.let(
              :end_customer_deceased,
              Increase::FednowTransfer::Return::ReturnReasonCode::TaggedSymbol
            )

          # The transfer was not permitted by the recipient's bank. Corresponds to the FedNow reason code `AG01`.
          TRANSACTION_FORBIDDEN =
            T.let(
              :transaction_forbidden,
              Increase::FednowTransfer::Return::ReturnReasonCode::TaggedSymbol
            )

          # The transfer was returned for a regulatory reason at the recipient's bank. Corresponds to the FedNow reason code `RR04`.
          REGULATORY_REASON =
            T.let(
              :regulatory_reason,
              Increase::FednowTransfer::Return::ReturnReasonCode::TaggedSymbol
            )

          # The transfer was reported as fraudulent. Corresponds to the FedNow reason code `FR01`.
          FRAUD =
            T.let(
              :fraud,
              Increase::FednowTransfer::Return::ReturnReasonCode::TaggedSymbol
            )

          # The transfer duplicated another transfer. Corresponds to the FedNow reason codes `AM05` and `DUPL`.
          DUPLICATION =
            T.let(
              :duplication,
              Increase::FednowTransfer::Return::ReturnReasonCode::TaggedSymbol
            )

          # The transfer amount was incorrect. Corresponds to the FedNow reason code `AM09`.
          WRONG_AMOUNT =
            T.let(
              :wrong_amount,
              Increase::FednowTransfer::Return::ReturnReasonCode::TaggedSymbol
            )

          # The transfer was returned at the request of the recipient's customer. Corresponds to the FedNow reason code `CUST`.
          REQUESTED_BY_CUSTOMER =
            T.let(
              :requested_by_customer,
              Increase::FednowTransfer::Return::ReturnReasonCode::TaggedSymbol
            )

          # The recipient's bank could not apply the funds. Corresponds to the FedNow reason code `RUTA`.
          UNABLE_TO_APPLY =
            T.let(
              :unable_to_apply,
              Increase::FednowTransfer::Return::ReturnReasonCode::TaggedSymbol
            )

          # The recipient's bank did not specify a reason. Corresponds to the FedNow reason codes `MS02` and `MS03`.
          NOT_SPECIFIED =
            T.let(
              :not_specified,
              Increase::FednowTransfer::Return::ReturnReasonCode::TaggedSymbol
            )

          # The reason is provided as narrative information in the additional information field. Corresponds to the FedNow reason code `NARR`.
          NARRATIVE =
            T.let(
              :narrative,
              Increase::FednowTransfer::Return::ReturnReasonCode::TaggedSymbol
            )

          # The transfer was returned for some other reason.
          OTHER =
            T.let(
              :other,
              Increase::FednowTransfer::Return::ReturnReasonCode::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Increase::FednowTransfer::Return::ReturnReasonCode::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end
      end

      # The lifecycle status of the transfer.
      module Status
        extend Increase::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias { T.all(Symbol, Increase::FednowTransfer::Status) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        # The transfer is queued to be submitted to FedNow.
        PENDING_SUBMITTING =
          T.let(
            :pending_submitting,
            Increase::FednowTransfer::Status::TaggedSymbol
          )

        # The transfer is pending review by Increase.
        PENDING_REVIEWING =
          T.let(
            :pending_reviewing,
            Increase::FednowTransfer::Status::TaggedSymbol
          )

        # The transfer has been canceled.
        CANCELED =
          T.let(:canceled, Increase::FednowTransfer::Status::TaggedSymbol)

        # The transfer requires attention from an Increase operator.
        REQUIRES_ATTENTION =
          T.let(
            :requires_attention,
            Increase::FednowTransfer::Status::TaggedSymbol
          )

        # The transfer is pending approval.
        PENDING_APPROVAL =
          T.let(
            :pending_approval,
            Increase::FednowTransfer::Status::TaggedSymbol
          )

        # The transfer has been submitted and is pending a response from FedNow.
        PENDING_RESPONSE =
          T.let(
            :pending_response,
            Increase::FednowTransfer::Status::TaggedSymbol
          )

        # The transfer has been sent successfully and is complete.
        COMPLETE =
          T.let(:complete, Increase::FednowTransfer::Status::TaggedSymbol)

        # The transfer was rejected by the network or the recipient's bank.
        REJECTED =
          T.let(:rejected, Increase::FednowTransfer::Status::TaggedSymbol)

        # The transfer was returned by the recipient's bank.
        RETURNED =
          T.let(:returned, Increase::FednowTransfer::Status::TaggedSymbol)

        sig do
          override.returns(
            T::Array[Increase::FednowTransfer::Status::TaggedSymbol]
          )
        end
        def self.values
        end
      end

      class Submission < Increase::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Increase::FednowTransfer::Submission,
              Increase::Internal::AnyHash
            )
          end

        # The FedNow network identification of the message submitted.
        sig { returns(String) }
        attr_accessor :message_identification

        # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
        # the transfer was submitted to FedNow.
        sig { returns(T.nilable(Time)) }
        attr_accessor :submitted_at

        # After the transfer is submitted to FedNow, this will contain supplemental
        # details.
        sig do
          params(
            message_identification: String,
            submitted_at: T.nilable(Time)
          ).returns(T.attached_class)
        end
        def self.new(
          # The FedNow network identification of the message submitted.
          message_identification:,
          # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
          # the transfer was submitted to FedNow.
          submitted_at:
        )
        end

        sig do
          override.returns(
            { message_identification: String, submitted_at: T.nilable(Time) }
          )
        end
        def to_hash
        end
      end

      # A constant representing the object's type. For this resource it will always be
      # `fednow_transfer`.
      module Type
        extend Increase::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias { T.all(Symbol, Increase::FednowTransfer::Type) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        FEDNOW_TRANSFER =
          T.let(:fednow_transfer, Increase::FednowTransfer::Type::TaggedSymbol)

        sig do
          override.returns(
            T::Array[Increase::FednowTransfer::Type::TaggedSymbol]
          )
        end
        def self.values
        end
      end
    end
  end
end
