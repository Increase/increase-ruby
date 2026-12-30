# typed: strong

module Increase
  module Models
    class Account < Increase::Internal::Type::BaseModel
      OrHash =
        T.type_alias { T.any(Increase::Account, Increase::Internal::AnyHash) }

      # The Account identifier.
      sig { returns(String) }
      attr_accessor :id

      # The account revenue rate currently being earned on the account, as a string
      # containing a decimal number. For example, a 1% account revenue rate would be
      # represented as "0.01". Account revenue is a type of non-interest income accrued
      # on the account.
      sig { returns(T.nilable(String)) }
      attr_accessor :account_revenue_rate

      # The bank the Account is with.
      sig { returns(Increase::Account::Bank::TaggedSymbol) }
      attr_accessor :bank

      # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) time at which the Account
      # was closed.
      sig { returns(T.nilable(Time)) }
      attr_accessor :closed_at

      # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) time at which the Account
      # was created.
      sig { returns(Time) }
      attr_accessor :created_at

      # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the Account
      # currency.
      sig { returns(Increase::Account::Currency::TaggedSymbol) }
      attr_accessor :currency

      # The identifier for the Entity the Account belongs to.
      sig { returns(String) }
      attr_accessor :entity_id

      # Whether the Account is funded by a loan or by deposits.
      sig { returns(Increase::Account::Funding::TaggedSymbol) }
      attr_accessor :funding

      # The idempotency key you chose for this object. This value is unique across
      # Increase and is used to ensure that a request is only processed once. Learn more
      # about [idempotency](https://increase.com/documentation/idempotency-keys).
      sig { returns(T.nilable(String)) }
      attr_accessor :idempotency_key

      # The identifier of an Entity that, while not owning the Account, is associated
      # with its activity.
      sig { returns(T.nilable(String)) }
      attr_accessor :informational_entity_id

      # The interest rate currently being earned on the account, as a string containing
      # a decimal number. For example, a 1% interest rate would be represented as
      # "0.01".
      sig { returns(String) }
      attr_accessor :interest_rate

      # The name you choose for the Account.
      sig { returns(String) }
      attr_accessor :name

      # The identifier of the Program determining the compliance and commercial terms of
      # this Account.
      sig { returns(String) }
      attr_accessor :program_id

      # Restrictions on money movement for the Account.
      sig { returns(T.nilable(Increase::Account::Restrictions)) }
      attr_reader :restrictions

      sig do
        params(
          restrictions: T.nilable(Increase::Account::Restrictions::OrHash)
        ).void
      end
      attr_writer :restrictions

      # The status of the Account.
      sig { returns(Increase::Account::Status::TaggedSymbol) }
      attr_accessor :status

      # A constant representing the object's type. For this resource it will always be
      # `account`.
      sig { returns(Increase::Account::Type::TaggedSymbol) }
      attr_accessor :type

      # Accounts are your bank accounts with Increase. They store money, receive
      # transfers, and send payments. They earn interest and have depository insurance.
      sig do
        params(
          id: String,
          account_revenue_rate: T.nilable(String),
          bank: Increase::Account::Bank::OrSymbol,
          closed_at: T.nilable(Time),
          created_at: Time,
          currency: Increase::Account::Currency::OrSymbol,
          entity_id: String,
          funding: Increase::Account::Funding::OrSymbol,
          idempotency_key: T.nilable(String),
          informational_entity_id: T.nilable(String),
          interest_rate: String,
          name: String,
          program_id: String,
          restrictions: T.nilable(Increase::Account::Restrictions::OrHash),
          status: Increase::Account::Status::OrSymbol,
          type: Increase::Account::Type::OrSymbol
        ).returns(T.attached_class)
      end
      def self.new(
        # The Account identifier.
        id:,
        # The account revenue rate currently being earned on the account, as a string
        # containing a decimal number. For example, a 1% account revenue rate would be
        # represented as "0.01". Account revenue is a type of non-interest income accrued
        # on the account.
        account_revenue_rate:,
        # The bank the Account is with.
        bank:,
        # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) time at which the Account
        # was closed.
        closed_at:,
        # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) time at which the Account
        # was created.
        created_at:,
        # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the Account
        # currency.
        currency:,
        # The identifier for the Entity the Account belongs to.
        entity_id:,
        # Whether the Account is funded by a loan or by deposits.
        funding:,
        # The idempotency key you chose for this object. This value is unique across
        # Increase and is used to ensure that a request is only processed once. Learn more
        # about [idempotency](https://increase.com/documentation/idempotency-keys).
        idempotency_key:,
        # The identifier of an Entity that, while not owning the Account, is associated
        # with its activity.
        informational_entity_id:,
        # The interest rate currently being earned on the account, as a string containing
        # a decimal number. For example, a 1% interest rate would be represented as
        # "0.01".
        interest_rate:,
        # The name you choose for the Account.
        name:,
        # The identifier of the Program determining the compliance and commercial terms of
        # this Account.
        program_id:,
        # Restrictions on money movement for the Account.
        restrictions:,
        # The status of the Account.
        status:,
        # A constant representing the object's type. For this resource it will always be
        # `account`.
        type:
      )
      end

      sig do
        override.returns(
          {
            id: String,
            account_revenue_rate: T.nilable(String),
            bank: Increase::Account::Bank::TaggedSymbol,
            closed_at: T.nilable(Time),
            created_at: Time,
            currency: Increase::Account::Currency::TaggedSymbol,
            entity_id: String,
            funding: Increase::Account::Funding::TaggedSymbol,
            idempotency_key: T.nilable(String),
            informational_entity_id: T.nilable(String),
            interest_rate: String,
            name: String,
            program_id: String,
            restrictions: T.nilable(Increase::Account::Restrictions),
            status: Increase::Account::Status::TaggedSymbol,
            type: Increase::Account::Type::TaggedSymbol
          }
        )
      end
      def to_hash
      end

      # The bank the Account is with.
      module Bank
        extend Increase::Internal::Type::Enum

        TaggedSymbol = T.type_alias { T.all(Symbol, Increase::Account::Bank) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        # Core Bank
        CORE_BANK = T.let(:core_bank, Increase::Account::Bank::TaggedSymbol)

        # First Internet Bank of Indiana
        FIRST_INTERNET_BANK =
          T.let(:first_internet_bank, Increase::Account::Bank::TaggedSymbol)

        # Grasshopper Bank
        GRASSHOPPER_BANK =
          T.let(:grasshopper_bank, Increase::Account::Bank::TaggedSymbol)

        # Increase Bank
        INCREASE_BANK =
          T.let(:increase_bank, Increase::Account::Bank::TaggedSymbol)

        sig do
          override.returns(T::Array[Increase::Account::Bank::TaggedSymbol])
        end
        def self.values
        end
      end

      # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the Account
      # currency.
      module Currency
        extend Increase::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias { T.all(Symbol, Increase::Account::Currency) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        # US Dollar (USD)
        USD = T.let(:USD, Increase::Account::Currency::TaggedSymbol)

        sig do
          override.returns(T::Array[Increase::Account::Currency::TaggedSymbol])
        end
        def self.values
        end
      end

      # Whether the Account is funded by a loan or by deposits.
      module Funding
        extend Increase::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias { T.all(Symbol, Increase::Account::Funding) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        # An account funded by a loan. Before opening a loan account, contact support@increase.com to set up a loan program.
        LOAN = T.let(:loan, Increase::Account::Funding::TaggedSymbol)

        # An account funded by deposits.
        DEPOSITS = T.let(:deposits, Increase::Account::Funding::TaggedSymbol)

        sig do
          override.returns(T::Array[Increase::Account::Funding::TaggedSymbol])
        end
        def self.values
        end
      end

      class Restrictions < Increase::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(Increase::Account::Restrictions, Increase::Internal::AnyHash)
          end

        # The kind of money movement restricted.
        sig { returns(Increase::Account::Restrictions::Category::TaggedSymbol) }
        attr_accessor :category

        # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) time at which the
        # restriction was put in place.
        sig { returns(Time) }
        attr_accessor :restricted_at

        # Restrictions on money movement for the Account.
        sig do
          params(
            category: Increase::Account::Restrictions::Category::OrSymbol,
            restricted_at: Time
          ).returns(T.attached_class)
        end
        def self.new(
          # The kind of money movement restricted.
          category:,
          # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) time at which the
          # restriction was put in place.
          restricted_at:
        )
        end

        sig do
          override.returns(
            {
              category: Increase::Account::Restrictions::Category::TaggedSymbol,
              restricted_at: Time
            }
          )
        end
        def to_hash
        end

        # The kind of money movement restricted.
        module Category
          extend Increase::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, Increase::Account::Restrictions::Category)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          # Money cannot be withdrawn from the Account.
          NO_WITHDRAWALS =
            T.let(
              :no_withdrawals,
              Increase::Account::Restrictions::Category::TaggedSymbol
            )

          # New transfers and card authorizations cannot be created.
          # Reversals, returns, and previously authorized transactions may still be posted.
          NO_ACTIVITY =
            T.let(
              :no_activity,
              Increase::Account::Restrictions::Category::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[Increase::Account::Restrictions::Category::TaggedSymbol]
            )
          end
          def self.values
          end
        end
      end

      # The status of the Account.
      module Status
        extend Increase::Internal::Type::Enum

        TaggedSymbol = T.type_alias { T.all(Symbol, Increase::Account::Status) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        # Closed Accounts on which no new activity can occur.
        CLOSED = T.let(:closed, Increase::Account::Status::TaggedSymbol)

        # Open Accounts that are ready to use.
        OPEN = T.let(:open, Increase::Account::Status::TaggedSymbol)

        sig do
          override.returns(T::Array[Increase::Account::Status::TaggedSymbol])
        end
        def self.values
        end
      end

      # A constant representing the object's type. For this resource it will always be
      # `account`.
      module Type
        extend Increase::Internal::Type::Enum

        TaggedSymbol = T.type_alias { T.all(Symbol, Increase::Account::Type) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        ACCOUNT = T.let(:account, Increase::Account::Type::TaggedSymbol)

        sig do
          override.returns(T::Array[Increase::Account::Type::TaggedSymbol])
        end
        def self.values
        end
      end
    end
  end
end
