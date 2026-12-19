# typed: strong

module Increase
  module Models
    class CardCreateParams < Increase::Internal::Type::BaseModel
      extend Increase::Internal::Type::RequestParameters::Converter
      include Increase::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(Increase::CardCreateParams, Increase::Internal::AnyHash)
        end

      # The Account the card should belong to.
      sig { returns(String) }
      attr_accessor :account_id

      # Controls that restrict how this card can be used.
      sig do
        returns(T.nilable(Increase::CardCreateParams::AuthorizationControls))
      end
      attr_reader :authorization_controls

      sig do
        params(
          authorization_controls:
            Increase::CardCreateParams::AuthorizationControls::OrHash
        ).void
      end
      attr_writer :authorization_controls

      # The card's billing address. This is used in card authorizations to
      # [validate the address provided by the acquirer](/documentation/address-verification-system-codes-and-overrides).
      # If not provided, the address associated with the account's entity will be used.
      sig { returns(T.nilable(Increase::CardCreateParams::BillingAddress)) }
      attr_reader :billing_address

      sig do
        params(
          billing_address: Increase::CardCreateParams::BillingAddress::OrHash
        ).void
      end
      attr_writer :billing_address

      # Details about the specific type of card program being created.
      sig { returns(T.nilable(Increase::CardCreateParams::CardProgram)) }
      attr_reader :card_program

      sig do
        params(
          card_program: Increase::CardCreateParams::CardProgram::OrHash
        ).void
      end
      attr_writer :card_program

      # The name of the cardholder. Used to respond to Account Name Inquiry requests
      # from acquirers in Card Validations.
      sig { returns(T.nilable(Increase::CardCreateParams::CardholderName)) }
      attr_reader :cardholder_name

      sig do
        params(
          cardholder_name: Increase::CardCreateParams::CardholderName::OrHash
        ).void
      end
      attr_writer :cardholder_name

      # The description you choose to give the card.
      sig { returns(T.nilable(String)) }
      attr_reader :description

      sig { params(description: String).void }
      attr_writer :description

      # The contact information used in the two-factor steps for digital wallet card
      # creation. To add the card to a digital wallet, you may supply an email or phone
      # number with this request. Otherwise, subscribe and then action a Real Time
      # Decision with the category `digital_wallet_token_requested` or
      # `digital_wallet_authentication_requested`.
      sig { returns(T.nilable(Increase::CardCreateParams::DigitalWallet)) }
      attr_reader :digital_wallet

      sig do
        params(
          digital_wallet: Increase::CardCreateParams::DigitalWallet::OrHash
        ).void
      end
      attr_writer :digital_wallet

      # The Entity the card belongs to. You only need to supply this in rare situations
      # when the card is not for the Account holder.
      sig { returns(T.nilable(String)) }
      attr_reader :entity_id

      sig { params(entity_id: String).void }
      attr_writer :entity_id

      # Details about the Card this Card replaces. Supply this when issuing a new Card
      # to take over from an existing one. The replaced Card is not canceled.
      sig { returns(T.nilable(Increase::CardCreateParams::ReplacementFor)) }
      attr_reader :replacement_for

      sig do
        params(
          replacement_for: Increase::CardCreateParams::ReplacementFor::OrHash
        ).void
      end
      attr_writer :replacement_for

      sig do
        params(
          account_id: String,
          authorization_controls:
            Increase::CardCreateParams::AuthorizationControls::OrHash,
          billing_address: Increase::CardCreateParams::BillingAddress::OrHash,
          card_program: Increase::CardCreateParams::CardProgram::OrHash,
          cardholder_name: Increase::CardCreateParams::CardholderName::OrHash,
          description: String,
          digital_wallet: Increase::CardCreateParams::DigitalWallet::OrHash,
          entity_id: String,
          replacement_for: Increase::CardCreateParams::ReplacementFor::OrHash,
          request_options: Increase::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # The Account the card should belong to.
        account_id:,
        # Controls that restrict how this card can be used.
        authorization_controls: nil,
        # The card's billing address. This is used in card authorizations to
        # [validate the address provided by the acquirer](/documentation/address-verification-system-codes-and-overrides).
        # If not provided, the address associated with the account's entity will be used.
        billing_address: nil,
        # Details about the specific type of card program being created.
        card_program: nil,
        # The name of the cardholder. Used to respond to Account Name Inquiry requests
        # from acquirers in Card Validations.
        cardholder_name: nil,
        # The description you choose to give the card.
        description: nil,
        # The contact information used in the two-factor steps for digital wallet card
        # creation. To add the card to a digital wallet, you may supply an email or phone
        # number with this request. Otherwise, subscribe and then action a Real Time
        # Decision with the category `digital_wallet_token_requested` or
        # `digital_wallet_authentication_requested`.
        digital_wallet: nil,
        # The Entity the card belongs to. You only need to supply this in rare situations
        # when the card is not for the Account holder.
        entity_id: nil,
        # Details about the Card this Card replaces. Supply this when issuing a new Card
        # to take over from an existing one. The replaced Card is not canceled.
        replacement_for: nil,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            account_id: String,
            authorization_controls:
              Increase::CardCreateParams::AuthorizationControls,
            billing_address: Increase::CardCreateParams::BillingAddress,
            card_program: Increase::CardCreateParams::CardProgram,
            cardholder_name: Increase::CardCreateParams::CardholderName,
            description: String,
            digital_wallet: Increase::CardCreateParams::DigitalWallet,
            entity_id: String,
            replacement_for: Increase::CardCreateParams::ReplacementFor,
            request_options: Increase::RequestOptions
          }
        )
      end
      def to_hash
      end

      class AuthorizationControls < Increase::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Increase::CardCreateParams::AuthorizationControls,
              Increase::Internal::AnyHash
            )
          end

        # Restricts which Merchant Acceptor IDs are allowed or blocked for authorizations
        # on this card.
        sig do
          returns(
            T.nilable(
              Increase::CardCreateParams::AuthorizationControls::MerchantAcceptorIdentifier
            )
          )
        end
        attr_reader :merchant_acceptor_identifier

        sig do
          params(
            merchant_acceptor_identifier:
              Increase::CardCreateParams::AuthorizationControls::MerchantAcceptorIdentifier::OrHash
          ).void
        end
        attr_writer :merchant_acceptor_identifier

        # Restricts which Merchant Category Codes are allowed or blocked for
        # authorizations on this card.
        sig do
          returns(
            T.nilable(
              Increase::CardCreateParams::AuthorizationControls::MerchantCategoryCode
            )
          )
        end
        attr_reader :merchant_category_code

        sig do
          params(
            merchant_category_code:
              Increase::CardCreateParams::AuthorizationControls::MerchantCategoryCode::OrHash
          ).void
        end
        attr_writer :merchant_category_code

        # Restricts which merchant countries are allowed or blocked for authorizations on
        # this card.
        sig do
          returns(
            T.nilable(
              Increase::CardCreateParams::AuthorizationControls::MerchantCountry
            )
          )
        end
        attr_reader :merchant_country

        sig do
          params(
            merchant_country:
              Increase::CardCreateParams::AuthorizationControls::MerchantCountry::OrHash
          ).void
        end
        attr_writer :merchant_country

        # Controls how many times this card can be used.
        sig do
          returns(
            T.nilable(Increase::CardCreateParams::AuthorizationControls::Usage)
          )
        end
        attr_reader :usage

        sig do
          params(
            usage:
              Increase::CardCreateParams::AuthorizationControls::Usage::OrHash
          ).void
        end
        attr_writer :usage

        # Controls that restrict how this card can be used.
        sig do
          params(
            merchant_acceptor_identifier:
              Increase::CardCreateParams::AuthorizationControls::MerchantAcceptorIdentifier::OrHash,
            merchant_category_code:
              Increase::CardCreateParams::AuthorizationControls::MerchantCategoryCode::OrHash,
            merchant_country:
              Increase::CardCreateParams::AuthorizationControls::MerchantCountry::OrHash,
            usage:
              Increase::CardCreateParams::AuthorizationControls::Usage::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          # Restricts which Merchant Acceptor IDs are allowed or blocked for authorizations
          # on this card.
          merchant_acceptor_identifier: nil,
          # Restricts which Merchant Category Codes are allowed or blocked for
          # authorizations on this card.
          merchant_category_code: nil,
          # Restricts which merchant countries are allowed or blocked for authorizations on
          # this card.
          merchant_country: nil,
          # Controls how many times this card can be used.
          usage: nil
        )
        end

        sig do
          override.returns(
            {
              merchant_acceptor_identifier:
                Increase::CardCreateParams::AuthorizationControls::MerchantAcceptorIdentifier,
              merchant_category_code:
                Increase::CardCreateParams::AuthorizationControls::MerchantCategoryCode,
              merchant_country:
                Increase::CardCreateParams::AuthorizationControls::MerchantCountry,
              usage: Increase::CardCreateParams::AuthorizationControls::Usage
            }
          )
        end
        def to_hash
        end

        class MerchantAcceptorIdentifier < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::CardCreateParams::AuthorizationControls::MerchantAcceptorIdentifier,
                Increase::Internal::AnyHash
              )
            end

          # The Merchant Acceptor IDs that are allowed for authorizations on this card.
          # Authorizations with Merchant Acceptor IDs not in this list will be declined.
          sig do
            returns(
              T.nilable(
                T::Array[
                  Increase::CardCreateParams::AuthorizationControls::MerchantAcceptorIdentifier::Allowed
                ]
              )
            )
          end
          attr_reader :allowed

          sig do
            params(
              allowed:
                T::Array[
                  Increase::CardCreateParams::AuthorizationControls::MerchantAcceptorIdentifier::Allowed::OrHash
                ]
            ).void
          end
          attr_writer :allowed

          # The Merchant Acceptor IDs that are blocked for authorizations on this card.
          # Authorizations with Merchant Acceptor IDs in this list will be declined.
          sig do
            returns(
              T.nilable(
                T::Array[
                  Increase::CardCreateParams::AuthorizationControls::MerchantAcceptorIdentifier::Blocked
                ]
              )
            )
          end
          attr_reader :blocked

          sig do
            params(
              blocked:
                T::Array[
                  Increase::CardCreateParams::AuthorizationControls::MerchantAcceptorIdentifier::Blocked::OrHash
                ]
            ).void
          end
          attr_writer :blocked

          # Restricts which Merchant Acceptor IDs are allowed or blocked for authorizations
          # on this card.
          sig do
            params(
              allowed:
                T::Array[
                  Increase::CardCreateParams::AuthorizationControls::MerchantAcceptorIdentifier::Allowed::OrHash
                ],
              blocked:
                T::Array[
                  Increase::CardCreateParams::AuthorizationControls::MerchantAcceptorIdentifier::Blocked::OrHash
                ]
            ).returns(T.attached_class)
          end
          def self.new(
            # The Merchant Acceptor IDs that are allowed for authorizations on this card.
            # Authorizations with Merchant Acceptor IDs not in this list will be declined.
            allowed: nil,
            # The Merchant Acceptor IDs that are blocked for authorizations on this card.
            # Authorizations with Merchant Acceptor IDs in this list will be declined.
            blocked: nil
          )
          end

          sig do
            override.returns(
              {
                allowed:
                  T::Array[
                    Increase::CardCreateParams::AuthorizationControls::MerchantAcceptorIdentifier::Allowed
                  ],
                blocked:
                  T::Array[
                    Increase::CardCreateParams::AuthorizationControls::MerchantAcceptorIdentifier::Blocked
                  ]
              }
            )
          end
          def to_hash
          end

          class Allowed < Increase::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Increase::CardCreateParams::AuthorizationControls::MerchantAcceptorIdentifier::Allowed,
                  Increase::Internal::AnyHash
                )
              end

            # The Merchant Acceptor ID.
            sig { returns(String) }
            attr_accessor :identifier

            sig { params(identifier: String).returns(T.attached_class) }
            def self.new(
              # The Merchant Acceptor ID.
              identifier:
            )
            end

            sig { override.returns({ identifier: String }) }
            def to_hash
            end
          end

          class Blocked < Increase::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Increase::CardCreateParams::AuthorizationControls::MerchantAcceptorIdentifier::Blocked,
                  Increase::Internal::AnyHash
                )
              end

            # The Merchant Acceptor ID.
            sig { returns(String) }
            attr_accessor :identifier

            sig { params(identifier: String).returns(T.attached_class) }
            def self.new(
              # The Merchant Acceptor ID.
              identifier:
            )
            end

            sig { override.returns({ identifier: String }) }
            def to_hash
            end
          end
        end

        class MerchantCategoryCode < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::CardCreateParams::AuthorizationControls::MerchantCategoryCode,
                Increase::Internal::AnyHash
              )
            end

          # The Merchant Category Codes that are allowed for authorizations on this card.
          # Authorizations with Merchant Category Codes not in this list will be declined.
          sig do
            returns(
              T.nilable(
                T::Array[
                  Increase::CardCreateParams::AuthorizationControls::MerchantCategoryCode::Allowed
                ]
              )
            )
          end
          attr_reader :allowed

          sig do
            params(
              allowed:
                T::Array[
                  Increase::CardCreateParams::AuthorizationControls::MerchantCategoryCode::Allowed::OrHash
                ]
            ).void
          end
          attr_writer :allowed

          # The Merchant Category Codes that are blocked for authorizations on this card.
          # Authorizations with Merchant Category Codes in this list will be declined.
          sig do
            returns(
              T.nilable(
                T::Array[
                  Increase::CardCreateParams::AuthorizationControls::MerchantCategoryCode::Blocked
                ]
              )
            )
          end
          attr_reader :blocked

          sig do
            params(
              blocked:
                T::Array[
                  Increase::CardCreateParams::AuthorizationControls::MerchantCategoryCode::Blocked::OrHash
                ]
            ).void
          end
          attr_writer :blocked

          # Restricts which Merchant Category Codes are allowed or blocked for
          # authorizations on this card.
          sig do
            params(
              allowed:
                T::Array[
                  Increase::CardCreateParams::AuthorizationControls::MerchantCategoryCode::Allowed::OrHash
                ],
              blocked:
                T::Array[
                  Increase::CardCreateParams::AuthorizationControls::MerchantCategoryCode::Blocked::OrHash
                ]
            ).returns(T.attached_class)
          end
          def self.new(
            # The Merchant Category Codes that are allowed for authorizations on this card.
            # Authorizations with Merchant Category Codes not in this list will be declined.
            allowed: nil,
            # The Merchant Category Codes that are blocked for authorizations on this card.
            # Authorizations with Merchant Category Codes in this list will be declined.
            blocked: nil
          )
          end

          sig do
            override.returns(
              {
                allowed:
                  T::Array[
                    Increase::CardCreateParams::AuthorizationControls::MerchantCategoryCode::Allowed
                  ],
                blocked:
                  T::Array[
                    Increase::CardCreateParams::AuthorizationControls::MerchantCategoryCode::Blocked
                  ]
              }
            )
          end
          def to_hash
          end

          class Allowed < Increase::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Increase::CardCreateParams::AuthorizationControls::MerchantCategoryCode::Allowed,
                  Increase::Internal::AnyHash
                )
              end

            # The Merchant Category Code.
            sig { returns(String) }
            attr_accessor :code

            sig { params(code: String).returns(T.attached_class) }
            def self.new(
              # The Merchant Category Code.
              code:
            )
            end

            sig { override.returns({ code: String }) }
            def to_hash
            end
          end

          class Blocked < Increase::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Increase::CardCreateParams::AuthorizationControls::MerchantCategoryCode::Blocked,
                  Increase::Internal::AnyHash
                )
              end

            # The Merchant Category Code.
            sig { returns(String) }
            attr_accessor :code

            sig { params(code: String).returns(T.attached_class) }
            def self.new(
              # The Merchant Category Code.
              code:
            )
            end

            sig { override.returns({ code: String }) }
            def to_hash
            end
          end
        end

        class MerchantCountry < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::CardCreateParams::AuthorizationControls::MerchantCountry,
                Increase::Internal::AnyHash
              )
            end

          # The merchant countries that are allowed for authorizations on this card.
          # Authorizations with merchant countries not in this list will be declined.
          sig do
            returns(
              T.nilable(
                T::Array[
                  Increase::CardCreateParams::AuthorizationControls::MerchantCountry::Allowed
                ]
              )
            )
          end
          attr_reader :allowed

          sig do
            params(
              allowed:
                T::Array[
                  Increase::CardCreateParams::AuthorizationControls::MerchantCountry::Allowed::OrHash
                ]
            ).void
          end
          attr_writer :allowed

          # The merchant countries that are blocked for authorizations on this card.
          # Authorizations with merchant countries in this list will be declined.
          sig do
            returns(
              T.nilable(
                T::Array[
                  Increase::CardCreateParams::AuthorizationControls::MerchantCountry::Blocked
                ]
              )
            )
          end
          attr_reader :blocked

          sig do
            params(
              blocked:
                T::Array[
                  Increase::CardCreateParams::AuthorizationControls::MerchantCountry::Blocked::OrHash
                ]
            ).void
          end
          attr_writer :blocked

          # Restricts which merchant countries are allowed or blocked for authorizations on
          # this card.
          sig do
            params(
              allowed:
                T::Array[
                  Increase::CardCreateParams::AuthorizationControls::MerchantCountry::Allowed::OrHash
                ],
              blocked:
                T::Array[
                  Increase::CardCreateParams::AuthorizationControls::MerchantCountry::Blocked::OrHash
                ]
            ).returns(T.attached_class)
          end
          def self.new(
            # The merchant countries that are allowed for authorizations on this card.
            # Authorizations with merchant countries not in this list will be declined.
            allowed: nil,
            # The merchant countries that are blocked for authorizations on this card.
            # Authorizations with merchant countries in this list will be declined.
            blocked: nil
          )
          end

          sig do
            override.returns(
              {
                allowed:
                  T::Array[
                    Increase::CardCreateParams::AuthorizationControls::MerchantCountry::Allowed
                  ],
                blocked:
                  T::Array[
                    Increase::CardCreateParams::AuthorizationControls::MerchantCountry::Blocked
                  ]
              }
            )
          end
          def to_hash
          end

          class Allowed < Increase::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Increase::CardCreateParams::AuthorizationControls::MerchantCountry::Allowed,
                  Increase::Internal::AnyHash
                )
              end

            # The ISO 3166-1 alpha-2 country code.
            sig { returns(String) }
            attr_accessor :country

            sig { params(country: String).returns(T.attached_class) }
            def self.new(
              # The ISO 3166-1 alpha-2 country code.
              country:
            )
            end

            sig { override.returns({ country: String }) }
            def to_hash
            end
          end

          class Blocked < Increase::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Increase::CardCreateParams::AuthorizationControls::MerchantCountry::Blocked,
                  Increase::Internal::AnyHash
                )
              end

            # The ISO 3166-1 alpha-2 country code.
            sig { returns(String) }
            attr_accessor :country

            sig { params(country: String).returns(T.attached_class) }
            def self.new(
              # The ISO 3166-1 alpha-2 country code.
              country:
            )
            end

            sig { override.returns({ country: String }) }
            def to_hash
            end
          end
        end

        class Usage < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::CardCreateParams::AuthorizationControls::Usage,
                Increase::Internal::AnyHash
              )
            end

          # Whether the card is for a single use or multiple uses.
          sig do
            returns(
              Increase::CardCreateParams::AuthorizationControls::Usage::Category::OrSymbol
            )
          end
          attr_accessor :category

          # Controls for multi-use cards. Required if and only if `category` is `multi_use`.
          sig do
            returns(
              T.nilable(
                Increase::CardCreateParams::AuthorizationControls::Usage::MultiUse
              )
            )
          end
          attr_reader :multi_use

          sig do
            params(
              multi_use:
                Increase::CardCreateParams::AuthorizationControls::Usage::MultiUse::OrHash
            ).void
          end
          attr_writer :multi_use

          # Controls for single-use cards. Required if and only if `category` is
          # `single_use`.
          sig do
            returns(
              T.nilable(
                Increase::CardCreateParams::AuthorizationControls::Usage::SingleUse
              )
            )
          end
          attr_reader :single_use

          sig do
            params(
              single_use:
                Increase::CardCreateParams::AuthorizationControls::Usage::SingleUse::OrHash
            ).void
          end
          attr_writer :single_use

          # Controls how many times this card can be used.
          sig do
            params(
              category:
                Increase::CardCreateParams::AuthorizationControls::Usage::Category::OrSymbol,
              multi_use:
                Increase::CardCreateParams::AuthorizationControls::Usage::MultiUse::OrHash,
              single_use:
                Increase::CardCreateParams::AuthorizationControls::Usage::SingleUse::OrHash
            ).returns(T.attached_class)
          end
          def self.new(
            # Whether the card is for a single use or multiple uses.
            category:,
            # Controls for multi-use cards. Required if and only if `category` is `multi_use`.
            multi_use: nil,
            # Controls for single-use cards. Required if and only if `category` is
            # `single_use`.
            single_use: nil
          )
          end

          sig do
            override.returns(
              {
                category:
                  Increase::CardCreateParams::AuthorizationControls::Usage::Category::OrSymbol,
                multi_use:
                  Increase::CardCreateParams::AuthorizationControls::Usage::MultiUse,
                single_use:
                  Increase::CardCreateParams::AuthorizationControls::Usage::SingleUse
              }
            )
          end
          def to_hash
          end

          # Whether the card is for a single use or multiple uses.
          module Category
            extend Increase::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Increase::CardCreateParams::AuthorizationControls::Usage::Category
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            # The card can only be used for a single authorization.
            SINGLE_USE =
              T.let(
                :single_use,
                Increase::CardCreateParams::AuthorizationControls::Usage::Category::TaggedSymbol
              )

            # The card can be used for multiple authorizations.
            MULTI_USE =
              T.let(
                :multi_use,
                Increase::CardCreateParams::AuthorizationControls::Usage::Category::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::CardCreateParams::AuthorizationControls::Usage::Category::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          class MultiUse < Increase::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Increase::CardCreateParams::AuthorizationControls::Usage::MultiUse,
                  Increase::Internal::AnyHash
                )
              end

            # Spending limits for this card. The most restrictive limit applies if multiple
            # limits match.
            sig do
              returns(
                T.nilable(
                  T::Array[
                    Increase::CardCreateParams::AuthorizationControls::Usage::MultiUse::SpendingLimit
                  ]
                )
              )
            end
            attr_reader :spending_limits

            sig do
              params(
                spending_limits:
                  T::Array[
                    Increase::CardCreateParams::AuthorizationControls::Usage::MultiUse::SpendingLimit::OrHash
                  ]
              ).void
            end
            attr_writer :spending_limits

            # Controls for multi-use cards. Required if and only if `category` is `multi_use`.
            sig do
              params(
                spending_limits:
                  T::Array[
                    Increase::CardCreateParams::AuthorizationControls::Usage::MultiUse::SpendingLimit::OrHash
                  ]
              ).returns(T.attached_class)
            end
            def self.new(
              # Spending limits for this card. The most restrictive limit applies if multiple
              # limits match.
              spending_limits: nil
            )
            end

            sig do
              override.returns(
                {
                  spending_limits:
                    T::Array[
                      Increase::CardCreateParams::AuthorizationControls::Usage::MultiUse::SpendingLimit
                    ]
                }
              )
            end
            def to_hash
            end

            class SpendingLimit < Increase::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Increase::CardCreateParams::AuthorizationControls::Usage::MultiUse::SpendingLimit,
                    Increase::Internal::AnyHash
                  )
                end

              # The interval at which the spending limit is enforced.
              sig do
                returns(
                  Increase::CardCreateParams::AuthorizationControls::Usage::MultiUse::SpendingLimit::Interval::OrSymbol
                )
              end
              attr_accessor :interval

              # The maximum settlement amount permitted in the given interval.
              sig { returns(Integer) }
              attr_accessor :settlement_amount

              # The Merchant Category Codes this spending limit applies to. If not set, the
              # limit applies to all transactions.
              sig do
                returns(
                  T.nilable(
                    T::Array[
                      Increase::CardCreateParams::AuthorizationControls::Usage::MultiUse::SpendingLimit::MerchantCategoryCode
                    ]
                  )
                )
              end
              attr_reader :merchant_category_codes

              sig do
                params(
                  merchant_category_codes:
                    T::Array[
                      Increase::CardCreateParams::AuthorizationControls::Usage::MultiUse::SpendingLimit::MerchantCategoryCode::OrHash
                    ]
                ).void
              end
              attr_writer :merchant_category_codes

              sig do
                params(
                  interval:
                    Increase::CardCreateParams::AuthorizationControls::Usage::MultiUse::SpendingLimit::Interval::OrSymbol,
                  settlement_amount: Integer,
                  merchant_category_codes:
                    T::Array[
                      Increase::CardCreateParams::AuthorizationControls::Usage::MultiUse::SpendingLimit::MerchantCategoryCode::OrHash
                    ]
                ).returns(T.attached_class)
              end
              def self.new(
                # The interval at which the spending limit is enforced.
                interval:,
                # The maximum settlement amount permitted in the given interval.
                settlement_amount:,
                # The Merchant Category Codes this spending limit applies to. If not set, the
                # limit applies to all transactions.
                merchant_category_codes: nil
              )
              end

              sig do
                override.returns(
                  {
                    interval:
                      Increase::CardCreateParams::AuthorizationControls::Usage::MultiUse::SpendingLimit::Interval::OrSymbol,
                    settlement_amount: Integer,
                    merchant_category_codes:
                      T::Array[
                        Increase::CardCreateParams::AuthorizationControls::Usage::MultiUse::SpendingLimit::MerchantCategoryCode
                      ]
                  }
                )
              end
              def to_hash
              end

              # The interval at which the spending limit is enforced.
              module Interval
                extend Increase::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Increase::CardCreateParams::AuthorizationControls::Usage::MultiUse::SpendingLimit::Interval
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                # The spending limit applies over the lifetime of the card.
                ALL_TIME =
                  T.let(
                    :all_time,
                    Increase::CardCreateParams::AuthorizationControls::Usage::MultiUse::SpendingLimit::Interval::TaggedSymbol
                  )

                # The spending limit applies per transaction.
                PER_TRANSACTION =
                  T.let(
                    :per_transaction,
                    Increase::CardCreateParams::AuthorizationControls::Usage::MultiUse::SpendingLimit::Interval::TaggedSymbol
                  )

                # The spending limit applies per day. Resets nightly at midnight UTC.
                PER_DAY =
                  T.let(
                    :per_day,
                    Increase::CardCreateParams::AuthorizationControls::Usage::MultiUse::SpendingLimit::Interval::TaggedSymbol
                  )

                # The spending limit applies per week. Resets weekly on Mondays at midnight UTC.
                PER_WEEK =
                  T.let(
                    :per_week,
                    Increase::CardCreateParams::AuthorizationControls::Usage::MultiUse::SpendingLimit::Interval::TaggedSymbol
                  )

                # The spending limit applies per month. Resets on the first of the month, midnight UTC.
                PER_MONTH =
                  T.let(
                    :per_month,
                    Increase::CardCreateParams::AuthorizationControls::Usage::MultiUse::SpendingLimit::Interval::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Increase::CardCreateParams::AuthorizationControls::Usage::MultiUse::SpendingLimit::Interval::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              class MerchantCategoryCode < Increase::Internal::Type::BaseModel
                OrHash =
                  T.type_alias do
                    T.any(
                      Increase::CardCreateParams::AuthorizationControls::Usage::MultiUse::SpendingLimit::MerchantCategoryCode,
                      Increase::Internal::AnyHash
                    )
                  end

                # The Merchant Category Code.
                sig { returns(String) }
                attr_accessor :code

                sig { params(code: String).returns(T.attached_class) }
                def self.new(
                  # The Merchant Category Code.
                  code:
                )
                end

                sig { override.returns({ code: String }) }
                def to_hash
                end
              end
            end
          end

          class SingleUse < Increase::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Increase::CardCreateParams::AuthorizationControls::Usage::SingleUse,
                  Increase::Internal::AnyHash
                )
              end

            # The settlement amount constraint for this single-use card.
            sig do
              returns(
                Increase::CardCreateParams::AuthorizationControls::Usage::SingleUse::SettlementAmount
              )
            end
            attr_reader :settlement_amount

            sig do
              params(
                settlement_amount:
                  Increase::CardCreateParams::AuthorizationControls::Usage::SingleUse::SettlementAmount::OrHash
              ).void
            end
            attr_writer :settlement_amount

            # Controls for single-use cards. Required if and only if `category` is
            # `single_use`.
            sig do
              params(
                settlement_amount:
                  Increase::CardCreateParams::AuthorizationControls::Usage::SingleUse::SettlementAmount::OrHash
              ).returns(T.attached_class)
            end
            def self.new(
              # The settlement amount constraint for this single-use card.
              settlement_amount:
            )
            end

            sig do
              override.returns(
                {
                  settlement_amount:
                    Increase::CardCreateParams::AuthorizationControls::Usage::SingleUse::SettlementAmount
                }
              )
            end
            def to_hash
            end

            class SettlementAmount < Increase::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Increase::CardCreateParams::AuthorizationControls::Usage::SingleUse::SettlementAmount,
                    Increase::Internal::AnyHash
                  )
                end

              # The operator used to compare the settlement amount.
              sig do
                returns(
                  Increase::CardCreateParams::AuthorizationControls::Usage::SingleUse::SettlementAmount::Comparison::OrSymbol
                )
              end
              attr_accessor :comparison

              # The settlement amount value.
              sig { returns(Integer) }
              attr_accessor :value

              # The settlement amount constraint for this single-use card.
              sig do
                params(
                  comparison:
                    Increase::CardCreateParams::AuthorizationControls::Usage::SingleUse::SettlementAmount::Comparison::OrSymbol,
                  value: Integer
                ).returns(T.attached_class)
              end
              def self.new(
                # The operator used to compare the settlement amount.
                comparison:,
                # The settlement amount value.
                value:
              )
              end

              sig do
                override.returns(
                  {
                    comparison:
                      Increase::CardCreateParams::AuthorizationControls::Usage::SingleUse::SettlementAmount::Comparison::OrSymbol,
                    value: Integer
                  }
                )
              end
              def to_hash
              end

              # The operator used to compare the settlement amount.
              module Comparison
                extend Increase::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Increase::CardCreateParams::AuthorizationControls::Usage::SingleUse::SettlementAmount::Comparison
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                # The settlement amount must be exactly the specified value.
                EQUALS =
                  T.let(
                    :equals,
                    Increase::CardCreateParams::AuthorizationControls::Usage::SingleUse::SettlementAmount::Comparison::TaggedSymbol
                  )

                # The settlement amount must be less than or equal to the specified value.
                LESS_THAN_OR_EQUALS =
                  T.let(
                    :less_than_or_equals,
                    Increase::CardCreateParams::AuthorizationControls::Usage::SingleUse::SettlementAmount::Comparison::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Increase::CardCreateParams::AuthorizationControls::Usage::SingleUse::SettlementAmount::Comparison::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end
            end
          end
        end
      end

      class BillingAddress < Increase::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Increase::CardCreateParams::BillingAddress,
              Increase::Internal::AnyHash
            )
          end

        # The city of the billing address.
        sig { returns(String) }
        attr_accessor :city

        # The first line of the billing address.
        sig { returns(String) }
        attr_accessor :line1

        # The postal code of the billing address.
        sig { returns(String) }
        attr_accessor :postal_code

        # The US state of the billing address.
        sig { returns(String) }
        attr_accessor :state

        # The second line of the billing address.
        sig { returns(T.nilable(String)) }
        attr_reader :line2

        sig { params(line2: String).void }
        attr_writer :line2

        # The card's billing address. This is used in card authorizations to
        # [validate the address provided by the acquirer](/documentation/address-verification-system-codes-and-overrides).
        # If not provided, the address associated with the account's entity will be used.
        sig do
          params(
            city: String,
            line1: String,
            postal_code: String,
            state: String,
            line2: String
          ).returns(T.attached_class)
        end
        def self.new(
          # The city of the billing address.
          city:,
          # The first line of the billing address.
          line1:,
          # The postal code of the billing address.
          postal_code:,
          # The US state of the billing address.
          state:,
          # The second line of the billing address.
          line2: nil
        )
        end

        sig do
          override.returns(
            {
              city: String,
              line1: String,
              postal_code: String,
              state: String,
              line2: String
            }
          )
        end
        def to_hash
        end
      end

      class CardProgram < Increase::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Increase::CardCreateParams::CardProgram,
              Increase::Internal::AnyHash
            )
          end

        # The type of card to create.
        sig do
          returns(
            Increase::CardCreateParams::CardProgram::ProgramType::OrSymbol
          )
        end
        attr_accessor :program_type

        # Details for a Commercial Choice Omni card. Required if `program_type` is equal
        # to `commercial_choice_omni`.
        sig do
          returns(
            T.nilable(
              Increase::CardCreateParams::CardProgram::CommercialChoiceOmni
            )
          )
        end
        attr_reader :commercial_choice_omni

        sig do
          params(
            commercial_choice_omni:
              Increase::CardCreateParams::CardProgram::CommercialChoiceOmni::OrHash
          ).void
        end
        attr_writer :commercial_choice_omni

        # Details for a fleet card. Required if `program_type` is equal to `fleet`.
        sig do
          returns(T.nilable(Increase::CardCreateParams::CardProgram::Fleet))
        end
        attr_reader :fleet

        sig do
          params(
            fleet: Increase::CardCreateParams::CardProgram::Fleet::OrHash
          ).void
        end
        attr_writer :fleet

        # Details about the specific type of card program being created.
        sig do
          params(
            program_type:
              Increase::CardCreateParams::CardProgram::ProgramType::OrSymbol,
            commercial_choice_omni:
              Increase::CardCreateParams::CardProgram::CommercialChoiceOmni::OrHash,
            fleet: Increase::CardCreateParams::CardProgram::Fleet::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          # The type of card to create.
          program_type:,
          # Details for a Commercial Choice Omni card. Required if `program_type` is equal
          # to `commercial_choice_omni`.
          commercial_choice_omni: nil,
          # Details for a fleet card. Required if `program_type` is equal to `fleet`.
          fleet: nil
        )
        end

        sig do
          override.returns(
            {
              program_type:
                Increase::CardCreateParams::CardProgram::ProgramType::OrSymbol,
              commercial_choice_omni:
                Increase::CardCreateParams::CardProgram::CommercialChoiceOmni,
              fleet: Increase::CardCreateParams::CardProgram::Fleet
            }
          )
        end
        def to_hash
        end

        # The type of card to create.
        module ProgramType
          extend Increase::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Increase::CardCreateParams::CardProgram::ProgramType
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          # A corporate credit card.
          CORPORATE_CREDIT =
            T.let(
              :corporate_credit,
              Increase::CardCreateParams::CardProgram::ProgramType::TaggedSymbol
            )

          # A corporate prepaid card.
          CORPORATE_PREPAID =
            T.let(
              :corporate_prepaid,
              Increase::CardCreateParams::CardProgram::ProgramType::TaggedSymbol
            )

          # A business credit card.
          BUSINESS_CREDIT =
            T.let(
              :business_credit,
              Increase::CardCreateParams::CardProgram::ProgramType::TaggedSymbol
            )

          # A business debit card.
          BUSINESS_DEBIT =
            T.let(
              :business_debit,
              Increase::CardCreateParams::CardProgram::ProgramType::TaggedSymbol
            )

          # A consumer credit card.
          CONSUMER_CREDIT =
            T.let(
              :consumer_credit,
              Increase::CardCreateParams::CardProgram::ProgramType::TaggedSymbol
            )

          # A consumer debit card.
          CONSUMER_DEBIT =
            T.let(
              :consumer_debit,
              Increase::CardCreateParams::CardProgram::ProgramType::TaggedSymbol
            )

          # A prepaid card for workplace benefits (FSA/HRA).
          WORKPLACE_BENEFITS_PREPAID =
            T.let(
              :workplace_benefits_prepaid,
              Increase::CardCreateParams::CardProgram::ProgramType::TaggedSymbol
            )

          # A fleet card for managing fuel and vehicle expenses.
          FLEET =
            T.let(
              :fleet,
              Increase::CardCreateParams::CardProgram::ProgramType::TaggedSymbol
            )

          # A virtual-only commercial card product for custom interchange agreements.
          COMMERCIAL_CHOICE_OMNI =
            T.let(
              :commercial_choice_omni,
              Increase::CardCreateParams::CardProgram::ProgramType::TaggedSymbol
            )

          # A prepaid card for employee benefits, such as a health savings account (HSA).
          EMPLOYEE_BENEFITS_PREPAID =
            T.let(
              :employee_benefits_prepaid,
              Increase::CardCreateParams::CardProgram::ProgramType::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Increase::CardCreateParams::CardProgram::ProgramType::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        class CommercialChoiceOmni < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::CardCreateParams::CardProgram::CommercialChoiceOmni,
                Increase::Internal::AnyHash
              )
            end

          # The interchange rate for the card as a string containing a decimal number. For
          # example, 2.5% would be represented as "0.025". The rate must be one of the rates
          # set up for your program, and is required if your program has more than one.
          sig { returns(T.nilable(String)) }
          attr_reader :rate

          sig { params(rate: String).void }
          attr_writer :rate

          # Details for a Commercial Choice Omni card. Required if `program_type` is equal
          # to `commercial_choice_omni`.
          sig { params(rate: String).returns(T.attached_class) }
          def self.new(
            # The interchange rate for the card as a string containing a decimal number. For
            # example, 2.5% would be represented as "0.025". The rate must be one of the rates
            # set up for your program, and is required if your program has more than one.
            rate: nil
          )
          end

          sig { override.returns({ rate: String }) }
          def to_hash
          end
        end

        class Fleet < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::CardCreateParams::CardProgram::Fleet,
                Increase::Internal::AnyHash
              )
            end

          # The data the terminal prompts the cardholder for when the card is used, in
          # order. The cardholder enters each value as digits and can skip a prompt. If not
          # provided, the cardholder is not prompted.
          sig do
            returns(
              T.nilable(
                T::Array[Increase::CardCreateParams::CardProgram::Fleet::Prompt]
              )
            )
          end
          attr_reader :prompts

          sig do
            params(
              prompts:
                T::Array[
                  Increase::CardCreateParams::CardProgram::Fleet::Prompt::OrHash
                ]
            ).void
          end
          attr_writer :prompts

          # Restricts what the card can be used to purchase at fuel merchants. The
          # restrictions are enforced by terminals that support Visa Fleet chip cards. If
          # not provided, the card is not restricted.
          sig do
            returns(
              T.nilable(
                Increase::CardCreateParams::CardProgram::Fleet::PurchaseRestrictions
              )
            )
          end
          attr_reader :purchase_restrictions

          sig do
            params(
              purchase_restrictions:
                Increase::CardCreateParams::CardProgram::Fleet::PurchaseRestrictions::OrHash
            ).void
          end
          attr_writer :purchase_restrictions

          # Details for a fleet card. Required if `program_type` is equal to `fleet`.
          sig do
            params(
              prompts:
                T::Array[
                  Increase::CardCreateParams::CardProgram::Fleet::Prompt::OrHash
                ],
              purchase_restrictions:
                Increase::CardCreateParams::CardProgram::Fleet::PurchaseRestrictions::OrHash
            ).returns(T.attached_class)
          end
          def self.new(
            # The data the terminal prompts the cardholder for when the card is used, in
            # order. The cardholder enters each value as digits and can skip a prompt. If not
            # provided, the cardholder is not prompted.
            prompts: nil,
            # Restricts what the card can be used to purchase at fuel merchants. The
            # restrictions are enforced by terminals that support Visa Fleet chip cards. If
            # not provided, the card is not restricted.
            purchase_restrictions: nil
          )
          end

          sig do
            override.returns(
              {
                prompts:
                  T::Array[
                    Increase::CardCreateParams::CardProgram::Fleet::Prompt
                  ],
                purchase_restrictions:
                  Increase::CardCreateParams::CardProgram::Fleet::PurchaseRestrictions
              }
            )
          end
          def to_hash
          end

          class Prompt < Increase::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Increase::CardCreateParams::CardProgram::Fleet::Prompt,
                  Increase::Internal::AnyHash
                )
              end

            # The data to prompt for. Each category can only be prompted for once, and only
            # one of `generic_identifier`, `vehicle_identifier`, and `driver_identifier` can
            # be prompted for.
            sig do
              returns(
                Increase::CardCreateParams::CardProgram::Fleet::Prompt::Category::OrSymbol
              )
            end
            attr_accessor :category

            sig do
              params(
                category:
                  Increase::CardCreateParams::CardProgram::Fleet::Prompt::Category::OrSymbol
              ).returns(T.attached_class)
            end
            def self.new(
              # The data to prompt for. Each category can only be prompted for once, and only
              # one of `generic_identifier`, `vehicle_identifier`, and `driver_identifier` can
              # be prompted for.
              category:
            )
            end

            sig do
              override.returns(
                {
                  category:
                    Increase::CardCreateParams::CardProgram::Fleet::Prompt::Category::OrSymbol
                }
              )
            end
            def to_hash
            end

            # The data to prompt for. Each category can only be prompted for once, and only
            # one of `generic_identifier`, `vehicle_identifier`, and `driver_identifier` can
            # be prompted for.
            module Category
              extend Increase::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    Increase::CardCreateParams::CardProgram::Fleet::Prompt::Category
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              # A generic identifier. The terminal prompts for "User ID".
              GENERIC_IDENTIFIER =
                T.let(
                  :generic_identifier,
                  Increase::CardCreateParams::CardProgram::Fleet::Prompt::Category::TaggedSymbol
                )

              # The identifier of the vehicle.
              VEHICLE_IDENTIFIER =
                T.let(
                  :vehicle_identifier,
                  Increase::CardCreateParams::CardProgram::Fleet::Prompt::Category::TaggedSymbol
                )

              # The identifier of the driver.
              DRIVER_IDENTIFIER =
                T.let(
                  :driver_identifier,
                  Increase::CardCreateParams::CardProgram::Fleet::Prompt::Category::TaggedSymbol
                )

              # The odometer reading of the vehicle.
              ODOMETER_READING =
                T.let(
                  :odometer_reading,
                  Increase::CardCreateParams::CardProgram::Fleet::Prompt::Category::TaggedSymbol
                )

              # The trailer number.
              TRAILER_NUMBER =
                T.let(
                  :trailer_number,
                  Increase::CardCreateParams::CardProgram::Fleet::Prompt::Category::TaggedSymbol
                )

              # The employee number.
              EMPLOYEE_NUMBER =
                T.let(
                  :employee_number,
                  Increase::CardCreateParams::CardProgram::Fleet::Prompt::Category::TaggedSymbol
                )

              # The work order or purchase order number. Do not use this for cards that are also stored on file with merchants.
              WORK_ORDER_OR_PURCHASE_ORDER_NUMBER =
                T.let(
                  :work_order_or_purchase_order_number,
                  Increase::CardCreateParams::CardProgram::Fleet::Prompt::Category::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Increase::CardCreateParams::CardProgram::Fleet::Prompt::Category::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          class PurchaseRestrictions < Increase::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Increase::CardCreateParams::CardProgram::Fleet::PurchaseRestrictions,
                  Increase::Internal::AnyHash
                )
              end

            # The categories of products and services the card can be used to purchase.
            # Purchases in every other category are restricted.
            sig do
              returns(
                T::Array[
                  Increase::CardCreateParams::CardProgram::Fleet::PurchaseRestrictions::AllowedCategory
                ]
              )
            end
            attr_accessor :allowed_categories

            # The grades of gasoline the card can be used to purchase. Requires `gasoline` to
            # be an allowed category. If not provided, every grade is allowed.
            sig do
              returns(
                T.nilable(
                  T::Array[
                    Increase::CardCreateParams::CardProgram::Fleet::PurchaseRestrictions::AllowedGasolineGrade
                  ]
                )
              )
            end
            attr_reader :allowed_gasoline_grades

            sig do
              params(
                allowed_gasoline_grades:
                  T::Array[
                    Increase::CardCreateParams::CardProgram::Fleet::PurchaseRestrictions::AllowedGasolineGrade::OrHash
                  ]
              ).void
            end
            attr_writer :allowed_gasoline_grades

            # Restricts what the card can be used to purchase at fuel merchants. The
            # restrictions are enforced by terminals that support Visa Fleet chip cards. If
            # not provided, the card is not restricted.
            sig do
              params(
                allowed_categories:
                  T::Array[
                    Increase::CardCreateParams::CardProgram::Fleet::PurchaseRestrictions::AllowedCategory::OrHash
                  ],
                allowed_gasoline_grades:
                  T::Array[
                    Increase::CardCreateParams::CardProgram::Fleet::PurchaseRestrictions::AllowedGasolineGrade::OrHash
                  ]
              ).returns(T.attached_class)
            end
            def self.new(
              # The categories of products and services the card can be used to purchase.
              # Purchases in every other category are restricted.
              allowed_categories:,
              # The grades of gasoline the card can be used to purchase. Requires `gasoline` to
              # be an allowed category. If not provided, every grade is allowed.
              allowed_gasoline_grades: nil
            )
            end

            sig do
              override.returns(
                {
                  allowed_categories:
                    T::Array[
                      Increase::CardCreateParams::CardProgram::Fleet::PurchaseRestrictions::AllowedCategory
                    ],
                  allowed_gasoline_grades:
                    T::Array[
                      Increase::CardCreateParams::CardProgram::Fleet::PurchaseRestrictions::AllowedGasolineGrade
                    ]
                }
              )
            end
            def to_hash
            end

            class AllowedCategory < Increase::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Increase::CardCreateParams::CardProgram::Fleet::PurchaseRestrictions::AllowedCategory,
                    Increase::Internal::AnyHash
                  )
                end

              # The category that is allowed.
              sig do
                returns(
                  Increase::CardCreateParams::CardProgram::Fleet::PurchaseRestrictions::AllowedCategory::Category::OrSymbol
                )
              end
              attr_accessor :category

              sig do
                params(
                  category:
                    Increase::CardCreateParams::CardProgram::Fleet::PurchaseRestrictions::AllowedCategory::Category::OrSymbol
                ).returns(T.attached_class)
              end
              def self.new(
                # The category that is allowed.
                category:
              )
              end

              sig do
                override.returns(
                  {
                    category:
                      Increase::CardCreateParams::CardProgram::Fleet::PurchaseRestrictions::AllowedCategory::Category::OrSymbol
                  }
                )
              end
              def to_hash
              end

              # The category that is allowed.
              module Category
                extend Increase::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Increase::CardCreateParams::CardProgram::Fleet::PurchaseRestrictions::AllowedCategory::Category
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                # Dispensed gasoline, including ethanol blends.
                GASOLINE =
                  T.let(
                    :gasoline,
                    Increase::CardCreateParams::CardProgram::Fleet::PurchaseRestrictions::AllowedCategory::Category::TaggedSymbol
                  )

                # Dispensed diesel, including biodiesel, diesel exhaust fluid, and heating oil.
                DIESEL =
                  T.let(
                    :diesel,
                    Increase::CardCreateParams::CardProgram::Fleet::PurchaseRestrictions::AllowedCategory::Category::TaggedSymbol
                  )

                # Dispensed off-road fuels, such as non-taxable gasoline and diesel and reefer fuel.
                OFF_ROAD_FUEL =
                  T.let(
                    :off_road_fuel,
                    Increase::CardCreateParams::CardProgram::Fleet::PurchaseRestrictions::AllowedCategory::Category::TaggedSymbol
                  )

                # Electric vehicle charging.
                ELECTRIC_VEHICLE_CHARGING =
                  T.let(
                    :electric_vehicle_charging,
                    Increase::CardCreateParams::CardProgram::Fleet::PurchaseRestrictions::AllowedCategory::Category::TaggedSymbol
                  )

                # Dispensed compressed or liquefied natural gas, including hydrogen blends.
                NATURAL_GAS =
                  T.let(
                    :natural_gas,
                    Increase::CardCreateParams::CardProgram::Fleet::PurchaseRestrictions::AllowedCategory::Category::TaggedSymbol
                  )

                # Dispensed kerosene.
                KEROSENE =
                  T.let(
                    :kerosene,
                    Increase::CardCreateParams::CardProgram::Fleet::PurchaseRestrictions::AllowedCategory::Category::TaggedSymbol
                  )

                # Aviation fuels.
                AVIATION_FUEL =
                  T.let(
                    :aviation_fuel,
                    Increase::CardCreateParams::CardProgram::Fleet::PurchaseRestrictions::AllowedCategory::Category::TaggedSymbol
                  )

                # Marine fuels.
                MARINE_FUEL =
                  T.let(
                    :marine_fuel,
                    Increase::CardCreateParams::CardProgram::Fleet::PurchaseRestrictions::AllowedCategory::Category::TaggedSymbol
                  )

                # Packaged fuels sold in bulk, including containers of diesel exhaust fluid.
                PACKAGED_FUEL =
                  T.let(
                    :packaged_fuel,
                    Increase::CardCreateParams::CardProgram::Fleet::PurchaseRestrictions::AllowedCategory::Category::TaggedSymbol
                  )

                # Vehicle products and services, such as motor oil, car washes, and repairs.
                VEHICLE_PRODUCTS_AND_SERVICES =
                  T.let(
                    :vehicle_products_and_services,
                    Increase::CardCreateParams::CardProgram::Fleet::PurchaseRestrictions::AllowedCategory::Category::TaggedSymbol
                  )

                # Aviation products and services.
                AVIATION_PRODUCTS_AND_SERVICES =
                  T.let(
                    :aviation_products_and_services,
                    Increase::CardCreateParams::CardProgram::Fleet::PurchaseRestrictions::AllowedCategory::Category::TaggedSymbol
                  )

                # Marine products and services.
                MARINE_PRODUCTS_AND_SERVICES =
                  T.let(
                    :marine_products_and_services,
                    Increase::CardCreateParams::CardProgram::Fleet::PurchaseRestrictions::AllowedCategory::Category::TaggedSymbol
                  )

                # General merchandise.
                MERCHANDISE =
                  T.let(
                    :merchandise,
                    Increase::CardCreateParams::CardProgram::Fleet::PurchaseRestrictions::AllowedCategory::Category::TaggedSymbol
                  )

                # Store services.
                STORE_SERVICES =
                  T.let(
                    :store_services,
                    Increase::CardCreateParams::CardProgram::Fleet::PurchaseRestrictions::AllowedCategory::Category::TaggedSymbol
                  )

                # Tobacco products.
                TOBACCO =
                  T.let(
                    :tobacco,
                    Increase::CardCreateParams::CardProgram::Fleet::PurchaseRestrictions::AllowedCategory::Category::TaggedSymbol
                  )

                # Alcohol.
                ALCOHOL =
                  T.let(
                    :alcohol,
                    Increase::CardCreateParams::CardProgram::Fleet::PurchaseRestrictions::AllowedCategory::Category::TaggedSymbol
                  )

                # Food and non-alcoholic beverages.
                FOOD =
                  T.let(
                    :food,
                    Increase::CardCreateParams::CardProgram::Fleet::PurchaseRestrictions::AllowedCategory::Category::TaggedSymbol
                  )

                # Lottery tickets.
                LOTTERY =
                  T.let(
                    :lottery,
                    Increase::CardCreateParams::CardProgram::Fleet::PurchaseRestrictions::AllowedCategory::Category::TaggedSymbol
                  )

                # Money orders.
                MONEY_ORDERS =
                  T.let(
                    :money_orders,
                    Increase::CardCreateParams::CardProgram::Fleet::PurchaseRestrictions::AllowedCategory::Category::TaggedSymbol
                  )

                # Health and beauty care products.
                HEALTH_AND_BEAUTY =
                  T.let(
                    :health_and_beauty,
                    Increase::CardCreateParams::CardProgram::Fleet::PurchaseRestrictions::AllowedCategory::Category::TaggedSymbol
                  )

                # General publications, such as newspapers and magazines.
                GENERAL_PUBLICATIONS =
                  T.let(
                    :general_publications,
                    Increase::CardCreateParams::CardProgram::Fleet::PurchaseRestrictions::AllowedCategory::Category::TaggedSymbol
                  )

                # Prepaid cards and bill payments.
                PREPAID_AND_BILL_PAY =
                  T.let(
                    :prepaid_and_bill_pay,
                    Increase::CardCreateParams::CardProgram::Fleet::PurchaseRestrictions::AllowedCategory::Category::TaggedSymbol
                  )

                # Cannabinoid products.
                CANNABINOIDS =
                  T.let(
                    :cannabinoids,
                    Increase::CardCreateParams::CardProgram::Fleet::PurchaseRestrictions::AllowedCategory::Category::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Increase::CardCreateParams::CardProgram::Fleet::PurchaseRestrictions::AllowedCategory::Category::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end
            end

            class AllowedGasolineGrade < Increase::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Increase::CardCreateParams::CardProgram::Fleet::PurchaseRestrictions::AllowedGasolineGrade,
                    Increase::Internal::AnyHash
                  )
                end

              # The grade of gasoline that is allowed.
              sig do
                returns(
                  Increase::CardCreateParams::CardProgram::Fleet::PurchaseRestrictions::AllowedGasolineGrade::Grade::OrSymbol
                )
              end
              attr_accessor :grade

              sig do
                params(
                  grade:
                    Increase::CardCreateParams::CardProgram::Fleet::PurchaseRestrictions::AllowedGasolineGrade::Grade::OrSymbol
                ).returns(T.attached_class)
              end
              def self.new(
                # The grade of gasoline that is allowed.
                grade:
              )
              end

              sig do
                override.returns(
                  {
                    grade:
                      Increase::CardCreateParams::CardProgram::Fleet::PurchaseRestrictions::AllowedGasolineGrade::Grade::OrSymbol
                  }
                )
              end
              def to_hash
              end

              # The grade of gasoline that is allowed.
              module Grade
                extend Increase::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Increase::CardCreateParams::CardProgram::Fleet::PurchaseRestrictions::AllowedGasolineGrade::Grade
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                # Regular gasoline, including blends.
                REGULAR =
                  T.let(
                    :regular,
                    Increase::CardCreateParams::CardProgram::Fleet::PurchaseRestrictions::AllowedGasolineGrade::Grade::TaggedSymbol
                  )

                # Mid-grade or plus gasoline, including blends.
                MID_OR_PLUS =
                  T.let(
                    :mid_or_plus,
                    Increase::CardCreateParams::CardProgram::Fleet::PurchaseRestrictions::AllowedGasolineGrade::Grade::TaggedSymbol
                  )

                # Premium or super gasoline, including blends.
                PREMIUM_OR_SUPER =
                  T.let(
                    :premium_or_super,
                    Increase::CardCreateParams::CardProgram::Fleet::PurchaseRestrictions::AllowedGasolineGrade::Grade::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Increase::CardCreateParams::CardProgram::Fleet::PurchaseRestrictions::AllowedGasolineGrade::Grade::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end
            end
          end
        end
      end

      class CardholderName < Increase::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Increase::CardCreateParams::CardholderName,
              Increase::Internal::AnyHash
            )
          end

        # The cardholder's first name.
        sig { returns(String) }
        attr_accessor :first

        # The cardholder's last name.
        sig { returns(String) }
        attr_accessor :last

        # The cardholder's middle name.
        sig { returns(T.nilable(String)) }
        attr_reader :middle

        sig { params(middle: String).void }
        attr_writer :middle

        # The name of the cardholder. Used to respond to Account Name Inquiry requests
        # from acquirers in Card Validations.
        sig do
          params(first: String, last: String, middle: String).returns(
            T.attached_class
          )
        end
        def self.new(
          # The cardholder's first name.
          first:,
          # The cardholder's last name.
          last:,
          # The cardholder's middle name.
          middle: nil
        )
        end

        sig do
          override.returns({ first: String, last: String, middle: String })
        end
        def to_hash
        end
      end

      class DigitalWallet < Increase::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Increase::CardCreateParams::DigitalWallet,
              Increase::Internal::AnyHash
            )
          end

        # The digital card profile assigned to this digital card.
        sig { returns(T.nilable(String)) }
        attr_reader :digital_card_profile_id

        sig { params(digital_card_profile_id: String).void }
        attr_writer :digital_card_profile_id

        # An email address that can be used to contact and verify the cardholder via
        # one-time passcode over email.
        sig { returns(T.nilable(String)) }
        attr_reader :email

        sig { params(email: String).void }
        attr_writer :email

        # A phone number that can be used to contact and verify the cardholder via
        # one-time passcode over SMS. Accepts formats like `+14155550123`, `4155550123`,
        # `415-555-0123`, or `(415) 555-0123`.
        sig { returns(T.nilable(String)) }
        attr_reader :phone

        sig { params(phone: String).void }
        attr_writer :phone

        # The contact information used in the two-factor steps for digital wallet card
        # creation. To add the card to a digital wallet, you may supply an email or phone
        # number with this request. Otherwise, subscribe and then action a Real Time
        # Decision with the category `digital_wallet_token_requested` or
        # `digital_wallet_authentication_requested`.
        sig do
          params(
            digital_card_profile_id: String,
            email: String,
            phone: String
          ).returns(T.attached_class)
        end
        def self.new(
          # The digital card profile assigned to this digital card.
          digital_card_profile_id: nil,
          # An email address that can be used to contact and verify the cardholder via
          # one-time passcode over email.
          email: nil,
          # A phone number that can be used to contact and verify the cardholder via
          # one-time passcode over SMS. Accepts formats like `+14155550123`, `4155550123`,
          # `415-555-0123`, or `(415) 555-0123`.
          phone: nil
        )
        end

        sig do
          override.returns(
            { digital_card_profile_id: String, email: String, phone: String }
          )
        end
        def to_hash
        end
      end

      class ReplacementFor < Increase::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Increase::CardCreateParams::ReplacementFor,
              Increase::Internal::AnyHash
            )
          end

        # The identifier of the Card being replaced.
        sig { returns(String) }
        attr_accessor :card_id

        # Why the Card is being replaced. Only `expiring` notifies merchants that have the
        # replaced Card on file of the new Card and moves Digital Wallet Tokens on the
        # replaced Card that have not been deactivated to the new Card.
        sig do
          returns(Increase::CardCreateParams::ReplacementFor::Reason::OrSymbol)
        end
        attr_accessor :reason

        # Details about the Card this Card replaces. Supply this when issuing a new Card
        # to take over from an existing one. The replaced Card is not canceled.
        sig do
          params(
            card_id: String,
            reason: Increase::CardCreateParams::ReplacementFor::Reason::OrSymbol
          ).returns(T.attached_class)
        end
        def self.new(
          # The identifier of the Card being replaced.
          card_id:,
          # Why the Card is being replaced. Only `expiring` notifies merchants that have the
          # replaced Card on file of the new Card and moves Digital Wallet Tokens on the
          # replaced Card that have not been deactivated to the new Card.
          reason:
        )
        end

        sig do
          override.returns(
            {
              card_id: String,
              reason:
                Increase::CardCreateParams::ReplacementFor::Reason::OrSymbol
            }
          )
        end
        def to_hash
        end

        # Why the Card is being replaced. Only `expiring` notifies merchants that have the
        # replaced Card on file of the new Card and moves Digital Wallet Tokens on the
        # replaced Card that have not been deactivated to the new Card.
        module Reason
          extend Increase::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, Increase::CardCreateParams::ReplacementFor::Reason)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          # The replaced card is expiring. Merchants with the replaced card on file will be notified of the new card, and its digital wallet tokens that have not been deactivated will move to the new card.
          EXPIRING =
            T.let(
              :expiring,
              Increase::CardCreateParams::ReplacementFor::Reason::TaggedSymbol
            )

          # The replaced card was lost. Merchants will not be notified of the new card.
          LOST =
            T.let(
              :lost,
              Increase::CardCreateParams::ReplacementFor::Reason::TaggedSymbol
            )

          # The replaced card was stolen. Merchants will not be notified of the new card.
          STOLEN =
            T.let(
              :stolen,
              Increase::CardCreateParams::ReplacementFor::Reason::TaggedSymbol
            )

          # The replaced card was used fraudulently. Merchants will not be notified of the new card.
          FRAUD =
            T.let(
              :fraud,
              Increase::CardCreateParams::ReplacementFor::Reason::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Increase::CardCreateParams::ReplacementFor::Reason::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end
      end
    end
  end
end
