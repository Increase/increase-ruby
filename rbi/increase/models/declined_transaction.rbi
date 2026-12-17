# typed: strong

module Increase
  module Models
    class DeclinedTransaction < Increase::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Increase::DeclinedTransaction, Increase::Internal::AnyHash)
        end

      # The Declined Transaction identifier.
      sig { returns(String) }
      attr_accessor :id

      # The identifier for the Account the Declined Transaction belongs to.
      sig { returns(String) }
      attr_accessor :account_id

      # The Declined Transaction amount in the minor unit of its currency. For dollars,
      # for example, this is cents.
      sig { returns(Integer) }
      attr_accessor :amount

      # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date on which the
      # Declined Transaction occurred.
      sig { returns(Time) }
      attr_accessor :created_at

      # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the Declined
      # Transaction's currency. This will match the currency on the Declined
      # Transaction's Account.
      sig { returns(Increase::DeclinedTransaction::Currency::TaggedSymbol) }
      attr_accessor :currency

      # This is the description the vendor provides.
      sig { returns(String) }
      attr_accessor :description

      # The identifier for the route this Declined Transaction came through. Routes are
      # things like cards and ACH details.
      sig { returns(T.nilable(String)) }
      attr_accessor :route_id

      # The type of the route this Declined Transaction came through.
      sig do
        returns(
          T.nilable(Increase::DeclinedTransaction::RouteType::TaggedSymbol)
        )
      end
      attr_accessor :route_type

      # This is an object giving more details on the network-level event that caused the
      # Declined Transaction. For example, for a card transaction this lists the
      # merchant's industry and location. Note that for backwards compatibility reasons,
      # additional undocumented keys may appear in this object. These should be treated
      # as deprecated and will be removed in the future.
      sig { returns(Increase::DeclinedTransaction::Source) }
      attr_reader :source

      sig { params(source: Increase::DeclinedTransaction::Source::OrHash).void }
      attr_writer :source

      # A constant representing the object's type. For this resource it will always be
      # `declined_transaction`.
      sig { returns(Increase::DeclinedTransaction::Type::TaggedSymbol) }
      attr_accessor :type

      # Declined Transactions are refused additions and removals of money from your bank
      # account. For example, Declined Transactions are caused when your Account has an
      # insufficient balance or your Limits are triggered.
      sig do
        params(
          id: String,
          account_id: String,
          amount: Integer,
          created_at: Time,
          currency: Increase::DeclinedTransaction::Currency::OrSymbol,
          description: String,
          route_id: T.nilable(String),
          route_type:
            T.nilable(Increase::DeclinedTransaction::RouteType::OrSymbol),
          source: Increase::DeclinedTransaction::Source::OrHash,
          type: Increase::DeclinedTransaction::Type::OrSymbol
        ).returns(T.attached_class)
      end
      def self.new(
        # The Declined Transaction identifier.
        id:,
        # The identifier for the Account the Declined Transaction belongs to.
        account_id:,
        # The Declined Transaction amount in the minor unit of its currency. For dollars,
        # for example, this is cents.
        amount:,
        # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date on which the
        # Declined Transaction occurred.
        created_at:,
        # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the Declined
        # Transaction's currency. This will match the currency on the Declined
        # Transaction's Account.
        currency:,
        # This is the description the vendor provides.
        description:,
        # The identifier for the route this Declined Transaction came through. Routes are
        # things like cards and ACH details.
        route_id:,
        # The type of the route this Declined Transaction came through.
        route_type:,
        # This is an object giving more details on the network-level event that caused the
        # Declined Transaction. For example, for a card transaction this lists the
        # merchant's industry and location. Note that for backwards compatibility reasons,
        # additional undocumented keys may appear in this object. These should be treated
        # as deprecated and will be removed in the future.
        source:,
        # A constant representing the object's type. For this resource it will always be
        # `declined_transaction`.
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
            currency: Increase::DeclinedTransaction::Currency::TaggedSymbol,
            description: String,
            route_id: T.nilable(String),
            route_type:
              T.nilable(Increase::DeclinedTransaction::RouteType::TaggedSymbol),
            source: Increase::DeclinedTransaction::Source,
            type: Increase::DeclinedTransaction::Type::TaggedSymbol
          }
        )
      end
      def to_hash
      end

      # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the Declined
      # Transaction's currency. This will match the currency on the Declined
      # Transaction's Account.
      module Currency
        extend Increase::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, Increase::DeclinedTransaction::Currency)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        # US Dollar (USD)
        USD = T.let(:USD, Increase::DeclinedTransaction::Currency::TaggedSymbol)

        sig do
          override.returns(
            T::Array[Increase::DeclinedTransaction::Currency::TaggedSymbol]
          )
        end
        def self.values
        end
      end

      # The type of the route this Declined Transaction came through.
      module RouteType
        extend Increase::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, Increase::DeclinedTransaction::RouteType)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        # An Account Number.
        ACCOUNT_NUMBER =
          T.let(
            :account_number,
            Increase::DeclinedTransaction::RouteType::TaggedSymbol
          )

        # A Card.
        CARD =
          T.let(:card, Increase::DeclinedTransaction::RouteType::TaggedSymbol)

        # A Lockbox.
        LOCKBOX =
          T.let(
            :lockbox,
            Increase::DeclinedTransaction::RouteType::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[Increase::DeclinedTransaction::RouteType::TaggedSymbol]
          )
        end
        def self.values
        end
      end

      class Source < Increase::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Increase::DeclinedTransaction::Source,
              Increase::Internal::AnyHash
            )
          end

        # The type of the resource. We may add additional possible values for this enum
        # over time; your application should be able to handle such additions gracefully.
        sig do
          returns(Increase::DeclinedTransaction::Source::Category::TaggedSymbol)
        end
        attr_accessor :category

        # An ACH Decline object. This field will be present in the JSON response if and
        # only if `category` is equal to `ach_decline`.
        sig do
          returns(T.nilable(Increase::DeclinedTransaction::Source::ACHDecline))
        end
        attr_reader :ach_decline

        sig do
          params(
            ach_decline:
              T.nilable(
                Increase::DeclinedTransaction::Source::ACHDecline::OrHash
              )
          ).void
        end
        attr_writer :ach_decline

        # A Card Decline object. This field will be present in the JSON response if and
        # only if `category` is equal to `card_decline`.
        sig do
          returns(T.nilable(Increase::DeclinedTransaction::Source::CardDecline))
        end
        attr_reader :card_decline

        sig do
          params(
            card_decline:
              T.nilable(
                Increase::DeclinedTransaction::Source::CardDecline::OrHash
              )
          ).void
        end
        attr_writer :card_decline

        # A Check Decline object. This field will be present in the JSON response if and
        # only if `category` is equal to `check_decline`.
        sig do
          returns(
            T.nilable(Increase::DeclinedTransaction::Source::CheckDecline)
          )
        end
        attr_reader :check_decline

        sig do
          params(
            check_decline:
              T.nilable(
                Increase::DeclinedTransaction::Source::CheckDecline::OrHash
              )
          ).void
        end
        attr_writer :check_decline

        # A Check Deposit Rejection object. This field will be present in the JSON
        # response if and only if `category` is equal to `check_deposit_rejection`.
        sig do
          returns(
            T.nilable(
              Increase::DeclinedTransaction::Source::CheckDepositRejection
            )
          )
        end
        attr_reader :check_deposit_rejection

        sig do
          params(
            check_deposit_rejection:
              T.nilable(
                Increase::DeclinedTransaction::Source::CheckDepositRejection::OrHash
              )
          ).void
        end
        attr_writer :check_deposit_rejection

        # An Inbound FedNow Transfer Decline object. This field will be present in the
        # JSON response if and only if `category` is equal to
        # `inbound_fednow_transfer_decline`.
        sig do
          returns(
            T.nilable(
              Increase::DeclinedTransaction::Source::InboundFednowTransferDecline
            )
          )
        end
        attr_reader :inbound_fednow_transfer_decline

        sig do
          params(
            inbound_fednow_transfer_decline:
              T.nilable(
                Increase::DeclinedTransaction::Source::InboundFednowTransferDecline::OrHash
              )
          ).void
        end
        attr_writer :inbound_fednow_transfer_decline

        # An Inbound Real-Time Payments Transfer Decline object. This field will be
        # present in the JSON response if and only if `category` is equal to
        # `inbound_real_time_payments_transfer_decline`.
        sig do
          returns(
            T.nilable(
              Increase::DeclinedTransaction::Source::InboundRealTimePaymentsTransferDecline
            )
          )
        end
        attr_reader :inbound_real_time_payments_transfer_decline

        sig do
          params(
            inbound_real_time_payments_transfer_decline:
              T.nilable(
                Increase::DeclinedTransaction::Source::InboundRealTimePaymentsTransferDecline::OrHash
              )
          ).void
        end
        attr_writer :inbound_real_time_payments_transfer_decline

        # If the category of this object is equal to `other`, this field will contain an
        # empty object, otherwise it will contain null.
        sig { returns(T.nilable(Increase::DeclinedTransaction::Source::Other)) }
        attr_reader :other

        sig do
          params(
            other:
              T.nilable(Increase::DeclinedTransaction::Source::Other::OrHash)
          ).void
        end
        attr_writer :other

        # A Wire Decline object. This field will be present in the JSON response if and
        # only if `category` is equal to `wire_decline`.
        sig do
          returns(T.nilable(Increase::DeclinedTransaction::Source::WireDecline))
        end
        attr_reader :wire_decline

        sig do
          params(
            wire_decline:
              T.nilable(
                Increase::DeclinedTransaction::Source::WireDecline::OrHash
              )
          ).void
        end
        attr_writer :wire_decline

        # This is an object giving more details on the network-level event that caused the
        # Declined Transaction. For example, for a card transaction this lists the
        # merchant's industry and location. Note that for backwards compatibility reasons,
        # additional undocumented keys may appear in this object. These should be treated
        # as deprecated and will be removed in the future.
        sig do
          params(
            category: Increase::DeclinedTransaction::Source::Category::OrSymbol,
            ach_decline:
              T.nilable(
                Increase::DeclinedTransaction::Source::ACHDecline::OrHash
              ),
            card_decline:
              T.nilable(
                Increase::DeclinedTransaction::Source::CardDecline::OrHash
              ),
            check_decline:
              T.nilable(
                Increase::DeclinedTransaction::Source::CheckDecline::OrHash
              ),
            check_deposit_rejection:
              T.nilable(
                Increase::DeclinedTransaction::Source::CheckDepositRejection::OrHash
              ),
            inbound_fednow_transfer_decline:
              T.nilable(
                Increase::DeclinedTransaction::Source::InboundFednowTransferDecline::OrHash
              ),
            inbound_real_time_payments_transfer_decline:
              T.nilable(
                Increase::DeclinedTransaction::Source::InboundRealTimePaymentsTransferDecline::OrHash
              ),
            other:
              T.nilable(Increase::DeclinedTransaction::Source::Other::OrHash),
            wire_decline:
              T.nilable(
                Increase::DeclinedTransaction::Source::WireDecline::OrHash
              )
          ).returns(T.attached_class)
        end
        def self.new(
          # The type of the resource. We may add additional possible values for this enum
          # over time; your application should be able to handle such additions gracefully.
          category:,
          # An ACH Decline object. This field will be present in the JSON response if and
          # only if `category` is equal to `ach_decline`.
          ach_decline: nil,
          # A Card Decline object. This field will be present in the JSON response if and
          # only if `category` is equal to `card_decline`.
          card_decline: nil,
          # A Check Decline object. This field will be present in the JSON response if and
          # only if `category` is equal to `check_decline`.
          check_decline: nil,
          # A Check Deposit Rejection object. This field will be present in the JSON
          # response if and only if `category` is equal to `check_deposit_rejection`.
          check_deposit_rejection: nil,
          # An Inbound FedNow Transfer Decline object. This field will be present in the
          # JSON response if and only if `category` is equal to
          # `inbound_fednow_transfer_decline`.
          inbound_fednow_transfer_decline: nil,
          # An Inbound Real-Time Payments Transfer Decline object. This field will be
          # present in the JSON response if and only if `category` is equal to
          # `inbound_real_time_payments_transfer_decline`.
          inbound_real_time_payments_transfer_decline: nil,
          # If the category of this object is equal to `other`, this field will contain an
          # empty object, otherwise it will contain null.
          other: nil,
          # A Wire Decline object. This field will be present in the JSON response if and
          # only if `category` is equal to `wire_decline`.
          wire_decline: nil
        )
        end

        sig do
          override.returns(
            {
              category:
                Increase::DeclinedTransaction::Source::Category::TaggedSymbol,
              ach_decline:
                T.nilable(Increase::DeclinedTransaction::Source::ACHDecline),
              card_decline:
                T.nilable(Increase::DeclinedTransaction::Source::CardDecline),
              check_decline:
                T.nilable(Increase::DeclinedTransaction::Source::CheckDecline),
              check_deposit_rejection:
                T.nilable(
                  Increase::DeclinedTransaction::Source::CheckDepositRejection
                ),
              inbound_fednow_transfer_decline:
                T.nilable(
                  Increase::DeclinedTransaction::Source::InboundFednowTransferDecline
                ),
              inbound_real_time_payments_transfer_decline:
                T.nilable(
                  Increase::DeclinedTransaction::Source::InboundRealTimePaymentsTransferDecline
                ),
              other: T.nilable(Increase::DeclinedTransaction::Source::Other),
              wire_decline:
                T.nilable(Increase::DeclinedTransaction::Source::WireDecline)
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
              T.all(Symbol, Increase::DeclinedTransaction::Source::Category)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          # ACH Decline: details will be under the `ach_decline` object.
          ACH_DECLINE =
            T.let(
              :ach_decline,
              Increase::DeclinedTransaction::Source::Category::TaggedSymbol
            )

          # Card Decline: details will be under the `card_decline` object.
          CARD_DECLINE =
            T.let(
              :card_decline,
              Increase::DeclinedTransaction::Source::Category::TaggedSymbol
            )

          # Check Decline: details will be under the `check_decline` object.
          CHECK_DECLINE =
            T.let(
              :check_decline,
              Increase::DeclinedTransaction::Source::Category::TaggedSymbol
            )

          # Inbound Real-Time Payments Transfer Decline: details will be under the `inbound_real_time_payments_transfer_decline` object.
          INBOUND_REAL_TIME_PAYMENTS_TRANSFER_DECLINE =
            T.let(
              :inbound_real_time_payments_transfer_decline,
              Increase::DeclinedTransaction::Source::Category::TaggedSymbol
            )

          # Inbound FedNow Transfer Decline: details will be under the `inbound_fednow_transfer_decline` object.
          INBOUND_FEDNOW_TRANSFER_DECLINE =
            T.let(
              :inbound_fednow_transfer_decline,
              Increase::DeclinedTransaction::Source::Category::TaggedSymbol
            )

          # Wire Decline: details will be under the `wire_decline` object.
          WIRE_DECLINE =
            T.let(
              :wire_decline,
              Increase::DeclinedTransaction::Source::Category::TaggedSymbol
            )

          # Check Deposit Rejection: details will be under the `check_deposit_rejection` object.
          CHECK_DEPOSIT_REJECTION =
            T.let(
              :check_deposit_rejection,
              Increase::DeclinedTransaction::Source::Category::TaggedSymbol
            )

          # The Declined Transaction was made for an undocumented or deprecated reason.
          OTHER =
            T.let(
              :other,
              Increase::DeclinedTransaction::Source::Category::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Increase::DeclinedTransaction::Source::Category::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        class ACHDecline < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::DeclinedTransaction::Source::ACHDecline,
                Increase::Internal::AnyHash
              )
            end

          # The ACH Decline's identifier.
          sig { returns(String) }
          attr_accessor :id

          # The declined amount in USD cents.
          sig { returns(Integer) }
          attr_accessor :amount

          # The identifier of the Inbound ACH Transfer object associated with this decline.
          sig { returns(String) }
          attr_accessor :inbound_ach_transfer_id

          # The descriptive date of the transfer.
          sig { returns(T.nilable(String)) }
          attr_accessor :originator_company_descriptive_date

          # The additional information included with the transfer.
          sig { returns(T.nilable(String)) }
          attr_accessor :originator_company_discretionary_data

          # The identifier of the company that initiated the transfer.
          sig { returns(String) }
          attr_accessor :originator_company_id

          # The name of the company that initiated the transfer.
          sig { returns(String) }
          attr_accessor :originator_company_name

          # Why the ACH transfer was declined.
          sig do
            returns(
              Increase::DeclinedTransaction::Source::ACHDecline::Reason::TaggedSymbol
            )
          end
          attr_accessor :reason

          # The id of the receiver of the transfer.
          sig { returns(T.nilable(String)) }
          attr_accessor :receiver_id_number

          # The name of the receiver of the transfer.
          sig { returns(T.nilable(String)) }
          attr_accessor :receiver_name

          # The trace number of the transfer.
          sig { returns(String) }
          attr_accessor :trace_number

          # A constant representing the object's type. For this resource it will always be
          # `ach_decline`.
          sig do
            returns(
              Increase::DeclinedTransaction::Source::ACHDecline::Type::TaggedSymbol
            )
          end
          attr_accessor :type

          # An ACH Decline object. This field will be present in the JSON response if and
          # only if `category` is equal to `ach_decline`.
          sig do
            params(
              id: String,
              amount: Integer,
              inbound_ach_transfer_id: String,
              originator_company_descriptive_date: T.nilable(String),
              originator_company_discretionary_data: T.nilable(String),
              originator_company_id: String,
              originator_company_name: String,
              reason:
                Increase::DeclinedTransaction::Source::ACHDecline::Reason::OrSymbol,
              receiver_id_number: T.nilable(String),
              receiver_name: T.nilable(String),
              trace_number: String,
              type:
                Increase::DeclinedTransaction::Source::ACHDecline::Type::OrSymbol
            ).returns(T.attached_class)
          end
          def self.new(
            # The ACH Decline's identifier.
            id:,
            # The declined amount in USD cents.
            amount:,
            # The identifier of the Inbound ACH Transfer object associated with this decline.
            inbound_ach_transfer_id:,
            # The descriptive date of the transfer.
            originator_company_descriptive_date:,
            # The additional information included with the transfer.
            originator_company_discretionary_data:,
            # The identifier of the company that initiated the transfer.
            originator_company_id:,
            # The name of the company that initiated the transfer.
            originator_company_name:,
            # Why the ACH transfer was declined.
            reason:,
            # The id of the receiver of the transfer.
            receiver_id_number:,
            # The name of the receiver of the transfer.
            receiver_name:,
            # The trace number of the transfer.
            trace_number:,
            # A constant representing the object's type. For this resource it will always be
            # `ach_decline`.
            type:
          )
          end

          sig do
            override.returns(
              {
                id: String,
                amount: Integer,
                inbound_ach_transfer_id: String,
                originator_company_descriptive_date: T.nilable(String),
                originator_company_discretionary_data: T.nilable(String),
                originator_company_id: String,
                originator_company_name: String,
                reason:
                  Increase::DeclinedTransaction::Source::ACHDecline::Reason::TaggedSymbol,
                receiver_id_number: T.nilable(String),
                receiver_name: T.nilable(String),
                trace_number: String,
                type:
                  Increase::DeclinedTransaction::Source::ACHDecline::Type::TaggedSymbol
              }
            )
          end
          def to_hash
          end

          # Why the ACH transfer was declined.
          module Reason
            extend Increase::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Increase::DeclinedTransaction::Source::ACHDecline::Reason
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            # The account number is canceled.
            ACH_ROUTE_CANCELED =
              T.let(
                :ach_route_canceled,
                Increase::DeclinedTransaction::Source::ACHDecline::Reason::TaggedSymbol
              )

            # The account number is disabled.
            ACH_ROUTE_DISABLED =
              T.let(
                :ach_route_disabled,
                Increase::DeclinedTransaction::Source::ACHDecline::Reason::TaggedSymbol
              )

            # The transaction would cause an Increase limit to be exceeded.
            BREACHES_LIMIT =
              T.let(
                :breaches_limit,
                Increase::DeclinedTransaction::Source::ACHDecline::Reason::TaggedSymbol
              )

            # The account's entity is not active.
            ENTITY_NOT_ACTIVE =
              T.let(
                :entity_not_active,
                Increase::DeclinedTransaction::Source::ACHDecline::Reason::TaggedSymbol
              )

            # Your account is inactive.
            GROUP_LOCKED =
              T.let(
                :group_locked,
                Increase::DeclinedTransaction::Source::ACHDecline::Reason::TaggedSymbol
              )

            # The transaction is not allowed per Increase's terms.
            TRANSACTION_NOT_ALLOWED =
              T.let(
                :transaction_not_allowed,
                Increase::DeclinedTransaction::Source::ACHDecline::Reason::TaggedSymbol
              )

            # The originating financial institution asked for this transfer to be returned. The receiving bank is complying with the request.
            RETURNED_PER_ODFI_REQUEST =
              T.let(
                :returned_per_odfi_request,
                Increase::DeclinedTransaction::Source::ACHDecline::Reason::TaggedSymbol
              )

            # Your integration declined this transfer via the API.
            USER_INITIATED =
              T.let(
                :user_initiated,
                Increase::DeclinedTransaction::Source::ACHDecline::Reason::TaggedSymbol
              )

            # Your account contains insufficient funds.
            INSUFFICIENT_FUNDS =
              T.let(
                :insufficient_funds,
                Increase::DeclinedTransaction::Source::ACHDecline::Reason::TaggedSymbol
              )

            # The customer no longer authorizes this transaction.
            AUTHORIZATION_REVOKED_BY_CUSTOMER =
              T.let(
                :authorization_revoked_by_customer,
                Increase::DeclinedTransaction::Source::ACHDecline::Reason::TaggedSymbol
              )

            # The customer asked for the payment to be stopped.
            PAYMENT_STOPPED =
              T.let(
                :payment_stopped,
                Increase::DeclinedTransaction::Source::ACHDecline::Reason::TaggedSymbol
              )

            # The customer advises that the debit was unauthorized.
            CUSTOMER_ADVISED_UNAUTHORIZED_IMPROPER_INELIGIBLE_OR_INCOMPLETE =
              T.let(
                :customer_advised_unauthorized_improper_ineligible_or_incomplete,
                Increase::DeclinedTransaction::Source::ACHDecline::Reason::TaggedSymbol
              )

            # The payee is deceased.
            REPRESENTATIVE_PAYEE_DECEASED_OR_UNABLE_TO_CONTINUE_IN_THAT_CAPACITY =
              T.let(
                :representative_payee_deceased_or_unable_to_continue_in_that_capacity,
                Increase::DeclinedTransaction::Source::ACHDecline::Reason::TaggedSymbol
              )

            # The account holder is deceased.
            BENEFICIARY_OR_ACCOUNT_HOLDER_DECEASED =
              T.let(
                :beneficiary_or_account_holder_deceased,
                Increase::DeclinedTransaction::Source::ACHDecline::Reason::TaggedSymbol
              )

            # The customer refused a credit entry.
            CREDIT_ENTRY_REFUSED_BY_RECEIVER =
              T.let(
                :credit_entry_refused_by_receiver,
                Increase::DeclinedTransaction::Source::ACHDecline::Reason::TaggedSymbol
              )

            # The account holder identified this transaction as a duplicate.
            DUPLICATE_ENTRY =
              T.let(
                :duplicate_entry,
                Increase::DeclinedTransaction::Source::ACHDecline::Reason::TaggedSymbol
              )

            # The corporate customer no longer authorizes this transaction.
            CORPORATE_CUSTOMER_ADVISED_NOT_AUTHORIZED =
              T.let(
                :corporate_customer_advised_not_authorized,
                Increase::DeclinedTransaction::Source::ACHDecline::Reason::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::DeclinedTransaction::Source::ACHDecline::Reason::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          # A constant representing the object's type. For this resource it will always be
          # `ach_decline`.
          module Type
            extend Increase::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Increase::DeclinedTransaction::Source::ACHDecline::Type
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            ACH_DECLINE =
              T.let(
                :ach_decline,
                Increase::DeclinedTransaction::Source::ACHDecline::Type::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::DeclinedTransaction::Source::ACHDecline::Type::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class CardDecline < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::DeclinedTransaction::Source::CardDecline,
                Increase::Internal::AnyHash
              )
            end

          # The Card Decline identifier.
          sig { returns(String) }
          attr_accessor :id

          # Whether this authorization was approved by Increase, the card network through
          # stand-in processing, or the user through a real-time decision.
          sig do
            returns(
              Increase::DeclinedTransaction::Source::CardDecline::Actioner::TaggedSymbol
            )
          end
          attr_accessor :actioner

          # Additional amounts associated with the card authorization, such as ATM surcharge
          # fees. These are usually a subset of the `amount` field and are used to provide
          # more detailed information about the transaction.
          sig do
            returns(
              Increase::DeclinedTransaction::Source::CardDecline::AdditionalAmounts
            )
          end
          attr_reader :additional_amounts

          sig do
            params(
              additional_amounts:
                Increase::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::OrHash
            ).void
          end
          attr_writer :additional_amounts

          # The declined amount in the minor unit of the destination account currency. For
          # dollars, for example, this is cents.
          sig { returns(Integer) }
          attr_accessor :amount

          # The ID of the Card Payment this transaction belongs to.
          sig { returns(String) }
          attr_accessor :card_payment_id

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the destination
          # account currency.
          sig do
            returns(
              Increase::DeclinedTransaction::Source::CardDecline::Currency::TaggedSymbol
            )
          end
          attr_accessor :currency

          # The identifier of the declined transaction created for this Card Decline.
          sig { returns(String) }
          attr_accessor :declined_transaction_id

          # If the authorization was made via a Digital Wallet Token (such as an Apple Pay
          # purchase), the identifier of the token that was used.
          sig { returns(T.nilable(String)) }
          attr_accessor :digital_wallet_token_id

          # The direction describes the direction the funds will move, either from the
          # cardholder to the merchant or from the merchant to the cardholder.
          sig do
            returns(
              Increase::DeclinedTransaction::Source::CardDecline::Direction::TaggedSymbol
            )
          end
          attr_accessor :direction

          # The identifier of the card authorization this request attempted to incrementally
          # authorize.
          sig { returns(T.nilable(String)) }
          attr_accessor :incremented_card_authorization_id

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
              Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails
            )
          end
          attr_reader :network_details

          sig do
            params(
              network_details:
                Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::OrHash
            ).void
          end
          attr_writer :network_details

          # Network-specific identifiers for a specific request or transaction.
          sig do
            returns(
              Increase::DeclinedTransaction::Source::CardDecline::NetworkIdentifiers
            )
          end
          attr_reader :network_identifiers

          sig do
            params(
              network_identifiers:
                Increase::DeclinedTransaction::Source::CardDecline::NetworkIdentifiers::OrHash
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

          # The declined amount in the minor unit of the transaction's presentment currency.
          sig { returns(Integer) }
          attr_accessor :presentment_amount

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
          # transaction's presentment currency.
          sig { returns(String) }
          attr_accessor :presentment_currency

          # The processing category describes the intent behind the authorization, such as
          # whether it was used for bill payments or an automatic fuel dispenser.
          sig do
            returns(
              Increase::DeclinedTransaction::Source::CardDecline::ProcessingCategory::TaggedSymbol
            )
          end
          attr_accessor :processing_category

          # The identifier of the Real-Time Decision sent to approve or decline this
          # transaction.
          sig { returns(T.nilable(String)) }
          attr_accessor :real_time_decision_id

          # This is present if a specific decline reason was given in the real-time
          # decision.
          sig do
            returns(
              T.nilable(
                Increase::DeclinedTransaction::Source::CardDecline::RealTimeDecisionReason::TaggedSymbol
              )
            )
          end
          attr_accessor :real_time_decision_reason

          # Why the transaction was declined.
          sig do
            returns(
              Increase::DeclinedTransaction::Source::CardDecline::Reason::TaggedSymbol
            )
          end
          attr_accessor :reason

          # The scheme fees associated with this card decline.
          sig do
            returns(
              T::Array[
                Increase::DeclinedTransaction::Source::CardDecline::SchemeFee
              ]
            )
          end
          attr_accessor :scheme_fees

          # The terminal identifier (commonly abbreviated as TID) of the terminal the card
          # is transacting with.
          sig { returns(T.nilable(String)) }
          attr_accessor :terminal_id

          # Fields related to verification of cardholder-provided values.
          sig do
            returns(
              Increase::DeclinedTransaction::Source::CardDecline::Verification
            )
          end
          attr_reader :verification

          sig do
            params(
              verification:
                Increase::DeclinedTransaction::Source::CardDecline::Verification::OrHash
            ).void
          end
          attr_writer :verification

          # A Card Decline object. This field will be present in the JSON response if and
          # only if `category` is equal to `card_decline`.
          sig do
            params(
              id: String,
              actioner:
                Increase::DeclinedTransaction::Source::CardDecline::Actioner::OrSymbol,
              additional_amounts:
                Increase::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::OrHash,
              amount: Integer,
              card_payment_id: String,
              currency:
                Increase::DeclinedTransaction::Source::CardDecline::Currency::OrSymbol,
              declined_transaction_id: String,
              digital_wallet_token_id: T.nilable(String),
              direction:
                Increase::DeclinedTransaction::Source::CardDecline::Direction::OrSymbol,
              incremented_card_authorization_id: T.nilable(String),
              merchant_acceptor_id: String,
              merchant_category_code: String,
              merchant_city: T.nilable(String),
              merchant_country: String,
              merchant_descriptor: String,
              merchant_postal_code: T.nilable(String),
              merchant_state: T.nilable(String),
              network_details:
                Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::OrHash,
              network_identifiers:
                Increase::DeclinedTransaction::Source::CardDecline::NetworkIdentifiers::OrHash,
              network_risk_score: T.nilable(Integer),
              physical_card_id: T.nilable(String),
              presentment_amount: Integer,
              presentment_currency: String,
              processing_category:
                Increase::DeclinedTransaction::Source::CardDecline::ProcessingCategory::OrSymbol,
              real_time_decision_id: T.nilable(String),
              real_time_decision_reason:
                T.nilable(
                  Increase::DeclinedTransaction::Source::CardDecline::RealTimeDecisionReason::OrSymbol
                ),
              reason:
                Increase::DeclinedTransaction::Source::CardDecline::Reason::OrSymbol,
              scheme_fees:
                T::Array[
                  Increase::DeclinedTransaction::Source::CardDecline::SchemeFee::OrHash
                ],
              terminal_id: T.nilable(String),
              verification:
                Increase::DeclinedTransaction::Source::CardDecline::Verification::OrHash
            ).returns(T.attached_class)
          end
          def self.new(
            # The Card Decline identifier.
            id:,
            # Whether this authorization was approved by Increase, the card network through
            # stand-in processing, or the user through a real-time decision.
            actioner:,
            # Additional amounts associated with the card authorization, such as ATM surcharge
            # fees. These are usually a subset of the `amount` field and are used to provide
            # more detailed information about the transaction.
            additional_amounts:,
            # The declined amount in the minor unit of the destination account currency. For
            # dollars, for example, this is cents.
            amount:,
            # The ID of the Card Payment this transaction belongs to.
            card_payment_id:,
            # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the destination
            # account currency.
            currency:,
            # The identifier of the declined transaction created for this Card Decline.
            declined_transaction_id:,
            # If the authorization was made via a Digital Wallet Token (such as an Apple Pay
            # purchase), the identifier of the token that was used.
            digital_wallet_token_id:,
            # The direction describes the direction the funds will move, either from the
            # cardholder to the merchant or from the merchant to the cardholder.
            direction:,
            # The identifier of the card authorization this request attempted to incrementally
            # authorize.
            incremented_card_authorization_id:,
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
            # The declined amount in the minor unit of the transaction's presentment currency.
            presentment_amount:,
            # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
            # transaction's presentment currency.
            presentment_currency:,
            # The processing category describes the intent behind the authorization, such as
            # whether it was used for bill payments or an automatic fuel dispenser.
            processing_category:,
            # The identifier of the Real-Time Decision sent to approve or decline this
            # transaction.
            real_time_decision_id:,
            # This is present if a specific decline reason was given in the real-time
            # decision.
            real_time_decision_reason:,
            # Why the transaction was declined.
            reason:,
            # The scheme fees associated with this card decline.
            scheme_fees:,
            # The terminal identifier (commonly abbreviated as TID) of the terminal the card
            # is transacting with.
            terminal_id:,
            # Fields related to verification of cardholder-provided values.
            verification:
          )
          end

          sig do
            override.returns(
              {
                id: String,
                actioner:
                  Increase::DeclinedTransaction::Source::CardDecline::Actioner::TaggedSymbol,
                additional_amounts:
                  Increase::DeclinedTransaction::Source::CardDecline::AdditionalAmounts,
                amount: Integer,
                card_payment_id: String,
                currency:
                  Increase::DeclinedTransaction::Source::CardDecline::Currency::TaggedSymbol,
                declined_transaction_id: String,
                digital_wallet_token_id: T.nilable(String),
                direction:
                  Increase::DeclinedTransaction::Source::CardDecline::Direction::TaggedSymbol,
                incremented_card_authorization_id: T.nilable(String),
                merchant_acceptor_id: String,
                merchant_category_code: String,
                merchant_city: T.nilable(String),
                merchant_country: String,
                merchant_descriptor: String,
                merchant_postal_code: T.nilable(String),
                merchant_state: T.nilable(String),
                network_details:
                  Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails,
                network_identifiers:
                  Increase::DeclinedTransaction::Source::CardDecline::NetworkIdentifiers,
                network_risk_score: T.nilable(Integer),
                physical_card_id: T.nilable(String),
                presentment_amount: Integer,
                presentment_currency: String,
                processing_category:
                  Increase::DeclinedTransaction::Source::CardDecline::ProcessingCategory::TaggedSymbol,
                real_time_decision_id: T.nilable(String),
                real_time_decision_reason:
                  T.nilable(
                    Increase::DeclinedTransaction::Source::CardDecline::RealTimeDecisionReason::TaggedSymbol
                  ),
                reason:
                  Increase::DeclinedTransaction::Source::CardDecline::Reason::TaggedSymbol,
                scheme_fees:
                  T::Array[
                    Increase::DeclinedTransaction::Source::CardDecline::SchemeFee
                  ],
                terminal_id: T.nilable(String),
                verification:
                  Increase::DeclinedTransaction::Source::CardDecline::Verification
              }
            )
          end
          def to_hash
          end

          # Whether this authorization was approved by Increase, the card network through
          # stand-in processing, or the user through a real-time decision.
          module Actioner
            extend Increase::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Increase::DeclinedTransaction::Source::CardDecline::Actioner
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            # This object was actioned by the user through a real-time decision.
            USER =
              T.let(
                :user,
                Increase::DeclinedTransaction::Source::CardDecline::Actioner::TaggedSymbol
              )

            # This object was actioned by Increase without user intervention.
            INCREASE =
              T.let(
                :increase,
                Increase::DeclinedTransaction::Source::CardDecline::Actioner::TaggedSymbol
              )

            # This object was actioned by the network, through stand-in processing.
            NETWORK =
              T.let(
                :network,
                Increase::DeclinedTransaction::Source::CardDecline::Actioner::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::DeclinedTransaction::Source::CardDecline::Actioner::TaggedSymbol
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
                  Increase::DeclinedTransaction::Source::CardDecline::AdditionalAmounts,
                  Increase::Internal::AnyHash
                )
              end

            # The part of this transaction amount that was for clinic-related services.
            sig do
              returns(
                T.nilable(
                  Increase::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::Clinic
                )
              )
            end
            attr_reader :clinic

            sig do
              params(
                clinic:
                  T.nilable(
                    Increase::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::Clinic::OrHash
                  )
              ).void
            end
            attr_writer :clinic

            # The part of this transaction amount that was for dental-related services.
            sig do
              returns(
                T.nilable(
                  Increase::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::Dental
                )
              )
            end
            attr_reader :dental

            sig do
              params(
                dental:
                  T.nilable(
                    Increase::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::Dental::OrHash
                  )
              ).void
            end
            attr_writer :dental

            # The original pre-authorized amount.
            sig do
              returns(
                T.nilable(
                  Increase::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::Original
                )
              )
            end
            attr_reader :original

            sig do
              params(
                original:
                  T.nilable(
                    Increase::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::Original::OrHash
                  )
              ).void
            end
            attr_writer :original

            # The part of this transaction amount that was for healthcare prescriptions.
            sig do
              returns(
                T.nilable(
                  Increase::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::Prescription
                )
              )
            end
            attr_reader :prescription

            sig do
              params(
                prescription:
                  T.nilable(
                    Increase::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::Prescription::OrHash
                  )
              ).void
            end
            attr_writer :prescription

            # The surcharge amount charged for this transaction by the merchant.
            sig do
              returns(
                T.nilable(
                  Increase::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::Surcharge
                )
              )
            end
            attr_reader :surcharge

            sig do
              params(
                surcharge:
                  T.nilable(
                    Increase::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::Surcharge::OrHash
                  )
              ).void
            end
            attr_writer :surcharge

            # The total amount of a series of incremental authorizations, optionally provided.
            sig do
              returns(
                T.nilable(
                  Increase::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::TotalCumulative
                )
              )
            end
            attr_reader :total_cumulative

            sig do
              params(
                total_cumulative:
                  T.nilable(
                    Increase::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::TotalCumulative::OrHash
                  )
              ).void
            end
            attr_writer :total_cumulative

            # The total amount of healthcare-related additional amounts.
            sig do
              returns(
                T.nilable(
                  Increase::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::TotalHealthcare
                )
              )
            end
            attr_reader :total_healthcare

            sig do
              params(
                total_healthcare:
                  T.nilable(
                    Increase::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::TotalHealthcare::OrHash
                  )
              ).void
            end
            attr_writer :total_healthcare

            # The part of this transaction amount that was for transit-related services.
            sig do
              returns(
                T.nilable(
                  Increase::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::Transit
                )
              )
            end
            attr_reader :transit

            sig do
              params(
                transit:
                  T.nilable(
                    Increase::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::Transit::OrHash
                  )
              ).void
            end
            attr_writer :transit

            # An unknown additional amount.
            sig do
              returns(
                T.nilable(
                  Increase::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::Unknown
                )
              )
            end
            attr_reader :unknown

            sig do
              params(
                unknown:
                  T.nilable(
                    Increase::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::Unknown::OrHash
                  )
              ).void
            end
            attr_writer :unknown

            # The part of this transaction amount that was for vision-related services.
            sig do
              returns(
                T.nilable(
                  Increase::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::Vision
                )
              )
            end
            attr_reader :vision

            sig do
              params(
                vision:
                  T.nilable(
                    Increase::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::Vision::OrHash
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
                    Increase::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::Clinic::OrHash
                  ),
                dental:
                  T.nilable(
                    Increase::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::Dental::OrHash
                  ),
                original:
                  T.nilable(
                    Increase::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::Original::OrHash
                  ),
                prescription:
                  T.nilable(
                    Increase::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::Prescription::OrHash
                  ),
                surcharge:
                  T.nilable(
                    Increase::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::Surcharge::OrHash
                  ),
                total_cumulative:
                  T.nilable(
                    Increase::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::TotalCumulative::OrHash
                  ),
                total_healthcare:
                  T.nilable(
                    Increase::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::TotalHealthcare::OrHash
                  ),
                transit:
                  T.nilable(
                    Increase::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::Transit::OrHash
                  ),
                unknown:
                  T.nilable(
                    Increase::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::Unknown::OrHash
                  ),
                vision:
                  T.nilable(
                    Increase::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::Vision::OrHash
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
                      Increase::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::Clinic
                    ),
                  dental:
                    T.nilable(
                      Increase::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::Dental
                    ),
                  original:
                    T.nilable(
                      Increase::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::Original
                    ),
                  prescription:
                    T.nilable(
                      Increase::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::Prescription
                    ),
                  surcharge:
                    T.nilable(
                      Increase::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::Surcharge
                    ),
                  total_cumulative:
                    T.nilable(
                      Increase::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::TotalCumulative
                    ),
                  total_healthcare:
                    T.nilable(
                      Increase::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::TotalHealthcare
                    ),
                  transit:
                    T.nilable(
                      Increase::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::Transit
                    ),
                  unknown:
                    T.nilable(
                      Increase::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::Unknown
                    ),
                  vision:
                    T.nilable(
                      Increase::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::Vision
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
                    Increase::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::Clinic,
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
                    Increase::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::Dental,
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
                    Increase::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::Original,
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
                    Increase::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::Prescription,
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
                    Increase::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::Surcharge,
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
                    Increase::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::TotalCumulative,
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
                    Increase::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::TotalHealthcare,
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
                    Increase::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::Transit,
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
                    Increase::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::Unknown,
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
                    Increase::DeclinedTransaction::Source::CardDecline::AdditionalAmounts::Vision,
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

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the destination
          # account currency.
          module Currency
            extend Increase::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Increase::DeclinedTransaction::Source::CardDecline::Currency
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            # US Dollar (USD)
            USD =
              T.let(
                :USD,
                Increase::DeclinedTransaction::Source::CardDecline::Currency::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::DeclinedTransaction::Source::CardDecline::Currency::TaggedSymbol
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
                  Increase::DeclinedTransaction::Source::CardDecline::Direction
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            # A regular card authorization where funds are debited from the cardholder.
            SETTLEMENT =
              T.let(
                :settlement,
                Increase::DeclinedTransaction::Source::CardDecline::Direction::TaggedSymbol
              )

            # A refund card authorization, sometimes referred to as a credit voucher authorization, where funds are credited to the cardholder.
            REFUND =
              T.let(
                :refund,
                Increase::DeclinedTransaction::Source::CardDecline::Direction::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::DeclinedTransaction::Source::CardDecline::Direction::TaggedSymbol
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
                  Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails,
                  Increase::Internal::AnyHash
                )
              end

            # The payment network used to process this card authorization.
            sig do
              returns(
                Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Category::TaggedSymbol
              )
            end
            attr_accessor :category

            # Fields specific to the `pulse` network.
            sig do
              returns(
                T.nilable(
                  Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Pulse
                )
              )
            end
            attr_reader :pulse

            sig do
              params(
                pulse:
                  T.nilable(
                    Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Pulse::OrHash
                  )
              ).void
            end
            attr_writer :pulse

            # Fields specific to the `visa` network.
            sig do
              returns(
                T.nilable(
                  Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa
                )
              )
            end
            attr_reader :visa

            sig do
              params(
                visa:
                  T.nilable(
                    Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::OrHash
                  )
              ).void
            end
            attr_writer :visa

            # Fields specific to the `network`.
            sig do
              params(
                category:
                  Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Category::OrSymbol,
                pulse:
                  T.nilable(
                    Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Pulse::OrHash
                  ),
                visa:
                  T.nilable(
                    Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::OrHash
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
                    Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Category::TaggedSymbol,
                  pulse:
                    T.nilable(
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Pulse
                    ),
                  visa:
                    T.nilable(
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa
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
                    Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Category
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              # Visa
              VISA =
                T.let(
                  :visa,
                  Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Category::TaggedSymbol
                )

              # Pulse
              PULSE =
                T.let(
                  :pulse,
                  Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Category::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Category::TaggedSymbol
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
                    Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Pulse,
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
                    Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa,
                    Increase::Internal::AnyHash
                  )
                end

              # For electronic commerce transactions, this identifies the level of security used
              # in obtaining the customer's payment credential. For mail or telephone order
              # transactions, identifies the type of mail or telephone order.
              sig do
                returns(
                  T.nilable(
                    Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::ElectronicCommerceIndicator::TaggedSymbol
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
                    Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet
                  )
                )
              end
              attr_reader :fleet

              sig do
                params(
                  fleet:
                    T.nilable(
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::OrHash
                    )
                ).void
              end
              attr_writer :fleet

              # The method used to enter the cardholder's primary account number and card
              # expiration date.
              sig do
                returns(
                  T.nilable(
                    Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::PointOfServiceEntryMode::TaggedSymbol
                  )
                )
              end
              attr_accessor :point_of_service_entry_mode

              # Only present when `actioner: network`. Describes why a card authorization was
              # approved or declined by Visa through stand-in processing.
              sig do
                returns(
                  T.nilable(
                    Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::StandInProcessingReason::TaggedSymbol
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
                    Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::TerminalEntryCapability::TaggedSymbol
                  )
                )
              end
              attr_accessor :terminal_entry_capability

              # Fields specific to the `visa` network.
              sig do
                params(
                  electronic_commerce_indicator:
                    T.nilable(
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::ElectronicCommerceIndicator::OrSymbol
                    ),
                  fleet:
                    T.nilable(
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::OrHash
                    ),
                  point_of_service_entry_mode:
                    T.nilable(
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::PointOfServiceEntryMode::OrSymbol
                    ),
                  stand_in_processing_reason:
                    T.nilable(
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::StandInProcessingReason::OrSymbol
                    ),
                  terminal_entry_capability:
                    T.nilable(
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::TerminalEntryCapability::OrSymbol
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
                        Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::ElectronicCommerceIndicator::TaggedSymbol
                      ),
                    fleet:
                      T.nilable(
                        Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet
                      ),
                    point_of_service_entry_mode:
                      T.nilable(
                        Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::PointOfServiceEntryMode::TaggedSymbol
                      ),
                    stand_in_processing_reason:
                      T.nilable(
                        Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::StandInProcessingReason::TaggedSymbol
                      ),
                    terminal_entry_capability:
                      T.nilable(
                        Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::TerminalEntryCapability::TaggedSymbol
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
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::ElectronicCommerceIndicator
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                # Single transaction of a mail/phone order: Use to indicate that the transaction is a mail/phone order purchase, not a recurring transaction or installment payment. For domestic transactions in the US region, this value may also indicate one bill payment transaction in the card-present or card-absent environments.
                MAIL_PHONE_ORDER =
                  T.let(
                    :mail_phone_order,
                    Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::ElectronicCommerceIndicator::TaggedSymbol
                  )

                # Recurring transaction: Payment indicator used to indicate a recurring transaction that originates from an acquirer in the US region.
                RECURRING =
                  T.let(
                    :recurring,
                    Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::ElectronicCommerceIndicator::TaggedSymbol
                  )

                # Installment payment: Payment indicator used to indicate one purchase of goods or services that is billed to the account in multiple charges over a period of time agreed upon by the cardholder and merchant from transactions that originate from an acquirer in the US region.
                INSTALLMENT =
                  T.let(
                    :installment,
                    Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::ElectronicCommerceIndicator::TaggedSymbol
                  )

                # Unknown classification: other mail order: Use to indicate that the type of mail/telephone order is unknown.
                UNKNOWN_MAIL_PHONE_ORDER =
                  T.let(
                    :unknown_mail_phone_order,
                    Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::ElectronicCommerceIndicator::TaggedSymbol
                  )

                # Secure electronic commerce transaction: Use to indicate that the electronic commerce transaction has been authenticated using e.g., 3-D Secure
                SECURE_ELECTRONIC_COMMERCE =
                  T.let(
                    :secure_electronic_commerce,
                    Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::ElectronicCommerceIndicator::TaggedSymbol
                  )

                # Non-authenticated security transaction at a 3-D Secure-capable merchant, and merchant attempted to authenticate the cardholder using 3-D Secure: Use to identify an electronic commerce transaction where the merchant attempted to authenticate the cardholder using 3-D Secure, but was unable to complete the authentication because the issuer or cardholder does not participate in the 3-D Secure program.
                NON_AUTHENTICATED_SECURITY_TRANSACTION_AT_3DS_CAPABLE_MERCHANT =
                  T.let(
                    :non_authenticated_security_transaction_at_3ds_capable_merchant,
                    Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::ElectronicCommerceIndicator::TaggedSymbol
                  )

                # Non-authenticated security transaction: Use to identify an electronic commerce transaction that uses data encryption for security however, cardholder authentication is not performed using 3-D Secure.
                NON_AUTHENTICATED_SECURITY_TRANSACTION =
                  T.let(
                    :non_authenticated_security_transaction,
                    Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::ElectronicCommerceIndicator::TaggedSymbol
                  )

                # Non-secure transaction: Use to identify an electronic commerce transaction that has no data protection.
                NON_SECURE_TRANSACTION =
                  T.let(
                    :non_secure_transaction,
                    Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::ElectronicCommerceIndicator::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::ElectronicCommerceIndicator::TaggedSymbol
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
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet,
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
                        Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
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
                          Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::OrSymbol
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
                            Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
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
                        Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode
                      )
                    end
                  OrSymbol = T.type_alias { T.any(Symbol, String) }

                  # Motor oil
                  MOTOR_OIL =
                    T.let(
                      :motor_oil,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Oil change
                  OIL_CHANGE =
                    T.let(
                      :oil_change,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Engine service
                  ENGINE_SERVICE =
                    T.let(
                      :engine_service,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Transmission service
                  TRANSMISSION_SERVICE =
                    T.let(
                      :transmission_service,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Brake service
                  BRAKE_SERVICE =
                    T.let(
                      :brake_service,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Repairs
                  REPAIRS =
                    T.let(
                      :repairs,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Tires, batteries, and accessories
                  TIRES_BATTERIES_AND_ACCESSORIES =
                    T.let(
                      :tires_batteries_and_accessories,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Tires
                  TIRES =
                    T.let(
                      :tires,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Batteries
                  BATTERIES =
                    T.let(
                      :batteries,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Vehicle accessories
                  VEHICLE_ACCESSORIES =
                    T.let(
                      :vehicle_accessories,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Vehicle glass
                  VEHICLE_GLASS =
                    T.let(
                      :vehicle_glass,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Car wash
                  CAR_WASH =
                    T.let(
                      :car_wash,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # De-icing
                  DE_ICING =
                    T.let(
                      :de_icing,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Auxiliary power unit or aircraft jump seat
                  AUXILIARY_POWER_UNIT_OR_AIRCRAFT_JUMP_SEAT =
                    T.let(
                      :auxiliary_power_unit_or_aircraft_jump_seat,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Hangar fee
                  HANGAR_FEE =
                    T.let(
                      :hangar_fee,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Landing fee
                  LANDING_FEE =
                    T.let(
                      :landing_fee,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Ramp fees
                  RAMP_FEES =
                    T.let(
                      :ramp_fees,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Call out fee
                  CALL_OUT_FEE =
                    T.let(
                      :call_out_fee,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Aircraft rental
                  AIRCRAFT_RENTAL =
                    T.let(
                      :aircraft_rental,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Instruction fee
                  INSTRUCTION_FEE =
                    T.let(
                      :instruction_fee,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Miscellaneous aviation products and services
                  MISCELLANEOUS_AVIATION_PRODUCTS_SERVICES =
                    T.let(
                      :miscellaneous_aviation_products_services,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Flight planning fees
                  FLIGHT_PLANNING_FEES =
                    T.let(
                      :flight_planning_fees,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Weather fees
                  WEATHER_FEES =
                    T.let(
                      :weather_fees,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Charter fee
                  CHARTER_FEE =
                    T.let(
                      :charter_fee,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Aircraft ground hauling
                  AIRCRAFT_GROUND_HAULING =
                    T.let(
                      :aircraft_ground_hauling,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Communication fee
                  COMMUNICATION_FEE =
                    T.let(
                      :communication_fee,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Aircraft cleaning
                  AIRCRAFT_CLEANING =
                    T.let(
                      :aircraft_cleaning,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Cargo handling
                  CARGO_HANDLING =
                    T.let(
                      :cargo_handling,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Aircraft accessories
                  AIRCRAFT_ACCESSORIES =
                    T.let(
                      :aircraft_accessories,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Avionics
                  AVIONICS =
                    T.let(
                      :avionics,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Aircraft maintenance
                  AIRCRAFT_MAINTENANCE =
                    T.let(
                      :aircraft_maintenance,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Aircraft fuel additive
                  AIRCRAFT_FUEL_ADDITIVE =
                    T.let(
                      :aircraft_fuel_additive,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Catering
                  CATERING =
                    T.let(
                      :catering,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # General health and beauty care
                  GENERAL_HEALTH_BEAUTY_CARE =
                    T.let(
                      :general_health_beauty_care,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # General grocery
                  GENERAL_GROCERY =
                    T.let(
                      :general_grocery,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Soda
                  SODA =
                    T.let(
                      :soda,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Alcoholic beer
                  BEER_ALCOHOLIC =
                    T.let(
                      :beer_alcoholic,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # General dairy
                  GENERAL_DAIRY =
                    T.let(
                      :general_dairy,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Miscellaneous
                  MISCELLANEOUS =
                    T.let(
                      :miscellaneous,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Sales tax
                  SALES_TAX =
                    T.let(
                      :sales_tax,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Storage
                  STORAGE =
                    T.let(
                      :storage,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Aircraft ground power unit
                  AIRCRAFT_GROUND_POWER_UNIT =
                    T.let(
                      :aircraft_ground_power_unit,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Aircraft labor
                  AIRCRAFT_LABOR =
                    T.let(
                      :aircraft_labor,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Aircraft work order
                  AIRCRAFT_WORK_ORDER =
                    T.let(
                      :aircraft_work_order,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Aircraft service
                  AIRCRAFT_SERVICE =
                    T.let(
                      :aircraft_service,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Transportation
                  TRANSPORTATION =
                    T.let(
                      :transportation,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Flight plans and weather brief
                  FLIGHT_PLANS_WEATHER_BRIEF =
                    T.let(
                      :flight_plans_weather_brief,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Pilot supplies
                  PILOT_SUPPLIES =
                    T.let(
                      :pilot_supplies,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Aircraft parking fees
                  AIRCRAFT_PARKING_FEES =
                    T.let(
                      :aircraft_parking_fees,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Aircraft tie down fees
                  AIRCRAFT_TIE_DOWN_FEES =
                    T.let(
                      :aircraft_tie_down_fees,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Aircraft sanitation fees
                  AIRCRAFT_SANITATION_FEES =
                    T.let(
                      :aircraft_sanitation_fees,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Aircraft parts
                  AIRCRAFT_PARTS =
                    T.let(
                      :aircraft_parts,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Oxygen
                  OXYGEN =
                    T.let(
                      :oxygen,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # De-fuel
                  DE_FUEL =
                    T.let(
                      :de_fuel,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Re-service
                  RE_SERVICE =
                    T.let(
                      :re_service,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Static dissipater additive
                  STATIC_DISSIPATER_ADDITIVE =
                    T.let(
                      :static_dissipater_additive,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Corrosion inhibitor
                  CORROSION_INHIBITOR =
                    T.let(
                      :corrosion_inhibitor,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Airport fees
                  AIRPORT_FEES =
                    T.let(
                      :airport_fees,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Overtime fees
                  OVERTIME_FEES =
                    T.let(
                      :overtime_fees,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # IT bladder
                  IT_BLADDER =
                    T.let(
                      :it_bladder,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Ground equipment service fees
                  GROUND_EQUIPMENT_SERVICE_FEES =
                    T.let(
                      :ground_equipment_service_fees,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Secure fees
                  SECURE_FEES =
                    T.let(
                      :secure_fees,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Flow fee
                  FLOW_FEE =
                    T.let(
                      :flow_fee,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # General automotive merchandise
                  GENERAL_AUTOMOTIVE_MERCHANDISE =
                    T.let(
                      :general_automotive_merchandise,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Oil filter
                  OIL_FILTER =
                    T.let(
                      :oil_filter,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Work order
                  WORK_ORDER =
                    T.let(
                      :work_order,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Antifreeze
                  ANTI_FREEZE =
                    T.let(
                      :anti_freeze,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Washer fluid
                  WASHER_FLUID =
                    T.let(
                      :washer_fluid,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Brake fluid
                  BRAKE_FLUID =
                    T.let(
                      :brake_fluid,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Federal excise tax on tires
                  FEDERAL_EXCISE_TAX_TIRES =
                    T.let(
                      :federal_excise_tax_tires,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Tire rotation
                  TIRE_ROTATION =
                    T.let(
                      :tire_rotation,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Lube
                  LUBE =
                    T.let(
                      :lube,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Inspection
                  INSPECTION =
                    T.let(
                      :inspection,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Labor
                  LABOR =
                    T.let(
                      :labor,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Towing
                  TOWING =
                    T.let(
                      :towing,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Road service
                  ROAD_SERVICE =
                    T.let(
                      :road_service,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Vehicle parts
                  VEHICLE_PARTS =
                    T.let(
                      :vehicle_parts,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Preventative maintenance
                  PREVENTATIVE_MAINTENANCE =
                    T.let(
                      :preventative_maintenance,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Air conditioning service
                  AIR_CONDITIONING_SERVICE =
                    T.let(
                      :air_conditioning_service,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Exhaust service
                  EXHAUST_SERVICE =
                    T.let(
                      :exhaust_service,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Body work
                  BODY_WORK =
                    T.let(
                      :body_work,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Synthetic oil
                  SYNTHETIC_OIL =
                    T.let(
                      :synthetic_oil,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Lamps
                  LAMPS =
                    T.let(
                      :lamps,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Wipers
                  WIPERS =
                    T.let(
                      :wipers,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Hoses
                  HOSES =
                    T.let(
                      :hoses,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Tire-related services, such as wheel balancing and valve stems
                  TIRE_RELATED_WHEEL_BALANCE_VALVE_STEM =
                    T.let(
                      :tire_related_wheel_balance_valve_stem,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Service package
                  SERVICE_PACKAGE =
                    T.let(
                      :service_package,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Vehicle parking
                  VEHICLE_PARKING =
                    T.let(
                      :vehicle_parking,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Truck tank cleaning
                  TRUCK_TANK_CLEANING =
                    T.let(
                      :truck_tank_cleaning,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Other lubricants
                  OTHER_LUBRICANTS =
                    T.let(
                      :other_lubricants,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Injected vehicle fuel additives or treatment
                  VEHICLE_FUEL_ADDITIVES_TREATMENT_INJECTED =
                    T.let(
                      :vehicle_fuel_additives_treatment_injected,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Vehicle rental
                  VEHICLE_RENTAL =
                    T.let(
                      :vehicle_rental,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Air filter
                  AIR_FILTER =
                    T.let(
                      :air_filter,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Vehicle preparation
                  VEHICLE_PREPARATION =
                    T.let(
                      :vehicle_preparation,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Fuel system
                  FUEL_SYSTEM =
                    T.let(
                      :fuel_system,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Miscellaneous vehicle products and services
                  MISCELLANEOUS_VEHICLE_PRODUCTS_SERVICES =
                    T.let(
                      :miscellaneous_vehicle_products_services,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # General dispensed beverage
                  GENERAL_DISPENSED_BEVERAGE =
                    T.let(
                      :general_dispensed_beverage,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Hot dispensed beverages
                  HOT_DISPENSED_BEVERAGES =
                    T.let(
                      :hot_dispensed_beverages,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Cold dispensed beverages
                  COLD_DISPENSED_BEVERAGES =
                    T.let(
                      :cold_dispensed_beverages,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Frozen dispensed beverages
                  FROZEN_DISPENSED_BEVERAGES =
                    T.let(
                      :frozen_dispensed_beverages,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Other dispensed beverages
                  OTHER_DISPENSED_BEVERAGES =
                    T.let(
                      :other_dispensed_beverages,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # General snacks
                  GENERAL_SNACKS =
                    T.let(
                      :general_snacks,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Salty snacks
                  SALTY_SNACKS =
                    T.let(
                      :salty_snacks,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Alternative snacks
                  ALTERNATIVE_SNACKS =
                    T.let(
                      :alternative_snacks,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Packaged sweet snacks
                  SWEET_SNACKS_PACKAGED =
                    T.let(
                      :sweet_snacks_packaged,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # General candy
                  GENERAL_CANDY =
                    T.let(
                      :general_candy,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Fluid milk products
                  FLUID_MILK_PRODUCTS =
                    T.let(
                      :fluid_milk_products,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Packaged ice cream and novelties
                  PACKAGED_ICE_CREAM_NOVELTIES =
                    T.let(
                      :packaged_ice_cream_novelties,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Other dairy
                  OTHER_DAIRY =
                    T.let(
                      :other_dairy,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Edible groceries
                  GROCERIES_EDIBLE =
                    T.let(
                      :groceries_edible,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Non-edible groceries
                  GROCERIES_NON_EDIBLE =
                    T.let(
                      :groceries_non_edible,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Perishable groceries
                  GROCERIES_PERISHABLE =
                    T.let(
                      :groceries_perishable,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Packaged bread
                  BREAD_PACKAGED =
                    T.let(
                      :bread_packaged,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Frozen foods
                  FROZEN_FOODS =
                    T.let(
                      :frozen_foods,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # General alcohol
                  GENERAL_ALCOHOL =
                    T.let(
                      :general_alcohol,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Non-alcoholic beer
                  BEER_NON_ALCOHOLIC =
                    T.let(
                      :beer_non_alcoholic,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Wine
                  WINE =
                    T.let(
                      :wine,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Liquor
                  LIQUOR =
                    T.let(
                      :liquor,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # General deli
                  GENERAL_DELI =
                    T.let(
                      :general_deli,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Packaged sandwiches and deli products
                  PACKAGED_SANDWICHES_DELI_PRODUCTS =
                    T.let(
                      :packaged_sandwiches_deli_products,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Prepared foods
                  PREPARED_FOODS =
                    T.let(
                      :prepared_foods,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Deli items
                  DELI_ITEMS =
                    T.let(
                      :deli_items,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # General food service
                  GENERAL_FOODSERVICE =
                    T.let(
                      :general_foodservice,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # General lottery
                  GENERAL_LOTTERY =
                    T.let(
                      :general_lottery,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Instant lottery
                  LOTTERY_INSTANT =
                    T.let(
                      :lottery_instant,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Online lottery
                  LOTTERY_ONLINE =
                    T.let(
                      :lottery_online,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Other lottery
                  LOTTERY_OTHER =
                    T.let(
                      :lottery_other,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # General money order
                  GENERAL_MONEY_ORDER =
                    T.let(
                      :general_money_order,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Vendor payment money order
                  MONEY_ORDER_VENDOR_PAYMENT =
                    T.let(
                      :money_order_vendor_payment,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Payroll check money order
                  MONEY_ORDER_PAYROLL_CHECK =
                    T.let(
                      :money_order_payroll_check,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Gift certificate money order
                  MONEY_ORDER_GIFT_CERTIFICATE =
                    T.let(
                      :money_order_gift_certificate,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Refund check money order
                  MONEY_ORDER_REFUND_CHECK =
                    T.let(
                      :money_order_refund_check,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Official check money order
                  MONEY_ORDER_OFFICIAL_CHECK =
                    T.let(
                      :money_order_official_check,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Rebate check money order
                  MONEY_ORDER_REBATE_CHECK =
                    T.let(
                      :money_order_rebate_check,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Dividend check money order
                  MONEY_ORDER_DIVIDEND_CHECK =
                    T.let(
                      :money_order_dividend_check,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Utility check money order
                  MONEY_ORDER_UTILITY_CHECK =
                    T.let(
                      :money_order_utility_check,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # General store service
                  GENERAL_STORE_SERVICE =
                    T.let(
                      :general_store_service,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Home delivery
                  HOME_DELIVERY =
                    T.let(
                      :home_delivery,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Prepaid card purchase
                  PREPAID_CARDS_PURCHASE =
                    T.let(
                      :prepaid_cards_purchase,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Prepaid card activation or recharge
                  PREPAID_CARDS_ACTIVATION_RECHARGE =
                    T.let(
                      :prepaid_cards_activation_recharge,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Membership or loyalty
                  MEMBERSHIP_LOYALTY =
                    T.let(
                      :membership_loyalty,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # General publications
                  GENERAL_PUBLICATIONS =
                    T.let(
                      :general_publications,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # PIN activation of a prepaid card
                  PIN_ACTIVATE_PREPAID_CARD =
                    T.let(
                      :pin_activate_prepaid_card,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # PIN return of a prepaid card
                  PIN_RETURN_PREPAID_CARD =
                    T.let(
                      :pin_return_prepaid_card,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Enable device or handset unlock
                  ENABLE_DEVICE_HANDSET_UNLOCK =
                    T.let(
                      :enable_device_handset_unlock,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Disable device or handset lock
                  DISABLE_DEVICE_HANDSET_LOCK =
                    T.let(
                      :disable_device_handset_lock,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Third-party prepaid card activation
                  THIRD_PARTY_PREPAID_CARD_ACTIVATE =
                    T.let(
                      :third_party_prepaid_card_activate,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Third-party prepaid card reload
                  THIRD_PARTY_PREPAID_CARD_RELOAD =
                    T.let(
                      :third_party_prepaid_card_reload,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Financial prepaid card activation
                  FINANCIAL_PREPAID_CARD_ACTIVATE =
                    T.let(
                      :financial_prepaid_card_activate,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Financial prepaid card reload
                  FINANCIAL_PREPAID_CARD_RELOAD =
                    T.let(
                      :financial_prepaid_card_reload,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Proprietary prepaid card activation
                  PROPRIETARY_PREPAID_CARD_ACTIVATE =
                    T.let(
                      :proprietary_prepaid_card_activate,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Proprietary prepaid card reload
                  PROPRIETARY_PREPAID_CARD_RELOAD =
                    T.let(
                      :proprietary_prepaid_card_reload,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # General purpose card activation
                  GENERAL_PURPOSE_ACTIVATE =
                    T.let(
                      :general_purpose_activate,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # General purpose card reload
                  GENERAL_PURPOSE_RELOAD =
                    T.let(
                      :general_purpose_reload,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Real-time recharge
                  REAL_TIME_RECHARGE =
                    T.let(
                      :real_time_recharge,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Wireless real-time recharge
                  WIRELESS_REAL_TIME_RECHARGE =
                    T.let(
                      :wireless_real_time_recharge,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Single payee bill pay
                  SINGLE_PAYEE_BILL_PAY =
                    T.let(
                      :single_payee_bill_pay,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Multiple payee bill pay
                  MULTIPLE_PAYEE_BILL_PAY =
                    T.let(
                      :multiple_payee_bill_pay,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Packaged diesel exhaust fluid
                  PACKAGED_DIESEL_EXHAUST_FLUID =
                    T.let(
                      :packaged_diesel_exhaust_fluid,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Packaged B99 biodiesel
                  PACKAGED_B99 =
                    T.let(
                      :packaged_b99,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Packaged B100 biodiesel
                  PACKAGED_B100 =
                    T.let(
                      :packaged_b100,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Packaged additive
                  PACKAGED_ADDITIVE =
                    T.let(
                      :packaged_additive,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Packaged kerosene
                  PACKAGED_KEROSENE =
                    T.let(
                      :packaged_kerosene,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Packaged propane
                  PACKAGED_PROPANE =
                    T.let(
                      :packaged_propane,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Miscellaneous packaged fuels
                  MISCELLANEOUS_PACKAGED_FUELS =
                    T.let(
                      :miscellaneous_packaged_fuels,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Marine service
                  MARINE_SERVICE =
                    T.let(
                      :marine_service,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Marine labor
                  MARINE_LABOR =
                    T.let(
                      :marine_labor,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Marine work order
                  MARINE_WORK_ORDER =
                    T.let(
                      :marine_work_order,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Launch fee
                  LAUNCH_FEE =
                    T.let(
                      :launch_fee,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Slip rental
                  SLIP_RENTAL =
                    T.let(
                      :slip_rental,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Miscellaneous marine products and services
                  MISCELLANEOUS_MARINE_PRODUCTS_SERVICES =
                    T.let(
                      :miscellaneous_marine_products_services,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Scales
                  SCALES =
                    T.let(
                      :scales,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Shower
                  SHOWER =
                    T.let(
                      :shower,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Tire repair
                  TIRE_REPAIR =
                    T.let(
                      :tire_repair,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Lodging
                  LODGING =
                    T.let(
                      :lodging,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Wash out
                  WASH_OUT =
                    T.let(
                      :wash_out,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Trailer wash
                  TRAILER_WASH =
                    T.let(
                      :trailer_wash,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Recreational vehicle dump fee
                  RECREATIONAL_VEHICLE_DUMP_FEE =
                    T.let(
                      :recreational_vehicle_dump_fee,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Electric vehicle charging fee
                  ELECTRIC_VEHICLE_CHARGING_FEE =
                    T.let(
                      :electric_vehicle_charging_fee,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Electric vehicle battery exchanges
                  ELECTRIC_VEHICLE_BATTERY_EXCHANGES =
                    T.let(
                      :electric_vehicle_battery_exchanges,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Toll payments
                  TOLL_PAYMENTS =
                    T.let(
                      :toll_payments,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Self service car wash
                  SELF_SERVICE_CAR_WASH =
                    T.let(
                      :self_service_car_wash,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Car care and detailing
                  CAR_CARE_DETAILING =
                    T.let(
                      :car_care_detailing,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Cannabidiol
                  CANNABIDIOL =
                    T.let(
                      :cannabidiol,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Discount
                  DISCOUNT =
                    T.let(
                      :discount,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Coupon
                  COUPON =
                    T.let(
                      :coupon,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Instant lottery pay out
                  LOTTERY_PAY_OUT_INSTANT =
                    T.let(
                      :lottery_pay_out_instant,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Online lottery pay out
                  LOTTERY_PAY_OUT_ONLINE =
                    T.let(
                      :lottery_pay_out_online,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Other lottery pay out
                  LOTTERY_PAY_OUT_OTHER =
                    T.let(
                      :lottery_pay_out_other,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Split tender
                  SPLIT_TENDER =
                    T.let(
                      :split_tender,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Tax discount or forgiven tax
                  TAX_DISCOUNT_FORGIVEN =
                    T.let(
                      :tax_discount_forgiven,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Local discount
                  LOCAL_DISCOUNT =
                    T.let(
                      :local_discount,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Point-of-sale loyalty reserved discount
                  POINT_OF_SALE_LOYALTY_RESERVED_DISCOUNT =
                    T.let(
                      :point_of_sale_loyalty_reserved_discount,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Bottle deposit refund
                  BOTTLE_DEPOSIT_REFUND =
                    T.let(
                      :bottle_deposit_refund,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Miscellaneous negative administrative item
                  MISCELLANEOUS_NEGATIVE_ADMINISTRATIVE =
                    T.let(
                      :miscellaneous_negative_administrative,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Tax
                  TAX =
                    T.let(
                      :tax,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Cash back
                  CASH_BACK =
                    T.let(
                      :cash_back,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Cash back fee
                  CASH_BACK_FEE =
                    T.let(
                      :cash_back_fee,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Fee
                  FEE =
                    T.let(
                      :fee,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Miscellaneous aviation tax
                  MISCELLANEOUS_AVIATION_TAX =
                    T.let(
                      :miscellaneous_aviation_tax,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Canadian Goods and Services Tax, Harmonized Sales Tax, or value-added tax
                  CANADIAN_GOODS_AND_SERVICES_TAX_OR_HARMONIZED_SALES_TAX_OR_VALUE_ADDED_TAX =
                    T.let(
                      :canadian_goods_and_services_tax_or_harmonized_sales_tax_or_value_added_tax,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Canadian Provincial Sales Tax, Quebec Sales Tax, or value-added tax
                  CANADIAN_PROVINCIAL_SALES_TAX_OR_QUEBEC_SALES_TAX_OR_VALUE_ADDED_TAX =
                    T.let(
                      :canadian_provincial_sales_tax_or_quebec_sales_tax_or_value_added_tax,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Canadian SWT rate
                  SWT_RATE_CANADIAN =
                    T.let(
                      :swt_rate_canadian,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Jet fuel federal excise tax
                  JET_FEDERAL_EXCISE_TAX =
                    T.let(
                      :jet_federal_excise_tax,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Aviation gasoline federal excise tax
                  AVIATION_GASOLINE_FEDERAL_EXCISE_TAX =
                    T.let(
                      :aviation_gasoline_federal_excise_tax,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Charity
                  CHARITY =
                    T.let(
                      :charity,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Gratuity
                  GRATUITY =
                    T.let(
                      :gratuity,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Bottle deposit
                  BOTTLE_DEPOSIT =
                    T.let(
                      :bottle_deposit,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Miscellaneous administrative item
                  MISCELLANEOUS_ADMINISTRATIVE =
                    T.let(
                      :miscellaneous_administrative,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # General merchandise
                  GENERAL_MERCHANDISE =
                    T.let(
                      :general_merchandise,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # General ice
                  GENERAL_ICE =
                    T.let(
                      :general_ice,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # General tobacco
                  GENERAL_TOBACCO =
                    T.let(
                      :general_tobacco,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Cigarettes
                  CIGARETTES =
                    T.let(
                      :cigarettes,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Other tobacco
                  TOBACCO_OTHER =
                    T.let(
                      :tobacco_other,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # General packaged beverage
                  GENERAL_PACKAGED_BEVERAGE =
                    T.let(
                      :general_packaged_beverage,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Non-alcoholic packaged beverages
                  PACKAGED_BEVERAGES_NON_ALCOHOLIC =
                    T.let(
                      :packaged_beverages_non_alcoholic,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Packaged juice
                  PACKAGED_JUICE =
                    T.let(
                      :packaged_juice,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Other packaged beverages
                  OTHER_PACKAGED_BEVERAGES =
                    T.let(
                      :other_packaged_beverages,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  # Unknown
                  UNKNOWN =
                    T.let(
                      :unknown,
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                    )

                  sig do
                    override.returns(
                      T::Array[
                        Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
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
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::PointOfServiceEntryMode
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                # Unknown
                UNKNOWN =
                  T.let(
                    :unknown,
                    Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::PointOfServiceEntryMode::TaggedSymbol
                  )

                # Manual key entry
                MANUAL =
                  T.let(
                    :manual,
                    Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::PointOfServiceEntryMode::TaggedSymbol
                  )

                # Magnetic stripe read, without card verification value
                MAGNETIC_STRIPE_NO_CVV =
                  T.let(
                    :magnetic_stripe_no_cvv,
                    Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::PointOfServiceEntryMode::TaggedSymbol
                  )

                # Optical code
                OPTICAL_CODE =
                  T.let(
                    :optical_code,
                    Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::PointOfServiceEntryMode::TaggedSymbol
                  )

                # Contact chip card
                INTEGRATED_CIRCUIT_CARD =
                  T.let(
                    :integrated_circuit_card,
                    Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::PointOfServiceEntryMode::TaggedSymbol
                  )

                # Contactless read of chip card
                CONTACTLESS =
                  T.let(
                    :contactless,
                    Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::PointOfServiceEntryMode::TaggedSymbol
                  )

                # Transaction initiated using a credential that has previously been stored on file
                CREDENTIAL_ON_FILE =
                  T.let(
                    :credential_on_file,
                    Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::PointOfServiceEntryMode::TaggedSymbol
                  )

                # Magnetic stripe read
                MAGNETIC_STRIPE =
                  T.let(
                    :magnetic_stripe,
                    Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::PointOfServiceEntryMode::TaggedSymbol
                  )

                # Contactless read of magnetic stripe data
                CONTACTLESS_MAGNETIC_STRIPE =
                  T.let(
                    :contactless_magnetic_stripe,
                    Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::PointOfServiceEntryMode::TaggedSymbol
                  )

                # Contact chip card, without card verification value
                INTEGRATED_CIRCUIT_CARD_NO_CVV =
                  T.let(
                    :integrated_circuit_card_no_cvv,
                    Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::PointOfServiceEntryMode::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::PointOfServiceEntryMode::TaggedSymbol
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
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::StandInProcessingReason
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                # Increase failed to process the authorization in a timely manner.
                ISSUER_ERROR =
                  T.let(
                    :issuer_error,
                    Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::StandInProcessingReason::TaggedSymbol
                  )

                # The physical card read had an invalid CVV or dCVV.
                INVALID_PHYSICAL_CARD =
                  T.let(
                    :invalid_physical_card,
                    Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::StandInProcessingReason::TaggedSymbol
                  )

                # The card's authorization request cryptogram was invalid. The cryptogram can be from a physical card or a Digital Wallet Token purchase.
                INVALID_CRYPTOGRAM =
                  T.let(
                    :invalid_cryptogram,
                    Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::StandInProcessingReason::TaggedSymbol
                  )

                # The 3DS cardholder authentication verification value was invalid.
                INVALID_CARDHOLDER_AUTHENTICATION_VERIFICATION_VALUE =
                  T.let(
                    :invalid_cardholder_authentication_verification_value,
                    Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::StandInProcessingReason::TaggedSymbol
                  )

                # An internal Visa error occurred. Visa uses this reason code for certain expected occurrences as well, such as Application Transaction Counter (ATC) replays.
                INTERNAL_VISA_ERROR =
                  T.let(
                    :internal_visa_error,
                    Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::StandInProcessingReason::TaggedSymbol
                  )

                # The merchant has enabled Visa's Transaction Advisory Service and requires further authentication to perform the transaction. In practice this is often utilized at fuel pumps to tell the cardholder to see the cashier.
                MERCHANT_TRANSACTION_ADVISORY_SERVICE_AUTHENTICATION_REQUIRED =
                  T.let(
                    :merchant_transaction_advisory_service_authentication_required,
                    Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::StandInProcessingReason::TaggedSymbol
                  )

                # The transaction was blocked by Visa's Payment Fraud Disruption service due to fraudulent Acquirer behavior, such as card testing.
                PAYMENT_FRAUD_DISRUPTION_ACQUIRER_BLOCK =
                  T.let(
                    :payment_fraud_disruption_acquirer_block,
                    Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::StandInProcessingReason::TaggedSymbol
                  )

                # An unspecific reason for stand-in processing.
                OTHER =
                  T.let(
                    :other,
                    Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::StandInProcessingReason::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::StandInProcessingReason::TaggedSymbol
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
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::TerminalEntryCapability
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                # Unknown
                UNKNOWN =
                  T.let(
                    :unknown,
                    Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::TerminalEntryCapability::TaggedSymbol
                  )

                # No terminal was used for this transaction.
                TERMINAL_NOT_USED =
                  T.let(
                    :terminal_not_used,
                    Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::TerminalEntryCapability::TaggedSymbol
                  )

                # The terminal can only read magnetic stripes and does not have chip or contactless reading capability.
                MAGNETIC_STRIPE =
                  T.let(
                    :magnetic_stripe,
                    Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::TerminalEntryCapability::TaggedSymbol
                  )

                # The terminal can only read barcodes.
                BARCODE =
                  T.let(
                    :barcode,
                    Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::TerminalEntryCapability::TaggedSymbol
                  )

                # The terminal can only read cards via Optical Character Recognition.
                OPTICAL_CHARACTER_RECOGNITION =
                  T.let(
                    :optical_character_recognition,
                    Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::TerminalEntryCapability::TaggedSymbol
                  )

                # The terminal supports contact chip cards and can also read the magnetic stripe. If contact chip is supported, this value is used regardless of whether contactless is also supported.
                CHIP_OR_CONTACTLESS =
                  T.let(
                    :chip_or_contactless,
                    Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::TerminalEntryCapability::TaggedSymbol
                  )

                # The terminal supports contactless reads but does not support contact chip. Only used when the terminal lacks contact chip capability.
                CONTACTLESS_ONLY =
                  T.let(
                    :contactless_only,
                    Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::TerminalEntryCapability::TaggedSymbol
                  )

                # The terminal has no card reading capability.
                NO_CAPABILITY =
                  T.let(
                    :no_capability,
                    Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::TerminalEntryCapability::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Increase::DeclinedTransaction::Source::CardDecline::NetworkDetails::Visa::TerminalEntryCapability::TaggedSymbol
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
                  Increase::DeclinedTransaction::Source::CardDecline::NetworkIdentifiers,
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

          # The processing category describes the intent behind the authorization, such as
          # whether it was used for bill payments or an automatic fuel dispenser.
          module ProcessingCategory
            extend Increase::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Increase::DeclinedTransaction::Source::CardDecline::ProcessingCategory
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            # Account funding transactions are transactions used to e.g., fund an account or transfer funds between accounts.
            ACCOUNT_FUNDING =
              T.let(
                :account_funding,
                Increase::DeclinedTransaction::Source::CardDecline::ProcessingCategory::TaggedSymbol
              )

            # Automatic fuel dispenser authorizations occur when a card is used at a gas pump, prior to the actual transaction amount being known. They are followed by an advice message that updates the amount of the pending transaction.
            AUTOMATIC_FUEL_DISPENSER =
              T.let(
                :automatic_fuel_dispenser,
                Increase::DeclinedTransaction::Source::CardDecline::ProcessingCategory::TaggedSymbol
              )

            # A transaction used to pay a bill.
            BILL_PAYMENT =
              T.let(
                :bill_payment,
                Increase::DeclinedTransaction::Source::CardDecline::ProcessingCategory::TaggedSymbol
              )

            # Original credit transactions are used to send money to a cardholder.
            ORIGINAL_CREDIT =
              T.let(
                :original_credit,
                Increase::DeclinedTransaction::Source::CardDecline::ProcessingCategory::TaggedSymbol
              )

            # A regular purchase.
            PURCHASE =
              T.let(
                :purchase,
                Increase::DeclinedTransaction::Source::CardDecline::ProcessingCategory::TaggedSymbol
              )

            # Quasi-cash transactions represent purchases of items which may be convertible to cash.
            QUASI_CASH =
              T.let(
                :quasi_cash,
                Increase::DeclinedTransaction::Source::CardDecline::ProcessingCategory::TaggedSymbol
              )

            # A refund card authorization, sometimes referred to as a credit voucher authorization, where funds are credited to the cardholder.
            REFUND =
              T.let(
                :refund,
                Increase::DeclinedTransaction::Source::CardDecline::ProcessingCategory::TaggedSymbol
              )

            # Cash disbursement transactions are used to withdraw cash from an ATM or a point of sale.
            CASH_DISBURSEMENT =
              T.let(
                :cash_disbursement,
                Increase::DeclinedTransaction::Source::CardDecline::ProcessingCategory::TaggedSymbol
              )

            # Cash deposit transactions are used to deposit cash at an ATM or a point of sale.
            CASH_DEPOSIT =
              T.let(
                :cash_deposit,
                Increase::DeclinedTransaction::Source::CardDecline::ProcessingCategory::TaggedSymbol
              )

            # A balance inquiry transaction is used to check the balance of an account associated with a card.
            BALANCE_INQUIRY =
              T.let(
                :balance_inquiry,
                Increase::DeclinedTransaction::Source::CardDecline::ProcessingCategory::TaggedSymbol
              )

            # The processing category is unknown.
            UNKNOWN =
              T.let(
                :unknown,
                Increase::DeclinedTransaction::Source::CardDecline::ProcessingCategory::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::DeclinedTransaction::Source::CardDecline::ProcessingCategory::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          # This is present if a specific decline reason was given in the real-time
          # decision.
          module RealTimeDecisionReason
            extend Increase::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Increase::DeclinedTransaction::Source::CardDecline::RealTimeDecisionReason
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            # The cardholder does not have sufficient funds to cover the transaction. The merchant may attempt to process the transaction again.
            INSUFFICIENT_FUNDS =
              T.let(
                :insufficient_funds,
                Increase::DeclinedTransaction::Source::CardDecline::RealTimeDecisionReason::TaggedSymbol
              )

            # This type of transaction is not allowed for this card. This transaction should not be retried.
            TRANSACTION_NEVER_ALLOWED =
              T.let(
                :transaction_never_allowed,
                Increase::DeclinedTransaction::Source::CardDecline::RealTimeDecisionReason::TaggedSymbol
              )

            # The transaction amount exceeds the cardholder's approval limit. The merchant may attempt to process the transaction again.
            EXCEEDS_APPROVAL_LIMIT =
              T.let(
                :exceeds_approval_limit,
                Increase::DeclinedTransaction::Source::CardDecline::RealTimeDecisionReason::TaggedSymbol
              )

            # The card has been temporarily disabled or not yet activated. The merchant may attempt to process the transaction again.
            CARD_TEMPORARILY_DISABLED =
              T.let(
                :card_temporarily_disabled,
                Increase::DeclinedTransaction::Source::CardDecline::RealTimeDecisionReason::TaggedSymbol
              )

            # The transaction is suspected to be fraudulent. The merchant may attempt to process the transaction again.
            SUSPECTED_FRAUD =
              T.let(
                :suspected_fraud,
                Increase::DeclinedTransaction::Source::CardDecline::RealTimeDecisionReason::TaggedSymbol
              )

            # Additional customer authentication is required to complete the transaction, such as 3DS.
            ADDITIONAL_CUSTOMER_AUTHENTICATION_REQUIRED =
              T.let(
                :additional_customer_authentication_required,
                Increase::DeclinedTransaction::Source::CardDecline::RealTimeDecisionReason::TaggedSymbol
              )

            # The transaction was declined for another reason. The merchant may attempt to process the transaction again. This should be used sparingly.
            OTHER =
              T.let(
                :other,
                Increase::DeclinedTransaction::Source::CardDecline::RealTimeDecisionReason::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::DeclinedTransaction::Source::CardDecline::RealTimeDecisionReason::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          # Why the transaction was declined.
          module Reason
            extend Increase::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Increase::DeclinedTransaction::Source::CardDecline::Reason
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            # The account has been closed.
            ACCOUNT_CLOSED =
              T.let(
                :account_closed,
                Increase::DeclinedTransaction::Source::CardDecline::Reason::TaggedSymbol
              )

            # The Card was not active.
            CARD_NOT_ACTIVE =
              T.let(
                :card_not_active,
                Increase::DeclinedTransaction::Source::CardDecline::Reason::TaggedSymbol
              )

            # The Card has been canceled.
            CARD_CANCELED =
              T.let(
                :card_canceled,
                Increase::DeclinedTransaction::Source::CardDecline::Reason::TaggedSymbol
              )

            # The Physical Card was not active.
            PHYSICAL_CARD_NOT_ACTIVE =
              T.let(
                :physical_card_not_active,
                Increase::DeclinedTransaction::Source::CardDecline::Reason::TaggedSymbol
              )

            # The account's entity was not active.
            ENTITY_NOT_ACTIVE =
              T.let(
                :entity_not_active,
                Increase::DeclinedTransaction::Source::CardDecline::Reason::TaggedSymbol
              )

            # The account was inactive.
            GROUP_LOCKED =
              T.let(
                :group_locked,
                Increase::DeclinedTransaction::Source::CardDecline::Reason::TaggedSymbol
              )

            # The Card's Account did not have a sufficient available balance.
            INSUFFICIENT_FUNDS =
              T.let(
                :insufficient_funds,
                Increase::DeclinedTransaction::Source::CardDecline::Reason::TaggedSymbol
              )

            # The given CVV2 did not match the card's value.
            CVV2_MISMATCH =
              T.let(
                :cvv2_mismatch,
                Increase::DeclinedTransaction::Source::CardDecline::Reason::TaggedSymbol
              )

            # The given PIN did not match the card's value.
            PIN_MISMATCH =
              T.let(
                :pin_mismatch,
                Increase::DeclinedTransaction::Source::CardDecline::Reason::TaggedSymbol
              )

            # The given expiration date did not match the card's value. Only applies when a CVV2 is present.
            CARD_EXPIRATION_MISMATCH =
              T.let(
                :card_expiration_mismatch,
                Increase::DeclinedTransaction::Source::CardDecline::Reason::TaggedSymbol
              )

            # The attempted card transaction is not allowed per Increase's terms.
            TRANSACTION_NOT_ALLOWED =
              T.let(
                :transaction_not_allowed,
                Increase::DeclinedTransaction::Source::CardDecline::Reason::TaggedSymbol
              )

            # The transaction was blocked by a limit or an authorization control.
            BREACHES_LIMIT =
              T.let(
                :breaches_limit,
                Increase::DeclinedTransaction::Source::CardDecline::Reason::TaggedSymbol
              )

            # Your application declined the transaction via webhook.
            WEBHOOK_DECLINED =
              T.let(
                :webhook_declined,
                Increase::DeclinedTransaction::Source::CardDecline::Reason::TaggedSymbol
              )

            # Your application webhook did not respond without the required timeout.
            WEBHOOK_TIMED_OUT =
              T.let(
                :webhook_timed_out,
                Increase::DeclinedTransaction::Source::CardDecline::Reason::TaggedSymbol
              )

            # Declined by stand-in processing.
            DECLINED_BY_STAND_IN_PROCESSING =
              T.let(
                :declined_by_stand_in_processing,
                Increase::DeclinedTransaction::Source::CardDecline::Reason::TaggedSymbol
              )

            # The card read had an invalid CVV or dCVV.
            INVALID_PHYSICAL_CARD =
              T.let(
                :invalid_physical_card,
                Increase::DeclinedTransaction::Source::CardDecline::Reason::TaggedSymbol
              )

            # The original card authorization for this incremental authorization does not exist.
            MISSING_ORIGINAL_AUTHORIZATION =
              T.let(
                :missing_original_authorization,
                Increase::DeclinedTransaction::Source::CardDecline::Reason::TaggedSymbol
              )

            # The card's authorization request cryptogram was invalid. The cryptogram can be from a physical card or a Digital Wallet Token purchase.
            INVALID_CRYPTOGRAM =
              T.let(
                :invalid_cryptogram,
                Increase::DeclinedTransaction::Source::CardDecline::Reason::TaggedSymbol
              )

            # The transaction was declined because the 3DS authentication failed.
            FAILED_3DS_AUTHENTICATION =
              T.let(
                :failed_3ds_authentication,
                Increase::DeclinedTransaction::Source::CardDecline::Reason::TaggedSymbol
              )

            # The transaction was suspected to be used by a card tester to test for valid card numbers.
            SUSPECTED_CARD_TESTING =
              T.let(
                :suspected_card_testing,
                Increase::DeclinedTransaction::Source::CardDecline::Reason::TaggedSymbol
              )

            # The transaction was suspected to be fraudulent. Please reach out to support@increase.com for more information.
            SUSPECTED_FRAUD =
              T.let(
                :suspected_fraud,
                Increase::DeclinedTransaction::Source::CardDecline::Reason::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::DeclinedTransaction::Source::CardDecline::Reason::TaggedSymbol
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
                  Increase::DeclinedTransaction::Source::CardDecline::SchemeFee,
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
                Increase::DeclinedTransaction::Source::CardDecline::SchemeFee::Currency::TaggedSymbol
              )
            end
            attr_accessor :currency

            # The type of fee being assessed.
            sig do
              returns(
                Increase::DeclinedTransaction::Source::CardDecline::SchemeFee::FeeType::TaggedSymbol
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
                  Increase::DeclinedTransaction::Source::CardDecline::SchemeFee::Currency::OrSymbol,
                fee_type:
                  Increase::DeclinedTransaction::Source::CardDecline::SchemeFee::FeeType::OrSymbol,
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
                    Increase::DeclinedTransaction::Source::CardDecline::SchemeFee::Currency::TaggedSymbol,
                  fee_type:
                    Increase::DeclinedTransaction::Source::CardDecline::SchemeFee::FeeType::TaggedSymbol,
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
                    Increase::DeclinedTransaction::Source::CardDecline::SchemeFee::Currency
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              # US Dollar (USD)
              USD =
                T.let(
                  :USD,
                  Increase::DeclinedTransaction::Source::CardDecline::SchemeFee::Currency::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Increase::DeclinedTransaction::Source::CardDecline::SchemeFee::Currency::TaggedSymbol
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
                    Increase::DeclinedTransaction::Source::CardDecline::SchemeFee::FeeType
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              # International Service Assessment (ISA) single-currency is a fee assessed by the card network for cross-border transactions presented and settled in the same currency.
              VISA_INTERNATIONAL_SERVICE_ASSESSMENT_SINGLE_CURRENCY =
                T.let(
                  :visa_international_service_assessment_single_currency,
                  Increase::DeclinedTransaction::Source::CardDecline::SchemeFee::FeeType::TaggedSymbol
                )

              # International Service Assessment (ISA) cross-currency is a fee assessed by the card network for cross-border transactions presented and settled in different currencies.
              VISA_INTERNATIONAL_SERVICE_ASSESSMENT_CROSS_CURRENCY =
                T.let(
                  :visa_international_service_assessment_cross_currency,
                  Increase::DeclinedTransaction::Source::CardDecline::SchemeFee::FeeType::TaggedSymbol
                )

              # Activity and charges for Visa Settlement System processing for POS (Point-Of-Sale) authorization transactions. Authorization is the process of approving or declining the transaction amount specified. The fee is assessed to the Issuer.
              VISA_AUTHORIZATION_DOMESTIC_POINT_OF_SALE =
                T.let(
                  :visa_authorization_domestic_point_of_sale,
                  Increase::DeclinedTransaction::Source::CardDecline::SchemeFee::FeeType::TaggedSymbol
                )

              # Activity and charges for Visa Settlement System processing for POS (Point-Of-Sale) International authorization transactions. Authorization is the process of approving or declining the transaction amount specified. The fee is assessed to the Issuer.
              VISA_AUTHORIZATION_INTERNATIONAL_POINT_OF_SALE =
                T.let(
                  :visa_authorization_international_point_of_sale,
                  Increase::DeclinedTransaction::Source::CardDecline::SchemeFee::FeeType::TaggedSymbol
                )

              # Activity and charges for Visa Settlement System processing for Canada Region POS (Point-of-Sale) authorization transactions. Authorization is the process of approving or declining the transaction amount specified.
              VISA_AUTHORIZATION_CANADA_POINT_OF_SALE =
                T.let(
                  :visa_authorization_canada_point_of_sale,
                  Increase::DeclinedTransaction::Source::CardDecline::SchemeFee::FeeType::TaggedSymbol
                )

              # Activity only for Visa Settlement System authorization processing of POS (Point-Of-Sale) reversal transactions. Authorization reversal represents a VSS message that undoes the complete or partial actions of a previous authorization request.
              VISA_AUTHORIZATION_REVERSAL_POINT_OF_SALE =
                T.let(
                  :visa_authorization_reversal_point_of_sale,
                  Increase::DeclinedTransaction::Source::CardDecline::SchemeFee::FeeType::TaggedSymbol
                )

              # Activity only for Visa Settlement System authorization processing of POS (Point-Of-Sale) International reversal transactions. Authorization reversal represents a VSS message that undoes the complete or partial actions of a previous authorization request.
              VISA_AUTHORIZATION_REVERSAL_INTERNATIONAL_POINT_OF_SALE =
                T.let(
                  :visa_authorization_reversal_international_point_of_sale,
                  Increase::DeclinedTransaction::Source::CardDecline::SchemeFee::FeeType::TaggedSymbol
                )

              # A per Address Verification Service (AVS) result fee. Applies to all usable AVS result codes.
              VISA_AUTHORIZATION_ADDRESS_VERIFICATION_SERVICE =
                T.let(
                  :visa_authorization_address_verification_service,
                  Increase::DeclinedTransaction::Source::CardDecline::SchemeFee::FeeType::TaggedSymbol
                )

              # Advanced Authorization is a fraud detection tool that monitors and risk evaluates 100 percent of US VisaNet authorizations in real-time. Activity related to Purchase (includes Signature Authenticated Visa and PIN Authenticated Visa Debit (PAVD) transactions) and ATM transactions.
              VISA_ADVANCED_AUTHORIZATION =
                T.let(
                  :visa_advanced_authorization,
                  Increase::DeclinedTransaction::Source::CardDecline::SchemeFee::FeeType::TaggedSymbol
                )

              # Issuer Transactions Visa represents a charge based on total actual monthly processing (Visa transactions only) through a VisaNet Access Point (VAP). Charges are assessed to the processor for each VisaNet Access Point.
              VISA_MESSAGE_TRANSMISSION =
                T.let(
                  :visa_message_transmission,
                  Increase::DeclinedTransaction::Source::CardDecline::SchemeFee::FeeType::TaggedSymbol
                )

              # Activity, per inquiry, related to the domestic Issuer for Account Number Verification.
              VISA_ACCOUNT_VERIFICATION_DOMESTIC =
                T.let(
                  :visa_account_verification_domestic,
                  Increase::DeclinedTransaction::Source::CardDecline::SchemeFee::FeeType::TaggedSymbol
                )

              # Activity, per inquiry, related to the international Issuer for Account Number Verification.
              VISA_ACCOUNT_VERIFICATION_INTERNATIONAL =
                T.let(
                  :visa_account_verification_international,
                  Increase::DeclinedTransaction::Source::CardDecline::SchemeFee::FeeType::TaggedSymbol
                )

              # Activity, per inquiry, related to the US-Canada Issuer for Account Number Verification.
              VISA_ACCOUNT_VERIFICATION_CANADA =
                T.let(
                  :visa_account_verification_canada,
                  Increase::DeclinedTransaction::Source::CardDecline::SchemeFee::FeeType::TaggedSymbol
                )

              # The Corporate Acceptance Fee is charged to issuers and is based on the monthly sales volume on Commercial and Government Debit, Prepaid, Credit, Charge, or Deferred Debit card transactions.
              VISA_CORPORATE_ACCEPTANCE_FEE =
                T.let(
                  :visa_corporate_acceptance_fee,
                  Increase::DeclinedTransaction::Source::CardDecline::SchemeFee::FeeType::TaggedSymbol
                )

              # The Consumer Debit Acceptance Fee is charged to issuers and is based on the monthly sales volume of Consumer Debit or Prepaid card transactions. The cashback portion of a Debit and Prepaid card transaction is excluded from the sales volume calculation.
              VISA_CONSUMER_DEBIT_ACCEPTANCE_FEE =
                T.let(
                  :visa_consumer_debit_acceptance_fee,
                  Increase::DeclinedTransaction::Source::CardDecline::SchemeFee::FeeType::TaggedSymbol
                )

              # The Business Acceptance Fee is charged to issuers and is based on the monthly sales volume on Business Debit, Prepaid, Credit, Charge, or Deferred Debit card transactions. The cashback portion is included in the sales volume calculation with the exception of a Debit and Prepaid card transactions.
              VISA_BUSINESS_DEBIT_ACCEPTANCE_FEE =
                T.let(
                  :visa_business_debit_acceptance_fee,
                  Increase::DeclinedTransaction::Source::CardDecline::SchemeFee::FeeType::TaggedSymbol
                )

              # The Business Credit Acceptance Fee is charged to issuers and is based on the monthly sales volume on Business Credit card transactions.
              VISA_BUSINESS_CREDIT_ACCEPTANCE_FEE =
                T.let(
                  :visa_business_credit_acceptance_fee,
                  Increase::DeclinedTransaction::Source::CardDecline::SchemeFee::FeeType::TaggedSymbol
                )

              # The Purchasing Card Acceptance Fee is charged to issuers and is based on the monthly sales volume on Commercial and Government Debit, Prepaid, Credit, Charge, or Deferred Debit card transactions.
              VISA_PURCHASING_ACCEPTANCE_FEE =
                T.let(
                  :visa_purchasing_acceptance_fee,
                  Increase::DeclinedTransaction::Source::CardDecline::SchemeFee::FeeType::TaggedSymbol
                )

              # Activity and fees for the processing of a sales draft original for a purchase transaction.
              VISA_PURCHASE_DOMESTIC =
                T.let(
                  :visa_purchase_domestic,
                  Increase::DeclinedTransaction::Source::CardDecline::SchemeFee::FeeType::TaggedSymbol
                )

              # Activity and fees for the processing of an international sales draft original for a purchase transaction.
              VISA_PURCHASE_INTERNATIONAL =
                T.let(
                  :visa_purchase_international,
                  Increase::DeclinedTransaction::Source::CardDecline::SchemeFee::FeeType::TaggedSymbol
                )

              # Apple Pay Credit Product Token Purchase Original Transactions. This fee is billed by Visa on behalf of Apple Inc. for Apple Pay transactions.
              VISA_CREDIT_PURCHASE_TOKEN =
                T.let(
                  :visa_credit_purchase_token,
                  Increase::DeclinedTransaction::Source::CardDecline::SchemeFee::FeeType::TaggedSymbol
                )

              # Apple Pay Debit Product Token Purchase Original Transactions. This fee is billed by Visa on behalf of Apple Inc. for Apple Pay transactions.
              VISA_DEBIT_PURCHASE_TOKEN =
                T.let(
                  :visa_debit_purchase_token,
                  Increase::DeclinedTransaction::Source::CardDecline::SchemeFee::FeeType::TaggedSymbol
                )

              # A per transaction fee assessed for Base II financial draft - Issuer.
              VISA_CLEARING_TRANSMISSION =
                T.let(
                  :visa_clearing_transmission,
                  Increase::DeclinedTransaction::Source::CardDecline::SchemeFee::FeeType::TaggedSymbol
                )

              # Issuer charge for Non-Financial OCT/AFT Authorization 0100 and Declined Financial OCT/AFT 0200 transactions.
              VISA_DIRECT_AUTHORIZATION =
                T.let(
                  :visa_direct_authorization,
                  Increase::DeclinedTransaction::Source::CardDecline::SchemeFee::FeeType::TaggedSymbol
                )

              # Data processing charge for Visa Direct OCTs for all business application identifiers (BAIs) other than money transfer-bank initiated (BI). BASE II transactions.
              VISA_DIRECT_TRANSACTION_DOMESTIC =
                T.let(
                  :visa_direct_transaction_domestic,
                  Increase::DeclinedTransaction::Source::CardDecline::SchemeFee::FeeType::TaggedSymbol
                )

              # Issuer card service fee for Commercial Credit cards.
              VISA_SERVICE_COMMERCIAL_CREDIT =
                T.let(
                  :visa_service_commercial_credit,
                  Increase::DeclinedTransaction::Source::CardDecline::SchemeFee::FeeType::TaggedSymbol
                )

              # Issuer Advertising Service Fee for Commercial Credit cards.
              VISA_ADVERTISING_SERVICE_COMMERCIAL_CREDIT =
                T.let(
                  :visa_advertising_service_commercial_credit,
                  Increase::DeclinedTransaction::Source::CardDecline::SchemeFee::FeeType::TaggedSymbol
                )

              # Issuer Community Growth Acceleration Program Fee.
              VISA_COMMUNITY_GROWTH_ACCELERATION_PROGRAM =
                T.let(
                  :visa_community_growth_acceleration_program,
                  Increase::DeclinedTransaction::Source::CardDecline::SchemeFee::FeeType::TaggedSymbol
                )

              # Issuer Processing Guarantee for Commercial Credit cards.
              VISA_PROCESSING_GUARANTEE_COMMERCIAL_CREDIT =
                T.let(
                  :visa_processing_guarantee_commercial_credit,
                  Increase::DeclinedTransaction::Source::CardDecline::SchemeFee::FeeType::TaggedSymbol
                )

              # Activity and fees for the processing of an original cash withdrawal at a domestic ATM.
              VISA_ATM_CASH_WITHDRAWAL_DOMESTIC =
                T.let(
                  :visa_atm_cash_withdrawal_domestic,
                  Increase::DeclinedTransaction::Source::CardDecline::SchemeFee::FeeType::TaggedSymbol
                )

              # Activity and fees for the processing of an original cash withdrawal at an international ATM.
              VISA_ATM_CASH_WITHDRAWAL_INTERNATIONAL =
                T.let(
                  :visa_atm_cash_withdrawal_international,
                  Increase::DeclinedTransaction::Source::CardDecline::SchemeFee::FeeType::TaggedSymbol
                )

              # Activity and fees for the processing of an original deposit at a domestic ATM.
              VISA_ATM_CASH_DEPOSIT_DOMESTIC =
                T.let(
                  :visa_atm_cash_deposit_domestic,
                  Increase::DeclinedTransaction::Source::CardDecline::SchemeFee::FeeType::TaggedSymbol
                )

              # Pulse Switch Fee is a fee charged by the Pulse network for processing transactions on its network.
              PULSE_SWITCH_FEE =
                T.let(
                  :pulse_switch_fee,
                  Increase::DeclinedTransaction::Source::CardDecline::SchemeFee::FeeType::TaggedSymbol
                )

              # Pulse Switch Fee Credit is a credit of the Pulse Switch Fee charged for an authorization that was subsequently reversed in full.
              PULSE_SWITCH_FEE_CREDIT =
                T.let(
                  :pulse_switch_fee_credit,
                  Increase::DeclinedTransaction::Source::CardDecline::SchemeFee::FeeType::TaggedSymbol
                )

              # Pulse Tokenization Fee is a fee charged by the Pulse network for processing tokenized transactions on its network.
              PULSE_TOKENIZATION_FEE =
                T.let(
                  :pulse_tokenization_fee,
                  Increase::DeclinedTransaction::Source::CardDecline::SchemeFee::FeeType::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Increase::DeclinedTransaction::Source::CardDecline::SchemeFee::FeeType::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          class Verification < Increase::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Increase::DeclinedTransaction::Source::CardDecline::Verification,
                  Increase::Internal::AnyHash
                )
              end

            # Fields related to verification of the Card Verification Code, a 3-digit code on
            # the back of the card.
            sig do
              returns(
                Increase::DeclinedTransaction::Source::CardDecline::Verification::CardVerificationCode
              )
            end
            attr_reader :card_verification_code

            sig do
              params(
                card_verification_code:
                  Increase::DeclinedTransaction::Source::CardDecline::Verification::CardVerificationCode::OrHash
              ).void
            end
            attr_writer :card_verification_code

            # Cardholder address provided in the authorization request and the address on file
            # we verified it against.
            sig do
              returns(
                Increase::DeclinedTransaction::Source::CardDecline::Verification::CardholderAddress
              )
            end
            attr_reader :cardholder_address

            sig do
              params(
                cardholder_address:
                  Increase::DeclinedTransaction::Source::CardDecline::Verification::CardholderAddress::OrHash
              ).void
            end
            attr_writer :cardholder_address

            # Cardholder name provided in the authorization request.
            sig do
              returns(
                T.nilable(
                  Increase::DeclinedTransaction::Source::CardDecline::Verification::CardholderName
                )
              )
            end
            attr_reader :cardholder_name

            sig do
              params(
                cardholder_name:
                  T.nilable(
                    Increase::DeclinedTransaction::Source::CardDecline::Verification::CardholderName::OrHash
                  )
              ).void
            end
            attr_writer :cardholder_name

            # Fields related to verification of cardholder-provided values.
            sig do
              params(
                card_verification_code:
                  Increase::DeclinedTransaction::Source::CardDecline::Verification::CardVerificationCode::OrHash,
                cardholder_address:
                  Increase::DeclinedTransaction::Source::CardDecline::Verification::CardholderAddress::OrHash,
                cardholder_name:
                  T.nilable(
                    Increase::DeclinedTransaction::Source::CardDecline::Verification::CardholderName::OrHash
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
                    Increase::DeclinedTransaction::Source::CardDecline::Verification::CardVerificationCode,
                  cardholder_address:
                    Increase::DeclinedTransaction::Source::CardDecline::Verification::CardholderAddress,
                  cardholder_name:
                    T.nilable(
                      Increase::DeclinedTransaction::Source::CardDecline::Verification::CardholderName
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
                    Increase::DeclinedTransaction::Source::CardDecline::Verification::CardVerificationCode,
                    Increase::Internal::AnyHash
                  )
                end

              # The result of verifying the Card Verification Code.
              sig do
                returns(
                  Increase::DeclinedTransaction::Source::CardDecline::Verification::CardVerificationCode::Result::TaggedSymbol
                )
              end
              attr_accessor :result

              # Fields related to verification of the Card Verification Code, a 3-digit code on
              # the back of the card.
              sig do
                params(
                  result:
                    Increase::DeclinedTransaction::Source::CardDecline::Verification::CardVerificationCode::Result::OrSymbol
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
                      Increase::DeclinedTransaction::Source::CardDecline::Verification::CardVerificationCode::Result::TaggedSymbol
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
                      Increase::DeclinedTransaction::Source::CardDecline::Verification::CardVerificationCode::Result
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                # No card verification code was provided in the authorization request.
                NOT_CHECKED =
                  T.let(
                    :not_checked,
                    Increase::DeclinedTransaction::Source::CardDecline::Verification::CardVerificationCode::Result::TaggedSymbol
                  )

                # The card verification code matched the one on file.
                MATCH =
                  T.let(
                    :match,
                    Increase::DeclinedTransaction::Source::CardDecline::Verification::CardVerificationCode::Result::TaggedSymbol
                  )

                # The card verification code did not match the one on file.
                NO_MATCH =
                  T.let(
                    :no_match,
                    Increase::DeclinedTransaction::Source::CardDecline::Verification::CardVerificationCode::Result::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Increase::DeclinedTransaction::Source::CardDecline::Verification::CardVerificationCode::Result::TaggedSymbol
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
                    Increase::DeclinedTransaction::Source::CardDecline::Verification::CardholderAddress,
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
                  Increase::DeclinedTransaction::Source::CardDecline::Verification::CardholderAddress::Result::TaggedSymbol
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
                    Increase::DeclinedTransaction::Source::CardDecline::Verification::CardholderAddress::Result::OrSymbol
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
                      Increase::DeclinedTransaction::Source::CardDecline::Verification::CardholderAddress::Result::TaggedSymbol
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
                      Increase::DeclinedTransaction::Source::CardDecline::Verification::CardholderAddress::Result
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                # No address information was provided in the authorization request.
                NOT_CHECKED =
                  T.let(
                    :not_checked,
                    Increase::DeclinedTransaction::Source::CardDecline::Verification::CardholderAddress::Result::TaggedSymbol
                  )

                # Postal code matches, but the street address does not match or was not provided.
                POSTAL_CODE_MATCH_ADDRESS_NO_MATCH =
                  T.let(
                    :postal_code_match_address_no_match,
                    Increase::DeclinedTransaction::Source::CardDecline::Verification::CardholderAddress::Result::TaggedSymbol
                  )

                # Postal code does not match, but the street address matches or was not provided.
                POSTAL_CODE_NO_MATCH_ADDRESS_MATCH =
                  T.let(
                    :postal_code_no_match_address_match,
                    Increase::DeclinedTransaction::Source::CardDecline::Verification::CardholderAddress::Result::TaggedSymbol
                  )

                # Postal code and street address match.
                MATCH =
                  T.let(
                    :match,
                    Increase::DeclinedTransaction::Source::CardDecline::Verification::CardholderAddress::Result::TaggedSymbol
                  )

                # Postal code and street address do not match.
                NO_MATCH =
                  T.let(
                    :no_match,
                    Increase::DeclinedTransaction::Source::CardDecline::Verification::CardholderAddress::Result::TaggedSymbol
                  )

                # Postal code matches, but the street address was not verified. (deprecated)
                POSTAL_CODE_MATCH_ADDRESS_NOT_CHECKED =
                  T.let(
                    :postal_code_match_address_not_checked,
                    Increase::DeclinedTransaction::Source::CardDecline::Verification::CardholderAddress::Result::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Increase::DeclinedTransaction::Source::CardDecline::Verification::CardholderAddress::Result::TaggedSymbol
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
                    Increase::DeclinedTransaction::Source::CardDecline::Verification::CardholderName,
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

        class CheckDecline < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::DeclinedTransaction::Source::CheckDecline,
                Increase::Internal::AnyHash
              )
            end

          # The declined amount in USD cents.
          sig { returns(Integer) }
          attr_accessor :amount

          # A computer-readable number printed on the MICR line of business checks, usually
          # the check number. This is useful for positive pay checks, but can be unreliably
          # transmitted by the bank of first deposit.
          sig { returns(T.nilable(String)) }
          attr_accessor :auxiliary_on_us

          # The identifier of the API File object containing an image of the back of the
          # declined check.
          sig { returns(T.nilable(String)) }
          attr_accessor :back_image_file_id

          # The identifier of the Check Transfer object associated with this decline.
          sig { returns(T.nilable(String)) }
          attr_accessor :check_transfer_id

          # The identifier of the Checkbook Check object associated with this decline.
          sig { returns(T.nilable(String)) }
          attr_accessor :checkbook_check_id

          # The identifier of the API File object containing an image of the front of the
          # declined check.
          sig { returns(T.nilable(String)) }
          attr_accessor :front_image_file_id

          # The identifier of the Inbound Check Deposit object associated with this decline.
          sig { returns(T.nilable(String)) }
          attr_accessor :inbound_check_deposit_id

          # Why the check was declined.
          sig do
            returns(
              Increase::DeclinedTransaction::Source::CheckDecline::Reason::TaggedSymbol
            )
          end
          attr_accessor :reason

          # A Check Decline object. This field will be present in the JSON response if and
          # only if `category` is equal to `check_decline`.
          sig do
            params(
              amount: Integer,
              auxiliary_on_us: T.nilable(String),
              back_image_file_id: T.nilable(String),
              check_transfer_id: T.nilable(String),
              checkbook_check_id: T.nilable(String),
              front_image_file_id: T.nilable(String),
              inbound_check_deposit_id: T.nilable(String),
              reason:
                Increase::DeclinedTransaction::Source::CheckDecline::Reason::OrSymbol
            ).returns(T.attached_class)
          end
          def self.new(
            # The declined amount in USD cents.
            amount:,
            # A computer-readable number printed on the MICR line of business checks, usually
            # the check number. This is useful for positive pay checks, but can be unreliably
            # transmitted by the bank of first deposit.
            auxiliary_on_us:,
            # The identifier of the API File object containing an image of the back of the
            # declined check.
            back_image_file_id:,
            # The identifier of the Check Transfer object associated with this decline.
            check_transfer_id:,
            # The identifier of the Checkbook Check object associated with this decline.
            checkbook_check_id:,
            # The identifier of the API File object containing an image of the front of the
            # declined check.
            front_image_file_id:,
            # The identifier of the Inbound Check Deposit object associated with this decline.
            inbound_check_deposit_id:,
            # Why the check was declined.
            reason:
          )
          end

          sig do
            override.returns(
              {
                amount: Integer,
                auxiliary_on_us: T.nilable(String),
                back_image_file_id: T.nilable(String),
                check_transfer_id: T.nilable(String),
                checkbook_check_id: T.nilable(String),
                front_image_file_id: T.nilable(String),
                inbound_check_deposit_id: T.nilable(String),
                reason:
                  Increase::DeclinedTransaction::Source::CheckDecline::Reason::TaggedSymbol
              }
            )
          end
          def to_hash
          end

          # Why the check was declined.
          module Reason
            extend Increase::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Increase::DeclinedTransaction::Source::CheckDecline::Reason
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            # The account number is disabled.
            ACH_ROUTE_DISABLED =
              T.let(
                :ach_route_disabled,
                Increase::DeclinedTransaction::Source::CheckDecline::Reason::TaggedSymbol
              )

            # The account number is canceled.
            ACH_ROUTE_CANCELED =
              T.let(
                :ach_route_canceled,
                Increase::DeclinedTransaction::Source::CheckDecline::Reason::TaggedSymbol
              )

            # The deposited check was altered or fictitious.
            ALTERED_OR_FICTITIOUS =
              T.let(
                :altered_or_fictitious,
                Increase::DeclinedTransaction::Source::CheckDecline::Reason::TaggedSymbol
              )

            # The transaction would cause a limit to be exceeded.
            BREACHES_LIMIT =
              T.let(
                :breaches_limit,
                Increase::DeclinedTransaction::Source::CheckDecline::Reason::TaggedSymbol
              )

            # The check was not endorsed by the payee.
            ENDORSEMENT_IRREGULAR =
              T.let(
                :endorsement_irregular,
                Increase::DeclinedTransaction::Source::CheckDecline::Reason::TaggedSymbol
              )

            # The account's entity is not active.
            ENTITY_NOT_ACTIVE =
              T.let(
                :entity_not_active,
                Increase::DeclinedTransaction::Source::CheckDecline::Reason::TaggedSymbol
              )

            # Your account is inactive.
            GROUP_LOCKED =
              T.let(
                :group_locked,
                Increase::DeclinedTransaction::Source::CheckDecline::Reason::TaggedSymbol
              )

            # Your account contains insufficient funds.
            INSUFFICIENT_FUNDS =
              T.let(
                :insufficient_funds,
                Increase::DeclinedTransaction::Source::CheckDecline::Reason::TaggedSymbol
              )

            # Stop payment requested for this check.
            STOP_PAYMENT_REQUESTED =
              T.let(
                :stop_payment_requested,
                Increase::DeclinedTransaction::Source::CheckDecline::Reason::TaggedSymbol
              )

            # The check was a duplicate deposit.
            DUPLICATE_PRESENTMENT =
              T.let(
                :duplicate_presentment,
                Increase::DeclinedTransaction::Source::CheckDecline::Reason::TaggedSymbol
              )

            # The check was not authorized.
            NOT_AUTHORIZED =
              T.let(
                :not_authorized,
                Increase::DeclinedTransaction::Source::CheckDecline::Reason::TaggedSymbol
              )

            # The amount the receiving bank is attempting to deposit does not match the amount on the check.
            AMOUNT_MISMATCH =
              T.let(
                :amount_mismatch,
                Increase::DeclinedTransaction::Source::CheckDecline::Reason::TaggedSymbol
              )

            # The check attempting to be deposited does not belong to Increase.
            NOT_OUR_ITEM =
              T.let(
                :not_our_item,
                Increase::DeclinedTransaction::Source::CheckDecline::Reason::TaggedSymbol
              )

            # The account number on the check does not exist at Increase.
            NO_ACCOUNT_NUMBER_FOUND =
              T.let(
                :no_account_number_found,
                Increase::DeclinedTransaction::Source::CheckDecline::Reason::TaggedSymbol
              )

            # The check is not readable. Please refer to the image.
            REFER_TO_IMAGE =
              T.let(
                :refer_to_image,
                Increase::DeclinedTransaction::Source::CheckDecline::Reason::TaggedSymbol
              )

            # The check cannot be processed. This is rare: please contact support.
            UNABLE_TO_PROCESS =
              T.let(
                :unable_to_process,
                Increase::DeclinedTransaction::Source::CheckDecline::Reason::TaggedSymbol
              )

            # The check image is unusable.
            UNUSABLE_IMAGE =
              T.let(
                :unusable_image,
                Increase::DeclinedTransaction::Source::CheckDecline::Reason::TaggedSymbol
              )

            # Your integration declined this check via the API.
            USER_INITIATED =
              T.let(
                :user_initiated,
                Increase::DeclinedTransaction::Source::CheckDecline::Reason::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::DeclinedTransaction::Source::CheckDecline::Reason::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class CheckDepositRejection < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::DeclinedTransaction::Source::CheckDepositRejection,
                Increase::Internal::AnyHash
              )
            end

          # The rejected amount in the minor unit of check's currency. For dollars, for
          # example, this is cents.
          sig { returns(Integer) }
          attr_accessor :amount

          # The identifier of the Check Deposit that was rejected.
          sig { returns(String) }
          attr_accessor :check_deposit_id

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the check's
          # currency.
          sig do
            returns(
              Increase::DeclinedTransaction::Source::CheckDepositRejection::Currency::TaggedSymbol
            )
          end
          attr_accessor :currency

          # The identifier of the associated declined transaction.
          sig { returns(String) }
          attr_accessor :declined_transaction_id

          # Why the check deposit was rejected.
          sig do
            returns(
              Increase::DeclinedTransaction::Source::CheckDepositRejection::Reason::TaggedSymbol
            )
          end
          attr_accessor :reason

          # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
          # the check deposit was rejected.
          sig { returns(Time) }
          attr_accessor :rejected_at

          # A Check Deposit Rejection object. This field will be present in the JSON
          # response if and only if `category` is equal to `check_deposit_rejection`.
          sig do
            params(
              amount: Integer,
              check_deposit_id: String,
              currency:
                Increase::DeclinedTransaction::Source::CheckDepositRejection::Currency::OrSymbol,
              declined_transaction_id: String,
              reason:
                Increase::DeclinedTransaction::Source::CheckDepositRejection::Reason::OrSymbol,
              rejected_at: Time
            ).returns(T.attached_class)
          end
          def self.new(
            # The rejected amount in the minor unit of check's currency. For dollars, for
            # example, this is cents.
            amount:,
            # The identifier of the Check Deposit that was rejected.
            check_deposit_id:,
            # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the check's
            # currency.
            currency:,
            # The identifier of the associated declined transaction.
            declined_transaction_id:,
            # Why the check deposit was rejected.
            reason:,
            # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
            # the check deposit was rejected.
            rejected_at:
          )
          end

          sig do
            override.returns(
              {
                amount: Integer,
                check_deposit_id: String,
                currency:
                  Increase::DeclinedTransaction::Source::CheckDepositRejection::Currency::TaggedSymbol,
                declined_transaction_id: String,
                reason:
                  Increase::DeclinedTransaction::Source::CheckDepositRejection::Reason::TaggedSymbol,
                rejected_at: Time
              }
            )
          end
          def to_hash
          end

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the check's
          # currency.
          module Currency
            extend Increase::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Increase::DeclinedTransaction::Source::CheckDepositRejection::Currency
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            # US Dollar (USD)
            USD =
              T.let(
                :USD,
                Increase::DeclinedTransaction::Source::CheckDepositRejection::Currency::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::DeclinedTransaction::Source::CheckDepositRejection::Currency::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          # Why the check deposit was rejected.
          module Reason
            extend Increase::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Increase::DeclinedTransaction::Source::CheckDepositRejection::Reason
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            # The check's image is incomplete.
            INCOMPLETE_IMAGE =
              T.let(
                :incomplete_image,
                Increase::DeclinedTransaction::Source::CheckDepositRejection::Reason::TaggedSymbol
              )

            # This is a duplicate check submission.
            DUPLICATE =
              T.let(
                :duplicate,
                Increase::DeclinedTransaction::Source::CheckDepositRejection::Reason::TaggedSymbol
              )

            # This check has poor image quality.
            POOR_IMAGE_QUALITY =
              T.let(
                :poor_image_quality,
                Increase::DeclinedTransaction::Source::CheckDepositRejection::Reason::TaggedSymbol
              )

            # The check was deposited with the incorrect amount.
            INCORRECT_AMOUNT =
              T.let(
                :incorrect_amount,
                Increase::DeclinedTransaction::Source::CheckDepositRejection::Reason::TaggedSymbol
              )

            # The check is made out to someone other than the account holder.
            INCORRECT_RECIPIENT =
              T.let(
                :incorrect_recipient,
                Increase::DeclinedTransaction::Source::CheckDepositRejection::Reason::TaggedSymbol
              )

            # This check was not eligible for mobile deposit.
            NOT_ELIGIBLE_FOR_MOBILE_DEPOSIT =
              T.let(
                :not_eligible_for_mobile_deposit,
                Increase::DeclinedTransaction::Source::CheckDepositRejection::Reason::TaggedSymbol
              )

            # This check is missing at least one required field.
            MISSING_REQUIRED_DATA_ELEMENTS =
              T.let(
                :missing_required_data_elements,
                Increase::DeclinedTransaction::Source::CheckDepositRejection::Reason::TaggedSymbol
              )

            # This check is suspected to be fraudulent.
            SUSPECTED_FRAUD =
              T.let(
                :suspected_fraud,
                Increase::DeclinedTransaction::Source::CheckDepositRejection::Reason::TaggedSymbol
              )

            # This check's deposit window has expired.
            DEPOSIT_WINDOW_EXPIRED =
              T.let(
                :deposit_window_expired,
                Increase::DeclinedTransaction::Source::CheckDepositRejection::Reason::TaggedSymbol
              )

            # The check was rejected at the user's request.
            REQUESTED_BY_USER =
              T.let(
                :requested_by_user,
                Increase::DeclinedTransaction::Source::CheckDepositRejection::Reason::TaggedSymbol
              )

            # The check is not a U.S. domestic check and cannot be processed.
            INTERNATIONAL =
              T.let(
                :international,
                Increase::DeclinedTransaction::Source::CheckDepositRejection::Reason::TaggedSymbol
              )

            # The check was rejected for an unknown reason.
            UNKNOWN =
              T.let(
                :unknown,
                Increase::DeclinedTransaction::Source::CheckDepositRejection::Reason::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::DeclinedTransaction::Source::CheckDepositRejection::Reason::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class InboundFednowTransferDecline < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::DeclinedTransaction::Source::InboundFednowTransferDecline,
                Increase::Internal::AnyHash
              )
            end

          # Why the transfer was declined.
          sig do
            returns(
              Increase::DeclinedTransaction::Source::InboundFednowTransferDecline::Reason::TaggedSymbol
            )
          end
          attr_accessor :reason

          # The identifier of the FedNow Transfer that led to this declined transaction.
          sig { returns(String) }
          attr_accessor :transfer_id

          # An Inbound FedNow Transfer Decline object. This field will be present in the
          # JSON response if and only if `category` is equal to
          # `inbound_fednow_transfer_decline`.
          sig do
            params(
              reason:
                Increase::DeclinedTransaction::Source::InboundFednowTransferDecline::Reason::OrSymbol,
              transfer_id: String
            ).returns(T.attached_class)
          end
          def self.new(
            # Why the transfer was declined.
            reason:,
            # The identifier of the FedNow Transfer that led to this declined transaction.
            transfer_id:
          )
          end

          sig do
            override.returns(
              {
                reason:
                  Increase::DeclinedTransaction::Source::InboundFednowTransferDecline::Reason::TaggedSymbol,
                transfer_id: String
              }
            )
          end
          def to_hash
          end

          # Why the transfer was declined.
          module Reason
            extend Increase::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Increase::DeclinedTransaction::Source::InboundFednowTransferDecline::Reason
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            # The account number is canceled.
            ACCOUNT_NUMBER_CANCELED =
              T.let(
                :account_number_canceled,
                Increase::DeclinedTransaction::Source::InboundFednowTransferDecline::Reason::TaggedSymbol
              )

            # The account number is disabled.
            ACCOUNT_NUMBER_DISABLED =
              T.let(
                :account_number_disabled,
                Increase::DeclinedTransaction::Source::InboundFednowTransferDecline::Reason::TaggedSymbol
              )

            # Your account is restricted.
            ACCOUNT_RESTRICTED =
              T.let(
                :account_restricted,
                Increase::DeclinedTransaction::Source::InboundFednowTransferDecline::Reason::TaggedSymbol
              )

            # Your account is inactive.
            GROUP_LOCKED =
              T.let(
                :group_locked,
                Increase::DeclinedTransaction::Source::InboundFednowTransferDecline::Reason::TaggedSymbol
              )

            # The account's entity is not active.
            ENTITY_NOT_ACTIVE =
              T.let(
                :entity_not_active,
                Increase::DeclinedTransaction::Source::InboundFednowTransferDecline::Reason::TaggedSymbol
              )

            # Your account is not enabled to receive FedNow transfers.
            FEDNOW_NOT_ENABLED =
              T.let(
                :fednow_not_enabled,
                Increase::DeclinedTransaction::Source::InboundFednowTransferDecline::Reason::TaggedSymbol
              )

            # The transaction is not allowed per Increase's terms.
            TRANSACTION_NOT_ALLOWED =
              T.let(
                :transaction_not_allowed,
                Increase::DeclinedTransaction::Source::InboundFednowTransferDecline::Reason::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::DeclinedTransaction::Source::InboundFednowTransferDecline::Reason::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class InboundRealTimePaymentsTransferDecline < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::DeclinedTransaction::Source::InboundRealTimePaymentsTransferDecline,
                Increase::Internal::AnyHash
              )
            end

          # The declined amount in the minor unit of the destination account currency. For
          # dollars, for example, this is cents.
          sig { returns(Integer) }
          attr_accessor :amount

          # The name the sender of the transfer specified as the recipient of the transfer.
          sig { returns(String) }
          attr_accessor :creditor_name

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code of the declined
          # transfer's currency. This will always be "USD" for a Real-Time Payments
          # transfer.
          sig do
            returns(
              Increase::DeclinedTransaction::Source::InboundRealTimePaymentsTransferDecline::Currency::TaggedSymbol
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

          # Why the transfer was declined.
          sig do
            returns(
              Increase::DeclinedTransaction::Source::InboundRealTimePaymentsTransferDecline::Reason::TaggedSymbol
            )
          end
          attr_accessor :reason

          # The Real-Time Payments network identification of the declined transfer.
          sig { returns(String) }
          attr_accessor :transaction_identification

          # The identifier of the Real-Time Payments Transfer that led to this Transaction.
          sig { returns(String) }
          attr_accessor :transfer_id

          # Additional information included with the transfer.
          sig { returns(T.nilable(String)) }
          attr_accessor :unstructured_remittance_information

          # An Inbound Real-Time Payments Transfer Decline object. This field will be
          # present in the JSON response if and only if `category` is equal to
          # `inbound_real_time_payments_transfer_decline`.
          sig do
            params(
              amount: Integer,
              creditor_name: String,
              currency:
                Increase::DeclinedTransaction::Source::InboundRealTimePaymentsTransferDecline::Currency::OrSymbol,
              debtor_account_number: String,
              debtor_name: String,
              debtor_routing_number: String,
              reason:
                Increase::DeclinedTransaction::Source::InboundRealTimePaymentsTransferDecline::Reason::OrSymbol,
              transaction_identification: String,
              transfer_id: String,
              unstructured_remittance_information: T.nilable(String)
            ).returns(T.attached_class)
          end
          def self.new(
            # The declined amount in the minor unit of the destination account currency. For
            # dollars, for example, this is cents.
            amount:,
            # The name the sender of the transfer specified as the recipient of the transfer.
            creditor_name:,
            # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code of the declined
            # transfer's currency. This will always be "USD" for a Real-Time Payments
            # transfer.
            currency:,
            # The account number of the account that sent the transfer.
            debtor_account_number:,
            # The name provided by the sender of the transfer.
            debtor_name:,
            # The routing number of the account that sent the transfer.
            debtor_routing_number:,
            # Why the transfer was declined.
            reason:,
            # The Real-Time Payments network identification of the declined transfer.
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
                  Increase::DeclinedTransaction::Source::InboundRealTimePaymentsTransferDecline::Currency::TaggedSymbol,
                debtor_account_number: String,
                debtor_name: String,
                debtor_routing_number: String,
                reason:
                  Increase::DeclinedTransaction::Source::InboundRealTimePaymentsTransferDecline::Reason::TaggedSymbol,
                transaction_identification: String,
                transfer_id: String,
                unstructured_remittance_information: T.nilable(String)
              }
            )
          end
          def to_hash
          end

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code of the declined
          # transfer's currency. This will always be "USD" for a Real-Time Payments
          # transfer.
          module Currency
            extend Increase::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Increase::DeclinedTransaction::Source::InboundRealTimePaymentsTransferDecline::Currency
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            # US Dollar (USD)
            USD =
              T.let(
                :USD,
                Increase::DeclinedTransaction::Source::InboundRealTimePaymentsTransferDecline::Currency::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::DeclinedTransaction::Source::InboundRealTimePaymentsTransferDecline::Currency::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          # Why the transfer was declined.
          module Reason
            extend Increase::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Increase::DeclinedTransaction::Source::InboundRealTimePaymentsTransferDecline::Reason
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            # The account number is canceled.
            ACCOUNT_NUMBER_CANCELED =
              T.let(
                :account_number_canceled,
                Increase::DeclinedTransaction::Source::InboundRealTimePaymentsTransferDecline::Reason::TaggedSymbol
              )

            # The account number is disabled.
            ACCOUNT_NUMBER_DISABLED =
              T.let(
                :account_number_disabled,
                Increase::DeclinedTransaction::Source::InboundRealTimePaymentsTransferDecline::Reason::TaggedSymbol
              )

            # Your account is restricted.
            ACCOUNT_RESTRICTED =
              T.let(
                :account_restricted,
                Increase::DeclinedTransaction::Source::InboundRealTimePaymentsTransferDecline::Reason::TaggedSymbol
              )

            # Your account is inactive.
            GROUP_LOCKED =
              T.let(
                :group_locked,
                Increase::DeclinedTransaction::Source::InboundRealTimePaymentsTransferDecline::Reason::TaggedSymbol
              )

            # The account's entity is not active.
            ENTITY_NOT_ACTIVE =
              T.let(
                :entity_not_active,
                Increase::DeclinedTransaction::Source::InboundRealTimePaymentsTransferDecline::Reason::TaggedSymbol
              )

            # Your account is not enabled to receive Real-Time Payments transfers.
            REAL_TIME_PAYMENTS_NOT_ENABLED =
              T.let(
                :real_time_payments_not_enabled,
                Increase::DeclinedTransaction::Source::InboundRealTimePaymentsTransferDecline::Reason::TaggedSymbol
              )

            # The transaction is not allowed per Increase's terms.
            TRANSACTION_NOT_ALLOWED =
              T.let(
                :transaction_not_allowed,
                Increase::DeclinedTransaction::Source::InboundRealTimePaymentsTransferDecline::Reason::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::DeclinedTransaction::Source::InboundRealTimePaymentsTransferDecline::Reason::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class Other < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::DeclinedTransaction::Source::Other,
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

        class WireDecline < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::DeclinedTransaction::Source::WireDecline,
                Increase::Internal::AnyHash
              )
            end

          # The identifier of the Inbound Wire Transfer that was declined.
          sig { returns(String) }
          attr_accessor :inbound_wire_transfer_id

          # Why the wire transfer was declined.
          sig do
            returns(
              Increase::DeclinedTransaction::Source::WireDecline::Reason::TaggedSymbol
            )
          end
          attr_accessor :reason

          # A Wire Decline object. This field will be present in the JSON response if and
          # only if `category` is equal to `wire_decline`.
          sig do
            params(
              inbound_wire_transfer_id: String,
              reason:
                Increase::DeclinedTransaction::Source::WireDecline::Reason::OrSymbol
            ).returns(T.attached_class)
          end
          def self.new(
            # The identifier of the Inbound Wire Transfer that was declined.
            inbound_wire_transfer_id:,
            # Why the wire transfer was declined.
            reason:
          )
          end

          sig do
            override.returns(
              {
                inbound_wire_transfer_id: String,
                reason:
                  Increase::DeclinedTransaction::Source::WireDecline::Reason::TaggedSymbol
              }
            )
          end
          def to_hash
          end

          # Why the wire transfer was declined.
          module Reason
            extend Increase::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Increase::DeclinedTransaction::Source::WireDecline::Reason
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            # The account number is canceled.
            ACCOUNT_NUMBER_CANCELED =
              T.let(
                :account_number_canceled,
                Increase::DeclinedTransaction::Source::WireDecline::Reason::TaggedSymbol
              )

            # The account number is disabled.
            ACCOUNT_NUMBER_DISABLED =
              T.let(
                :account_number_disabled,
                Increase::DeclinedTransaction::Source::WireDecline::Reason::TaggedSymbol
              )

            # The account's entity is not active.
            ENTITY_NOT_ACTIVE =
              T.let(
                :entity_not_active,
                Increase::DeclinedTransaction::Source::WireDecline::Reason::TaggedSymbol
              )

            # Your account is inactive.
            GROUP_LOCKED =
              T.let(
                :group_locked,
                Increase::DeclinedTransaction::Source::WireDecline::Reason::TaggedSymbol
              )

            # The beneficiary account number does not exist.
            NO_ACCOUNT_NUMBER =
              T.let(
                :no_account_number,
                Increase::DeclinedTransaction::Source::WireDecline::Reason::TaggedSymbol
              )

            # The transaction is not allowed per Increase's terms.
            TRANSACTION_NOT_ALLOWED =
              T.let(
                :transaction_not_allowed,
                Increase::DeclinedTransaction::Source::WireDecline::Reason::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::DeclinedTransaction::Source::WireDecline::Reason::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end
      end

      # A constant representing the object's type. For this resource it will always be
      # `declined_transaction`.
      module Type
        extend Increase::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias { T.all(Symbol, Increase::DeclinedTransaction::Type) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        DECLINED_TRANSACTION =
          T.let(
            :declined_transaction,
            Increase::DeclinedTransaction::Type::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[Increase::DeclinedTransaction::Type::TaggedSymbol]
          )
        end
        def self.values
        end
      end
    end
  end
end
