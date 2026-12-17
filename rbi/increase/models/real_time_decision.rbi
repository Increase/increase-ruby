# typed: strong

module Increase
  module Models
    class RealTimeDecision < Increase::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Increase::RealTimeDecision, Increase::Internal::AnyHash)
        end

      # The Real-Time Decision identifier.
      sig { returns(String) }
      attr_accessor :id

      # Fields related to a 3DS authentication attempt.
      sig { returns(T.nilable(Increase::RealTimeDecision::CardAuthentication)) }
      attr_reader :card_authentication

      sig do
        params(
          card_authentication:
            T.nilable(Increase::RealTimeDecision::CardAuthentication::OrHash)
        ).void
      end
      attr_writer :card_authentication

      # Fields related to a 3DS authentication challenge.
      sig do
        returns(
          T.nilable(Increase::RealTimeDecision::CardAuthenticationChallenge)
        )
      end
      attr_reader :card_authentication_challenge

      sig do
        params(
          card_authentication_challenge:
            T.nilable(
              Increase::RealTimeDecision::CardAuthenticationChallenge::OrHash
            )
        ).void
      end
      attr_writer :card_authentication_challenge

      # Fields related to a card authorization.
      sig { returns(T.nilable(Increase::RealTimeDecision::CardAuthorization)) }
      attr_reader :card_authorization

      sig do
        params(
          card_authorization:
            T.nilable(Increase::RealTimeDecision::CardAuthorization::OrHash)
        ).void
      end
      attr_writer :card_authorization

      # Fields related to a card balance inquiry.
      sig { returns(T.nilable(Increase::RealTimeDecision::CardBalanceInquiry)) }
      attr_reader :card_balance_inquiry

      sig do
        params(
          card_balance_inquiry:
            T.nilable(Increase::RealTimeDecision::CardBalanceInquiry::OrHash)
        ).void
      end
      attr_writer :card_balance_inquiry

      # The category of the Real-Time Decision.
      sig { returns(Increase::RealTimeDecision::Category::TaggedSymbol) }
      attr_accessor :category

      # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
      # the Real-Time Decision was created.
      sig { returns(Time) }
      attr_accessor :created_at

      # Fields related to a digital wallet authentication attempt.
      sig do
        returns(
          T.nilable(Increase::RealTimeDecision::DigitalWalletAuthentication)
        )
      end
      attr_reader :digital_wallet_authentication

      sig do
        params(
          digital_wallet_authentication:
            T.nilable(
              Increase::RealTimeDecision::DigitalWalletAuthentication::OrHash
            )
        ).void
      end
      attr_writer :digital_wallet_authentication

      # Fields related to a digital wallet token provisioning attempt.
      sig { returns(T.nilable(Increase::RealTimeDecision::DigitalWalletToken)) }
      attr_reader :digital_wallet_token

      sig do
        params(
          digital_wallet_token:
            T.nilable(Increase::RealTimeDecision::DigitalWalletToken::OrHash)
        ).void
      end
      attr_writer :digital_wallet_token

      # The status of the Real-Time Decision.
      sig { returns(Increase::RealTimeDecision::Status::TaggedSymbol) }
      attr_accessor :status

      # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
      # your application can no longer respond to the Real-Time Decision.
      sig { returns(Time) }
      attr_accessor :timeout_at

      # A constant representing the object's type. For this resource it will always be
      # `real_time_decision`.
      sig { returns(Increase::RealTimeDecision::Type::TaggedSymbol) }
      attr_accessor :type

      # Real Time Decisions are created when your application needs to take action in
      # real-time to some event such as a card authorization. For more information, see
      # our
      # [Real-Time Decisions guide](https://increase.com/documentation/real-time-decisions).
      sig do
        params(
          id: String,
          card_authentication:
            T.nilable(Increase::RealTimeDecision::CardAuthentication::OrHash),
          card_authentication_challenge:
            T.nilable(
              Increase::RealTimeDecision::CardAuthenticationChallenge::OrHash
            ),
          card_authorization:
            T.nilable(Increase::RealTimeDecision::CardAuthorization::OrHash),
          card_balance_inquiry:
            T.nilable(Increase::RealTimeDecision::CardBalanceInquiry::OrHash),
          category: Increase::RealTimeDecision::Category::OrSymbol,
          created_at: Time,
          digital_wallet_authentication:
            T.nilable(
              Increase::RealTimeDecision::DigitalWalletAuthentication::OrHash
            ),
          digital_wallet_token:
            T.nilable(Increase::RealTimeDecision::DigitalWalletToken::OrHash),
          status: Increase::RealTimeDecision::Status::OrSymbol,
          timeout_at: Time,
          type: Increase::RealTimeDecision::Type::OrSymbol
        ).returns(T.attached_class)
      end
      def self.new(
        # The Real-Time Decision identifier.
        id:,
        # Fields related to a 3DS authentication attempt.
        card_authentication:,
        # Fields related to a 3DS authentication challenge.
        card_authentication_challenge:,
        # Fields related to a card authorization.
        card_authorization:,
        # Fields related to a card balance inquiry.
        card_balance_inquiry:,
        # The category of the Real-Time Decision.
        category:,
        # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
        # the Real-Time Decision was created.
        created_at:,
        # Fields related to a digital wallet authentication attempt.
        digital_wallet_authentication:,
        # Fields related to a digital wallet token provisioning attempt.
        digital_wallet_token:,
        # The status of the Real-Time Decision.
        status:,
        # The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
        # your application can no longer respond to the Real-Time Decision.
        timeout_at:,
        # A constant representing the object's type. For this resource it will always be
        # `real_time_decision`.
        type:
      )
      end

      sig do
        override.returns(
          {
            id: String,
            card_authentication:
              T.nilable(Increase::RealTimeDecision::CardAuthentication),
            card_authentication_challenge:
              T.nilable(
                Increase::RealTimeDecision::CardAuthenticationChallenge
              ),
            card_authorization:
              T.nilable(Increase::RealTimeDecision::CardAuthorization),
            card_balance_inquiry:
              T.nilable(Increase::RealTimeDecision::CardBalanceInquiry),
            category: Increase::RealTimeDecision::Category::TaggedSymbol,
            created_at: Time,
            digital_wallet_authentication:
              T.nilable(
                Increase::RealTimeDecision::DigitalWalletAuthentication
              ),
            digital_wallet_token:
              T.nilable(Increase::RealTimeDecision::DigitalWalletToken),
            status: Increase::RealTimeDecision::Status::TaggedSymbol,
            timeout_at: Time,
            type: Increase::RealTimeDecision::Type::TaggedSymbol
          }
        )
      end
      def to_hash
      end

      class CardAuthentication < Increase::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Increase::RealTimeDecision::CardAuthentication,
              Increase::Internal::AnyHash
            )
          end

        # A unique identifier assigned by the Access Control Server (us) for this
        # transaction.
        sig { returns(String) }
        attr_accessor :access_control_server_transaction_identifier

        # The identifier of the Account the card belongs to.
        sig { returns(String) }
        attr_accessor :account_id

        # The city of the cardholder billing address associated with the card used for
        # this purchase.
        sig { returns(T.nilable(String)) }
        attr_accessor :billing_address_city

        # The country of the cardholder billing address associated with the card used for
        # this purchase.
        sig { returns(T.nilable(String)) }
        attr_accessor :billing_address_country

        # The first line of the cardholder billing address associated with the card used
        # for this purchase.
        sig { returns(T.nilable(String)) }
        attr_accessor :billing_address_line1

        # The second line of the cardholder billing address associated with the card used
        # for this purchase.
        sig { returns(T.nilable(String)) }
        attr_accessor :billing_address_line2

        # The third line of the cardholder billing address associated with the card used
        # for this purchase.
        sig { returns(T.nilable(String)) }
        attr_accessor :billing_address_line3

        # The postal code of the cardholder billing address associated with the card used
        # for this purchase.
        sig { returns(T.nilable(String)) }
        attr_accessor :billing_address_postal_code

        # The US state of the cardholder billing address associated with the card used for
        # this purchase.
        sig { returns(T.nilable(String)) }
        attr_accessor :billing_address_state

        # The identifier of the Card.
        sig { returns(String) }
        attr_accessor :card_id

        # The email address of the cardholder.
        sig { returns(T.nilable(String)) }
        attr_accessor :cardholder_email

        # The name of the cardholder.
        sig { returns(T.nilable(String)) }
        attr_accessor :cardholder_name

        # Whether or not the authentication attempt was approved.
        sig do
          returns(
            T.nilable(
              Increase::RealTimeDecision::CardAuthentication::Decision::TaggedSymbol
            )
          )
        end
        attr_accessor :decision

        # The device channel of the card authentication attempt.
        sig do
          returns(Increase::RealTimeDecision::CardAuthentication::DeviceChannel)
        end
        attr_reader :device_channel

        sig do
          params(
            device_channel:
              Increase::RealTimeDecision::CardAuthentication::DeviceChannel::OrHash
          ).void
        end
        attr_writer :device_channel

        # A unique identifier assigned by the Directory Server (the card network) for this
        # transaction.
        sig { returns(String) }
        attr_accessor :directory_server_transaction_identifier

        # The merchant identifier (commonly abbreviated as MID) of the merchant the card
        # is transacting with.
        sig { returns(T.nilable(String)) }
        attr_accessor :merchant_acceptor_id

        # The Merchant Category Code (commonly abbreviated as MCC) of the merchant the
        # card is transacting with.
        sig { returns(T.nilable(String)) }
        attr_accessor :merchant_category_code

        # The country the merchant resides in.
        sig { returns(T.nilable(String)) }
        attr_accessor :merchant_country

        # The name of the merchant.
        sig { returns(T.nilable(String)) }
        attr_accessor :merchant_name

        # The message category of the card authentication attempt.
        sig do
          returns(
            Increase::RealTimeDecision::CardAuthentication::MessageCategory
          )
        end
        attr_reader :message_category

        sig do
          params(
            message_category:
              Increase::RealTimeDecision::CardAuthentication::MessageCategory::OrHash
          ).void
        end
        attr_writer :message_category

        # The ID of a prior Card Authentication that the requestor used to authenticate
        # this cardholder for a previous transaction.
        sig { returns(T.nilable(String)) }
        attr_accessor :prior_authenticated_card_payment_id

        # The 3DS requestor authentication indicator describes why the authentication
        # attempt is performed, such as for a recurring transaction.
        sig do
          returns(
            T.nilable(
              Increase::RealTimeDecision::CardAuthentication::RequestorAuthenticationIndicator::TaggedSymbol
            )
          )
        end
        attr_accessor :requestor_authentication_indicator

        # Indicates whether a challenge is requested for this transaction.
        sig do
          returns(
            T.nilable(
              Increase::RealTimeDecision::CardAuthentication::RequestorChallengeIndicator::TaggedSymbol
            )
          )
        end
        attr_accessor :requestor_challenge_indicator

        # The name of the 3DS requestor.
        sig { returns(String) }
        attr_accessor :requestor_name

        # The URL of the 3DS requestor.
        sig { returns(String) }
        attr_accessor :requestor_url

        # The city of the shipping address associated with this purchase.
        sig { returns(T.nilable(String)) }
        attr_accessor :shipping_address_city

        # The country of the shipping address associated with this purchase.
        sig { returns(T.nilable(String)) }
        attr_accessor :shipping_address_country

        # The first line of the shipping address associated with this purchase.
        sig { returns(T.nilable(String)) }
        attr_accessor :shipping_address_line1

        # The second line of the shipping address associated with this purchase.
        sig { returns(T.nilable(String)) }
        attr_accessor :shipping_address_line2

        # The third line of the shipping address associated with this purchase.
        sig { returns(T.nilable(String)) }
        attr_accessor :shipping_address_line3

        # The postal code of the shipping address associated with this purchase.
        sig { returns(T.nilable(String)) }
        attr_accessor :shipping_address_postal_code

        # The US state of the shipping address associated with this purchase.
        sig { returns(T.nilable(String)) }
        attr_accessor :shipping_address_state

        # A unique identifier assigned by the 3DS Server initiating the authentication
        # attempt for this transaction.
        sig { returns(String) }
        attr_accessor :three_d_secure_server_transaction_identifier

        # The identifier of the Card Payment this authentication attempt will belong to.
        # Available in the API once the card authentication has completed.
        sig { returns(String) }
        attr_accessor :upcoming_card_payment_id

        # Fields related to a 3DS authentication attempt.
        sig do
          params(
            access_control_server_transaction_identifier: String,
            account_id: String,
            billing_address_city: T.nilable(String),
            billing_address_country: T.nilable(String),
            billing_address_line1: T.nilable(String),
            billing_address_line2: T.nilable(String),
            billing_address_line3: T.nilable(String),
            billing_address_postal_code: T.nilable(String),
            billing_address_state: T.nilable(String),
            card_id: String,
            cardholder_email: T.nilable(String),
            cardholder_name: T.nilable(String),
            decision:
              T.nilable(
                Increase::RealTimeDecision::CardAuthentication::Decision::OrSymbol
              ),
            device_channel:
              Increase::RealTimeDecision::CardAuthentication::DeviceChannel::OrHash,
            directory_server_transaction_identifier: String,
            merchant_acceptor_id: T.nilable(String),
            merchant_category_code: T.nilable(String),
            merchant_country: T.nilable(String),
            merchant_name: T.nilable(String),
            message_category:
              Increase::RealTimeDecision::CardAuthentication::MessageCategory::OrHash,
            prior_authenticated_card_payment_id: T.nilable(String),
            requestor_authentication_indicator:
              T.nilable(
                Increase::RealTimeDecision::CardAuthentication::RequestorAuthenticationIndicator::OrSymbol
              ),
            requestor_challenge_indicator:
              T.nilable(
                Increase::RealTimeDecision::CardAuthentication::RequestorChallengeIndicator::OrSymbol
              ),
            requestor_name: String,
            requestor_url: String,
            shipping_address_city: T.nilable(String),
            shipping_address_country: T.nilable(String),
            shipping_address_line1: T.nilable(String),
            shipping_address_line2: T.nilable(String),
            shipping_address_line3: T.nilable(String),
            shipping_address_postal_code: T.nilable(String),
            shipping_address_state: T.nilable(String),
            three_d_secure_server_transaction_identifier: String,
            upcoming_card_payment_id: String
          ).returns(T.attached_class)
        end
        def self.new(
          # A unique identifier assigned by the Access Control Server (us) for this
          # transaction.
          access_control_server_transaction_identifier:,
          # The identifier of the Account the card belongs to.
          account_id:,
          # The city of the cardholder billing address associated with the card used for
          # this purchase.
          billing_address_city:,
          # The country of the cardholder billing address associated with the card used for
          # this purchase.
          billing_address_country:,
          # The first line of the cardholder billing address associated with the card used
          # for this purchase.
          billing_address_line1:,
          # The second line of the cardholder billing address associated with the card used
          # for this purchase.
          billing_address_line2:,
          # The third line of the cardholder billing address associated with the card used
          # for this purchase.
          billing_address_line3:,
          # The postal code of the cardholder billing address associated with the card used
          # for this purchase.
          billing_address_postal_code:,
          # The US state of the cardholder billing address associated with the card used for
          # this purchase.
          billing_address_state:,
          # The identifier of the Card.
          card_id:,
          # The email address of the cardholder.
          cardholder_email:,
          # The name of the cardholder.
          cardholder_name:,
          # Whether or not the authentication attempt was approved.
          decision:,
          # The device channel of the card authentication attempt.
          device_channel:,
          # A unique identifier assigned by the Directory Server (the card network) for this
          # transaction.
          directory_server_transaction_identifier:,
          # The merchant identifier (commonly abbreviated as MID) of the merchant the card
          # is transacting with.
          merchant_acceptor_id:,
          # The Merchant Category Code (commonly abbreviated as MCC) of the merchant the
          # card is transacting with.
          merchant_category_code:,
          # The country the merchant resides in.
          merchant_country:,
          # The name of the merchant.
          merchant_name:,
          # The message category of the card authentication attempt.
          message_category:,
          # The ID of a prior Card Authentication that the requestor used to authenticate
          # this cardholder for a previous transaction.
          prior_authenticated_card_payment_id:,
          # The 3DS requestor authentication indicator describes why the authentication
          # attempt is performed, such as for a recurring transaction.
          requestor_authentication_indicator:,
          # Indicates whether a challenge is requested for this transaction.
          requestor_challenge_indicator:,
          # The name of the 3DS requestor.
          requestor_name:,
          # The URL of the 3DS requestor.
          requestor_url:,
          # The city of the shipping address associated with this purchase.
          shipping_address_city:,
          # The country of the shipping address associated with this purchase.
          shipping_address_country:,
          # The first line of the shipping address associated with this purchase.
          shipping_address_line1:,
          # The second line of the shipping address associated with this purchase.
          shipping_address_line2:,
          # The third line of the shipping address associated with this purchase.
          shipping_address_line3:,
          # The postal code of the shipping address associated with this purchase.
          shipping_address_postal_code:,
          # The US state of the shipping address associated with this purchase.
          shipping_address_state:,
          # A unique identifier assigned by the 3DS Server initiating the authentication
          # attempt for this transaction.
          three_d_secure_server_transaction_identifier:,
          # The identifier of the Card Payment this authentication attempt will belong to.
          # Available in the API once the card authentication has completed.
          upcoming_card_payment_id:
        )
        end

        sig do
          override.returns(
            {
              access_control_server_transaction_identifier: String,
              account_id: String,
              billing_address_city: T.nilable(String),
              billing_address_country: T.nilable(String),
              billing_address_line1: T.nilable(String),
              billing_address_line2: T.nilable(String),
              billing_address_line3: T.nilable(String),
              billing_address_postal_code: T.nilable(String),
              billing_address_state: T.nilable(String),
              card_id: String,
              cardholder_email: T.nilable(String),
              cardholder_name: T.nilable(String),
              decision:
                T.nilable(
                  Increase::RealTimeDecision::CardAuthentication::Decision::TaggedSymbol
                ),
              device_channel:
                Increase::RealTimeDecision::CardAuthentication::DeviceChannel,
              directory_server_transaction_identifier: String,
              merchant_acceptor_id: T.nilable(String),
              merchant_category_code: T.nilable(String),
              merchant_country: T.nilable(String),
              merchant_name: T.nilable(String),
              message_category:
                Increase::RealTimeDecision::CardAuthentication::MessageCategory,
              prior_authenticated_card_payment_id: T.nilable(String),
              requestor_authentication_indicator:
                T.nilable(
                  Increase::RealTimeDecision::CardAuthentication::RequestorAuthenticationIndicator::TaggedSymbol
                ),
              requestor_challenge_indicator:
                T.nilable(
                  Increase::RealTimeDecision::CardAuthentication::RequestorChallengeIndicator::TaggedSymbol
                ),
              requestor_name: String,
              requestor_url: String,
              shipping_address_city: T.nilable(String),
              shipping_address_country: T.nilable(String),
              shipping_address_line1: T.nilable(String),
              shipping_address_line2: T.nilable(String),
              shipping_address_line3: T.nilable(String),
              shipping_address_postal_code: T.nilable(String),
              shipping_address_state: T.nilable(String),
              three_d_secure_server_transaction_identifier: String,
              upcoming_card_payment_id: String
            }
          )
        end
        def to_hash
        end

        # Whether or not the authentication attempt was approved.
        module Decision
          extend Increase::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Increase::RealTimeDecision::CardAuthentication::Decision
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          # Approve the authentication attempt without triggering a challenge.
          APPROVE =
            T.let(
              :approve,
              Increase::RealTimeDecision::CardAuthentication::Decision::TaggedSymbol
            )

          # Request further validation before approving the authentication attempt.
          CHALLENGE =
            T.let(
              :challenge,
              Increase::RealTimeDecision::CardAuthentication::Decision::TaggedSymbol
            )

          # Deny the authentication attempt.
          DENY =
            T.let(
              :deny,
              Increase::RealTimeDecision::CardAuthentication::Decision::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Increase::RealTimeDecision::CardAuthentication::Decision::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        class DeviceChannel < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::RealTimeDecision::CardAuthentication::DeviceChannel,
                Increase::Internal::AnyHash
              )
            end

          # Fields specific to the browser device channel.
          sig do
            returns(
              T.nilable(
                Increase::RealTimeDecision::CardAuthentication::DeviceChannel::Browser
              )
            )
          end
          attr_reader :browser

          sig do
            params(
              browser:
                T.nilable(
                  Increase::RealTimeDecision::CardAuthentication::DeviceChannel::Browser::OrHash
                )
            ).void
          end
          attr_writer :browser

          # The category of the device channel.
          sig do
            returns(
              Increase::RealTimeDecision::CardAuthentication::DeviceChannel::Category::TaggedSymbol
            )
          end
          attr_accessor :category

          # Fields specific to merchant initiated transactions.
          sig do
            returns(
              T.nilable(
                Increase::RealTimeDecision::CardAuthentication::DeviceChannel::MerchantInitiated
              )
            )
          end
          attr_reader :merchant_initiated

          sig do
            params(
              merchant_initiated:
                T.nilable(
                  Increase::RealTimeDecision::CardAuthentication::DeviceChannel::MerchantInitiated::OrHash
                )
            ).void
          end
          attr_writer :merchant_initiated

          # The device channel of the card authentication attempt.
          sig do
            params(
              browser:
                T.nilable(
                  Increase::RealTimeDecision::CardAuthentication::DeviceChannel::Browser::OrHash
                ),
              category:
                Increase::RealTimeDecision::CardAuthentication::DeviceChannel::Category::OrSymbol,
              merchant_initiated:
                T.nilable(
                  Increase::RealTimeDecision::CardAuthentication::DeviceChannel::MerchantInitiated::OrHash
                )
            ).returns(T.attached_class)
          end
          def self.new(
            # Fields specific to the browser device channel.
            browser:,
            # The category of the device channel.
            category:,
            # Fields specific to merchant initiated transactions.
            merchant_initiated:
          )
          end

          sig do
            override.returns(
              {
                browser:
                  T.nilable(
                    Increase::RealTimeDecision::CardAuthentication::DeviceChannel::Browser
                  ),
                category:
                  Increase::RealTimeDecision::CardAuthentication::DeviceChannel::Category::TaggedSymbol,
                merchant_initiated:
                  T.nilable(
                    Increase::RealTimeDecision::CardAuthentication::DeviceChannel::MerchantInitiated
                  )
              }
            )
          end
          def to_hash
          end

          class Browser < Increase::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Increase::RealTimeDecision::CardAuthentication::DeviceChannel::Browser,
                  Increase::Internal::AnyHash
                )
              end

            # The accept header from the cardholder's browser.
            sig { returns(T.nilable(String)) }
            attr_accessor :accept_header

            # The IP address of the cardholder's browser.
            sig { returns(T.nilable(String)) }
            attr_accessor :ip_address

            # Whether JavaScript is enabled in the cardholder's browser.
            sig do
              returns(
                T.nilable(
                  Increase::RealTimeDecision::CardAuthentication::DeviceChannel::Browser::JavascriptEnabled::TaggedSymbol
                )
              )
            end
            attr_accessor :javascript_enabled

            # The language of the cardholder's browser.
            sig { returns(T.nilable(String)) }
            attr_accessor :language

            # The user agent of the cardholder's browser.
            sig { returns(T.nilable(String)) }
            attr_accessor :user_agent

            # Fields specific to the browser device channel.
            sig do
              params(
                accept_header: T.nilable(String),
                ip_address: T.nilable(String),
                javascript_enabled:
                  T.nilable(
                    Increase::RealTimeDecision::CardAuthentication::DeviceChannel::Browser::JavascriptEnabled::OrSymbol
                  ),
                language: T.nilable(String),
                user_agent: T.nilable(String)
              ).returns(T.attached_class)
            end
            def self.new(
              # The accept header from the cardholder's browser.
              accept_header:,
              # The IP address of the cardholder's browser.
              ip_address:,
              # Whether JavaScript is enabled in the cardholder's browser.
              javascript_enabled:,
              # The language of the cardholder's browser.
              language:,
              # The user agent of the cardholder's browser.
              user_agent:
            )
            end

            sig do
              override.returns(
                {
                  accept_header: T.nilable(String),
                  ip_address: T.nilable(String),
                  javascript_enabled:
                    T.nilable(
                      Increase::RealTimeDecision::CardAuthentication::DeviceChannel::Browser::JavascriptEnabled::TaggedSymbol
                    ),
                  language: T.nilable(String),
                  user_agent: T.nilable(String)
                }
              )
            end
            def to_hash
            end

            # Whether JavaScript is enabled in the cardholder's browser.
            module JavascriptEnabled
              extend Increase::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    Increase::RealTimeDecision::CardAuthentication::DeviceChannel::Browser::JavascriptEnabled
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              # JavaScript is enabled in the cardholder's browser.
              ENABLED =
                T.let(
                  :enabled,
                  Increase::RealTimeDecision::CardAuthentication::DeviceChannel::Browser::JavascriptEnabled::TaggedSymbol
                )

              # JavaScript is not enabled in the cardholder's browser.
              DISABLED =
                T.let(
                  :disabled,
                  Increase::RealTimeDecision::CardAuthentication::DeviceChannel::Browser::JavascriptEnabled::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Increase::RealTimeDecision::CardAuthentication::DeviceChannel::Browser::JavascriptEnabled::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          # The category of the device channel.
          module Category
            extend Increase::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Increase::RealTimeDecision::CardAuthentication::DeviceChannel::Category
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            # The authentication attempt was made from an app.
            APP =
              T.let(
                :app,
                Increase::RealTimeDecision::CardAuthentication::DeviceChannel::Category::TaggedSymbol
              )

            # The authentication attempt was made from a browser.
            BROWSER =
              T.let(
                :browser,
                Increase::RealTimeDecision::CardAuthentication::DeviceChannel::Category::TaggedSymbol
              )

            # The authentication attempt was initiated by the 3DS Requestor.
            THREE_DS_REQUESTOR_INITIATED =
              T.let(
                :three_ds_requestor_initiated,
                Increase::RealTimeDecision::CardAuthentication::DeviceChannel::Category::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::RealTimeDecision::CardAuthentication::DeviceChannel::Category::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          class MerchantInitiated < Increase::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Increase::RealTimeDecision::CardAuthentication::DeviceChannel::MerchantInitiated,
                  Increase::Internal::AnyHash
                )
              end

            # The merchant initiated indicator for the transaction.
            sig do
              returns(
                Increase::RealTimeDecision::CardAuthentication::DeviceChannel::MerchantInitiated::Indicator::TaggedSymbol
              )
            end
            attr_accessor :indicator

            # Fields specific to merchant initiated transactions.
            sig do
              params(
                indicator:
                  Increase::RealTimeDecision::CardAuthentication::DeviceChannel::MerchantInitiated::Indicator::OrSymbol
              ).returns(T.attached_class)
            end
            def self.new(
              # The merchant initiated indicator for the transaction.
              indicator:
            )
            end

            sig do
              override.returns(
                {
                  indicator:
                    Increase::RealTimeDecision::CardAuthentication::DeviceChannel::MerchantInitiated::Indicator::TaggedSymbol
                }
              )
            end
            def to_hash
            end

            # The merchant initiated indicator for the transaction.
            module Indicator
              extend Increase::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    Increase::RealTimeDecision::CardAuthentication::DeviceChannel::MerchantInitiated::Indicator
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              # Recurring transaction.
              RECURRING_TRANSACTION =
                T.let(
                  :recurring_transaction,
                  Increase::RealTimeDecision::CardAuthentication::DeviceChannel::MerchantInitiated::Indicator::TaggedSymbol
                )

              # Installment transaction.
              INSTALLMENT_TRANSACTION =
                T.let(
                  :installment_transaction,
                  Increase::RealTimeDecision::CardAuthentication::DeviceChannel::MerchantInitiated::Indicator::TaggedSymbol
                )

              # Add card.
              ADD_CARD =
                T.let(
                  :add_card,
                  Increase::RealTimeDecision::CardAuthentication::DeviceChannel::MerchantInitiated::Indicator::TaggedSymbol
                )

              # Maintain card information.
              MAINTAIN_CARD_INFORMATION =
                T.let(
                  :maintain_card_information,
                  Increase::RealTimeDecision::CardAuthentication::DeviceChannel::MerchantInitiated::Indicator::TaggedSymbol
                )

              # Account verification.
              ACCOUNT_VERIFICATION =
                T.let(
                  :account_verification,
                  Increase::RealTimeDecision::CardAuthentication::DeviceChannel::MerchantInitiated::Indicator::TaggedSymbol
                )

              # Split or delayed shipment.
              SPLIT_DELAYED_SHIPMENT =
                T.let(
                  :split_delayed_shipment,
                  Increase::RealTimeDecision::CardAuthentication::DeviceChannel::MerchantInitiated::Indicator::TaggedSymbol
                )

              # Top up.
              TOP_UP =
                T.let(
                  :top_up,
                  Increase::RealTimeDecision::CardAuthentication::DeviceChannel::MerchantInitiated::Indicator::TaggedSymbol
                )

              # Mail order.
              MAIL_ORDER =
                T.let(
                  :mail_order,
                  Increase::RealTimeDecision::CardAuthentication::DeviceChannel::MerchantInitiated::Indicator::TaggedSymbol
                )

              # Telephone order.
              TELEPHONE_ORDER =
                T.let(
                  :telephone_order,
                  Increase::RealTimeDecision::CardAuthentication::DeviceChannel::MerchantInitiated::Indicator::TaggedSymbol
                )

              # Whitelist status check.
              WHITELIST_STATUS_CHECK =
                T.let(
                  :whitelist_status_check,
                  Increase::RealTimeDecision::CardAuthentication::DeviceChannel::MerchantInitiated::Indicator::TaggedSymbol
                )

              # Other payment.
              OTHER_PAYMENT =
                T.let(
                  :other_payment,
                  Increase::RealTimeDecision::CardAuthentication::DeviceChannel::MerchantInitiated::Indicator::TaggedSymbol
                )

              # Billing agreement.
              BILLING_AGREEMENT =
                T.let(
                  :billing_agreement,
                  Increase::RealTimeDecision::CardAuthentication::DeviceChannel::MerchantInitiated::Indicator::TaggedSymbol
                )

              # Device binding status check.
              DEVICE_BINDING_STATUS_CHECK =
                T.let(
                  :device_binding_status_check,
                  Increase::RealTimeDecision::CardAuthentication::DeviceChannel::MerchantInitiated::Indicator::TaggedSymbol
                )

              # Card security code status check.
              CARD_SECURITY_CODE_STATUS_CHECK =
                T.let(
                  :card_security_code_status_check,
                  Increase::RealTimeDecision::CardAuthentication::DeviceChannel::MerchantInitiated::Indicator::TaggedSymbol
                )

              # Delayed shipment.
              DELAYED_SHIPMENT =
                T.let(
                  :delayed_shipment,
                  Increase::RealTimeDecision::CardAuthentication::DeviceChannel::MerchantInitiated::Indicator::TaggedSymbol
                )

              # Split payment.
              SPLIT_PAYMENT =
                T.let(
                  :split_payment,
                  Increase::RealTimeDecision::CardAuthentication::DeviceChannel::MerchantInitiated::Indicator::TaggedSymbol
                )

              # FIDO credential deletion.
              FIDO_CREDENTIAL_DELETION =
                T.let(
                  :fido_credential_deletion,
                  Increase::RealTimeDecision::CardAuthentication::DeviceChannel::MerchantInitiated::Indicator::TaggedSymbol
                )

              # FIDO credential registration.
              FIDO_CREDENTIAL_REGISTRATION =
                T.let(
                  :fido_credential_registration,
                  Increase::RealTimeDecision::CardAuthentication::DeviceChannel::MerchantInitiated::Indicator::TaggedSymbol
                )

              # Decoupled authentication fallback.
              DECOUPLED_AUTHENTICATION_FALLBACK =
                T.let(
                  :decoupled_authentication_fallback,
                  Increase::RealTimeDecision::CardAuthentication::DeviceChannel::MerchantInitiated::Indicator::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Increase::RealTimeDecision::CardAuthentication::DeviceChannel::MerchantInitiated::Indicator::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end
        end

        class MessageCategory < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::RealTimeDecision::CardAuthentication::MessageCategory,
                Increase::Internal::AnyHash
              )
            end

          # The category of the card authentication attempt.
          sig do
            returns(
              Increase::RealTimeDecision::CardAuthentication::MessageCategory::Category::TaggedSymbol
            )
          end
          attr_accessor :category

          # Fields specific to non-payment authentication attempts.
          sig do
            returns(
              T.nilable(
                Increase::RealTimeDecision::CardAuthentication::MessageCategory::NonPayment
              )
            )
          end
          attr_reader :non_payment

          sig do
            params(
              non_payment:
                T.nilable(
                  Increase::RealTimeDecision::CardAuthentication::MessageCategory::NonPayment::OrHash
                )
            ).void
          end
          attr_writer :non_payment

          # Fields specific to payment authentication attempts.
          sig do
            returns(
              T.nilable(
                Increase::RealTimeDecision::CardAuthentication::MessageCategory::Payment
              )
            )
          end
          attr_reader :payment

          sig do
            params(
              payment:
                T.nilable(
                  Increase::RealTimeDecision::CardAuthentication::MessageCategory::Payment::OrHash
                )
            ).void
          end
          attr_writer :payment

          # The message category of the card authentication attempt.
          sig do
            params(
              category:
                Increase::RealTimeDecision::CardAuthentication::MessageCategory::Category::OrSymbol,
              non_payment:
                T.nilable(
                  Increase::RealTimeDecision::CardAuthentication::MessageCategory::NonPayment::OrHash
                ),
              payment:
                T.nilable(
                  Increase::RealTimeDecision::CardAuthentication::MessageCategory::Payment::OrHash
                )
            ).returns(T.attached_class)
          end
          def self.new(
            # The category of the card authentication attempt.
            category:,
            # Fields specific to non-payment authentication attempts.
            non_payment:,
            # Fields specific to payment authentication attempts.
            payment:
          )
          end

          sig do
            override.returns(
              {
                category:
                  Increase::RealTimeDecision::CardAuthentication::MessageCategory::Category::TaggedSymbol,
                non_payment:
                  T.nilable(
                    Increase::RealTimeDecision::CardAuthentication::MessageCategory::NonPayment
                  ),
                payment:
                  T.nilable(
                    Increase::RealTimeDecision::CardAuthentication::MessageCategory::Payment
                  )
              }
            )
          end
          def to_hash
          end

          # The category of the card authentication attempt.
          module Category
            extend Increase::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Increase::RealTimeDecision::CardAuthentication::MessageCategory::Category
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            # The authentication attempt is for a payment.
            PAYMENT_AUTHENTICATION =
              T.let(
                :payment_authentication,
                Increase::RealTimeDecision::CardAuthentication::MessageCategory::Category::TaggedSymbol
              )

            # The authentication attempt is not for a payment.
            NON_PAYMENT_AUTHENTICATION =
              T.let(
                :non_payment_authentication,
                Increase::RealTimeDecision::CardAuthentication::MessageCategory::Category::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::RealTimeDecision::CardAuthentication::MessageCategory::Category::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          class NonPayment < Increase::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Increase::RealTimeDecision::CardAuthentication::MessageCategory::NonPayment,
                  Increase::Internal::AnyHash
                )
              end

            # Fields specific to non-payment authentication attempts.
            sig { returns(T.attached_class) }
            def self.new
            end

            sig { override.returns({}) }
            def to_hash
            end
          end

          class Payment < Increase::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Increase::RealTimeDecision::CardAuthentication::MessageCategory::Payment,
                  Increase::Internal::AnyHash
                )
              end

            # The purchase amount in minor units.
            sig { returns(Integer) }
            attr_accessor :purchase_amount

            # The purchase amount in the cardholder's currency (i.e., USD) estimated using
            # daily conversion rates from the card network.
            sig { returns(T.nilable(Integer)) }
            attr_accessor :purchase_amount_cardholder_estimated

            # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
            # authentication attempt's purchase currency.
            sig { returns(String) }
            attr_accessor :purchase_currency

            # The type of transaction being authenticated.
            sig do
              returns(
                T.nilable(
                  Increase::RealTimeDecision::CardAuthentication::MessageCategory::Payment::TransactionType::TaggedSymbol
                )
              )
            end
            attr_accessor :transaction_type

            # Fields specific to payment authentication attempts.
            sig do
              params(
                purchase_amount: Integer,
                purchase_amount_cardholder_estimated: T.nilable(Integer),
                purchase_currency: String,
                transaction_type:
                  T.nilable(
                    Increase::RealTimeDecision::CardAuthentication::MessageCategory::Payment::TransactionType::OrSymbol
                  )
              ).returns(T.attached_class)
            end
            def self.new(
              # The purchase amount in minor units.
              purchase_amount:,
              # The purchase amount in the cardholder's currency (i.e., USD) estimated using
              # daily conversion rates from the card network.
              purchase_amount_cardholder_estimated:,
              # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
              # authentication attempt's purchase currency.
              purchase_currency:,
              # The type of transaction being authenticated.
              transaction_type:
            )
            end

            sig do
              override.returns(
                {
                  purchase_amount: Integer,
                  purchase_amount_cardholder_estimated: T.nilable(Integer),
                  purchase_currency: String,
                  transaction_type:
                    T.nilable(
                      Increase::RealTimeDecision::CardAuthentication::MessageCategory::Payment::TransactionType::TaggedSymbol
                    )
                }
              )
            end
            def to_hash
            end

            # The type of transaction being authenticated.
            module TransactionType
              extend Increase::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    Increase::RealTimeDecision::CardAuthentication::MessageCategory::Payment::TransactionType
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              # Purchase of goods or services.
              GOODS_SERVICE_PURCHASE =
                T.let(
                  :goods_service_purchase,
                  Increase::RealTimeDecision::CardAuthentication::MessageCategory::Payment::TransactionType::TaggedSymbol
                )

              # Check acceptance.
              CHECK_ACCEPTANCE =
                T.let(
                  :check_acceptance,
                  Increase::RealTimeDecision::CardAuthentication::MessageCategory::Payment::TransactionType::TaggedSymbol
                )

              # Account funding.
              ACCOUNT_FUNDING =
                T.let(
                  :account_funding,
                  Increase::RealTimeDecision::CardAuthentication::MessageCategory::Payment::TransactionType::TaggedSymbol
                )

              # Quasi-cash transaction.
              QUASI_CASH_TRANSACTION =
                T.let(
                  :quasi_cash_transaction,
                  Increase::RealTimeDecision::CardAuthentication::MessageCategory::Payment::TransactionType::TaggedSymbol
                )

              # Prepaid activation and load.
              PREPAID_ACTIVATION_AND_LOAD =
                T.let(
                  :prepaid_activation_and_load,
                  Increase::RealTimeDecision::CardAuthentication::MessageCategory::Payment::TransactionType::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Increase::RealTimeDecision::CardAuthentication::MessageCategory::Payment::TransactionType::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end
        end

        # The 3DS requestor authentication indicator describes why the authentication
        # attempt is performed, such as for a recurring transaction.
        module RequestorAuthenticationIndicator
          extend Increase::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Increase::RealTimeDecision::CardAuthentication::RequestorAuthenticationIndicator
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          # The authentication is for a payment transaction.
          PAYMENT_TRANSACTION =
            T.let(
              :payment_transaction,
              Increase::RealTimeDecision::CardAuthentication::RequestorAuthenticationIndicator::TaggedSymbol
            )

          # The authentication is for a recurring transaction.
          RECURRING_TRANSACTION =
            T.let(
              :recurring_transaction,
              Increase::RealTimeDecision::CardAuthentication::RequestorAuthenticationIndicator::TaggedSymbol
            )

          # The authentication is for an installment transaction.
          INSTALLMENT_TRANSACTION =
            T.let(
              :installment_transaction,
              Increase::RealTimeDecision::CardAuthentication::RequestorAuthenticationIndicator::TaggedSymbol
            )

          # The authentication is for adding a card.
          ADD_CARD =
            T.let(
              :add_card,
              Increase::RealTimeDecision::CardAuthentication::RequestorAuthenticationIndicator::TaggedSymbol
            )

          # The authentication is for maintaining a card.
          MAINTAIN_CARD =
            T.let(
              :maintain_card,
              Increase::RealTimeDecision::CardAuthentication::RequestorAuthenticationIndicator::TaggedSymbol
            )

          # The authentication is for EMV token cardholder verification.
          EMV_TOKEN_CARDHOLDER_VERIFICATION =
            T.let(
              :emv_token_cardholder_verification,
              Increase::RealTimeDecision::CardAuthentication::RequestorAuthenticationIndicator::TaggedSymbol
            )

          # The authentication is for a billing agreement.
          BILLING_AGREEMENT =
            T.let(
              :billing_agreement,
              Increase::RealTimeDecision::CardAuthentication::RequestorAuthenticationIndicator::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Increase::RealTimeDecision::CardAuthentication::RequestorAuthenticationIndicator::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        # Indicates whether a challenge is requested for this transaction.
        module RequestorChallengeIndicator
          extend Increase::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Increase::RealTimeDecision::CardAuthentication::RequestorChallengeIndicator
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          # No preference.
          NO_PREFERENCE =
            T.let(
              :no_preference,
              Increase::RealTimeDecision::CardAuthentication::RequestorChallengeIndicator::TaggedSymbol
            )

          # No challenge requested.
          NO_CHALLENGE_REQUESTED =
            T.let(
              :no_challenge_requested,
              Increase::RealTimeDecision::CardAuthentication::RequestorChallengeIndicator::TaggedSymbol
            )

          # Challenge requested, 3DS Requestor preference.
          CHALLENGE_REQUESTED_3DS_REQUESTOR_PREFERENCE =
            T.let(
              :challenge_requested_3ds_requestor_preference,
              Increase::RealTimeDecision::CardAuthentication::RequestorChallengeIndicator::TaggedSymbol
            )

          # Challenge requested, mandate.
          CHALLENGE_REQUESTED_MANDATE =
            T.let(
              :challenge_requested_mandate,
              Increase::RealTimeDecision::CardAuthentication::RequestorChallengeIndicator::TaggedSymbol
            )

          # No challenge requested, transactional risk analysis already performed.
          NO_CHALLENGE_REQUESTED_TRANSACTIONAL_RISK_ANALYSIS_ALREADY_PERFORMED =
            T.let(
              :no_challenge_requested_transactional_risk_analysis_already_performed,
              Increase::RealTimeDecision::CardAuthentication::RequestorChallengeIndicator::TaggedSymbol
            )

          # No challenge requested, data share only.
          NO_CHALLENGE_REQUESTED_DATA_SHARE_ONLY =
            T.let(
              :no_challenge_requested_data_share_only,
              Increase::RealTimeDecision::CardAuthentication::RequestorChallengeIndicator::TaggedSymbol
            )

          # No challenge requested, strong consumer authentication already performed.
          NO_CHALLENGE_REQUESTED_STRONG_CONSUMER_AUTHENTICATION_ALREADY_PERFORMED =
            T.let(
              :no_challenge_requested_strong_consumer_authentication_already_performed,
              Increase::RealTimeDecision::CardAuthentication::RequestorChallengeIndicator::TaggedSymbol
            )

          # No challenge requested, utilize whitelist exemption if no challenge required.
          NO_CHALLENGE_REQUESTED_UTILIZE_WHITELIST_EXEMPTION_IF_NO_CHALLENGE_REQUIRED =
            T.let(
              :no_challenge_requested_utilize_whitelist_exemption_if_no_challenge_required,
              Increase::RealTimeDecision::CardAuthentication::RequestorChallengeIndicator::TaggedSymbol
            )

          # Challenge requested, whitelist prompt requested if challenge required.
          CHALLENGE_REQUESTED_WHITELIST_PROMPT_REQUESTED_IF_CHALLENGE_REQUIRED =
            T.let(
              :challenge_requested_whitelist_prompt_requested_if_challenge_required,
              Increase::RealTimeDecision::CardAuthentication::RequestorChallengeIndicator::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Increase::RealTimeDecision::CardAuthentication::RequestorChallengeIndicator::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end
      end

      class CardAuthenticationChallenge < Increase::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Increase::RealTimeDecision::CardAuthenticationChallenge,
              Increase::Internal::AnyHash
            )
          end

        # The identifier of the Account the card belongs to.
        sig { returns(String) }
        attr_accessor :account_id

        # The identifier of the Card that is being authenticated.
        sig { returns(String) }
        attr_accessor :card_id

        # The identifier of the Card Payment this authentication challenge attempt belongs
        # to.
        sig { returns(String) }
        attr_accessor :card_payment_id

        # The one-time code delivered to the cardholder.
        sig { returns(String) }
        attr_accessor :one_time_code

        # Whether or not the challenge was delivered to the cardholder.
        sig do
          returns(
            T.nilable(
              Increase::RealTimeDecision::CardAuthenticationChallenge::Result::TaggedSymbol
            )
          )
        end
        attr_accessor :result

        # Fields related to a 3DS authentication challenge.
        sig do
          params(
            account_id: String,
            card_id: String,
            card_payment_id: String,
            one_time_code: String,
            result:
              T.nilable(
                Increase::RealTimeDecision::CardAuthenticationChallenge::Result::OrSymbol
              )
          ).returns(T.attached_class)
        end
        def self.new(
          # The identifier of the Account the card belongs to.
          account_id:,
          # The identifier of the Card that is being authenticated.
          card_id:,
          # The identifier of the Card Payment this authentication challenge attempt belongs
          # to.
          card_payment_id:,
          # The one-time code delivered to the cardholder.
          one_time_code:,
          # Whether or not the challenge was delivered to the cardholder.
          result:
        )
        end

        sig do
          override.returns(
            {
              account_id: String,
              card_id: String,
              card_payment_id: String,
              one_time_code: String,
              result:
                T.nilable(
                  Increase::RealTimeDecision::CardAuthenticationChallenge::Result::TaggedSymbol
                )
            }
          )
        end
        def to_hash
        end

        # Whether or not the challenge was delivered to the cardholder.
        module Result
          extend Increase::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Increase::RealTimeDecision::CardAuthenticationChallenge::Result
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          # Your application successfully delivered the one-time code to the cardholder.
          SUCCESS =
            T.let(
              :success,
              Increase::RealTimeDecision::CardAuthenticationChallenge::Result::TaggedSymbol
            )

          # Your application was unable to deliver the one-time code to the cardholder.
          FAILURE =
            T.let(
              :failure,
              Increase::RealTimeDecision::CardAuthenticationChallenge::Result::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Increase::RealTimeDecision::CardAuthenticationChallenge::Result::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end
      end

      class CardAuthorization < Increase::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Increase::RealTimeDecision::CardAuthorization,
              Increase::Internal::AnyHash
            )
          end

        # The identifier of the Account the authorization will debit.
        sig { returns(String) }
        attr_accessor :account_id

        # Additional amounts associated with the card authorization, such as ATM surcharge
        # fees. These are usually a subset of the `amount` field and are used to provide
        # more detailed information about the transaction.
        sig do
          returns(
            Increase::RealTimeDecision::CardAuthorization::AdditionalAmounts
          )
        end
        attr_reader :additional_amounts

        sig do
          params(
            additional_amounts:
              Increase::RealTimeDecision::CardAuthorization::AdditionalAmounts::OrHash
          ).void
        end
        attr_writer :additional_amounts

        # Present if and only if `decision` is `approve`. Contains information related to
        # the approval of the authorization.
        sig do
          returns(
            T.nilable(Increase::RealTimeDecision::CardAuthorization::Approval)
          )
        end
        attr_reader :approval

        sig do
          params(
            approval:
              T.nilable(
                Increase::RealTimeDecision::CardAuthorization::Approval::OrHash
              )
          ).void
        end
        attr_writer :approval

        # The identifier of the Card that is being authorized.
        sig { returns(String) }
        attr_accessor :card_id

        # Whether or not the authorization was approved.
        sig do
          returns(
            T.nilable(
              Increase::RealTimeDecision::CardAuthorization::Decision::TaggedSymbol
            )
          )
        end
        attr_accessor :decision

        # Present if and only if `decision` is `decline`. Contains information related to
        # the reason the authorization was declined.
        sig do
          returns(
            T.nilable(Increase::RealTimeDecision::CardAuthorization::Decline)
          )
        end
        attr_reader :decline

        sig do
          params(
            decline:
              T.nilable(
                Increase::RealTimeDecision::CardAuthorization::Decline::OrHash
              )
          ).void
        end
        attr_writer :decline

        # If the authorization was made via a Digital Wallet Token (such as an Apple Pay
        # purchase), the identifier of the token that was used.
        sig { returns(T.nilable(String)) }
        attr_accessor :digital_wallet_token_id

        # The direction describes the direction the funds will move, either from the
        # cardholder to the merchant or from the merchant to the cardholder.
        sig do
          returns(
            Increase::RealTimeDecision::CardAuthorization::Direction::TaggedSymbol
          )
        end
        attr_accessor :direction

        # The healthcare-related fields for this authorization. Only present for specific
        # programs.
        sig do
          returns(
            T.nilable(Increase::RealTimeDecision::CardAuthorization::Healthcare)
          )
        end
        attr_reader :healthcare

        sig do
          params(
            healthcare:
              T.nilable(
                Increase::RealTimeDecision::CardAuthorization::Healthcare::OrHash
              )
          ).void
        end
        attr_writer :healthcare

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
          returns(Increase::RealTimeDecision::CardAuthorization::NetworkDetails)
        end
        attr_reader :network_details

        sig do
          params(
            network_details:
              Increase::RealTimeDecision::CardAuthorization::NetworkDetails::OrHash
          ).void
        end
        attr_writer :network_details

        # Network-specific identifiers for a specific request or transaction.
        sig do
          returns(
            Increase::RealTimeDecision::CardAuthorization::NetworkIdentifiers
          )
        end
        attr_reader :network_identifiers

        sig do
          params(
            network_identifiers:
              Increase::RealTimeDecision::CardAuthorization::NetworkIdentifiers::OrHash
          ).void
        end
        attr_writer :network_identifiers

        # The risk score generated by the card network. For Visa this is the Visa Advanced
        # Authorization risk score, from 0 to 99, where 99 is the riskiest. For Pulse the
        # score is from 0 to 999, where 999 is the riskiest.
        sig { returns(T.nilable(Integer)) }
        attr_accessor :network_risk_score

        # The identifier of the Card Payment containing the original authorization or card
        # validation this transaction references. For a merchant-initiated transaction,
        # this is the Card Payment from when the card was first stored, which is typically
        # where the CVV2 was verified. The reference this is derived from is supplied by
        # the merchant or their acquirer, so it is not guaranteed to be present.
        sig { returns(T.nilable(String)) }
        attr_accessor :original_card_payment_id

        # Whether or not the authorization supports partial approvals.
        sig do
          returns(
            Increase::RealTimeDecision::CardAuthorization::PartialApprovalCapability::TaggedSymbol
          )
        end
        attr_accessor :partial_approval_capability

        # If the authorization was made in-person with a physical card, the Physical Card
        # that was used.
        sig { returns(T.nilable(String)) }
        attr_accessor :physical_card_id

        # The amount of the attempted authorization in the currency the card user sees at
        # the time of purchase, in the minor unit of that currency. For dollars, for
        # example, this is cents.
        sig { returns(Integer) }
        attr_accessor :presentment_amount

        # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the currency the
        # user sees at the time of purchase.
        sig { returns(String) }
        attr_accessor :presentment_currency

        # The processing category describes the intent behind the authorization, such as
        # whether it was used for bill payments or an automatic fuel dispenser.
        sig do
          returns(
            Increase::RealTimeDecision::CardAuthorization::ProcessingCategory::TaggedSymbol
          )
        end
        attr_accessor :processing_category

        # Fields specific to the type of request, such as an incremental authorization.
        sig do
          returns(Increase::RealTimeDecision::CardAuthorization::RequestDetails)
        end
        attr_reader :request_details

        sig do
          params(
            request_details:
              Increase::RealTimeDecision::CardAuthorization::RequestDetails::OrHash
          ).void
        end
        attr_writer :request_details

        # The amount of the attempted authorization in the currency it will be settled in.
        # This currency is the same as that of the Account the card belongs to.
        sig { returns(Integer) }
        attr_accessor :settlement_amount

        # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the currency the
        # transaction will be settled in.
        sig { returns(String) }
        attr_accessor :settlement_currency

        # The terminal identifier (commonly abbreviated as TID) of the terminal the card
        # is transacting with.
        sig { returns(T.nilable(String)) }
        attr_accessor :terminal_id

        # The identifier of the Card Payment this authorization will belong to. Available
        # in the API once the card authorization has completed.
        sig { returns(String) }
        attr_accessor :upcoming_card_payment_id

        # Fields related to verification of cardholder-provided values.
        sig do
          returns(Increase::RealTimeDecision::CardAuthorization::Verification)
        end
        attr_reader :verification

        sig do
          params(
            verification:
              Increase::RealTimeDecision::CardAuthorization::Verification::OrHash
          ).void
        end
        attr_writer :verification

        # Fields related to a card authorization.
        sig do
          params(
            account_id: String,
            additional_amounts:
              Increase::RealTimeDecision::CardAuthorization::AdditionalAmounts::OrHash,
            approval:
              T.nilable(
                Increase::RealTimeDecision::CardAuthorization::Approval::OrHash
              ),
            card_id: String,
            decision:
              T.nilable(
                Increase::RealTimeDecision::CardAuthorization::Decision::OrSymbol
              ),
            decline:
              T.nilable(
                Increase::RealTimeDecision::CardAuthorization::Decline::OrHash
              ),
            digital_wallet_token_id: T.nilable(String),
            direction:
              Increase::RealTimeDecision::CardAuthorization::Direction::OrSymbol,
            healthcare:
              T.nilable(
                Increase::RealTimeDecision::CardAuthorization::Healthcare::OrHash
              ),
            merchant_acceptor_id: String,
            merchant_category_code: String,
            merchant_city: T.nilable(String),
            merchant_country: String,
            merchant_descriptor: String,
            merchant_postal_code: T.nilable(String),
            merchant_state: T.nilable(String),
            network_details:
              Increase::RealTimeDecision::CardAuthorization::NetworkDetails::OrHash,
            network_identifiers:
              Increase::RealTimeDecision::CardAuthorization::NetworkIdentifiers::OrHash,
            network_risk_score: T.nilable(Integer),
            original_card_payment_id: T.nilable(String),
            partial_approval_capability:
              Increase::RealTimeDecision::CardAuthorization::PartialApprovalCapability::OrSymbol,
            physical_card_id: T.nilable(String),
            presentment_amount: Integer,
            presentment_currency: String,
            processing_category:
              Increase::RealTimeDecision::CardAuthorization::ProcessingCategory::OrSymbol,
            request_details:
              Increase::RealTimeDecision::CardAuthorization::RequestDetails::OrHash,
            settlement_amount: Integer,
            settlement_currency: String,
            terminal_id: T.nilable(String),
            upcoming_card_payment_id: String,
            verification:
              Increase::RealTimeDecision::CardAuthorization::Verification::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          # The identifier of the Account the authorization will debit.
          account_id:,
          # Additional amounts associated with the card authorization, such as ATM surcharge
          # fees. These are usually a subset of the `amount` field and are used to provide
          # more detailed information about the transaction.
          additional_amounts:,
          # Present if and only if `decision` is `approve`. Contains information related to
          # the approval of the authorization.
          approval:,
          # The identifier of the Card that is being authorized.
          card_id:,
          # Whether or not the authorization was approved.
          decision:,
          # Present if and only if `decision` is `decline`. Contains information related to
          # the reason the authorization was declined.
          decline:,
          # If the authorization was made via a Digital Wallet Token (such as an Apple Pay
          # purchase), the identifier of the token that was used.
          digital_wallet_token_id:,
          # The direction describes the direction the funds will move, either from the
          # cardholder to the merchant or from the merchant to the cardholder.
          direction:,
          # The healthcare-related fields for this authorization. Only present for specific
          # programs.
          healthcare:,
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
          # The identifier of the Card Payment containing the original authorization or card
          # validation this transaction references. For a merchant-initiated transaction,
          # this is the Card Payment from when the card was first stored, which is typically
          # where the CVV2 was verified. The reference this is derived from is supplied by
          # the merchant or their acquirer, so it is not guaranteed to be present.
          original_card_payment_id:,
          # Whether or not the authorization supports partial approvals.
          partial_approval_capability:,
          # If the authorization was made in-person with a physical card, the Physical Card
          # that was used.
          physical_card_id:,
          # The amount of the attempted authorization in the currency the card user sees at
          # the time of purchase, in the minor unit of that currency. For dollars, for
          # example, this is cents.
          presentment_amount:,
          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the currency the
          # user sees at the time of purchase.
          presentment_currency:,
          # The processing category describes the intent behind the authorization, such as
          # whether it was used for bill payments or an automatic fuel dispenser.
          processing_category:,
          # Fields specific to the type of request, such as an incremental authorization.
          request_details:,
          # The amount of the attempted authorization in the currency it will be settled in.
          # This currency is the same as that of the Account the card belongs to.
          settlement_amount:,
          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the currency the
          # transaction will be settled in.
          settlement_currency:,
          # The terminal identifier (commonly abbreviated as TID) of the terminal the card
          # is transacting with.
          terminal_id:,
          # The identifier of the Card Payment this authorization will belong to. Available
          # in the API once the card authorization has completed.
          upcoming_card_payment_id:,
          # Fields related to verification of cardholder-provided values.
          verification:
        )
        end

        sig do
          override.returns(
            {
              account_id: String,
              additional_amounts:
                Increase::RealTimeDecision::CardAuthorization::AdditionalAmounts,
              approval:
                T.nilable(
                  Increase::RealTimeDecision::CardAuthorization::Approval
                ),
              card_id: String,
              decision:
                T.nilable(
                  Increase::RealTimeDecision::CardAuthorization::Decision::TaggedSymbol
                ),
              decline:
                T.nilable(
                  Increase::RealTimeDecision::CardAuthorization::Decline
                ),
              digital_wallet_token_id: T.nilable(String),
              direction:
                Increase::RealTimeDecision::CardAuthorization::Direction::TaggedSymbol,
              healthcare:
                T.nilable(
                  Increase::RealTimeDecision::CardAuthorization::Healthcare
                ),
              merchant_acceptor_id: String,
              merchant_category_code: String,
              merchant_city: T.nilable(String),
              merchant_country: String,
              merchant_descriptor: String,
              merchant_postal_code: T.nilable(String),
              merchant_state: T.nilable(String),
              network_details:
                Increase::RealTimeDecision::CardAuthorization::NetworkDetails,
              network_identifiers:
                Increase::RealTimeDecision::CardAuthorization::NetworkIdentifiers,
              network_risk_score: T.nilable(Integer),
              original_card_payment_id: T.nilable(String),
              partial_approval_capability:
                Increase::RealTimeDecision::CardAuthorization::PartialApprovalCapability::TaggedSymbol,
              physical_card_id: T.nilable(String),
              presentment_amount: Integer,
              presentment_currency: String,
              processing_category:
                Increase::RealTimeDecision::CardAuthorization::ProcessingCategory::TaggedSymbol,
              request_details:
                Increase::RealTimeDecision::CardAuthorization::RequestDetails,
              settlement_amount: Integer,
              settlement_currency: String,
              terminal_id: T.nilable(String),
              upcoming_card_payment_id: String,
              verification:
                Increase::RealTimeDecision::CardAuthorization::Verification
            }
          )
        end
        def to_hash
        end

        class AdditionalAmounts < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::RealTimeDecision::CardAuthorization::AdditionalAmounts,
                Increase::Internal::AnyHash
              )
            end

          # The part of this transaction amount that was for clinic-related services.
          sig do
            returns(
              T.nilable(
                Increase::RealTimeDecision::CardAuthorization::AdditionalAmounts::Clinic
              )
            )
          end
          attr_reader :clinic

          sig do
            params(
              clinic:
                T.nilable(
                  Increase::RealTimeDecision::CardAuthorization::AdditionalAmounts::Clinic::OrHash
                )
            ).void
          end
          attr_writer :clinic

          # The part of this transaction amount that was for dental-related services.
          sig do
            returns(
              T.nilable(
                Increase::RealTimeDecision::CardAuthorization::AdditionalAmounts::Dental
              )
            )
          end
          attr_reader :dental

          sig do
            params(
              dental:
                T.nilable(
                  Increase::RealTimeDecision::CardAuthorization::AdditionalAmounts::Dental::OrHash
                )
            ).void
          end
          attr_writer :dental

          # The original pre-authorized amount.
          sig do
            returns(
              T.nilable(
                Increase::RealTimeDecision::CardAuthorization::AdditionalAmounts::Original
              )
            )
          end
          attr_reader :original

          sig do
            params(
              original:
                T.nilable(
                  Increase::RealTimeDecision::CardAuthorization::AdditionalAmounts::Original::OrHash
                )
            ).void
          end
          attr_writer :original

          # The part of this transaction amount that was for healthcare prescriptions.
          sig do
            returns(
              T.nilable(
                Increase::RealTimeDecision::CardAuthorization::AdditionalAmounts::Prescription
              )
            )
          end
          attr_reader :prescription

          sig do
            params(
              prescription:
                T.nilable(
                  Increase::RealTimeDecision::CardAuthorization::AdditionalAmounts::Prescription::OrHash
                )
            ).void
          end
          attr_writer :prescription

          # The surcharge amount charged for this transaction by the merchant.
          sig do
            returns(
              T.nilable(
                Increase::RealTimeDecision::CardAuthorization::AdditionalAmounts::Surcharge
              )
            )
          end
          attr_reader :surcharge

          sig do
            params(
              surcharge:
                T.nilable(
                  Increase::RealTimeDecision::CardAuthorization::AdditionalAmounts::Surcharge::OrHash
                )
            ).void
          end
          attr_writer :surcharge

          # The total amount of a series of incremental authorizations, optionally provided.
          sig do
            returns(
              T.nilable(
                Increase::RealTimeDecision::CardAuthorization::AdditionalAmounts::TotalCumulative
              )
            )
          end
          attr_reader :total_cumulative

          sig do
            params(
              total_cumulative:
                T.nilable(
                  Increase::RealTimeDecision::CardAuthorization::AdditionalAmounts::TotalCumulative::OrHash
                )
            ).void
          end
          attr_writer :total_cumulative

          # The total amount of healthcare-related additional amounts.
          sig do
            returns(
              T.nilable(
                Increase::RealTimeDecision::CardAuthorization::AdditionalAmounts::TotalHealthcare
              )
            )
          end
          attr_reader :total_healthcare

          sig do
            params(
              total_healthcare:
                T.nilable(
                  Increase::RealTimeDecision::CardAuthorization::AdditionalAmounts::TotalHealthcare::OrHash
                )
            ).void
          end
          attr_writer :total_healthcare

          # The part of this transaction amount that was for transit-related services.
          sig do
            returns(
              T.nilable(
                Increase::RealTimeDecision::CardAuthorization::AdditionalAmounts::Transit
              )
            )
          end
          attr_reader :transit

          sig do
            params(
              transit:
                T.nilable(
                  Increase::RealTimeDecision::CardAuthorization::AdditionalAmounts::Transit::OrHash
                )
            ).void
          end
          attr_writer :transit

          # An unknown additional amount.
          sig do
            returns(
              T.nilable(
                Increase::RealTimeDecision::CardAuthorization::AdditionalAmounts::Unknown
              )
            )
          end
          attr_reader :unknown

          sig do
            params(
              unknown:
                T.nilable(
                  Increase::RealTimeDecision::CardAuthorization::AdditionalAmounts::Unknown::OrHash
                )
            ).void
          end
          attr_writer :unknown

          # The part of this transaction amount that was for vision-related services.
          sig do
            returns(
              T.nilable(
                Increase::RealTimeDecision::CardAuthorization::AdditionalAmounts::Vision
              )
            )
          end
          attr_reader :vision

          sig do
            params(
              vision:
                T.nilable(
                  Increase::RealTimeDecision::CardAuthorization::AdditionalAmounts::Vision::OrHash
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
                  Increase::RealTimeDecision::CardAuthorization::AdditionalAmounts::Clinic::OrHash
                ),
              dental:
                T.nilable(
                  Increase::RealTimeDecision::CardAuthorization::AdditionalAmounts::Dental::OrHash
                ),
              original:
                T.nilable(
                  Increase::RealTimeDecision::CardAuthorization::AdditionalAmounts::Original::OrHash
                ),
              prescription:
                T.nilable(
                  Increase::RealTimeDecision::CardAuthorization::AdditionalAmounts::Prescription::OrHash
                ),
              surcharge:
                T.nilable(
                  Increase::RealTimeDecision::CardAuthorization::AdditionalAmounts::Surcharge::OrHash
                ),
              total_cumulative:
                T.nilable(
                  Increase::RealTimeDecision::CardAuthorization::AdditionalAmounts::TotalCumulative::OrHash
                ),
              total_healthcare:
                T.nilable(
                  Increase::RealTimeDecision::CardAuthorization::AdditionalAmounts::TotalHealthcare::OrHash
                ),
              transit:
                T.nilable(
                  Increase::RealTimeDecision::CardAuthorization::AdditionalAmounts::Transit::OrHash
                ),
              unknown:
                T.nilable(
                  Increase::RealTimeDecision::CardAuthorization::AdditionalAmounts::Unknown::OrHash
                ),
              vision:
                T.nilable(
                  Increase::RealTimeDecision::CardAuthorization::AdditionalAmounts::Vision::OrHash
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
                    Increase::RealTimeDecision::CardAuthorization::AdditionalAmounts::Clinic
                  ),
                dental:
                  T.nilable(
                    Increase::RealTimeDecision::CardAuthorization::AdditionalAmounts::Dental
                  ),
                original:
                  T.nilable(
                    Increase::RealTimeDecision::CardAuthorization::AdditionalAmounts::Original
                  ),
                prescription:
                  T.nilable(
                    Increase::RealTimeDecision::CardAuthorization::AdditionalAmounts::Prescription
                  ),
                surcharge:
                  T.nilable(
                    Increase::RealTimeDecision::CardAuthorization::AdditionalAmounts::Surcharge
                  ),
                total_cumulative:
                  T.nilable(
                    Increase::RealTimeDecision::CardAuthorization::AdditionalAmounts::TotalCumulative
                  ),
                total_healthcare:
                  T.nilable(
                    Increase::RealTimeDecision::CardAuthorization::AdditionalAmounts::TotalHealthcare
                  ),
                transit:
                  T.nilable(
                    Increase::RealTimeDecision::CardAuthorization::AdditionalAmounts::Transit
                  ),
                unknown:
                  T.nilable(
                    Increase::RealTimeDecision::CardAuthorization::AdditionalAmounts::Unknown
                  ),
                vision:
                  T.nilable(
                    Increase::RealTimeDecision::CardAuthorization::AdditionalAmounts::Vision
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
                  Increase::RealTimeDecision::CardAuthorization::AdditionalAmounts::Clinic,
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
                  Increase::RealTimeDecision::CardAuthorization::AdditionalAmounts::Dental,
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
                  Increase::RealTimeDecision::CardAuthorization::AdditionalAmounts::Original,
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
                  Increase::RealTimeDecision::CardAuthorization::AdditionalAmounts::Prescription,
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
                  Increase::RealTimeDecision::CardAuthorization::AdditionalAmounts::Surcharge,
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
                  Increase::RealTimeDecision::CardAuthorization::AdditionalAmounts::TotalCumulative,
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
                  Increase::RealTimeDecision::CardAuthorization::AdditionalAmounts::TotalHealthcare,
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
                  Increase::RealTimeDecision::CardAuthorization::AdditionalAmounts::Transit,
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
                  Increase::RealTimeDecision::CardAuthorization::AdditionalAmounts::Unknown,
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
                  Increase::RealTimeDecision::CardAuthorization::AdditionalAmounts::Vision,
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

        class Approval < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::RealTimeDecision::CardAuthorization::Approval,
                Increase::Internal::AnyHash
              )
            end

          # If the authorization was partially approved, this field contains the approved
          # amount in the minor unit of the settlement currency.
          sig { returns(T.nilable(Integer)) }
          attr_accessor :partial_amount

          # Present if and only if `decision` is `approve`. Contains information related to
          # the approval of the authorization.
          sig do
            params(partial_amount: T.nilable(Integer)).returns(T.attached_class)
          end
          def self.new(
            # If the authorization was partially approved, this field contains the approved
            # amount in the minor unit of the settlement currency.
            partial_amount:
          )
          end

          sig { override.returns({ partial_amount: T.nilable(Integer) }) }
          def to_hash
          end
        end

        # Whether or not the authorization was approved.
        module Decision
          extend Increase::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Increase::RealTimeDecision::CardAuthorization::Decision
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          # Approve the authorization.
          APPROVE =
            T.let(
              :approve,
              Increase::RealTimeDecision::CardAuthorization::Decision::TaggedSymbol
            )

          # Decline the authorization.
          DECLINE =
            T.let(
              :decline,
              Increase::RealTimeDecision::CardAuthorization::Decision::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Increase::RealTimeDecision::CardAuthorization::Decision::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        class Decline < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::RealTimeDecision::CardAuthorization::Decline,
                Increase::Internal::AnyHash
              )
            end

          # The reason the authorization was declined.
          sig do
            returns(
              Increase::RealTimeDecision::CardAuthorization::Decline::Reason::TaggedSymbol
            )
          end
          attr_accessor :reason

          # Present if and only if `decision` is `decline`. Contains information related to
          # the reason the authorization was declined.
          sig do
            params(
              reason:
                Increase::RealTimeDecision::CardAuthorization::Decline::Reason::OrSymbol
            ).returns(T.attached_class)
          end
          def self.new(
            # The reason the authorization was declined.
            reason:
          )
          end

          sig do
            override.returns(
              {
                reason:
                  Increase::RealTimeDecision::CardAuthorization::Decline::Reason::TaggedSymbol
              }
            )
          end
          def to_hash
          end

          # The reason the authorization was declined.
          module Reason
            extend Increase::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Increase::RealTimeDecision::CardAuthorization::Decline::Reason
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            # The cardholder does not have sufficient funds to cover the transaction. The merchant may attempt to process the transaction again.
            INSUFFICIENT_FUNDS =
              T.let(
                :insufficient_funds,
                Increase::RealTimeDecision::CardAuthorization::Decline::Reason::TaggedSymbol
              )

            # This type of transaction is not allowed for this card. This transaction should not be retried.
            TRANSACTION_NEVER_ALLOWED =
              T.let(
                :transaction_never_allowed,
                Increase::RealTimeDecision::CardAuthorization::Decline::Reason::TaggedSymbol
              )

            # The transaction amount exceeds the cardholder's approval limit. The merchant may attempt to process the transaction again.
            EXCEEDS_APPROVAL_LIMIT =
              T.let(
                :exceeds_approval_limit,
                Increase::RealTimeDecision::CardAuthorization::Decline::Reason::TaggedSymbol
              )

            # The card has been temporarily disabled or not yet activated. The merchant may attempt to process the transaction again.
            CARD_TEMPORARILY_DISABLED =
              T.let(
                :card_temporarily_disabled,
                Increase::RealTimeDecision::CardAuthorization::Decline::Reason::TaggedSymbol
              )

            # The transaction is suspected to be fraudulent. The merchant may attempt to process the transaction again.
            SUSPECTED_FRAUD =
              T.let(
                :suspected_fraud,
                Increase::RealTimeDecision::CardAuthorization::Decline::Reason::TaggedSymbol
              )

            # Additional customer authentication is required to complete the transaction, such as 3DS.
            ADDITIONAL_CUSTOMER_AUTHENTICATION_REQUIRED =
              T.let(
                :additional_customer_authentication_required,
                Increase::RealTimeDecision::CardAuthorization::Decline::Reason::TaggedSymbol
              )

            # The transaction was declined for another reason. The merchant may attempt to process the transaction again. This should be used sparingly.
            OTHER =
              T.let(
                :other,
                Increase::RealTimeDecision::CardAuthorization::Decline::Reason::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::RealTimeDecision::CardAuthorization::Decline::Reason::TaggedSymbol
                ]
              )
            end
            def self.values
            end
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
                Increase::RealTimeDecision::CardAuthorization::Direction
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          # A regular card authorization where funds are debited from the cardholder.
          SETTLEMENT =
            T.let(
              :settlement,
              Increase::RealTimeDecision::CardAuthorization::Direction::TaggedSymbol
            )

          # A refund card authorization, sometimes referred to as a credit voucher authorization, where funds are credited to the cardholder.
          REFUND =
            T.let(
              :refund,
              Increase::RealTimeDecision::CardAuthorization::Direction::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Increase::RealTimeDecision::CardAuthorization::Direction::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        class Healthcare < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::RealTimeDecision::CardAuthorization::Healthcare,
                Increase::Internal::AnyHash
              )
            end

          # The merchant's eligibility under the Internal Revenue Service's 90% Rule for
          # Flexible Spending Account (FSA) and Health Savings Account (HSA) eligible
          # products. The eligibility is determined based on the list of merchants
          # maintained by the Special Interest Group for IIAS Standards (SIGIS).
          sig do
            returns(
              Increase::RealTimeDecision::CardAuthorization::Healthcare::MerchantNinetyPercentEligibility::TaggedSymbol
            )
          end
          attr_accessor :merchant_ninety_percent_eligibility

          # The healthcare-related fields for this authorization. Only present for specific
          # programs.
          sig do
            params(
              merchant_ninety_percent_eligibility:
                Increase::RealTimeDecision::CardAuthorization::Healthcare::MerchantNinetyPercentEligibility::OrSymbol
            ).returns(T.attached_class)
          end
          def self.new(
            # The merchant's eligibility under the Internal Revenue Service's 90% Rule for
            # Flexible Spending Account (FSA) and Health Savings Account (HSA) eligible
            # products. The eligibility is determined based on the list of merchants
            # maintained by the Special Interest Group for IIAS Standards (SIGIS).
            merchant_ninety_percent_eligibility:
          )
          end

          sig do
            override.returns(
              {
                merchant_ninety_percent_eligibility:
                  Increase::RealTimeDecision::CardAuthorization::Healthcare::MerchantNinetyPercentEligibility::TaggedSymbol
              }
            )
          end
          def to_hash
          end

          # The merchant's eligibility under the Internal Revenue Service's 90% Rule for
          # Flexible Spending Account (FSA) and Health Savings Account (HSA) eligible
          # products. The eligibility is determined based on the list of merchants
          # maintained by the Special Interest Group for IIAS Standards (SIGIS).
          module MerchantNinetyPercentEligibility
            extend Increase::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Increase::RealTimeDecision::CardAuthorization::Healthcare::MerchantNinetyPercentEligibility
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            # The merchant is eligible for treatment under the 90% rule.
            ELIGIBLE =
              T.let(
                :eligible,
                Increase::RealTimeDecision::CardAuthorization::Healthcare::MerchantNinetyPercentEligibility::TaggedSymbol
              )

            # The merchant is not eligible for treatment under the 90% rule.
            NOT_ELIGIBLE =
              T.let(
                :not_eligible,
                Increase::RealTimeDecision::CardAuthorization::Healthcare::MerchantNinetyPercentEligibility::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::RealTimeDecision::CardAuthorization::Healthcare::MerchantNinetyPercentEligibility::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class NetworkDetails < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::RealTimeDecision::CardAuthorization::NetworkDetails,
                Increase::Internal::AnyHash
              )
            end

          # The payment network used to process this card authorization.
          sig do
            returns(
              Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Category::TaggedSymbol
            )
          end
          attr_accessor :category

          # Fields specific to the `pulse` network.
          sig do
            returns(
              T.nilable(
                Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Pulse
              )
            )
          end
          attr_reader :pulse

          sig do
            params(
              pulse:
                T.nilable(
                  Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Pulse::OrHash
                )
            ).void
          end
          attr_writer :pulse

          # Fields specific to the `visa` network.
          sig do
            returns(
              T.nilable(
                Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa
              )
            )
          end
          attr_reader :visa

          sig do
            params(
              visa:
                T.nilable(
                  Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::OrHash
                )
            ).void
          end
          attr_writer :visa

          # Fields specific to the `network`.
          sig do
            params(
              category:
                Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Category::OrSymbol,
              pulse:
                T.nilable(
                  Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Pulse::OrHash
                ),
              visa:
                T.nilable(
                  Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::OrHash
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
                  Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Category::TaggedSymbol,
                pulse:
                  T.nilable(
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Pulse
                  ),
                visa:
                  T.nilable(
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa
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
                  Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Category
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            # Visa
            VISA =
              T.let(
                :visa,
                Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Category::TaggedSymbol
              )

            # Pulse
            PULSE =
              T.let(
                :pulse,
                Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Category::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Category::TaggedSymbol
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
                  Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Pulse,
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
                  Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa,
                  Increase::Internal::AnyHash
                )
              end

            # For electronic commerce transactions, this identifies the level of security used
            # in obtaining the customer's payment credential. For mail or telephone order
            # transactions, identifies the type of mail or telephone order.
            sig do
              returns(
                T.nilable(
                  Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::ElectronicCommerceIndicator::TaggedSymbol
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
                  Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet
                )
              )
            end
            attr_reader :fleet

            sig do
              params(
                fleet:
                  T.nilable(
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::OrHash
                  )
              ).void
            end
            attr_writer :fleet

            # The method used to enter the cardholder's primary account number and card
            # expiration date.
            sig do
              returns(
                T.nilable(
                  Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::PointOfServiceEntryMode::TaggedSymbol
                )
              )
            end
            attr_accessor :point_of_service_entry_mode

            # Only present when `actioner: network`. Describes why a card authorization was
            # approved or declined by Visa through stand-in processing.
            sig do
              returns(
                T.nilable(
                  Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::StandInProcessingReason::TaggedSymbol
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
                  Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::TerminalEntryCapability::TaggedSymbol
                )
              )
            end
            attr_accessor :terminal_entry_capability

            # Fields specific to the `visa` network.
            sig do
              params(
                electronic_commerce_indicator:
                  T.nilable(
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::ElectronicCommerceIndicator::OrSymbol
                  ),
                fleet:
                  T.nilable(
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::OrHash
                  ),
                point_of_service_entry_mode:
                  T.nilable(
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::PointOfServiceEntryMode::OrSymbol
                  ),
                stand_in_processing_reason:
                  T.nilable(
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::StandInProcessingReason::OrSymbol
                  ),
                terminal_entry_capability:
                  T.nilable(
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::TerminalEntryCapability::OrSymbol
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
                      Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::ElectronicCommerceIndicator::TaggedSymbol
                    ),
                  fleet:
                    T.nilable(
                      Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet
                    ),
                  point_of_service_entry_mode:
                    T.nilable(
                      Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::PointOfServiceEntryMode::TaggedSymbol
                    ),
                  stand_in_processing_reason:
                    T.nilable(
                      Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::StandInProcessingReason::TaggedSymbol
                    ),
                  terminal_entry_capability:
                    T.nilable(
                      Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::TerminalEntryCapability::TaggedSymbol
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
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::ElectronicCommerceIndicator
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              # Single transaction of a mail/phone order: Use to indicate that the transaction is a mail/phone order purchase, not a recurring transaction or installment payment. For domestic transactions in the US region, this value may also indicate one bill payment transaction in the card-present or card-absent environments.
              MAIL_PHONE_ORDER =
                T.let(
                  :mail_phone_order,
                  Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::ElectronicCommerceIndicator::TaggedSymbol
                )

              # Recurring transaction: Payment indicator used to indicate a recurring transaction that originates from an acquirer in the US region.
              RECURRING =
                T.let(
                  :recurring,
                  Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::ElectronicCommerceIndicator::TaggedSymbol
                )

              # Installment payment: Payment indicator used to indicate one purchase of goods or services that is billed to the account in multiple charges over a period of time agreed upon by the cardholder and merchant from transactions that originate from an acquirer in the US region.
              INSTALLMENT =
                T.let(
                  :installment,
                  Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::ElectronicCommerceIndicator::TaggedSymbol
                )

              # Unknown classification: other mail order: Use to indicate that the type of mail/telephone order is unknown.
              UNKNOWN_MAIL_PHONE_ORDER =
                T.let(
                  :unknown_mail_phone_order,
                  Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::ElectronicCommerceIndicator::TaggedSymbol
                )

              # Secure electronic commerce transaction: Use to indicate that the electronic commerce transaction has been authenticated using e.g., 3-D Secure
              SECURE_ELECTRONIC_COMMERCE =
                T.let(
                  :secure_electronic_commerce,
                  Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::ElectronicCommerceIndicator::TaggedSymbol
                )

              # Non-authenticated security transaction at a 3-D Secure-capable merchant, and merchant attempted to authenticate the cardholder using 3-D Secure: Use to identify an electronic commerce transaction where the merchant attempted to authenticate the cardholder using 3-D Secure, but was unable to complete the authentication because the issuer or cardholder does not participate in the 3-D Secure program.
              NON_AUTHENTICATED_SECURITY_TRANSACTION_AT_3DS_CAPABLE_MERCHANT =
                T.let(
                  :non_authenticated_security_transaction_at_3ds_capable_merchant,
                  Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::ElectronicCommerceIndicator::TaggedSymbol
                )

              # Non-authenticated security transaction: Use to identify an electronic commerce transaction that uses data encryption for security however, cardholder authentication is not performed using 3-D Secure.
              NON_AUTHENTICATED_SECURITY_TRANSACTION =
                T.let(
                  :non_authenticated_security_transaction,
                  Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::ElectronicCommerceIndicator::TaggedSymbol
                )

              # Non-secure transaction: Use to identify an electronic commerce transaction that has no data protection.
              NON_SECURE_TRANSACTION =
                T.let(
                  :non_secure_transaction,
                  Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::ElectronicCommerceIndicator::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::ElectronicCommerceIndicator::TaggedSymbol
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
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet,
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
                      Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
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
                        Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::OrSymbol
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
                          Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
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
                      Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                # Motor oil
                MOTOR_OIL =
                  T.let(
                    :motor_oil,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Oil change
                OIL_CHANGE =
                  T.let(
                    :oil_change,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Engine service
                ENGINE_SERVICE =
                  T.let(
                    :engine_service,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Transmission service
                TRANSMISSION_SERVICE =
                  T.let(
                    :transmission_service,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Brake service
                BRAKE_SERVICE =
                  T.let(
                    :brake_service,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Repairs
                REPAIRS =
                  T.let(
                    :repairs,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Tires, batteries, and accessories
                TIRES_BATTERIES_AND_ACCESSORIES =
                  T.let(
                    :tires_batteries_and_accessories,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Tires
                TIRES =
                  T.let(
                    :tires,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Batteries
                BATTERIES =
                  T.let(
                    :batteries,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Vehicle accessories
                VEHICLE_ACCESSORIES =
                  T.let(
                    :vehicle_accessories,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Vehicle glass
                VEHICLE_GLASS =
                  T.let(
                    :vehicle_glass,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Car wash
                CAR_WASH =
                  T.let(
                    :car_wash,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # De-icing
                DE_ICING =
                  T.let(
                    :de_icing,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Auxiliary power unit or aircraft jump seat
                AUXILIARY_POWER_UNIT_OR_AIRCRAFT_JUMP_SEAT =
                  T.let(
                    :auxiliary_power_unit_or_aircraft_jump_seat,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Hangar fee
                HANGAR_FEE =
                  T.let(
                    :hangar_fee,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Landing fee
                LANDING_FEE =
                  T.let(
                    :landing_fee,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Ramp fees
                RAMP_FEES =
                  T.let(
                    :ramp_fees,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Call out fee
                CALL_OUT_FEE =
                  T.let(
                    :call_out_fee,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Aircraft rental
                AIRCRAFT_RENTAL =
                  T.let(
                    :aircraft_rental,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Instruction fee
                INSTRUCTION_FEE =
                  T.let(
                    :instruction_fee,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Miscellaneous aviation products and services
                MISCELLANEOUS_AVIATION_PRODUCTS_SERVICES =
                  T.let(
                    :miscellaneous_aviation_products_services,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Flight planning fees
                FLIGHT_PLANNING_FEES =
                  T.let(
                    :flight_planning_fees,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Weather fees
                WEATHER_FEES =
                  T.let(
                    :weather_fees,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Charter fee
                CHARTER_FEE =
                  T.let(
                    :charter_fee,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Aircraft ground hauling
                AIRCRAFT_GROUND_HAULING =
                  T.let(
                    :aircraft_ground_hauling,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Communication fee
                COMMUNICATION_FEE =
                  T.let(
                    :communication_fee,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Aircraft cleaning
                AIRCRAFT_CLEANING =
                  T.let(
                    :aircraft_cleaning,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Cargo handling
                CARGO_HANDLING =
                  T.let(
                    :cargo_handling,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Aircraft accessories
                AIRCRAFT_ACCESSORIES =
                  T.let(
                    :aircraft_accessories,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Avionics
                AVIONICS =
                  T.let(
                    :avionics,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Aircraft maintenance
                AIRCRAFT_MAINTENANCE =
                  T.let(
                    :aircraft_maintenance,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Aircraft fuel additive
                AIRCRAFT_FUEL_ADDITIVE =
                  T.let(
                    :aircraft_fuel_additive,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Catering
                CATERING =
                  T.let(
                    :catering,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General health and beauty care
                GENERAL_HEALTH_BEAUTY_CARE =
                  T.let(
                    :general_health_beauty_care,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General grocery
                GENERAL_GROCERY =
                  T.let(
                    :general_grocery,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Soda
                SODA =
                  T.let(
                    :soda,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Alcoholic beer
                BEER_ALCOHOLIC =
                  T.let(
                    :beer_alcoholic,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General dairy
                GENERAL_DAIRY =
                  T.let(
                    :general_dairy,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Miscellaneous
                MISCELLANEOUS =
                  T.let(
                    :miscellaneous,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Sales tax
                SALES_TAX =
                  T.let(
                    :sales_tax,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Storage
                STORAGE =
                  T.let(
                    :storage,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Aircraft ground power unit
                AIRCRAFT_GROUND_POWER_UNIT =
                  T.let(
                    :aircraft_ground_power_unit,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Aircraft labor
                AIRCRAFT_LABOR =
                  T.let(
                    :aircraft_labor,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Aircraft work order
                AIRCRAFT_WORK_ORDER =
                  T.let(
                    :aircraft_work_order,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Aircraft service
                AIRCRAFT_SERVICE =
                  T.let(
                    :aircraft_service,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Transportation
                TRANSPORTATION =
                  T.let(
                    :transportation,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Flight plans and weather brief
                FLIGHT_PLANS_WEATHER_BRIEF =
                  T.let(
                    :flight_plans_weather_brief,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Pilot supplies
                PILOT_SUPPLIES =
                  T.let(
                    :pilot_supplies,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Aircraft parking fees
                AIRCRAFT_PARKING_FEES =
                  T.let(
                    :aircraft_parking_fees,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Aircraft tie down fees
                AIRCRAFT_TIE_DOWN_FEES =
                  T.let(
                    :aircraft_tie_down_fees,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Aircraft sanitation fees
                AIRCRAFT_SANITATION_FEES =
                  T.let(
                    :aircraft_sanitation_fees,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Aircraft parts
                AIRCRAFT_PARTS =
                  T.let(
                    :aircraft_parts,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Oxygen
                OXYGEN =
                  T.let(
                    :oxygen,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # De-fuel
                DE_FUEL =
                  T.let(
                    :de_fuel,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Re-service
                RE_SERVICE =
                  T.let(
                    :re_service,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Static dissipater additive
                STATIC_DISSIPATER_ADDITIVE =
                  T.let(
                    :static_dissipater_additive,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Corrosion inhibitor
                CORROSION_INHIBITOR =
                  T.let(
                    :corrosion_inhibitor,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Airport fees
                AIRPORT_FEES =
                  T.let(
                    :airport_fees,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Overtime fees
                OVERTIME_FEES =
                  T.let(
                    :overtime_fees,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # IT bladder
                IT_BLADDER =
                  T.let(
                    :it_bladder,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Ground equipment service fees
                GROUND_EQUIPMENT_SERVICE_FEES =
                  T.let(
                    :ground_equipment_service_fees,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Secure fees
                SECURE_FEES =
                  T.let(
                    :secure_fees,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Flow fee
                FLOW_FEE =
                  T.let(
                    :flow_fee,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General automotive merchandise
                GENERAL_AUTOMOTIVE_MERCHANDISE =
                  T.let(
                    :general_automotive_merchandise,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Oil filter
                OIL_FILTER =
                  T.let(
                    :oil_filter,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Work order
                WORK_ORDER =
                  T.let(
                    :work_order,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Antifreeze
                ANTI_FREEZE =
                  T.let(
                    :anti_freeze,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Washer fluid
                WASHER_FLUID =
                  T.let(
                    :washer_fluid,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Brake fluid
                BRAKE_FLUID =
                  T.let(
                    :brake_fluid,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Federal excise tax on tires
                FEDERAL_EXCISE_TAX_TIRES =
                  T.let(
                    :federal_excise_tax_tires,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Tire rotation
                TIRE_ROTATION =
                  T.let(
                    :tire_rotation,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Lube
                LUBE =
                  T.let(
                    :lube,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Inspection
                INSPECTION =
                  T.let(
                    :inspection,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Labor
                LABOR =
                  T.let(
                    :labor,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Towing
                TOWING =
                  T.let(
                    :towing,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Road service
                ROAD_SERVICE =
                  T.let(
                    :road_service,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Vehicle parts
                VEHICLE_PARTS =
                  T.let(
                    :vehicle_parts,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Preventative maintenance
                PREVENTATIVE_MAINTENANCE =
                  T.let(
                    :preventative_maintenance,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Air conditioning service
                AIR_CONDITIONING_SERVICE =
                  T.let(
                    :air_conditioning_service,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Exhaust service
                EXHAUST_SERVICE =
                  T.let(
                    :exhaust_service,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Body work
                BODY_WORK =
                  T.let(
                    :body_work,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Synthetic oil
                SYNTHETIC_OIL =
                  T.let(
                    :synthetic_oil,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Lamps
                LAMPS =
                  T.let(
                    :lamps,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Wipers
                WIPERS =
                  T.let(
                    :wipers,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Hoses
                HOSES =
                  T.let(
                    :hoses,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Tire-related services, such as wheel balancing and valve stems
                TIRE_RELATED_WHEEL_BALANCE_VALVE_STEM =
                  T.let(
                    :tire_related_wheel_balance_valve_stem,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Service package
                SERVICE_PACKAGE =
                  T.let(
                    :service_package,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Vehicle parking
                VEHICLE_PARKING =
                  T.let(
                    :vehicle_parking,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Truck tank cleaning
                TRUCK_TANK_CLEANING =
                  T.let(
                    :truck_tank_cleaning,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Other lubricants
                OTHER_LUBRICANTS =
                  T.let(
                    :other_lubricants,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Injected vehicle fuel additives or treatment
                VEHICLE_FUEL_ADDITIVES_TREATMENT_INJECTED =
                  T.let(
                    :vehicle_fuel_additives_treatment_injected,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Vehicle rental
                VEHICLE_RENTAL =
                  T.let(
                    :vehicle_rental,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Air filter
                AIR_FILTER =
                  T.let(
                    :air_filter,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Vehicle preparation
                VEHICLE_PREPARATION =
                  T.let(
                    :vehicle_preparation,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Fuel system
                FUEL_SYSTEM =
                  T.let(
                    :fuel_system,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Miscellaneous vehicle products and services
                MISCELLANEOUS_VEHICLE_PRODUCTS_SERVICES =
                  T.let(
                    :miscellaneous_vehicle_products_services,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General dispensed beverage
                GENERAL_DISPENSED_BEVERAGE =
                  T.let(
                    :general_dispensed_beverage,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Hot dispensed beverages
                HOT_DISPENSED_BEVERAGES =
                  T.let(
                    :hot_dispensed_beverages,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Cold dispensed beverages
                COLD_DISPENSED_BEVERAGES =
                  T.let(
                    :cold_dispensed_beverages,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Frozen dispensed beverages
                FROZEN_DISPENSED_BEVERAGES =
                  T.let(
                    :frozen_dispensed_beverages,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Other dispensed beverages
                OTHER_DISPENSED_BEVERAGES =
                  T.let(
                    :other_dispensed_beverages,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General snacks
                GENERAL_SNACKS =
                  T.let(
                    :general_snacks,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Salty snacks
                SALTY_SNACKS =
                  T.let(
                    :salty_snacks,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Alternative snacks
                ALTERNATIVE_SNACKS =
                  T.let(
                    :alternative_snacks,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Packaged sweet snacks
                SWEET_SNACKS_PACKAGED =
                  T.let(
                    :sweet_snacks_packaged,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General candy
                GENERAL_CANDY =
                  T.let(
                    :general_candy,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Fluid milk products
                FLUID_MILK_PRODUCTS =
                  T.let(
                    :fluid_milk_products,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Packaged ice cream and novelties
                PACKAGED_ICE_CREAM_NOVELTIES =
                  T.let(
                    :packaged_ice_cream_novelties,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Other dairy
                OTHER_DAIRY =
                  T.let(
                    :other_dairy,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Edible groceries
                GROCERIES_EDIBLE =
                  T.let(
                    :groceries_edible,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Non-edible groceries
                GROCERIES_NON_EDIBLE =
                  T.let(
                    :groceries_non_edible,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Perishable groceries
                GROCERIES_PERISHABLE =
                  T.let(
                    :groceries_perishable,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Packaged bread
                BREAD_PACKAGED =
                  T.let(
                    :bread_packaged,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Frozen foods
                FROZEN_FOODS =
                  T.let(
                    :frozen_foods,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General alcohol
                GENERAL_ALCOHOL =
                  T.let(
                    :general_alcohol,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Non-alcoholic beer
                BEER_NON_ALCOHOLIC =
                  T.let(
                    :beer_non_alcoholic,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Wine
                WINE =
                  T.let(
                    :wine,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Liquor
                LIQUOR =
                  T.let(
                    :liquor,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General deli
                GENERAL_DELI =
                  T.let(
                    :general_deli,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Packaged sandwiches and deli products
                PACKAGED_SANDWICHES_DELI_PRODUCTS =
                  T.let(
                    :packaged_sandwiches_deli_products,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Prepared foods
                PREPARED_FOODS =
                  T.let(
                    :prepared_foods,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Deli items
                DELI_ITEMS =
                  T.let(
                    :deli_items,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General food service
                GENERAL_FOODSERVICE =
                  T.let(
                    :general_foodservice,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General lottery
                GENERAL_LOTTERY =
                  T.let(
                    :general_lottery,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Instant lottery
                LOTTERY_INSTANT =
                  T.let(
                    :lottery_instant,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Online lottery
                LOTTERY_ONLINE =
                  T.let(
                    :lottery_online,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Other lottery
                LOTTERY_OTHER =
                  T.let(
                    :lottery_other,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General money order
                GENERAL_MONEY_ORDER =
                  T.let(
                    :general_money_order,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Vendor payment money order
                MONEY_ORDER_VENDOR_PAYMENT =
                  T.let(
                    :money_order_vendor_payment,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Payroll check money order
                MONEY_ORDER_PAYROLL_CHECK =
                  T.let(
                    :money_order_payroll_check,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Gift certificate money order
                MONEY_ORDER_GIFT_CERTIFICATE =
                  T.let(
                    :money_order_gift_certificate,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Refund check money order
                MONEY_ORDER_REFUND_CHECK =
                  T.let(
                    :money_order_refund_check,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Official check money order
                MONEY_ORDER_OFFICIAL_CHECK =
                  T.let(
                    :money_order_official_check,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Rebate check money order
                MONEY_ORDER_REBATE_CHECK =
                  T.let(
                    :money_order_rebate_check,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Dividend check money order
                MONEY_ORDER_DIVIDEND_CHECK =
                  T.let(
                    :money_order_dividend_check,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Utility check money order
                MONEY_ORDER_UTILITY_CHECK =
                  T.let(
                    :money_order_utility_check,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General store service
                GENERAL_STORE_SERVICE =
                  T.let(
                    :general_store_service,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Home delivery
                HOME_DELIVERY =
                  T.let(
                    :home_delivery,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Prepaid card purchase
                PREPAID_CARDS_PURCHASE =
                  T.let(
                    :prepaid_cards_purchase,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Prepaid card activation or recharge
                PREPAID_CARDS_ACTIVATION_RECHARGE =
                  T.let(
                    :prepaid_cards_activation_recharge,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Membership or loyalty
                MEMBERSHIP_LOYALTY =
                  T.let(
                    :membership_loyalty,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General publications
                GENERAL_PUBLICATIONS =
                  T.let(
                    :general_publications,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # PIN activation of a prepaid card
                PIN_ACTIVATE_PREPAID_CARD =
                  T.let(
                    :pin_activate_prepaid_card,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # PIN return of a prepaid card
                PIN_RETURN_PREPAID_CARD =
                  T.let(
                    :pin_return_prepaid_card,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Enable device or handset unlock
                ENABLE_DEVICE_HANDSET_UNLOCK =
                  T.let(
                    :enable_device_handset_unlock,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Disable device or handset lock
                DISABLE_DEVICE_HANDSET_LOCK =
                  T.let(
                    :disable_device_handset_lock,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Third-party prepaid card activation
                THIRD_PARTY_PREPAID_CARD_ACTIVATE =
                  T.let(
                    :third_party_prepaid_card_activate,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Third-party prepaid card reload
                THIRD_PARTY_PREPAID_CARD_RELOAD =
                  T.let(
                    :third_party_prepaid_card_reload,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Financial prepaid card activation
                FINANCIAL_PREPAID_CARD_ACTIVATE =
                  T.let(
                    :financial_prepaid_card_activate,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Financial prepaid card reload
                FINANCIAL_PREPAID_CARD_RELOAD =
                  T.let(
                    :financial_prepaid_card_reload,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Proprietary prepaid card activation
                PROPRIETARY_PREPAID_CARD_ACTIVATE =
                  T.let(
                    :proprietary_prepaid_card_activate,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Proprietary prepaid card reload
                PROPRIETARY_PREPAID_CARD_RELOAD =
                  T.let(
                    :proprietary_prepaid_card_reload,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General purpose card activation
                GENERAL_PURPOSE_ACTIVATE =
                  T.let(
                    :general_purpose_activate,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General purpose card reload
                GENERAL_PURPOSE_RELOAD =
                  T.let(
                    :general_purpose_reload,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Real-time recharge
                REAL_TIME_RECHARGE =
                  T.let(
                    :real_time_recharge,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Wireless real-time recharge
                WIRELESS_REAL_TIME_RECHARGE =
                  T.let(
                    :wireless_real_time_recharge,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Single payee bill pay
                SINGLE_PAYEE_BILL_PAY =
                  T.let(
                    :single_payee_bill_pay,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Multiple payee bill pay
                MULTIPLE_PAYEE_BILL_PAY =
                  T.let(
                    :multiple_payee_bill_pay,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Packaged diesel exhaust fluid
                PACKAGED_DIESEL_EXHAUST_FLUID =
                  T.let(
                    :packaged_diesel_exhaust_fluid,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Packaged B99 biodiesel
                PACKAGED_B99 =
                  T.let(
                    :packaged_b99,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Packaged B100 biodiesel
                PACKAGED_B100 =
                  T.let(
                    :packaged_b100,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Packaged additive
                PACKAGED_ADDITIVE =
                  T.let(
                    :packaged_additive,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Packaged kerosene
                PACKAGED_KEROSENE =
                  T.let(
                    :packaged_kerosene,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Packaged propane
                PACKAGED_PROPANE =
                  T.let(
                    :packaged_propane,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Miscellaneous packaged fuels
                MISCELLANEOUS_PACKAGED_FUELS =
                  T.let(
                    :miscellaneous_packaged_fuels,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Marine service
                MARINE_SERVICE =
                  T.let(
                    :marine_service,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Marine labor
                MARINE_LABOR =
                  T.let(
                    :marine_labor,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Marine work order
                MARINE_WORK_ORDER =
                  T.let(
                    :marine_work_order,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Launch fee
                LAUNCH_FEE =
                  T.let(
                    :launch_fee,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Slip rental
                SLIP_RENTAL =
                  T.let(
                    :slip_rental,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Miscellaneous marine products and services
                MISCELLANEOUS_MARINE_PRODUCTS_SERVICES =
                  T.let(
                    :miscellaneous_marine_products_services,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Scales
                SCALES =
                  T.let(
                    :scales,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Shower
                SHOWER =
                  T.let(
                    :shower,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Tire repair
                TIRE_REPAIR =
                  T.let(
                    :tire_repair,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Lodging
                LODGING =
                  T.let(
                    :lodging,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Wash out
                WASH_OUT =
                  T.let(
                    :wash_out,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Trailer wash
                TRAILER_WASH =
                  T.let(
                    :trailer_wash,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Recreational vehicle dump fee
                RECREATIONAL_VEHICLE_DUMP_FEE =
                  T.let(
                    :recreational_vehicle_dump_fee,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Electric vehicle charging fee
                ELECTRIC_VEHICLE_CHARGING_FEE =
                  T.let(
                    :electric_vehicle_charging_fee,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Electric vehicle battery exchanges
                ELECTRIC_VEHICLE_BATTERY_EXCHANGES =
                  T.let(
                    :electric_vehicle_battery_exchanges,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Toll payments
                TOLL_PAYMENTS =
                  T.let(
                    :toll_payments,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Self service car wash
                SELF_SERVICE_CAR_WASH =
                  T.let(
                    :self_service_car_wash,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Car care and detailing
                CAR_CARE_DETAILING =
                  T.let(
                    :car_care_detailing,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Cannabidiol
                CANNABIDIOL =
                  T.let(
                    :cannabidiol,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Discount
                DISCOUNT =
                  T.let(
                    :discount,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Coupon
                COUPON =
                  T.let(
                    :coupon,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Instant lottery pay out
                LOTTERY_PAY_OUT_INSTANT =
                  T.let(
                    :lottery_pay_out_instant,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Online lottery pay out
                LOTTERY_PAY_OUT_ONLINE =
                  T.let(
                    :lottery_pay_out_online,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Other lottery pay out
                LOTTERY_PAY_OUT_OTHER =
                  T.let(
                    :lottery_pay_out_other,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Split tender
                SPLIT_TENDER =
                  T.let(
                    :split_tender,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Tax discount or forgiven tax
                TAX_DISCOUNT_FORGIVEN =
                  T.let(
                    :tax_discount_forgiven,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Local discount
                LOCAL_DISCOUNT =
                  T.let(
                    :local_discount,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Point-of-sale loyalty reserved discount
                POINT_OF_SALE_LOYALTY_RESERVED_DISCOUNT =
                  T.let(
                    :point_of_sale_loyalty_reserved_discount,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Bottle deposit refund
                BOTTLE_DEPOSIT_REFUND =
                  T.let(
                    :bottle_deposit_refund,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Miscellaneous negative administrative item
                MISCELLANEOUS_NEGATIVE_ADMINISTRATIVE =
                  T.let(
                    :miscellaneous_negative_administrative,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Tax
                TAX =
                  T.let(
                    :tax,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Cash back
                CASH_BACK =
                  T.let(
                    :cash_back,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Cash back fee
                CASH_BACK_FEE =
                  T.let(
                    :cash_back_fee,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Fee
                FEE =
                  T.let(
                    :fee,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Miscellaneous aviation tax
                MISCELLANEOUS_AVIATION_TAX =
                  T.let(
                    :miscellaneous_aviation_tax,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Canadian Goods and Services Tax, Harmonized Sales Tax, or value-added tax
                CANADIAN_GOODS_AND_SERVICES_TAX_OR_HARMONIZED_SALES_TAX_OR_VALUE_ADDED_TAX =
                  T.let(
                    :canadian_goods_and_services_tax_or_harmonized_sales_tax_or_value_added_tax,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Canadian Provincial Sales Tax, Quebec Sales Tax, or value-added tax
                CANADIAN_PROVINCIAL_SALES_TAX_OR_QUEBEC_SALES_TAX_OR_VALUE_ADDED_TAX =
                  T.let(
                    :canadian_provincial_sales_tax_or_quebec_sales_tax_or_value_added_tax,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Canadian SWT rate
                SWT_RATE_CANADIAN =
                  T.let(
                    :swt_rate_canadian,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Jet fuel federal excise tax
                JET_FEDERAL_EXCISE_TAX =
                  T.let(
                    :jet_federal_excise_tax,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Aviation gasoline federal excise tax
                AVIATION_GASOLINE_FEDERAL_EXCISE_TAX =
                  T.let(
                    :aviation_gasoline_federal_excise_tax,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Charity
                CHARITY =
                  T.let(
                    :charity,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Gratuity
                GRATUITY =
                  T.let(
                    :gratuity,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Bottle deposit
                BOTTLE_DEPOSIT =
                  T.let(
                    :bottle_deposit,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Miscellaneous administrative item
                MISCELLANEOUS_ADMINISTRATIVE =
                  T.let(
                    :miscellaneous_administrative,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General merchandise
                GENERAL_MERCHANDISE =
                  T.let(
                    :general_merchandise,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General ice
                GENERAL_ICE =
                  T.let(
                    :general_ice,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General tobacco
                GENERAL_TOBACCO =
                  T.let(
                    :general_tobacco,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Cigarettes
                CIGARETTES =
                  T.let(
                    :cigarettes,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Other tobacco
                TOBACCO_OTHER =
                  T.let(
                    :tobacco_other,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General packaged beverage
                GENERAL_PACKAGED_BEVERAGE =
                  T.let(
                    :general_packaged_beverage,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Non-alcoholic packaged beverages
                PACKAGED_BEVERAGES_NON_ALCOHOLIC =
                  T.let(
                    :packaged_beverages_non_alcoholic,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Packaged juice
                PACKAGED_JUICE =
                  T.let(
                    :packaged_juice,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Other packaged beverages
                OTHER_PACKAGED_BEVERAGES =
                  T.let(
                    :other_packaged_beverages,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Unknown
                UNKNOWN =
                  T.let(
                    :unknown,
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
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
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::PointOfServiceEntryMode
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              # Unknown
              UNKNOWN =
                T.let(
                  :unknown,
                  Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::PointOfServiceEntryMode::TaggedSymbol
                )

              # Manual key entry
              MANUAL =
                T.let(
                  :manual,
                  Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::PointOfServiceEntryMode::TaggedSymbol
                )

              # Magnetic stripe read, without card verification value
              MAGNETIC_STRIPE_NO_CVV =
                T.let(
                  :magnetic_stripe_no_cvv,
                  Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::PointOfServiceEntryMode::TaggedSymbol
                )

              # Optical code
              OPTICAL_CODE =
                T.let(
                  :optical_code,
                  Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::PointOfServiceEntryMode::TaggedSymbol
                )

              # Contact chip card
              INTEGRATED_CIRCUIT_CARD =
                T.let(
                  :integrated_circuit_card,
                  Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::PointOfServiceEntryMode::TaggedSymbol
                )

              # Contactless read of chip card
              CONTACTLESS =
                T.let(
                  :contactless,
                  Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::PointOfServiceEntryMode::TaggedSymbol
                )

              # Transaction initiated using a credential that has previously been stored on file
              CREDENTIAL_ON_FILE =
                T.let(
                  :credential_on_file,
                  Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::PointOfServiceEntryMode::TaggedSymbol
                )

              # Magnetic stripe read
              MAGNETIC_STRIPE =
                T.let(
                  :magnetic_stripe,
                  Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::PointOfServiceEntryMode::TaggedSymbol
                )

              # Contactless read of magnetic stripe data
              CONTACTLESS_MAGNETIC_STRIPE =
                T.let(
                  :contactless_magnetic_stripe,
                  Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::PointOfServiceEntryMode::TaggedSymbol
                )

              # Contact chip card, without card verification value
              INTEGRATED_CIRCUIT_CARD_NO_CVV =
                T.let(
                  :integrated_circuit_card_no_cvv,
                  Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::PointOfServiceEntryMode::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::PointOfServiceEntryMode::TaggedSymbol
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
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::StandInProcessingReason
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              # Increase failed to process the authorization in a timely manner.
              ISSUER_ERROR =
                T.let(
                  :issuer_error,
                  Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::StandInProcessingReason::TaggedSymbol
                )

              # The physical card read had an invalid CVV or dCVV.
              INVALID_PHYSICAL_CARD =
                T.let(
                  :invalid_physical_card,
                  Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::StandInProcessingReason::TaggedSymbol
                )

              # The card's authorization request cryptogram was invalid. The cryptogram can be from a physical card or a Digital Wallet Token purchase.
              INVALID_CRYPTOGRAM =
                T.let(
                  :invalid_cryptogram,
                  Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::StandInProcessingReason::TaggedSymbol
                )

              # The 3DS cardholder authentication verification value was invalid.
              INVALID_CARDHOLDER_AUTHENTICATION_VERIFICATION_VALUE =
                T.let(
                  :invalid_cardholder_authentication_verification_value,
                  Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::StandInProcessingReason::TaggedSymbol
                )

              # An internal Visa error occurred. Visa uses this reason code for certain expected occurrences as well, such as Application Transaction Counter (ATC) replays.
              INTERNAL_VISA_ERROR =
                T.let(
                  :internal_visa_error,
                  Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::StandInProcessingReason::TaggedSymbol
                )

              # The merchant has enabled Visa's Transaction Advisory Service and requires further authentication to perform the transaction. In practice this is often utilized at fuel pumps to tell the cardholder to see the cashier.
              MERCHANT_TRANSACTION_ADVISORY_SERVICE_AUTHENTICATION_REQUIRED =
                T.let(
                  :merchant_transaction_advisory_service_authentication_required,
                  Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::StandInProcessingReason::TaggedSymbol
                )

              # The transaction was blocked by Visa's Payment Fraud Disruption service due to fraudulent Acquirer behavior, such as card testing.
              PAYMENT_FRAUD_DISRUPTION_ACQUIRER_BLOCK =
                T.let(
                  :payment_fraud_disruption_acquirer_block,
                  Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::StandInProcessingReason::TaggedSymbol
                )

              # An unspecific reason for stand-in processing.
              OTHER =
                T.let(
                  :other,
                  Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::StandInProcessingReason::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::StandInProcessingReason::TaggedSymbol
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
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::TerminalEntryCapability
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              # Unknown
              UNKNOWN =
                T.let(
                  :unknown,
                  Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::TerminalEntryCapability::TaggedSymbol
                )

              # No terminal was used for this transaction.
              TERMINAL_NOT_USED =
                T.let(
                  :terminal_not_used,
                  Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::TerminalEntryCapability::TaggedSymbol
                )

              # The terminal can only read magnetic stripes and does not have chip or contactless reading capability.
              MAGNETIC_STRIPE =
                T.let(
                  :magnetic_stripe,
                  Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::TerminalEntryCapability::TaggedSymbol
                )

              # The terminal can only read barcodes.
              BARCODE =
                T.let(
                  :barcode,
                  Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::TerminalEntryCapability::TaggedSymbol
                )

              # The terminal can only read cards via Optical Character Recognition.
              OPTICAL_CHARACTER_RECOGNITION =
                T.let(
                  :optical_character_recognition,
                  Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::TerminalEntryCapability::TaggedSymbol
                )

              # The terminal supports contact chip cards and can also read the magnetic stripe. If contact chip is supported, this value is used regardless of whether contactless is also supported.
              CHIP_OR_CONTACTLESS =
                T.let(
                  :chip_or_contactless,
                  Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::TerminalEntryCapability::TaggedSymbol
                )

              # The terminal supports contactless reads but does not support contact chip. Only used when the terminal lacks contact chip capability.
              CONTACTLESS_ONLY =
                T.let(
                  :contactless_only,
                  Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::TerminalEntryCapability::TaggedSymbol
                )

              # The terminal has no card reading capability.
              NO_CAPABILITY =
                T.let(
                  :no_capability,
                  Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::TerminalEntryCapability::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::TerminalEntryCapability::TaggedSymbol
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
                Increase::RealTimeDecision::CardAuthorization::NetworkIdentifiers,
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

        # Whether or not the authorization supports partial approvals.
        module PartialApprovalCapability
          extend Increase::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Increase::RealTimeDecision::CardAuthorization::PartialApprovalCapability
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          # This transaction supports partial approvals.
          SUPPORTED =
            T.let(
              :supported,
              Increase::RealTimeDecision::CardAuthorization::PartialApprovalCapability::TaggedSymbol
            )

          # This transaction does not support partial approvals.
          NOT_SUPPORTED =
            T.let(
              :not_supported,
              Increase::RealTimeDecision::CardAuthorization::PartialApprovalCapability::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Increase::RealTimeDecision::CardAuthorization::PartialApprovalCapability::TaggedSymbol
              ]
            )
          end
          def self.values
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
                Increase::RealTimeDecision::CardAuthorization::ProcessingCategory
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          # Account funding transactions are transactions used to e.g., fund an account or transfer funds between accounts.
          ACCOUNT_FUNDING =
            T.let(
              :account_funding,
              Increase::RealTimeDecision::CardAuthorization::ProcessingCategory::TaggedSymbol
            )

          # Automatic fuel dispenser authorizations occur when a card is used at a gas pump, prior to the actual transaction amount being known. They are followed by an advice message that updates the amount of the pending transaction.
          AUTOMATIC_FUEL_DISPENSER =
            T.let(
              :automatic_fuel_dispenser,
              Increase::RealTimeDecision::CardAuthorization::ProcessingCategory::TaggedSymbol
            )

          # A transaction used to pay a bill.
          BILL_PAYMENT =
            T.let(
              :bill_payment,
              Increase::RealTimeDecision::CardAuthorization::ProcessingCategory::TaggedSymbol
            )

          # Original credit transactions are used to send money to a cardholder.
          ORIGINAL_CREDIT =
            T.let(
              :original_credit,
              Increase::RealTimeDecision::CardAuthorization::ProcessingCategory::TaggedSymbol
            )

          # A regular purchase.
          PURCHASE =
            T.let(
              :purchase,
              Increase::RealTimeDecision::CardAuthorization::ProcessingCategory::TaggedSymbol
            )

          # Quasi-cash transactions represent purchases of items which may be convertible to cash.
          QUASI_CASH =
            T.let(
              :quasi_cash,
              Increase::RealTimeDecision::CardAuthorization::ProcessingCategory::TaggedSymbol
            )

          # A refund card authorization, sometimes referred to as a credit voucher authorization, where funds are credited to the cardholder.
          REFUND =
            T.let(
              :refund,
              Increase::RealTimeDecision::CardAuthorization::ProcessingCategory::TaggedSymbol
            )

          # Cash disbursement transactions are used to withdraw cash from an ATM or a point of sale.
          CASH_DISBURSEMENT =
            T.let(
              :cash_disbursement,
              Increase::RealTimeDecision::CardAuthorization::ProcessingCategory::TaggedSymbol
            )

          # Cash deposit transactions are used to deposit cash at an ATM or a point of sale.
          CASH_DEPOSIT =
            T.let(
              :cash_deposit,
              Increase::RealTimeDecision::CardAuthorization::ProcessingCategory::TaggedSymbol
            )

          # A balance inquiry transaction is used to check the balance of an account associated with a card.
          BALANCE_INQUIRY =
            T.let(
              :balance_inquiry,
              Increase::RealTimeDecision::CardAuthorization::ProcessingCategory::TaggedSymbol
            )

          # The processing category is unknown.
          UNKNOWN =
            T.let(
              :unknown,
              Increase::RealTimeDecision::CardAuthorization::ProcessingCategory::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Increase::RealTimeDecision::CardAuthorization::ProcessingCategory::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        class RequestDetails < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::RealTimeDecision::CardAuthorization::RequestDetails,
                Increase::Internal::AnyHash
              )
            end

          # The type of this request (e.g., an initial authorization or an incremental
          # authorization).
          sig do
            returns(
              Increase::RealTimeDecision::CardAuthorization::RequestDetails::Category::TaggedSymbol
            )
          end
          attr_accessor :category

          # Fields specific to the category `incremental_authorization`.
          sig do
            returns(
              T.nilable(
                Increase::RealTimeDecision::CardAuthorization::RequestDetails::IncrementalAuthorization
              )
            )
          end
          attr_reader :incremental_authorization

          sig do
            params(
              incremental_authorization:
                T.nilable(
                  Increase::RealTimeDecision::CardAuthorization::RequestDetails::IncrementalAuthorization::OrHash
                )
            ).void
          end
          attr_writer :incremental_authorization

          # Fields specific to the category `initial_authorization`.
          sig do
            returns(
              T.nilable(
                Increase::RealTimeDecision::CardAuthorization::RequestDetails::InitialAuthorization
              )
            )
          end
          attr_reader :initial_authorization

          sig do
            params(
              initial_authorization:
                T.nilable(
                  Increase::RealTimeDecision::CardAuthorization::RequestDetails::InitialAuthorization::OrHash
                )
            ).void
          end
          attr_writer :initial_authorization

          # Fields specific to the type of request, such as an incremental authorization.
          sig do
            params(
              category:
                Increase::RealTimeDecision::CardAuthorization::RequestDetails::Category::OrSymbol,
              incremental_authorization:
                T.nilable(
                  Increase::RealTimeDecision::CardAuthorization::RequestDetails::IncrementalAuthorization::OrHash
                ),
              initial_authorization:
                T.nilable(
                  Increase::RealTimeDecision::CardAuthorization::RequestDetails::InitialAuthorization::OrHash
                )
            ).returns(T.attached_class)
          end
          def self.new(
            # The type of this request (e.g., an initial authorization or an incremental
            # authorization).
            category:,
            # Fields specific to the category `incremental_authorization`.
            incremental_authorization:,
            # Fields specific to the category `initial_authorization`.
            initial_authorization:
          )
          end

          sig do
            override.returns(
              {
                category:
                  Increase::RealTimeDecision::CardAuthorization::RequestDetails::Category::TaggedSymbol,
                incremental_authorization:
                  T.nilable(
                    Increase::RealTimeDecision::CardAuthorization::RequestDetails::IncrementalAuthorization
                  ),
                initial_authorization:
                  T.nilable(
                    Increase::RealTimeDecision::CardAuthorization::RequestDetails::InitialAuthorization
                  )
              }
            )
          end
          def to_hash
          end

          # The type of this request (e.g., an initial authorization or an incremental
          # authorization).
          module Category
            extend Increase::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Increase::RealTimeDecision::CardAuthorization::RequestDetails::Category
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            # A regular, standalone authorization.
            INITIAL_AUTHORIZATION =
              T.let(
                :initial_authorization,
                Increase::RealTimeDecision::CardAuthorization::RequestDetails::Category::TaggedSymbol
              )

            # An incremental request to increase the amount of an existing authorization.
            INCREMENTAL_AUTHORIZATION =
              T.let(
                :incremental_authorization,
                Increase::RealTimeDecision::CardAuthorization::RequestDetails::Category::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::RealTimeDecision::CardAuthorization::RequestDetails::Category::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          class IncrementalAuthorization < Increase::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Increase::RealTimeDecision::CardAuthorization::RequestDetails::IncrementalAuthorization,
                  Increase::Internal::AnyHash
                )
              end

            # The card payment for this authorization and increment.
            sig { returns(String) }
            attr_accessor :card_payment_id

            # The identifier of the card authorization this request is attempting to
            # increment.
            sig { returns(String) }
            attr_accessor :original_card_authorization_id

            # Fields specific to the category `incremental_authorization`.
            sig do
              params(
                card_payment_id: String,
                original_card_authorization_id: String
              ).returns(T.attached_class)
            end
            def self.new(
              # The card payment for this authorization and increment.
              card_payment_id:,
              # The identifier of the card authorization this request is attempting to
              # increment.
              original_card_authorization_id:
            )
            end

            sig do
              override.returns(
                {
                  card_payment_id: String,
                  original_card_authorization_id: String
                }
              )
            end
            def to_hash
            end
          end

          class InitialAuthorization < Increase::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Increase::RealTimeDecision::CardAuthorization::RequestDetails::InitialAuthorization,
                  Increase::Internal::AnyHash
                )
              end

            # Fields specific to the category `initial_authorization`.
            sig { returns(T.attached_class) }
            def self.new
            end

            sig { override.returns({}) }
            def to_hash
            end
          end
        end

        class Verification < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::RealTimeDecision::CardAuthorization::Verification,
                Increase::Internal::AnyHash
              )
            end

          # Fields related to verification of the Card Verification Code, a 3-digit code on
          # the back of the card.
          sig do
            returns(
              Increase::RealTimeDecision::CardAuthorization::Verification::CardVerificationCode
            )
          end
          attr_reader :card_verification_code

          sig do
            params(
              card_verification_code:
                Increase::RealTimeDecision::CardAuthorization::Verification::CardVerificationCode::OrHash
            ).void
          end
          attr_writer :card_verification_code

          # Cardholder address provided in the authorization request and the address on file
          # we verified it against.
          sig do
            returns(
              Increase::RealTimeDecision::CardAuthorization::Verification::CardholderAddress
            )
          end
          attr_reader :cardholder_address

          sig do
            params(
              cardholder_address:
                Increase::RealTimeDecision::CardAuthorization::Verification::CardholderAddress::OrHash
            ).void
          end
          attr_writer :cardholder_address

          # Cardholder name provided in the authorization request.
          sig do
            returns(
              T.nilable(
                Increase::RealTimeDecision::CardAuthorization::Verification::CardholderName
              )
            )
          end
          attr_reader :cardholder_name

          sig do
            params(
              cardholder_name:
                T.nilable(
                  Increase::RealTimeDecision::CardAuthorization::Verification::CardholderName::OrHash
                )
            ).void
          end
          attr_writer :cardholder_name

          # Fields related to verification of cardholder-provided values.
          sig do
            params(
              card_verification_code:
                Increase::RealTimeDecision::CardAuthorization::Verification::CardVerificationCode::OrHash,
              cardholder_address:
                Increase::RealTimeDecision::CardAuthorization::Verification::CardholderAddress::OrHash,
              cardholder_name:
                T.nilable(
                  Increase::RealTimeDecision::CardAuthorization::Verification::CardholderName::OrHash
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
                  Increase::RealTimeDecision::CardAuthorization::Verification::CardVerificationCode,
                cardholder_address:
                  Increase::RealTimeDecision::CardAuthorization::Verification::CardholderAddress,
                cardholder_name:
                  T.nilable(
                    Increase::RealTimeDecision::CardAuthorization::Verification::CardholderName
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
                  Increase::RealTimeDecision::CardAuthorization::Verification::CardVerificationCode,
                  Increase::Internal::AnyHash
                )
              end

            # The result of verifying the Card Verification Code.
            sig do
              returns(
                Increase::RealTimeDecision::CardAuthorization::Verification::CardVerificationCode::Result::TaggedSymbol
              )
            end
            attr_accessor :result

            # Fields related to verification of the Card Verification Code, a 3-digit code on
            # the back of the card.
            sig do
              params(
                result:
                  Increase::RealTimeDecision::CardAuthorization::Verification::CardVerificationCode::Result::OrSymbol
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
                    Increase::RealTimeDecision::CardAuthorization::Verification::CardVerificationCode::Result::TaggedSymbol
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
                    Increase::RealTimeDecision::CardAuthorization::Verification::CardVerificationCode::Result
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              # No card verification code was provided in the authorization request.
              NOT_CHECKED =
                T.let(
                  :not_checked,
                  Increase::RealTimeDecision::CardAuthorization::Verification::CardVerificationCode::Result::TaggedSymbol
                )

              # The card verification code matched the one on file.
              MATCH =
                T.let(
                  :match,
                  Increase::RealTimeDecision::CardAuthorization::Verification::CardVerificationCode::Result::TaggedSymbol
                )

              # The card verification code did not match the one on file.
              NO_MATCH =
                T.let(
                  :no_match,
                  Increase::RealTimeDecision::CardAuthorization::Verification::CardVerificationCode::Result::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Increase::RealTimeDecision::CardAuthorization::Verification::CardVerificationCode::Result::TaggedSymbol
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
                  Increase::RealTimeDecision::CardAuthorization::Verification::CardholderAddress,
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
                Increase::RealTimeDecision::CardAuthorization::Verification::CardholderAddress::Result::TaggedSymbol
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
                  Increase::RealTimeDecision::CardAuthorization::Verification::CardholderAddress::Result::OrSymbol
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
                    Increase::RealTimeDecision::CardAuthorization::Verification::CardholderAddress::Result::TaggedSymbol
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
                    Increase::RealTimeDecision::CardAuthorization::Verification::CardholderAddress::Result
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              # No address information was provided in the authorization request.
              NOT_CHECKED =
                T.let(
                  :not_checked,
                  Increase::RealTimeDecision::CardAuthorization::Verification::CardholderAddress::Result::TaggedSymbol
                )

              # Postal code matches, but the street address does not match or was not provided.
              POSTAL_CODE_MATCH_ADDRESS_NO_MATCH =
                T.let(
                  :postal_code_match_address_no_match,
                  Increase::RealTimeDecision::CardAuthorization::Verification::CardholderAddress::Result::TaggedSymbol
                )

              # Postal code does not match, but the street address matches or was not provided.
              POSTAL_CODE_NO_MATCH_ADDRESS_MATCH =
                T.let(
                  :postal_code_no_match_address_match,
                  Increase::RealTimeDecision::CardAuthorization::Verification::CardholderAddress::Result::TaggedSymbol
                )

              # Postal code and street address match.
              MATCH =
                T.let(
                  :match,
                  Increase::RealTimeDecision::CardAuthorization::Verification::CardholderAddress::Result::TaggedSymbol
                )

              # Postal code and street address do not match.
              NO_MATCH =
                T.let(
                  :no_match,
                  Increase::RealTimeDecision::CardAuthorization::Verification::CardholderAddress::Result::TaggedSymbol
                )

              # Postal code matches, but the street address was not verified. (deprecated)
              POSTAL_CODE_MATCH_ADDRESS_NOT_CHECKED =
                T.let(
                  :postal_code_match_address_not_checked,
                  Increase::RealTimeDecision::CardAuthorization::Verification::CardholderAddress::Result::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Increase::RealTimeDecision::CardAuthorization::Verification::CardholderAddress::Result::TaggedSymbol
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
                  Increase::RealTimeDecision::CardAuthorization::Verification::CardholderName,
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

      class CardBalanceInquiry < Increase::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Increase::RealTimeDecision::CardBalanceInquiry,
              Increase::Internal::AnyHash
            )
          end

        # The identifier of the Account the card belongs to.
        sig { returns(String) }
        attr_accessor :account_id

        # Additional amounts associated with the card authorization, such as ATM surcharge
        # fees. These are usually a subset of the `amount` field and are used to provide
        # more detailed information about the transaction.
        sig do
          returns(
            Increase::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts
          )
        end
        attr_reader :additional_amounts

        sig do
          params(
            additional_amounts:
              Increase::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::OrHash
          ).void
        end
        attr_writer :additional_amounts

        # Present if and only if `decision` is `approve`. Contains information related to
        # the approval of the balance inquiry.
        sig do
          returns(
            T.nilable(Increase::RealTimeDecision::CardBalanceInquiry::Approval)
          )
        end
        attr_reader :approval

        sig do
          params(
            approval:
              T.nilable(
                Increase::RealTimeDecision::CardBalanceInquiry::Approval::OrHash
              )
          ).void
        end
        attr_writer :approval

        # The identifier of the Card whose balance is being inquired.
        sig { returns(String) }
        attr_accessor :card_id

        # Whether or not the balance inquiry was approved.
        sig do
          returns(
            T.nilable(
              Increase::RealTimeDecision::CardBalanceInquiry::Decision::TaggedSymbol
            )
          )
        end
        attr_accessor :decision

        # If the authorization was made via a Digital Wallet Token (such as an Apple Pay
        # purchase), the identifier of the token that was used.
        sig { returns(T.nilable(String)) }
        attr_accessor :digital_wallet_token_id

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
            Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails
          )
        end
        attr_reader :network_details

        sig do
          params(
            network_details:
              Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::OrHash
          ).void
        end
        attr_writer :network_details

        # Network-specific identifiers for a specific request or transaction.
        sig do
          returns(
            Increase::RealTimeDecision::CardBalanceInquiry::NetworkIdentifiers
          )
        end
        attr_reader :network_identifiers

        sig do
          params(
            network_identifiers:
              Increase::RealTimeDecision::CardBalanceInquiry::NetworkIdentifiers::OrHash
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

        # The terminal identifier (commonly abbreviated as TID) of the terminal the card
        # is transacting with.
        sig { returns(T.nilable(String)) }
        attr_accessor :terminal_id

        # The identifier of the Card Payment this balance inquiry will belong to.
        # Available in the API once the balance inquiry has completed.
        sig { returns(String) }
        attr_accessor :upcoming_card_payment_id

        # Fields related to verification of cardholder-provided values.
        sig do
          returns(Increase::RealTimeDecision::CardBalanceInquiry::Verification)
        end
        attr_reader :verification

        sig do
          params(
            verification:
              Increase::RealTimeDecision::CardBalanceInquiry::Verification::OrHash
          ).void
        end
        attr_writer :verification

        # Fields related to a card balance inquiry.
        sig do
          params(
            account_id: String,
            additional_amounts:
              Increase::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::OrHash,
            approval:
              T.nilable(
                Increase::RealTimeDecision::CardBalanceInquiry::Approval::OrHash
              ),
            card_id: String,
            decision:
              T.nilable(
                Increase::RealTimeDecision::CardBalanceInquiry::Decision::OrSymbol
              ),
            digital_wallet_token_id: T.nilable(String),
            merchant_acceptor_id: String,
            merchant_category_code: String,
            merchant_city: T.nilable(String),
            merchant_country: String,
            merchant_descriptor: String,
            merchant_postal_code: T.nilable(String),
            merchant_state: T.nilable(String),
            network_details:
              Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::OrHash,
            network_identifiers:
              Increase::RealTimeDecision::CardBalanceInquiry::NetworkIdentifiers::OrHash,
            network_risk_score: T.nilable(Integer),
            physical_card_id: T.nilable(String),
            terminal_id: T.nilable(String),
            upcoming_card_payment_id: String,
            verification:
              Increase::RealTimeDecision::CardBalanceInquiry::Verification::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          # The identifier of the Account the card belongs to.
          account_id:,
          # Additional amounts associated with the card authorization, such as ATM surcharge
          # fees. These are usually a subset of the `amount` field and are used to provide
          # more detailed information about the transaction.
          additional_amounts:,
          # Present if and only if `decision` is `approve`. Contains information related to
          # the approval of the balance inquiry.
          approval:,
          # The identifier of the Card whose balance is being inquired.
          card_id:,
          # Whether or not the balance inquiry was approved.
          decision:,
          # If the authorization was made via a Digital Wallet Token (such as an Apple Pay
          # purchase), the identifier of the token that was used.
          digital_wallet_token_id:,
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
          # The terminal identifier (commonly abbreviated as TID) of the terminal the card
          # is transacting with.
          terminal_id:,
          # The identifier of the Card Payment this balance inquiry will belong to.
          # Available in the API once the balance inquiry has completed.
          upcoming_card_payment_id:,
          # Fields related to verification of cardholder-provided values.
          verification:
        )
        end

        sig do
          override.returns(
            {
              account_id: String,
              additional_amounts:
                Increase::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts,
              approval:
                T.nilable(
                  Increase::RealTimeDecision::CardBalanceInquiry::Approval
                ),
              card_id: String,
              decision:
                T.nilable(
                  Increase::RealTimeDecision::CardBalanceInquiry::Decision::TaggedSymbol
                ),
              digital_wallet_token_id: T.nilable(String),
              merchant_acceptor_id: String,
              merchant_category_code: String,
              merchant_city: T.nilable(String),
              merchant_country: String,
              merchant_descriptor: String,
              merchant_postal_code: T.nilable(String),
              merchant_state: T.nilable(String),
              network_details:
                Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails,
              network_identifiers:
                Increase::RealTimeDecision::CardBalanceInquiry::NetworkIdentifiers,
              network_risk_score: T.nilable(Integer),
              physical_card_id: T.nilable(String),
              terminal_id: T.nilable(String),
              upcoming_card_payment_id: String,
              verification:
                Increase::RealTimeDecision::CardBalanceInquiry::Verification
            }
          )
        end
        def to_hash
        end

        class AdditionalAmounts < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts,
                Increase::Internal::AnyHash
              )
            end

          # The part of this transaction amount that was for clinic-related services.
          sig do
            returns(
              T.nilable(
                Increase::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::Clinic
              )
            )
          end
          attr_reader :clinic

          sig do
            params(
              clinic:
                T.nilable(
                  Increase::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::Clinic::OrHash
                )
            ).void
          end
          attr_writer :clinic

          # The part of this transaction amount that was for dental-related services.
          sig do
            returns(
              T.nilable(
                Increase::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::Dental
              )
            )
          end
          attr_reader :dental

          sig do
            params(
              dental:
                T.nilable(
                  Increase::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::Dental::OrHash
                )
            ).void
          end
          attr_writer :dental

          # The original pre-authorized amount.
          sig do
            returns(
              T.nilable(
                Increase::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::Original
              )
            )
          end
          attr_reader :original

          sig do
            params(
              original:
                T.nilable(
                  Increase::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::Original::OrHash
                )
            ).void
          end
          attr_writer :original

          # The part of this transaction amount that was for healthcare prescriptions.
          sig do
            returns(
              T.nilable(
                Increase::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::Prescription
              )
            )
          end
          attr_reader :prescription

          sig do
            params(
              prescription:
                T.nilable(
                  Increase::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::Prescription::OrHash
                )
            ).void
          end
          attr_writer :prescription

          # The surcharge amount charged for this transaction by the merchant.
          sig do
            returns(
              T.nilable(
                Increase::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::Surcharge
              )
            )
          end
          attr_reader :surcharge

          sig do
            params(
              surcharge:
                T.nilable(
                  Increase::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::Surcharge::OrHash
                )
            ).void
          end
          attr_writer :surcharge

          # The total amount of a series of incremental authorizations, optionally provided.
          sig do
            returns(
              T.nilable(
                Increase::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::TotalCumulative
              )
            )
          end
          attr_reader :total_cumulative

          sig do
            params(
              total_cumulative:
                T.nilable(
                  Increase::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::TotalCumulative::OrHash
                )
            ).void
          end
          attr_writer :total_cumulative

          # The total amount of healthcare-related additional amounts.
          sig do
            returns(
              T.nilable(
                Increase::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::TotalHealthcare
              )
            )
          end
          attr_reader :total_healthcare

          sig do
            params(
              total_healthcare:
                T.nilable(
                  Increase::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::TotalHealthcare::OrHash
                )
            ).void
          end
          attr_writer :total_healthcare

          # The part of this transaction amount that was for transit-related services.
          sig do
            returns(
              T.nilable(
                Increase::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::Transit
              )
            )
          end
          attr_reader :transit

          sig do
            params(
              transit:
                T.nilable(
                  Increase::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::Transit::OrHash
                )
            ).void
          end
          attr_writer :transit

          # An unknown additional amount.
          sig do
            returns(
              T.nilable(
                Increase::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::Unknown
              )
            )
          end
          attr_reader :unknown

          sig do
            params(
              unknown:
                T.nilable(
                  Increase::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::Unknown::OrHash
                )
            ).void
          end
          attr_writer :unknown

          # The part of this transaction amount that was for vision-related services.
          sig do
            returns(
              T.nilable(
                Increase::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::Vision
              )
            )
          end
          attr_reader :vision

          sig do
            params(
              vision:
                T.nilable(
                  Increase::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::Vision::OrHash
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
                  Increase::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::Clinic::OrHash
                ),
              dental:
                T.nilable(
                  Increase::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::Dental::OrHash
                ),
              original:
                T.nilable(
                  Increase::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::Original::OrHash
                ),
              prescription:
                T.nilable(
                  Increase::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::Prescription::OrHash
                ),
              surcharge:
                T.nilable(
                  Increase::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::Surcharge::OrHash
                ),
              total_cumulative:
                T.nilable(
                  Increase::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::TotalCumulative::OrHash
                ),
              total_healthcare:
                T.nilable(
                  Increase::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::TotalHealthcare::OrHash
                ),
              transit:
                T.nilable(
                  Increase::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::Transit::OrHash
                ),
              unknown:
                T.nilable(
                  Increase::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::Unknown::OrHash
                ),
              vision:
                T.nilable(
                  Increase::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::Vision::OrHash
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
                    Increase::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::Clinic
                  ),
                dental:
                  T.nilable(
                    Increase::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::Dental
                  ),
                original:
                  T.nilable(
                    Increase::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::Original
                  ),
                prescription:
                  T.nilable(
                    Increase::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::Prescription
                  ),
                surcharge:
                  T.nilable(
                    Increase::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::Surcharge
                  ),
                total_cumulative:
                  T.nilable(
                    Increase::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::TotalCumulative
                  ),
                total_healthcare:
                  T.nilable(
                    Increase::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::TotalHealthcare
                  ),
                transit:
                  T.nilable(
                    Increase::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::Transit
                  ),
                unknown:
                  T.nilable(
                    Increase::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::Unknown
                  ),
                vision:
                  T.nilable(
                    Increase::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::Vision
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
                  Increase::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::Clinic,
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
                  Increase::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::Dental,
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
                  Increase::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::Original,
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
                  Increase::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::Prescription,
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
                  Increase::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::Surcharge,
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
                  Increase::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::TotalCumulative,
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
                  Increase::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::TotalHealthcare,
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
                  Increase::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::Transit,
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
                  Increase::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::Unknown,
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
                  Increase::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::Vision,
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

        class Approval < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::RealTimeDecision::CardBalanceInquiry::Approval,
                Increase::Internal::AnyHash
              )
            end

          # If the balance inquiry was approved, this field contains the balance in the
          # minor unit of the settlement currency.
          sig { returns(Integer) }
          attr_accessor :balance

          # Present if and only if `decision` is `approve`. Contains information related to
          # the approval of the balance inquiry.
          sig { params(balance: Integer).returns(T.attached_class) }
          def self.new(
            # If the balance inquiry was approved, this field contains the balance in the
            # minor unit of the settlement currency.
            balance:
          )
          end

          sig { override.returns({ balance: Integer }) }
          def to_hash
          end
        end

        # Whether or not the balance inquiry was approved.
        module Decision
          extend Increase::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Increase::RealTimeDecision::CardBalanceInquiry::Decision
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          # Approve the authorization.
          APPROVE =
            T.let(
              :approve,
              Increase::RealTimeDecision::CardBalanceInquiry::Decision::TaggedSymbol
            )

          # Decline the authorization.
          DECLINE =
            T.let(
              :decline,
              Increase::RealTimeDecision::CardBalanceInquiry::Decision::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Increase::RealTimeDecision::CardBalanceInquiry::Decision::TaggedSymbol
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
                Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails,
                Increase::Internal::AnyHash
              )
            end

          # The payment network used to process this card authorization.
          sig do
            returns(
              Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Category::TaggedSymbol
            )
          end
          attr_accessor :category

          # Fields specific to the `pulse` network.
          sig do
            returns(
              T.nilable(
                Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Pulse
              )
            )
          end
          attr_reader :pulse

          sig do
            params(
              pulse:
                T.nilable(
                  Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Pulse::OrHash
                )
            ).void
          end
          attr_writer :pulse

          # Fields specific to the `visa` network.
          sig do
            returns(
              T.nilable(
                Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa
              )
            )
          end
          attr_reader :visa

          sig do
            params(
              visa:
                T.nilable(
                  Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::OrHash
                )
            ).void
          end
          attr_writer :visa

          # Fields specific to the `network`.
          sig do
            params(
              category:
                Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Category::OrSymbol,
              pulse:
                T.nilable(
                  Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Pulse::OrHash
                ),
              visa:
                T.nilable(
                  Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::OrHash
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
                  Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Category::TaggedSymbol,
                pulse:
                  T.nilable(
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Pulse
                  ),
                visa:
                  T.nilable(
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa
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
                  Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Category
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            # Visa
            VISA =
              T.let(
                :visa,
                Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Category::TaggedSymbol
              )

            # Pulse
            PULSE =
              T.let(
                :pulse,
                Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Category::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Category::TaggedSymbol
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
                  Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Pulse,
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
                  Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa,
                  Increase::Internal::AnyHash
                )
              end

            # For electronic commerce transactions, this identifies the level of security used
            # in obtaining the customer's payment credential. For mail or telephone order
            # transactions, identifies the type of mail or telephone order.
            sig do
              returns(
                T.nilable(
                  Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::ElectronicCommerceIndicator::TaggedSymbol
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
                  Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet
                )
              )
            end
            attr_reader :fleet

            sig do
              params(
                fleet:
                  T.nilable(
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::OrHash
                  )
              ).void
            end
            attr_writer :fleet

            # The method used to enter the cardholder's primary account number and card
            # expiration date.
            sig do
              returns(
                T.nilable(
                  Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::PointOfServiceEntryMode::TaggedSymbol
                )
              )
            end
            attr_accessor :point_of_service_entry_mode

            # Only present when `actioner: network`. Describes why a card authorization was
            # approved or declined by Visa through stand-in processing.
            sig do
              returns(
                T.nilable(
                  Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::StandInProcessingReason::TaggedSymbol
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
                  Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::TerminalEntryCapability::TaggedSymbol
                )
              )
            end
            attr_accessor :terminal_entry_capability

            # Fields specific to the `visa` network.
            sig do
              params(
                electronic_commerce_indicator:
                  T.nilable(
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::ElectronicCommerceIndicator::OrSymbol
                  ),
                fleet:
                  T.nilable(
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::OrHash
                  ),
                point_of_service_entry_mode:
                  T.nilable(
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::PointOfServiceEntryMode::OrSymbol
                  ),
                stand_in_processing_reason:
                  T.nilable(
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::StandInProcessingReason::OrSymbol
                  ),
                terminal_entry_capability:
                  T.nilable(
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::TerminalEntryCapability::OrSymbol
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
                      Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::ElectronicCommerceIndicator::TaggedSymbol
                    ),
                  fleet:
                    T.nilable(
                      Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet
                    ),
                  point_of_service_entry_mode:
                    T.nilable(
                      Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::PointOfServiceEntryMode::TaggedSymbol
                    ),
                  stand_in_processing_reason:
                    T.nilable(
                      Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::StandInProcessingReason::TaggedSymbol
                    ),
                  terminal_entry_capability:
                    T.nilable(
                      Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::TerminalEntryCapability::TaggedSymbol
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
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::ElectronicCommerceIndicator
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              # Single transaction of a mail/phone order: Use to indicate that the transaction is a mail/phone order purchase, not a recurring transaction or installment payment. For domestic transactions in the US region, this value may also indicate one bill payment transaction in the card-present or card-absent environments.
              MAIL_PHONE_ORDER =
                T.let(
                  :mail_phone_order,
                  Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::ElectronicCommerceIndicator::TaggedSymbol
                )

              # Recurring transaction: Payment indicator used to indicate a recurring transaction that originates from an acquirer in the US region.
              RECURRING =
                T.let(
                  :recurring,
                  Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::ElectronicCommerceIndicator::TaggedSymbol
                )

              # Installment payment: Payment indicator used to indicate one purchase of goods or services that is billed to the account in multiple charges over a period of time agreed upon by the cardholder and merchant from transactions that originate from an acquirer in the US region.
              INSTALLMENT =
                T.let(
                  :installment,
                  Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::ElectronicCommerceIndicator::TaggedSymbol
                )

              # Unknown classification: other mail order: Use to indicate that the type of mail/telephone order is unknown.
              UNKNOWN_MAIL_PHONE_ORDER =
                T.let(
                  :unknown_mail_phone_order,
                  Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::ElectronicCommerceIndicator::TaggedSymbol
                )

              # Secure electronic commerce transaction: Use to indicate that the electronic commerce transaction has been authenticated using e.g., 3-D Secure
              SECURE_ELECTRONIC_COMMERCE =
                T.let(
                  :secure_electronic_commerce,
                  Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::ElectronicCommerceIndicator::TaggedSymbol
                )

              # Non-authenticated security transaction at a 3-D Secure-capable merchant, and merchant attempted to authenticate the cardholder using 3-D Secure: Use to identify an electronic commerce transaction where the merchant attempted to authenticate the cardholder using 3-D Secure, but was unable to complete the authentication because the issuer or cardholder does not participate in the 3-D Secure program.
              NON_AUTHENTICATED_SECURITY_TRANSACTION_AT_3DS_CAPABLE_MERCHANT =
                T.let(
                  :non_authenticated_security_transaction_at_3ds_capable_merchant,
                  Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::ElectronicCommerceIndicator::TaggedSymbol
                )

              # Non-authenticated security transaction: Use to identify an electronic commerce transaction that uses data encryption for security however, cardholder authentication is not performed using 3-D Secure.
              NON_AUTHENTICATED_SECURITY_TRANSACTION =
                T.let(
                  :non_authenticated_security_transaction,
                  Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::ElectronicCommerceIndicator::TaggedSymbol
                )

              # Non-secure transaction: Use to identify an electronic commerce transaction that has no data protection.
              NON_SECURE_TRANSACTION =
                T.let(
                  :non_secure_transaction,
                  Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::ElectronicCommerceIndicator::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::ElectronicCommerceIndicator::TaggedSymbol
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
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet,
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
                      Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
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
                        Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::OrSymbol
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
                          Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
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
                      Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                # Motor oil
                MOTOR_OIL =
                  T.let(
                    :motor_oil,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Oil change
                OIL_CHANGE =
                  T.let(
                    :oil_change,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Engine service
                ENGINE_SERVICE =
                  T.let(
                    :engine_service,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Transmission service
                TRANSMISSION_SERVICE =
                  T.let(
                    :transmission_service,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Brake service
                BRAKE_SERVICE =
                  T.let(
                    :brake_service,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Repairs
                REPAIRS =
                  T.let(
                    :repairs,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Tires, batteries, and accessories
                TIRES_BATTERIES_AND_ACCESSORIES =
                  T.let(
                    :tires_batteries_and_accessories,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Tires
                TIRES =
                  T.let(
                    :tires,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Batteries
                BATTERIES =
                  T.let(
                    :batteries,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Vehicle accessories
                VEHICLE_ACCESSORIES =
                  T.let(
                    :vehicle_accessories,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Vehicle glass
                VEHICLE_GLASS =
                  T.let(
                    :vehicle_glass,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Car wash
                CAR_WASH =
                  T.let(
                    :car_wash,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # De-icing
                DE_ICING =
                  T.let(
                    :de_icing,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Auxiliary power unit or aircraft jump seat
                AUXILIARY_POWER_UNIT_OR_AIRCRAFT_JUMP_SEAT =
                  T.let(
                    :auxiliary_power_unit_or_aircraft_jump_seat,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Hangar fee
                HANGAR_FEE =
                  T.let(
                    :hangar_fee,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Landing fee
                LANDING_FEE =
                  T.let(
                    :landing_fee,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Ramp fees
                RAMP_FEES =
                  T.let(
                    :ramp_fees,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Call out fee
                CALL_OUT_FEE =
                  T.let(
                    :call_out_fee,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Aircraft rental
                AIRCRAFT_RENTAL =
                  T.let(
                    :aircraft_rental,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Instruction fee
                INSTRUCTION_FEE =
                  T.let(
                    :instruction_fee,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Miscellaneous aviation products and services
                MISCELLANEOUS_AVIATION_PRODUCTS_SERVICES =
                  T.let(
                    :miscellaneous_aviation_products_services,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Flight planning fees
                FLIGHT_PLANNING_FEES =
                  T.let(
                    :flight_planning_fees,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Weather fees
                WEATHER_FEES =
                  T.let(
                    :weather_fees,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Charter fee
                CHARTER_FEE =
                  T.let(
                    :charter_fee,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Aircraft ground hauling
                AIRCRAFT_GROUND_HAULING =
                  T.let(
                    :aircraft_ground_hauling,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Communication fee
                COMMUNICATION_FEE =
                  T.let(
                    :communication_fee,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Aircraft cleaning
                AIRCRAFT_CLEANING =
                  T.let(
                    :aircraft_cleaning,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Cargo handling
                CARGO_HANDLING =
                  T.let(
                    :cargo_handling,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Aircraft accessories
                AIRCRAFT_ACCESSORIES =
                  T.let(
                    :aircraft_accessories,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Avionics
                AVIONICS =
                  T.let(
                    :avionics,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Aircraft maintenance
                AIRCRAFT_MAINTENANCE =
                  T.let(
                    :aircraft_maintenance,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Aircraft fuel additive
                AIRCRAFT_FUEL_ADDITIVE =
                  T.let(
                    :aircraft_fuel_additive,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Catering
                CATERING =
                  T.let(
                    :catering,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General health and beauty care
                GENERAL_HEALTH_BEAUTY_CARE =
                  T.let(
                    :general_health_beauty_care,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General grocery
                GENERAL_GROCERY =
                  T.let(
                    :general_grocery,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Soda
                SODA =
                  T.let(
                    :soda,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Alcoholic beer
                BEER_ALCOHOLIC =
                  T.let(
                    :beer_alcoholic,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General dairy
                GENERAL_DAIRY =
                  T.let(
                    :general_dairy,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Miscellaneous
                MISCELLANEOUS =
                  T.let(
                    :miscellaneous,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Sales tax
                SALES_TAX =
                  T.let(
                    :sales_tax,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Storage
                STORAGE =
                  T.let(
                    :storage,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Aircraft ground power unit
                AIRCRAFT_GROUND_POWER_UNIT =
                  T.let(
                    :aircraft_ground_power_unit,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Aircraft labor
                AIRCRAFT_LABOR =
                  T.let(
                    :aircraft_labor,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Aircraft work order
                AIRCRAFT_WORK_ORDER =
                  T.let(
                    :aircraft_work_order,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Aircraft service
                AIRCRAFT_SERVICE =
                  T.let(
                    :aircraft_service,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Transportation
                TRANSPORTATION =
                  T.let(
                    :transportation,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Flight plans and weather brief
                FLIGHT_PLANS_WEATHER_BRIEF =
                  T.let(
                    :flight_plans_weather_brief,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Pilot supplies
                PILOT_SUPPLIES =
                  T.let(
                    :pilot_supplies,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Aircraft parking fees
                AIRCRAFT_PARKING_FEES =
                  T.let(
                    :aircraft_parking_fees,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Aircraft tie down fees
                AIRCRAFT_TIE_DOWN_FEES =
                  T.let(
                    :aircraft_tie_down_fees,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Aircraft sanitation fees
                AIRCRAFT_SANITATION_FEES =
                  T.let(
                    :aircraft_sanitation_fees,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Aircraft parts
                AIRCRAFT_PARTS =
                  T.let(
                    :aircraft_parts,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Oxygen
                OXYGEN =
                  T.let(
                    :oxygen,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # De-fuel
                DE_FUEL =
                  T.let(
                    :de_fuel,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Re-service
                RE_SERVICE =
                  T.let(
                    :re_service,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Static dissipater additive
                STATIC_DISSIPATER_ADDITIVE =
                  T.let(
                    :static_dissipater_additive,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Corrosion inhibitor
                CORROSION_INHIBITOR =
                  T.let(
                    :corrosion_inhibitor,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Airport fees
                AIRPORT_FEES =
                  T.let(
                    :airport_fees,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Overtime fees
                OVERTIME_FEES =
                  T.let(
                    :overtime_fees,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # IT bladder
                IT_BLADDER =
                  T.let(
                    :it_bladder,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Ground equipment service fees
                GROUND_EQUIPMENT_SERVICE_FEES =
                  T.let(
                    :ground_equipment_service_fees,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Secure fees
                SECURE_FEES =
                  T.let(
                    :secure_fees,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Flow fee
                FLOW_FEE =
                  T.let(
                    :flow_fee,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General automotive merchandise
                GENERAL_AUTOMOTIVE_MERCHANDISE =
                  T.let(
                    :general_automotive_merchandise,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Oil filter
                OIL_FILTER =
                  T.let(
                    :oil_filter,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Work order
                WORK_ORDER =
                  T.let(
                    :work_order,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Antifreeze
                ANTI_FREEZE =
                  T.let(
                    :anti_freeze,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Washer fluid
                WASHER_FLUID =
                  T.let(
                    :washer_fluid,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Brake fluid
                BRAKE_FLUID =
                  T.let(
                    :brake_fluid,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Federal excise tax on tires
                FEDERAL_EXCISE_TAX_TIRES =
                  T.let(
                    :federal_excise_tax_tires,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Tire rotation
                TIRE_ROTATION =
                  T.let(
                    :tire_rotation,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Lube
                LUBE =
                  T.let(
                    :lube,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Inspection
                INSPECTION =
                  T.let(
                    :inspection,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Labor
                LABOR =
                  T.let(
                    :labor,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Towing
                TOWING =
                  T.let(
                    :towing,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Road service
                ROAD_SERVICE =
                  T.let(
                    :road_service,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Vehicle parts
                VEHICLE_PARTS =
                  T.let(
                    :vehicle_parts,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Preventative maintenance
                PREVENTATIVE_MAINTENANCE =
                  T.let(
                    :preventative_maintenance,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Air conditioning service
                AIR_CONDITIONING_SERVICE =
                  T.let(
                    :air_conditioning_service,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Exhaust service
                EXHAUST_SERVICE =
                  T.let(
                    :exhaust_service,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Body work
                BODY_WORK =
                  T.let(
                    :body_work,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Synthetic oil
                SYNTHETIC_OIL =
                  T.let(
                    :synthetic_oil,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Lamps
                LAMPS =
                  T.let(
                    :lamps,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Wipers
                WIPERS =
                  T.let(
                    :wipers,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Hoses
                HOSES =
                  T.let(
                    :hoses,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Tire-related services, such as wheel balancing and valve stems
                TIRE_RELATED_WHEEL_BALANCE_VALVE_STEM =
                  T.let(
                    :tire_related_wheel_balance_valve_stem,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Service package
                SERVICE_PACKAGE =
                  T.let(
                    :service_package,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Vehicle parking
                VEHICLE_PARKING =
                  T.let(
                    :vehicle_parking,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Truck tank cleaning
                TRUCK_TANK_CLEANING =
                  T.let(
                    :truck_tank_cleaning,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Other lubricants
                OTHER_LUBRICANTS =
                  T.let(
                    :other_lubricants,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Injected vehicle fuel additives or treatment
                VEHICLE_FUEL_ADDITIVES_TREATMENT_INJECTED =
                  T.let(
                    :vehicle_fuel_additives_treatment_injected,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Vehicle rental
                VEHICLE_RENTAL =
                  T.let(
                    :vehicle_rental,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Air filter
                AIR_FILTER =
                  T.let(
                    :air_filter,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Vehicle preparation
                VEHICLE_PREPARATION =
                  T.let(
                    :vehicle_preparation,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Fuel system
                FUEL_SYSTEM =
                  T.let(
                    :fuel_system,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Miscellaneous vehicle products and services
                MISCELLANEOUS_VEHICLE_PRODUCTS_SERVICES =
                  T.let(
                    :miscellaneous_vehicle_products_services,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General dispensed beverage
                GENERAL_DISPENSED_BEVERAGE =
                  T.let(
                    :general_dispensed_beverage,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Hot dispensed beverages
                HOT_DISPENSED_BEVERAGES =
                  T.let(
                    :hot_dispensed_beverages,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Cold dispensed beverages
                COLD_DISPENSED_BEVERAGES =
                  T.let(
                    :cold_dispensed_beverages,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Frozen dispensed beverages
                FROZEN_DISPENSED_BEVERAGES =
                  T.let(
                    :frozen_dispensed_beverages,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Other dispensed beverages
                OTHER_DISPENSED_BEVERAGES =
                  T.let(
                    :other_dispensed_beverages,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General snacks
                GENERAL_SNACKS =
                  T.let(
                    :general_snacks,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Salty snacks
                SALTY_SNACKS =
                  T.let(
                    :salty_snacks,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Alternative snacks
                ALTERNATIVE_SNACKS =
                  T.let(
                    :alternative_snacks,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Packaged sweet snacks
                SWEET_SNACKS_PACKAGED =
                  T.let(
                    :sweet_snacks_packaged,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General candy
                GENERAL_CANDY =
                  T.let(
                    :general_candy,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Fluid milk products
                FLUID_MILK_PRODUCTS =
                  T.let(
                    :fluid_milk_products,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Packaged ice cream and novelties
                PACKAGED_ICE_CREAM_NOVELTIES =
                  T.let(
                    :packaged_ice_cream_novelties,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Other dairy
                OTHER_DAIRY =
                  T.let(
                    :other_dairy,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Edible groceries
                GROCERIES_EDIBLE =
                  T.let(
                    :groceries_edible,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Non-edible groceries
                GROCERIES_NON_EDIBLE =
                  T.let(
                    :groceries_non_edible,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Perishable groceries
                GROCERIES_PERISHABLE =
                  T.let(
                    :groceries_perishable,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Packaged bread
                BREAD_PACKAGED =
                  T.let(
                    :bread_packaged,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Frozen foods
                FROZEN_FOODS =
                  T.let(
                    :frozen_foods,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General alcohol
                GENERAL_ALCOHOL =
                  T.let(
                    :general_alcohol,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Non-alcoholic beer
                BEER_NON_ALCOHOLIC =
                  T.let(
                    :beer_non_alcoholic,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Wine
                WINE =
                  T.let(
                    :wine,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Liquor
                LIQUOR =
                  T.let(
                    :liquor,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General deli
                GENERAL_DELI =
                  T.let(
                    :general_deli,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Packaged sandwiches and deli products
                PACKAGED_SANDWICHES_DELI_PRODUCTS =
                  T.let(
                    :packaged_sandwiches_deli_products,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Prepared foods
                PREPARED_FOODS =
                  T.let(
                    :prepared_foods,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Deli items
                DELI_ITEMS =
                  T.let(
                    :deli_items,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General food service
                GENERAL_FOODSERVICE =
                  T.let(
                    :general_foodservice,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General lottery
                GENERAL_LOTTERY =
                  T.let(
                    :general_lottery,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Instant lottery
                LOTTERY_INSTANT =
                  T.let(
                    :lottery_instant,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Online lottery
                LOTTERY_ONLINE =
                  T.let(
                    :lottery_online,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Other lottery
                LOTTERY_OTHER =
                  T.let(
                    :lottery_other,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General money order
                GENERAL_MONEY_ORDER =
                  T.let(
                    :general_money_order,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Vendor payment money order
                MONEY_ORDER_VENDOR_PAYMENT =
                  T.let(
                    :money_order_vendor_payment,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Payroll check money order
                MONEY_ORDER_PAYROLL_CHECK =
                  T.let(
                    :money_order_payroll_check,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Gift certificate money order
                MONEY_ORDER_GIFT_CERTIFICATE =
                  T.let(
                    :money_order_gift_certificate,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Refund check money order
                MONEY_ORDER_REFUND_CHECK =
                  T.let(
                    :money_order_refund_check,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Official check money order
                MONEY_ORDER_OFFICIAL_CHECK =
                  T.let(
                    :money_order_official_check,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Rebate check money order
                MONEY_ORDER_REBATE_CHECK =
                  T.let(
                    :money_order_rebate_check,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Dividend check money order
                MONEY_ORDER_DIVIDEND_CHECK =
                  T.let(
                    :money_order_dividend_check,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Utility check money order
                MONEY_ORDER_UTILITY_CHECK =
                  T.let(
                    :money_order_utility_check,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General store service
                GENERAL_STORE_SERVICE =
                  T.let(
                    :general_store_service,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Home delivery
                HOME_DELIVERY =
                  T.let(
                    :home_delivery,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Prepaid card purchase
                PREPAID_CARDS_PURCHASE =
                  T.let(
                    :prepaid_cards_purchase,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Prepaid card activation or recharge
                PREPAID_CARDS_ACTIVATION_RECHARGE =
                  T.let(
                    :prepaid_cards_activation_recharge,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Membership or loyalty
                MEMBERSHIP_LOYALTY =
                  T.let(
                    :membership_loyalty,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General publications
                GENERAL_PUBLICATIONS =
                  T.let(
                    :general_publications,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # PIN activation of a prepaid card
                PIN_ACTIVATE_PREPAID_CARD =
                  T.let(
                    :pin_activate_prepaid_card,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # PIN return of a prepaid card
                PIN_RETURN_PREPAID_CARD =
                  T.let(
                    :pin_return_prepaid_card,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Enable device or handset unlock
                ENABLE_DEVICE_HANDSET_UNLOCK =
                  T.let(
                    :enable_device_handset_unlock,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Disable device or handset lock
                DISABLE_DEVICE_HANDSET_LOCK =
                  T.let(
                    :disable_device_handset_lock,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Third-party prepaid card activation
                THIRD_PARTY_PREPAID_CARD_ACTIVATE =
                  T.let(
                    :third_party_prepaid_card_activate,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Third-party prepaid card reload
                THIRD_PARTY_PREPAID_CARD_RELOAD =
                  T.let(
                    :third_party_prepaid_card_reload,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Financial prepaid card activation
                FINANCIAL_PREPAID_CARD_ACTIVATE =
                  T.let(
                    :financial_prepaid_card_activate,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Financial prepaid card reload
                FINANCIAL_PREPAID_CARD_RELOAD =
                  T.let(
                    :financial_prepaid_card_reload,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Proprietary prepaid card activation
                PROPRIETARY_PREPAID_CARD_ACTIVATE =
                  T.let(
                    :proprietary_prepaid_card_activate,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Proprietary prepaid card reload
                PROPRIETARY_PREPAID_CARD_RELOAD =
                  T.let(
                    :proprietary_prepaid_card_reload,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General purpose card activation
                GENERAL_PURPOSE_ACTIVATE =
                  T.let(
                    :general_purpose_activate,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General purpose card reload
                GENERAL_PURPOSE_RELOAD =
                  T.let(
                    :general_purpose_reload,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Real-time recharge
                REAL_TIME_RECHARGE =
                  T.let(
                    :real_time_recharge,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Wireless real-time recharge
                WIRELESS_REAL_TIME_RECHARGE =
                  T.let(
                    :wireless_real_time_recharge,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Single payee bill pay
                SINGLE_PAYEE_BILL_PAY =
                  T.let(
                    :single_payee_bill_pay,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Multiple payee bill pay
                MULTIPLE_PAYEE_BILL_PAY =
                  T.let(
                    :multiple_payee_bill_pay,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Packaged diesel exhaust fluid
                PACKAGED_DIESEL_EXHAUST_FLUID =
                  T.let(
                    :packaged_diesel_exhaust_fluid,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Packaged B99 biodiesel
                PACKAGED_B99 =
                  T.let(
                    :packaged_b99,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Packaged B100 biodiesel
                PACKAGED_B100 =
                  T.let(
                    :packaged_b100,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Packaged additive
                PACKAGED_ADDITIVE =
                  T.let(
                    :packaged_additive,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Packaged kerosene
                PACKAGED_KEROSENE =
                  T.let(
                    :packaged_kerosene,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Packaged propane
                PACKAGED_PROPANE =
                  T.let(
                    :packaged_propane,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Miscellaneous packaged fuels
                MISCELLANEOUS_PACKAGED_FUELS =
                  T.let(
                    :miscellaneous_packaged_fuels,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Marine service
                MARINE_SERVICE =
                  T.let(
                    :marine_service,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Marine labor
                MARINE_LABOR =
                  T.let(
                    :marine_labor,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Marine work order
                MARINE_WORK_ORDER =
                  T.let(
                    :marine_work_order,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Launch fee
                LAUNCH_FEE =
                  T.let(
                    :launch_fee,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Slip rental
                SLIP_RENTAL =
                  T.let(
                    :slip_rental,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Miscellaneous marine products and services
                MISCELLANEOUS_MARINE_PRODUCTS_SERVICES =
                  T.let(
                    :miscellaneous_marine_products_services,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Scales
                SCALES =
                  T.let(
                    :scales,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Shower
                SHOWER =
                  T.let(
                    :shower,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Tire repair
                TIRE_REPAIR =
                  T.let(
                    :tire_repair,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Lodging
                LODGING =
                  T.let(
                    :lodging,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Wash out
                WASH_OUT =
                  T.let(
                    :wash_out,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Trailer wash
                TRAILER_WASH =
                  T.let(
                    :trailer_wash,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Recreational vehicle dump fee
                RECREATIONAL_VEHICLE_DUMP_FEE =
                  T.let(
                    :recreational_vehicle_dump_fee,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Electric vehicle charging fee
                ELECTRIC_VEHICLE_CHARGING_FEE =
                  T.let(
                    :electric_vehicle_charging_fee,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Electric vehicle battery exchanges
                ELECTRIC_VEHICLE_BATTERY_EXCHANGES =
                  T.let(
                    :electric_vehicle_battery_exchanges,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Toll payments
                TOLL_PAYMENTS =
                  T.let(
                    :toll_payments,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Self service car wash
                SELF_SERVICE_CAR_WASH =
                  T.let(
                    :self_service_car_wash,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Car care and detailing
                CAR_CARE_DETAILING =
                  T.let(
                    :car_care_detailing,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Cannabidiol
                CANNABIDIOL =
                  T.let(
                    :cannabidiol,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Discount
                DISCOUNT =
                  T.let(
                    :discount,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Coupon
                COUPON =
                  T.let(
                    :coupon,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Instant lottery pay out
                LOTTERY_PAY_OUT_INSTANT =
                  T.let(
                    :lottery_pay_out_instant,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Online lottery pay out
                LOTTERY_PAY_OUT_ONLINE =
                  T.let(
                    :lottery_pay_out_online,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Other lottery pay out
                LOTTERY_PAY_OUT_OTHER =
                  T.let(
                    :lottery_pay_out_other,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Split tender
                SPLIT_TENDER =
                  T.let(
                    :split_tender,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Tax discount or forgiven tax
                TAX_DISCOUNT_FORGIVEN =
                  T.let(
                    :tax_discount_forgiven,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Local discount
                LOCAL_DISCOUNT =
                  T.let(
                    :local_discount,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Point-of-sale loyalty reserved discount
                POINT_OF_SALE_LOYALTY_RESERVED_DISCOUNT =
                  T.let(
                    :point_of_sale_loyalty_reserved_discount,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Bottle deposit refund
                BOTTLE_DEPOSIT_REFUND =
                  T.let(
                    :bottle_deposit_refund,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Miscellaneous negative administrative item
                MISCELLANEOUS_NEGATIVE_ADMINISTRATIVE =
                  T.let(
                    :miscellaneous_negative_administrative,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Tax
                TAX =
                  T.let(
                    :tax,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Cash back
                CASH_BACK =
                  T.let(
                    :cash_back,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Cash back fee
                CASH_BACK_FEE =
                  T.let(
                    :cash_back_fee,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Fee
                FEE =
                  T.let(
                    :fee,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Miscellaneous aviation tax
                MISCELLANEOUS_AVIATION_TAX =
                  T.let(
                    :miscellaneous_aviation_tax,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Canadian Goods and Services Tax, Harmonized Sales Tax, or value-added tax
                CANADIAN_GOODS_AND_SERVICES_TAX_OR_HARMONIZED_SALES_TAX_OR_VALUE_ADDED_TAX =
                  T.let(
                    :canadian_goods_and_services_tax_or_harmonized_sales_tax_or_value_added_tax,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Canadian Provincial Sales Tax, Quebec Sales Tax, or value-added tax
                CANADIAN_PROVINCIAL_SALES_TAX_OR_QUEBEC_SALES_TAX_OR_VALUE_ADDED_TAX =
                  T.let(
                    :canadian_provincial_sales_tax_or_quebec_sales_tax_or_value_added_tax,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Canadian SWT rate
                SWT_RATE_CANADIAN =
                  T.let(
                    :swt_rate_canadian,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Jet fuel federal excise tax
                JET_FEDERAL_EXCISE_TAX =
                  T.let(
                    :jet_federal_excise_tax,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Aviation gasoline federal excise tax
                AVIATION_GASOLINE_FEDERAL_EXCISE_TAX =
                  T.let(
                    :aviation_gasoline_federal_excise_tax,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Charity
                CHARITY =
                  T.let(
                    :charity,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Gratuity
                GRATUITY =
                  T.let(
                    :gratuity,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Bottle deposit
                BOTTLE_DEPOSIT =
                  T.let(
                    :bottle_deposit,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Miscellaneous administrative item
                MISCELLANEOUS_ADMINISTRATIVE =
                  T.let(
                    :miscellaneous_administrative,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General merchandise
                GENERAL_MERCHANDISE =
                  T.let(
                    :general_merchandise,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General ice
                GENERAL_ICE =
                  T.let(
                    :general_ice,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General tobacco
                GENERAL_TOBACCO =
                  T.let(
                    :general_tobacco,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Cigarettes
                CIGARETTES =
                  T.let(
                    :cigarettes,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Other tobacco
                TOBACCO_OTHER =
                  T.let(
                    :tobacco_other,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # General packaged beverage
                GENERAL_PACKAGED_BEVERAGE =
                  T.let(
                    :general_packaged_beverage,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Non-alcoholic packaged beverages
                PACKAGED_BEVERAGES_NON_ALCOHOLIC =
                  T.let(
                    :packaged_beverages_non_alcoholic,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Packaged juice
                PACKAGED_JUICE =
                  T.let(
                    :packaged_juice,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Other packaged beverages
                OTHER_PACKAGED_BEVERAGES =
                  T.let(
                    :other_packaged_beverages,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                # Unknown
                UNKNOWN =
                  T.let(
                    :unknown,
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode::TaggedSymbol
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
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::PointOfServiceEntryMode
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              # Unknown
              UNKNOWN =
                T.let(
                  :unknown,
                  Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::PointOfServiceEntryMode::TaggedSymbol
                )

              # Manual key entry
              MANUAL =
                T.let(
                  :manual,
                  Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::PointOfServiceEntryMode::TaggedSymbol
                )

              # Magnetic stripe read, without card verification value
              MAGNETIC_STRIPE_NO_CVV =
                T.let(
                  :magnetic_stripe_no_cvv,
                  Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::PointOfServiceEntryMode::TaggedSymbol
                )

              # Optical code
              OPTICAL_CODE =
                T.let(
                  :optical_code,
                  Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::PointOfServiceEntryMode::TaggedSymbol
                )

              # Contact chip card
              INTEGRATED_CIRCUIT_CARD =
                T.let(
                  :integrated_circuit_card,
                  Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::PointOfServiceEntryMode::TaggedSymbol
                )

              # Contactless read of chip card
              CONTACTLESS =
                T.let(
                  :contactless,
                  Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::PointOfServiceEntryMode::TaggedSymbol
                )

              # Transaction initiated using a credential that has previously been stored on file
              CREDENTIAL_ON_FILE =
                T.let(
                  :credential_on_file,
                  Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::PointOfServiceEntryMode::TaggedSymbol
                )

              # Magnetic stripe read
              MAGNETIC_STRIPE =
                T.let(
                  :magnetic_stripe,
                  Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::PointOfServiceEntryMode::TaggedSymbol
                )

              # Contactless read of magnetic stripe data
              CONTACTLESS_MAGNETIC_STRIPE =
                T.let(
                  :contactless_magnetic_stripe,
                  Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::PointOfServiceEntryMode::TaggedSymbol
                )

              # Contact chip card, without card verification value
              INTEGRATED_CIRCUIT_CARD_NO_CVV =
                T.let(
                  :integrated_circuit_card_no_cvv,
                  Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::PointOfServiceEntryMode::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::PointOfServiceEntryMode::TaggedSymbol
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
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::StandInProcessingReason
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              # Increase failed to process the authorization in a timely manner.
              ISSUER_ERROR =
                T.let(
                  :issuer_error,
                  Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::StandInProcessingReason::TaggedSymbol
                )

              # The physical card read had an invalid CVV or dCVV.
              INVALID_PHYSICAL_CARD =
                T.let(
                  :invalid_physical_card,
                  Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::StandInProcessingReason::TaggedSymbol
                )

              # The card's authorization request cryptogram was invalid. The cryptogram can be from a physical card or a Digital Wallet Token purchase.
              INVALID_CRYPTOGRAM =
                T.let(
                  :invalid_cryptogram,
                  Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::StandInProcessingReason::TaggedSymbol
                )

              # The 3DS cardholder authentication verification value was invalid.
              INVALID_CARDHOLDER_AUTHENTICATION_VERIFICATION_VALUE =
                T.let(
                  :invalid_cardholder_authentication_verification_value,
                  Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::StandInProcessingReason::TaggedSymbol
                )

              # An internal Visa error occurred. Visa uses this reason code for certain expected occurrences as well, such as Application Transaction Counter (ATC) replays.
              INTERNAL_VISA_ERROR =
                T.let(
                  :internal_visa_error,
                  Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::StandInProcessingReason::TaggedSymbol
                )

              # The merchant has enabled Visa's Transaction Advisory Service and requires further authentication to perform the transaction. In practice this is often utilized at fuel pumps to tell the cardholder to see the cashier.
              MERCHANT_TRANSACTION_ADVISORY_SERVICE_AUTHENTICATION_REQUIRED =
                T.let(
                  :merchant_transaction_advisory_service_authentication_required,
                  Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::StandInProcessingReason::TaggedSymbol
                )

              # The transaction was blocked by Visa's Payment Fraud Disruption service due to fraudulent Acquirer behavior, such as card testing.
              PAYMENT_FRAUD_DISRUPTION_ACQUIRER_BLOCK =
                T.let(
                  :payment_fraud_disruption_acquirer_block,
                  Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::StandInProcessingReason::TaggedSymbol
                )

              # An unspecific reason for stand-in processing.
              OTHER =
                T.let(
                  :other,
                  Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::StandInProcessingReason::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::StandInProcessingReason::TaggedSymbol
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
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::TerminalEntryCapability
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              # Unknown
              UNKNOWN =
                T.let(
                  :unknown,
                  Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::TerminalEntryCapability::TaggedSymbol
                )

              # No terminal was used for this transaction.
              TERMINAL_NOT_USED =
                T.let(
                  :terminal_not_used,
                  Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::TerminalEntryCapability::TaggedSymbol
                )

              # The terminal can only read magnetic stripes and does not have chip or contactless reading capability.
              MAGNETIC_STRIPE =
                T.let(
                  :magnetic_stripe,
                  Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::TerminalEntryCapability::TaggedSymbol
                )

              # The terminal can only read barcodes.
              BARCODE =
                T.let(
                  :barcode,
                  Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::TerminalEntryCapability::TaggedSymbol
                )

              # The terminal can only read cards via Optical Character Recognition.
              OPTICAL_CHARACTER_RECOGNITION =
                T.let(
                  :optical_character_recognition,
                  Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::TerminalEntryCapability::TaggedSymbol
                )

              # The terminal supports contact chip cards and can also read the magnetic stripe. If contact chip is supported, this value is used regardless of whether contactless is also supported.
              CHIP_OR_CONTACTLESS =
                T.let(
                  :chip_or_contactless,
                  Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::TerminalEntryCapability::TaggedSymbol
                )

              # The terminal supports contactless reads but does not support contact chip. Only used when the terminal lacks contact chip capability.
              CONTACTLESS_ONLY =
                T.let(
                  :contactless_only,
                  Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::TerminalEntryCapability::TaggedSymbol
                )

              # The terminal has no card reading capability.
              NO_CAPABILITY =
                T.let(
                  :no_capability,
                  Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::TerminalEntryCapability::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::TerminalEntryCapability::TaggedSymbol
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
                Increase::RealTimeDecision::CardBalanceInquiry::NetworkIdentifiers,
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

        class Verification < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::RealTimeDecision::CardBalanceInquiry::Verification,
                Increase::Internal::AnyHash
              )
            end

          # Fields related to verification of the Card Verification Code, a 3-digit code on
          # the back of the card.
          sig do
            returns(
              Increase::RealTimeDecision::CardBalanceInquiry::Verification::CardVerificationCode
            )
          end
          attr_reader :card_verification_code

          sig do
            params(
              card_verification_code:
                Increase::RealTimeDecision::CardBalanceInquiry::Verification::CardVerificationCode::OrHash
            ).void
          end
          attr_writer :card_verification_code

          # Cardholder address provided in the authorization request and the address on file
          # we verified it against.
          sig do
            returns(
              Increase::RealTimeDecision::CardBalanceInquiry::Verification::CardholderAddress
            )
          end
          attr_reader :cardholder_address

          sig do
            params(
              cardholder_address:
                Increase::RealTimeDecision::CardBalanceInquiry::Verification::CardholderAddress::OrHash
            ).void
          end
          attr_writer :cardholder_address

          # Cardholder name provided in the authorization request.
          sig do
            returns(
              T.nilable(
                Increase::RealTimeDecision::CardBalanceInquiry::Verification::CardholderName
              )
            )
          end
          attr_reader :cardholder_name

          sig do
            params(
              cardholder_name:
                T.nilable(
                  Increase::RealTimeDecision::CardBalanceInquiry::Verification::CardholderName::OrHash
                )
            ).void
          end
          attr_writer :cardholder_name

          # Fields related to verification of cardholder-provided values.
          sig do
            params(
              card_verification_code:
                Increase::RealTimeDecision::CardBalanceInquiry::Verification::CardVerificationCode::OrHash,
              cardholder_address:
                Increase::RealTimeDecision::CardBalanceInquiry::Verification::CardholderAddress::OrHash,
              cardholder_name:
                T.nilable(
                  Increase::RealTimeDecision::CardBalanceInquiry::Verification::CardholderName::OrHash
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
                  Increase::RealTimeDecision::CardBalanceInquiry::Verification::CardVerificationCode,
                cardholder_address:
                  Increase::RealTimeDecision::CardBalanceInquiry::Verification::CardholderAddress,
                cardholder_name:
                  T.nilable(
                    Increase::RealTimeDecision::CardBalanceInquiry::Verification::CardholderName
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
                  Increase::RealTimeDecision::CardBalanceInquiry::Verification::CardVerificationCode,
                  Increase::Internal::AnyHash
                )
              end

            # The result of verifying the Card Verification Code.
            sig do
              returns(
                Increase::RealTimeDecision::CardBalanceInquiry::Verification::CardVerificationCode::Result::TaggedSymbol
              )
            end
            attr_accessor :result

            # Fields related to verification of the Card Verification Code, a 3-digit code on
            # the back of the card.
            sig do
              params(
                result:
                  Increase::RealTimeDecision::CardBalanceInquiry::Verification::CardVerificationCode::Result::OrSymbol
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
                    Increase::RealTimeDecision::CardBalanceInquiry::Verification::CardVerificationCode::Result::TaggedSymbol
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
                    Increase::RealTimeDecision::CardBalanceInquiry::Verification::CardVerificationCode::Result
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              # No card verification code was provided in the authorization request.
              NOT_CHECKED =
                T.let(
                  :not_checked,
                  Increase::RealTimeDecision::CardBalanceInquiry::Verification::CardVerificationCode::Result::TaggedSymbol
                )

              # The card verification code matched the one on file.
              MATCH =
                T.let(
                  :match,
                  Increase::RealTimeDecision::CardBalanceInquiry::Verification::CardVerificationCode::Result::TaggedSymbol
                )

              # The card verification code did not match the one on file.
              NO_MATCH =
                T.let(
                  :no_match,
                  Increase::RealTimeDecision::CardBalanceInquiry::Verification::CardVerificationCode::Result::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Increase::RealTimeDecision::CardBalanceInquiry::Verification::CardVerificationCode::Result::TaggedSymbol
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
                  Increase::RealTimeDecision::CardBalanceInquiry::Verification::CardholderAddress,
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
                Increase::RealTimeDecision::CardBalanceInquiry::Verification::CardholderAddress::Result::TaggedSymbol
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
                  Increase::RealTimeDecision::CardBalanceInquiry::Verification::CardholderAddress::Result::OrSymbol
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
                    Increase::RealTimeDecision::CardBalanceInquiry::Verification::CardholderAddress::Result::TaggedSymbol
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
                    Increase::RealTimeDecision::CardBalanceInquiry::Verification::CardholderAddress::Result
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              # No address information was provided in the authorization request.
              NOT_CHECKED =
                T.let(
                  :not_checked,
                  Increase::RealTimeDecision::CardBalanceInquiry::Verification::CardholderAddress::Result::TaggedSymbol
                )

              # Postal code matches, but the street address does not match or was not provided.
              POSTAL_CODE_MATCH_ADDRESS_NO_MATCH =
                T.let(
                  :postal_code_match_address_no_match,
                  Increase::RealTimeDecision::CardBalanceInquiry::Verification::CardholderAddress::Result::TaggedSymbol
                )

              # Postal code does not match, but the street address matches or was not provided.
              POSTAL_CODE_NO_MATCH_ADDRESS_MATCH =
                T.let(
                  :postal_code_no_match_address_match,
                  Increase::RealTimeDecision::CardBalanceInquiry::Verification::CardholderAddress::Result::TaggedSymbol
                )

              # Postal code and street address match.
              MATCH =
                T.let(
                  :match,
                  Increase::RealTimeDecision::CardBalanceInquiry::Verification::CardholderAddress::Result::TaggedSymbol
                )

              # Postal code and street address do not match.
              NO_MATCH =
                T.let(
                  :no_match,
                  Increase::RealTimeDecision::CardBalanceInquiry::Verification::CardholderAddress::Result::TaggedSymbol
                )

              # Postal code matches, but the street address was not verified. (deprecated)
              POSTAL_CODE_MATCH_ADDRESS_NOT_CHECKED =
                T.let(
                  :postal_code_match_address_not_checked,
                  Increase::RealTimeDecision::CardBalanceInquiry::Verification::CardholderAddress::Result::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Increase::RealTimeDecision::CardBalanceInquiry::Verification::CardholderAddress::Result::TaggedSymbol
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
                  Increase::RealTimeDecision::CardBalanceInquiry::Verification::CardholderName,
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

      # The category of the Real-Time Decision.
      module Category
        extend Increase::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias { T.all(Symbol, Increase::RealTimeDecision::Category) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        # A card is being authorized.
        CARD_AUTHORIZATION_REQUESTED =
          T.let(
            :card_authorization_requested,
            Increase::RealTimeDecision::Category::TaggedSymbol
          )

        # A balance inquiry is being made on a card.
        CARD_BALANCE_INQUIRY_REQUESTED =
          T.let(
            :card_balance_inquiry_requested,
            Increase::RealTimeDecision::Category::TaggedSymbol
          )

        # 3DS authentication is requested.
        CARD_AUTHENTICATION_REQUESTED =
          T.let(
            :card_authentication_requested,
            Increase::RealTimeDecision::Category::TaggedSymbol
          )

        # 3DS authentication challenge requires cardholder involvement.
        CARD_AUTHENTICATION_CHALLENGE_REQUESTED =
          T.let(
            :card_authentication_challenge_requested,
            Increase::RealTimeDecision::Category::TaggedSymbol
          )

        # A card is being loaded into a digital wallet.
        DIGITAL_WALLET_TOKEN_REQUESTED =
          T.let(
            :digital_wallet_token_requested,
            Increase::RealTimeDecision::Category::TaggedSymbol
          )

        # A card is being loaded into a digital wallet and requires cardholder authentication.
        DIGITAL_WALLET_AUTHENTICATION_REQUESTED =
          T.let(
            :digital_wallet_authentication_requested,
            Increase::RealTimeDecision::Category::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[Increase::RealTimeDecision::Category::TaggedSymbol]
          )
        end
        def self.values
        end
      end

      class DigitalWalletAuthentication < Increase::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Increase::RealTimeDecision::DigitalWalletAuthentication,
              Increase::Internal::AnyHash
            )
          end

        # The identifier of the Card that is being tokenized.
        sig { returns(String) }
        attr_accessor :card_id

        # The channel to send the card user their one-time passcode.
        sig do
          returns(
            Increase::RealTimeDecision::DigitalWalletAuthentication::Channel::TaggedSymbol
          )
        end
        attr_accessor :channel

        # The digital wallet app being used.
        sig do
          returns(
            Increase::RealTimeDecision::DigitalWalletAuthentication::DigitalWallet::TaggedSymbol
          )
        end
        attr_accessor :digital_wallet

        # The email to send the one-time passcode to if `channel` is equal to `email`.
        sig { returns(T.nilable(String)) }
        attr_accessor :email

        # The one-time passcode to send the card user.
        sig { returns(String) }
        attr_accessor :one_time_passcode

        # The phone number to send the one-time passcode to if `channel` is equal to
        # `sms`.
        sig { returns(T.nilable(String)) }
        attr_accessor :phone

        # Whether your application successfully delivered the one-time passcode.
        sig do
          returns(
            T.nilable(
              Increase::RealTimeDecision::DigitalWalletAuthentication::Result::TaggedSymbol
            )
          )
        end
        attr_accessor :result

        # Fields related to a digital wallet authentication attempt.
        sig do
          params(
            card_id: String,
            channel:
              Increase::RealTimeDecision::DigitalWalletAuthentication::Channel::OrSymbol,
            digital_wallet:
              Increase::RealTimeDecision::DigitalWalletAuthentication::DigitalWallet::OrSymbol,
            email: T.nilable(String),
            one_time_passcode: String,
            phone: T.nilable(String),
            result:
              T.nilable(
                Increase::RealTimeDecision::DigitalWalletAuthentication::Result::OrSymbol
              )
          ).returns(T.attached_class)
        end
        def self.new(
          # The identifier of the Card that is being tokenized.
          card_id:,
          # The channel to send the card user their one-time passcode.
          channel:,
          # The digital wallet app being used.
          digital_wallet:,
          # The email to send the one-time passcode to if `channel` is equal to `email`.
          email:,
          # The one-time passcode to send the card user.
          one_time_passcode:,
          # The phone number to send the one-time passcode to if `channel` is equal to
          # `sms`.
          phone:,
          # Whether your application successfully delivered the one-time passcode.
          result:
        )
        end

        sig do
          override.returns(
            {
              card_id: String,
              channel:
                Increase::RealTimeDecision::DigitalWalletAuthentication::Channel::TaggedSymbol,
              digital_wallet:
                Increase::RealTimeDecision::DigitalWalletAuthentication::DigitalWallet::TaggedSymbol,
              email: T.nilable(String),
              one_time_passcode: String,
              phone: T.nilable(String),
              result:
                T.nilable(
                  Increase::RealTimeDecision::DigitalWalletAuthentication::Result::TaggedSymbol
                )
            }
          )
        end
        def to_hash
        end

        # The channel to send the card user their one-time passcode.
        module Channel
          extend Increase::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Increase::RealTimeDecision::DigitalWalletAuthentication::Channel
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          # Send one-time passcodes over SMS.
          SMS =
            T.let(
              :sms,
              Increase::RealTimeDecision::DigitalWalletAuthentication::Channel::TaggedSymbol
            )

          # Send one-time passcodes over email.
          EMAIL =
            T.let(
              :email,
              Increase::RealTimeDecision::DigitalWalletAuthentication::Channel::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Increase::RealTimeDecision::DigitalWalletAuthentication::Channel::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        # The digital wallet app being used.
        module DigitalWallet
          extend Increase::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Increase::RealTimeDecision::DigitalWalletAuthentication::DigitalWallet
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          # Apple Pay
          APPLE_PAY =
            T.let(
              :apple_pay,
              Increase::RealTimeDecision::DigitalWalletAuthentication::DigitalWallet::TaggedSymbol
            )

          # Google Pay
          GOOGLE_PAY =
            T.let(
              :google_pay,
              Increase::RealTimeDecision::DigitalWalletAuthentication::DigitalWallet::TaggedSymbol
            )

          # Samsung Pay
          SAMSUNG_PAY =
            T.let(
              :samsung_pay,
              Increase::RealTimeDecision::DigitalWalletAuthentication::DigitalWallet::TaggedSymbol
            )

          # Garmin Pay
          GARMIN_PAY =
            T.let(
              :garmin_pay,
              Increase::RealTimeDecision::DigitalWalletAuthentication::DigitalWallet::TaggedSymbol
            )

          # Unknown
          UNKNOWN =
            T.let(
              :unknown,
              Increase::RealTimeDecision::DigitalWalletAuthentication::DigitalWallet::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Increase::RealTimeDecision::DigitalWalletAuthentication::DigitalWallet::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        # Whether your application successfully delivered the one-time passcode.
        module Result
          extend Increase::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Increase::RealTimeDecision::DigitalWalletAuthentication::Result
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          # Your application successfully delivered the one-time passcode to the cardholder.
          SUCCESS =
            T.let(
              :success,
              Increase::RealTimeDecision::DigitalWalletAuthentication::Result::TaggedSymbol
            )

          # Your application failed to deliver the one-time passcode to the cardholder.
          FAILURE =
            T.let(
              :failure,
              Increase::RealTimeDecision::DigitalWalletAuthentication::Result::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Increase::RealTimeDecision::DigitalWalletAuthentication::Result::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end
      end

      class DigitalWalletToken < Increase::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Increase::RealTimeDecision::DigitalWalletToken,
              Increase::Internal::AnyHash
            )
          end

        # The identifier of the Card that is being tokenized.
        sig { returns(String) }
        attr_accessor :card_id

        # The cardholder adding the card to the digital wallet.
        sig do
          returns(Increase::RealTimeDecision::DigitalWalletToken::Cardholder)
        end
        attr_reader :cardholder

        sig do
          params(
            cardholder:
              Increase::RealTimeDecision::DigitalWalletToken::Cardholder::OrHash
          ).void
        end
        attr_writer :cardholder

        # Whether or not the provisioning request was approved. This will be null until
        # the real time decision is responded to.
        sig do
          returns(
            T.nilable(
              Increase::RealTimeDecision::DigitalWalletToken::Decision::TaggedSymbol
            )
          )
        end
        attr_accessor :decision

        # Device that is being used to provision the digital wallet token.
        sig { returns(Increase::RealTimeDecision::DigitalWalletToken::Device) }
        attr_reader :device

        sig do
          params(
            device:
              Increase::RealTimeDecision::DigitalWalletToken::Device::OrHash
          ).void
        end
        attr_writer :device

        # The digital wallet app being used.
        sig do
          returns(
            Increase::RealTimeDecision::DigitalWalletToken::DigitalWallet::TaggedSymbol
          )
        end
        attr_accessor :digital_wallet

        # The card network the token is being provisioned on.
        sig do
          returns(
            Increase::RealTimeDecision::DigitalWalletToken::Network::TaggedSymbol
          )
        end
        attr_accessor :network

        # How the card number was provided to the digital wallet.
        sig do
          returns(
            T.nilable(
              Increase::RealTimeDecision::DigitalWalletToken::PrimaryAccountNumberSource::TaggedSymbol
            )
          )
        end
        attr_accessor :primary_account_number_source

        # The digital wallet or merchant that requested the token.
        sig do
          returns(
            Increase::RealTimeDecision::DigitalWalletToken::TokenRequestorDetails
          )
        end
        attr_reader :token_requestor_details

        sig do
          params(
            token_requestor_details:
              Increase::RealTimeDecision::DigitalWalletToken::TokenRequestorDetails::OrHash
          ).void
        end
        attr_writer :token_requestor_details

        # Fields related to verification of cardholder-provided values.
        sig do
          returns(Increase::RealTimeDecision::DigitalWalletToken::Verification)
        end
        attr_reader :verification

        sig do
          params(
            verification:
              Increase::RealTimeDecision::DigitalWalletToken::Verification::OrHash
          ).void
        end
        attr_writer :verification

        # Risk scores provided by Visa for the provisioning request. This field will be
        # present in the JSON response if and only if `network` is equal to `visa`.
        sig do
          returns(
            T.nilable(Increase::RealTimeDecision::DigitalWalletToken::Visa)
          )
        end
        attr_reader :visa

        sig do
          params(
            visa:
              T.nilable(
                Increase::RealTimeDecision::DigitalWalletToken::Visa::OrHash
              )
          ).void
        end
        attr_writer :visa

        # Details about the digital wallet.
        sig { returns(Increase::RealTimeDecision::DigitalWalletToken::Wallet) }
        attr_reader :wallet

        sig do
          params(
            wallet:
              Increase::RealTimeDecision::DigitalWalletToken::Wallet::OrHash
          ).void
        end
        attr_writer :wallet

        # Fields related to a digital wallet token provisioning attempt.
        sig do
          params(
            card_id: String,
            cardholder:
              Increase::RealTimeDecision::DigitalWalletToken::Cardholder::OrHash,
            decision:
              T.nilable(
                Increase::RealTimeDecision::DigitalWalletToken::Decision::OrSymbol
              ),
            device:
              Increase::RealTimeDecision::DigitalWalletToken::Device::OrHash,
            digital_wallet:
              Increase::RealTimeDecision::DigitalWalletToken::DigitalWallet::OrSymbol,
            network:
              Increase::RealTimeDecision::DigitalWalletToken::Network::OrSymbol,
            primary_account_number_source:
              T.nilable(
                Increase::RealTimeDecision::DigitalWalletToken::PrimaryAccountNumberSource::OrSymbol
              ),
            token_requestor_details:
              Increase::RealTimeDecision::DigitalWalletToken::TokenRequestorDetails::OrHash,
            verification:
              Increase::RealTimeDecision::DigitalWalletToken::Verification::OrHash,
            visa:
              T.nilable(
                Increase::RealTimeDecision::DigitalWalletToken::Visa::OrHash
              ),
            wallet:
              Increase::RealTimeDecision::DigitalWalletToken::Wallet::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          # The identifier of the Card that is being tokenized.
          card_id:,
          # The cardholder adding the card to the digital wallet.
          cardholder:,
          # Whether or not the provisioning request was approved. This will be null until
          # the real time decision is responded to.
          decision:,
          # Device that is being used to provision the digital wallet token.
          device:,
          # The digital wallet app being used.
          digital_wallet:,
          # The card network the token is being provisioned on.
          network:,
          # How the card number was provided to the digital wallet.
          primary_account_number_source:,
          # The digital wallet or merchant that requested the token.
          token_requestor_details:,
          # Fields related to verification of cardholder-provided values.
          verification:,
          # Risk scores provided by Visa for the provisioning request. This field will be
          # present in the JSON response if and only if `network` is equal to `visa`.
          visa:,
          # Details about the digital wallet.
          wallet:
        )
        end

        sig do
          override.returns(
            {
              card_id: String,
              cardholder:
                Increase::RealTimeDecision::DigitalWalletToken::Cardholder,
              decision:
                T.nilable(
                  Increase::RealTimeDecision::DigitalWalletToken::Decision::TaggedSymbol
                ),
              device: Increase::RealTimeDecision::DigitalWalletToken::Device,
              digital_wallet:
                Increase::RealTimeDecision::DigitalWalletToken::DigitalWallet::TaggedSymbol,
              network:
                Increase::RealTimeDecision::DigitalWalletToken::Network::TaggedSymbol,
              primary_account_number_source:
                T.nilable(
                  Increase::RealTimeDecision::DigitalWalletToken::PrimaryAccountNumberSource::TaggedSymbol
                ),
              token_requestor_details:
                Increase::RealTimeDecision::DigitalWalletToken::TokenRequestorDetails,
              verification:
                Increase::RealTimeDecision::DigitalWalletToken::Verification,
              visa:
                T.nilable(Increase::RealTimeDecision::DigitalWalletToken::Visa),
              wallet: Increase::RealTimeDecision::DigitalWalletToken::Wallet
            }
          )
        end
        def to_hash
        end

        class Cardholder < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::RealTimeDecision::DigitalWalletToken::Cardholder,
                Increase::Internal::AnyHash
              )
            end

          # The cardholder's name, as entered in the digital wallet.
          sig { returns(T.nilable(String)) }
          attr_accessor :name

          # The cardholder adding the card to the digital wallet.
          sig { params(name: T.nilable(String)).returns(T.attached_class) }
          def self.new(
            # The cardholder's name, as entered in the digital wallet.
            name:
          )
          end

          sig { override.returns({ name: T.nilable(String) }) }
          def to_hash
          end
        end

        # Whether or not the provisioning request was approved. This will be null until
        # the real time decision is responded to.
        module Decision
          extend Increase::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Increase::RealTimeDecision::DigitalWalletToken::Decision
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          # Approve the provisioning request.
          APPROVE =
            T.let(
              :approve,
              Increase::RealTimeDecision::DigitalWalletToken::Decision::TaggedSymbol
            )

          # Decline the provisioning request.
          DECLINE =
            T.let(
              :decline,
              Increase::RealTimeDecision::DigitalWalletToken::Decision::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Increase::RealTimeDecision::DigitalWalletToken::Decision::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        class Device < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::RealTimeDecision::DigitalWalletToken::Device,
                Increase::Internal::AnyHash
              )
            end

          # Device type.
          sig do
            returns(
              T.nilable(
                Increase::RealTimeDecision::DigitalWalletToken::Device::DeviceType::TaggedSymbol
              )
            )
          end
          attr_accessor :device_type

          # ID assigned to the device by the digital wallet provider.
          sig { returns(T.nilable(String)) }
          attr_accessor :identifier

          # IP address of the device.
          sig { returns(T.nilable(String)) }
          attr_accessor :ip_address

          # Name of the device, for example "My Work Phone".
          sig { returns(T.nilable(String)) }
          attr_accessor :name

          # Device that is being used to provision the digital wallet token.
          sig do
            params(
              device_type:
                T.nilable(
                  Increase::RealTimeDecision::DigitalWalletToken::Device::DeviceType::OrSymbol
                ),
              identifier: T.nilable(String),
              ip_address: T.nilable(String),
              name: T.nilable(String)
            ).returns(T.attached_class)
          end
          def self.new(
            # Device type.
            device_type:,
            # ID assigned to the device by the digital wallet provider.
            identifier:,
            # IP address of the device.
            ip_address:,
            # Name of the device, for example "My Work Phone".
            name:
          )
          end

          sig do
            override.returns(
              {
                device_type:
                  T.nilable(
                    Increase::RealTimeDecision::DigitalWalletToken::Device::DeviceType::TaggedSymbol
                  ),
                identifier: T.nilable(String),
                ip_address: T.nilable(String),
                name: T.nilable(String)
              }
            )
          end
          def to_hash
          end

          # Device type.
          module DeviceType
            extend Increase::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Increase::RealTimeDecision::DigitalWalletToken::Device::DeviceType
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            # Unknown
            UNKNOWN =
              T.let(
                :unknown,
                Increase::RealTimeDecision::DigitalWalletToken::Device::DeviceType::TaggedSymbol
              )

            # Mobile Phone
            MOBILE_PHONE =
              T.let(
                :mobile_phone,
                Increase::RealTimeDecision::DigitalWalletToken::Device::DeviceType::TaggedSymbol
              )

            # Tablet
            TABLET =
              T.let(
                :tablet,
                Increase::RealTimeDecision::DigitalWalletToken::Device::DeviceType::TaggedSymbol
              )

            # Watch
            WATCH =
              T.let(
                :watch,
                Increase::RealTimeDecision::DigitalWalletToken::Device::DeviceType::TaggedSymbol
              )

            # Mobile Phone or Tablet
            MOBILEPHONE_OR_TABLET =
              T.let(
                :mobilephone_or_tablet,
                Increase::RealTimeDecision::DigitalWalletToken::Device::DeviceType::TaggedSymbol
              )

            # PC
            PC =
              T.let(
                :pc,
                Increase::RealTimeDecision::DigitalWalletToken::Device::DeviceType::TaggedSymbol
              )

            # Household Device
            HOUSEHOLD_DEVICE =
              T.let(
                :household_device,
                Increase::RealTimeDecision::DigitalWalletToken::Device::DeviceType::TaggedSymbol
              )

            # Wearable Device
            WEARABLE_DEVICE =
              T.let(
                :wearable_device,
                Increase::RealTimeDecision::DigitalWalletToken::Device::DeviceType::TaggedSymbol
              )

            # Automobile Device
            AUTOMOBILE_DEVICE =
              T.let(
                :automobile_device,
                Increase::RealTimeDecision::DigitalWalletToken::Device::DeviceType::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Increase::RealTimeDecision::DigitalWalletToken::Device::DeviceType::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        # The digital wallet app being used.
        module DigitalWallet
          extend Increase::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Increase::RealTimeDecision::DigitalWalletToken::DigitalWallet
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          # Apple Pay
          APPLE_PAY =
            T.let(
              :apple_pay,
              Increase::RealTimeDecision::DigitalWalletToken::DigitalWallet::TaggedSymbol
            )

          # Google Pay
          GOOGLE_PAY =
            T.let(
              :google_pay,
              Increase::RealTimeDecision::DigitalWalletToken::DigitalWallet::TaggedSymbol
            )

          # Samsung Pay
          SAMSUNG_PAY =
            T.let(
              :samsung_pay,
              Increase::RealTimeDecision::DigitalWalletToken::DigitalWallet::TaggedSymbol
            )

          # Garmin Pay
          GARMIN_PAY =
            T.let(
              :garmin_pay,
              Increase::RealTimeDecision::DigitalWalletToken::DigitalWallet::TaggedSymbol
            )

          # Unknown
          UNKNOWN =
            T.let(
              :unknown,
              Increase::RealTimeDecision::DigitalWalletToken::DigitalWallet::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Increase::RealTimeDecision::DigitalWalletToken::DigitalWallet::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        # The card network the token is being provisioned on.
        module Network
          extend Increase::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Increase::RealTimeDecision::DigitalWalletToken::Network
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          # Visa
          VISA =
            T.let(
              :visa,
              Increase::RealTimeDecision::DigitalWalletToken::Network::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Increase::RealTimeDecision::DigitalWalletToken::Network::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        # How the card number was provided to the digital wallet.
        module PrimaryAccountNumberSource
          extend Increase::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Increase::RealTimeDecision::DigitalWalletToken::PrimaryAccountNumberSource
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          # The cardholder entered the card number manually.
          KEY_ENTERED =
            T.let(
              :key_entered,
              Increase::RealTimeDecision::DigitalWalletToken::PrimaryAccountNumberSource::TaggedSymbol
            )

          # The card number was already on file with the token requestor.
          ON_FILE =
            T.let(
              :on_file,
              Increase::RealTimeDecision::DigitalWalletToken::PrimaryAccountNumberSource::TaggedSymbol
            )

          # The card was added from your mobile app using push provisioning.
          MOBILE_APP =
            T.let(
              :mobile_app,
              Increase::RealTimeDecision::DigitalWalletToken::PrimaryAccountNumberSource::TaggedSymbol
            )

          # The card number was sourced from an existing token.
          TOKEN =
            T.let(
              :token,
              Increase::RealTimeDecision::DigitalWalletToken::PrimaryAccountNumberSource::TaggedSymbol
            )

          # The card number was read from the chip of the physical card.
          CHIP_DIP =
            T.let(
              :chip_dip,
              Increase::RealTimeDecision::DigitalWalletToken::PrimaryAccountNumberSource::TaggedSymbol
            )

          # The card number was read by tapping the physical card on the device.
          CONTACTLESS_TAP =
            T.let(
              :contactless_tap,
              Increase::RealTimeDecision::DigitalWalletToken::PrimaryAccountNumberSource::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Increase::RealTimeDecision::DigitalWalletToken::PrimaryAccountNumberSource::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        class TokenRequestorDetails < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::RealTimeDecision::DigitalWalletToken::TokenRequestorDetails,
                Increase::Internal::AnyHash
              )
            end

          # The identifier assigned to the token requestor by the card network.
          sig { returns(String) }
          attr_accessor :identifier

          # The name of the token requestor, for example "Apple Inc.".
          sig { returns(T.nilable(String)) }
          attr_accessor :name

          # The digital wallet or merchant that requested the token.
          sig do
            params(identifier: String, name: T.nilable(String)).returns(
              T.attached_class
            )
          end
          def self.new(
            # The identifier assigned to the token requestor by the card network.
            identifier:,
            # The name of the token requestor, for example "Apple Inc.".
            name:
          )
          end

          sig do
            override.returns({ identifier: String, name: T.nilable(String) })
          end
          def to_hash
          end
        end

        class Verification < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::RealTimeDecision::DigitalWalletToken::Verification,
                Increase::Internal::AnyHash
              )
            end

          # Cardholder address provided in the provisioning request and the address on file
          # we verified it against.
          sig do
            returns(
              Increase::RealTimeDecision::DigitalWalletToken::Verification::CardholderAddress
            )
          end
          attr_reader :cardholder_address

          sig do
            params(
              cardholder_address:
                Increase::RealTimeDecision::DigitalWalletToken::Verification::CardholderAddress::OrHash
            ).void
          end
          attr_writer :cardholder_address

          # Fields related to verification of cardholder-provided values.
          sig do
            params(
              cardholder_address:
                Increase::RealTimeDecision::DigitalWalletToken::Verification::CardholderAddress::OrHash
            ).returns(T.attached_class)
          end
          def self.new(
            # Cardholder address provided in the provisioning request and the address on file
            # we verified it against.
            cardholder_address:
          )
          end

          sig do
            override.returns(
              {
                cardholder_address:
                  Increase::RealTimeDecision::DigitalWalletToken::Verification::CardholderAddress
              }
            )
          end
          def to_hash
          end

          class CardholderAddress < Increase::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Increase::RealTimeDecision::DigitalWalletToken::Verification::CardholderAddress,
                  Increase::Internal::AnyHash
                )
              end

            # Line 1 of the address on file for the cardholder.
            sig { returns(T.nilable(String)) }
            attr_accessor :actual_line1

            # The postal code of the address on file for the cardholder.
            sig { returns(T.nilable(String)) }
            attr_accessor :actual_postal_code

            # The cardholder address line 1 provided for verification in the provisioning
            # request.
            sig { returns(T.nilable(String)) }
            attr_accessor :provided_line1

            # The postal code provided for verification in the provisioning request.
            sig { returns(T.nilable(String)) }
            attr_accessor :provided_postal_code

            # The address verification result.
            sig do
              returns(
                Increase::RealTimeDecision::DigitalWalletToken::Verification::CardholderAddress::Result::TaggedSymbol
              )
            end
            attr_accessor :result

            # Cardholder address provided in the provisioning request and the address on file
            # we verified it against.
            sig do
              params(
                actual_line1: T.nilable(String),
                actual_postal_code: T.nilable(String),
                provided_line1: T.nilable(String),
                provided_postal_code: T.nilable(String),
                result:
                  Increase::RealTimeDecision::DigitalWalletToken::Verification::CardholderAddress::Result::OrSymbol
              ).returns(T.attached_class)
            end
            def self.new(
              # Line 1 of the address on file for the cardholder.
              actual_line1:,
              # The postal code of the address on file for the cardholder.
              actual_postal_code:,
              # The cardholder address line 1 provided for verification in the provisioning
              # request.
              provided_line1:,
              # The postal code provided for verification in the provisioning request.
              provided_postal_code:,
              # The address verification result.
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
                    Increase::RealTimeDecision::DigitalWalletToken::Verification::CardholderAddress::Result::TaggedSymbol
                }
              )
            end
            def to_hash
            end

            # The address verification result.
            module Result
              extend Increase::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    Increase::RealTimeDecision::DigitalWalletToken::Verification::CardholderAddress::Result
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              # No address information was provided in the authorization request.
              NOT_CHECKED =
                T.let(
                  :not_checked,
                  Increase::RealTimeDecision::DigitalWalletToken::Verification::CardholderAddress::Result::TaggedSymbol
                )

              # Postal code matches, but the street address does not match or was not provided.
              POSTAL_CODE_MATCH_ADDRESS_NO_MATCH =
                T.let(
                  :postal_code_match_address_no_match,
                  Increase::RealTimeDecision::DigitalWalletToken::Verification::CardholderAddress::Result::TaggedSymbol
                )

              # Postal code does not match, but the street address matches or was not provided.
              POSTAL_CODE_NO_MATCH_ADDRESS_MATCH =
                T.let(
                  :postal_code_no_match_address_match,
                  Increase::RealTimeDecision::DigitalWalletToken::Verification::CardholderAddress::Result::TaggedSymbol
                )

              # Postal code and street address match.
              MATCH =
                T.let(
                  :match,
                  Increase::RealTimeDecision::DigitalWalletToken::Verification::CardholderAddress::Result::TaggedSymbol
                )

              # Postal code and street address do not match.
              NO_MATCH =
                T.let(
                  :no_match,
                  Increase::RealTimeDecision::DigitalWalletToken::Verification::CardholderAddress::Result::TaggedSymbol
                )

              # Postal code matches, but the street address was not verified. (deprecated)
              POSTAL_CODE_MATCH_ADDRESS_NOT_CHECKED =
                T.let(
                  :postal_code_match_address_not_checked,
                  Increase::RealTimeDecision::DigitalWalletToken::Verification::CardholderAddress::Result::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Increase::RealTimeDecision::DigitalWalletToken::Verification::CardholderAddress::Result::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end
        end

        class Visa < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::RealTimeDecision::DigitalWalletToken::Visa,
                Increase::Internal::AnyHash
              )
            end

          # Visa's risk score for the card, based on its transaction history, from 0 to 99.
          # A higher score indicates a higher risk.
          sig { returns(T.nilable(Integer)) }
          attr_accessor :network_risk_score

          # Visa's risk score for the provisioning request, from 1 to 99. A higher score
          # indicates a higher risk.
          sig { returns(T.nilable(Integer)) }
          attr_accessor :provisioning_risk_score

          # Risk scores provided by Visa for the provisioning request. This field will be
          # present in the JSON response if and only if `network` is equal to `visa`.
          sig do
            params(
              network_risk_score: T.nilable(Integer),
              provisioning_risk_score: T.nilable(Integer)
            ).returns(T.attached_class)
          end
          def self.new(
            # Visa's risk score for the card, based on its transaction history, from 0 to 99.
            # A higher score indicates a higher risk.
            network_risk_score:,
            # Visa's risk score for the provisioning request, from 1 to 99. A higher score
            # indicates a higher risk.
            provisioning_risk_score:
          )
          end

          sig do
            override.returns(
              {
                network_risk_score: T.nilable(Integer),
                provisioning_risk_score: T.nilable(Integer)
              }
            )
          end
          def to_hash
          end
        end

        class Wallet < Increase::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Increase::RealTimeDecision::DigitalWalletToken::Wallet,
                Increase::Internal::AnyHash
              )
            end

          # The number of days since the email address was added to the cardholder's digital
          # wallet account, up to 999.
          sig { returns(T.nilable(Integer)) }
          attr_accessor :account_email_age_days

          # An identifier for the cardholder's account with the digital wallet.
          sig { returns(T.nilable(String)) }
          attr_accessor :account_identifier

          # How much the digital wallet trusts the cardholder's account, from 1 to 5. A
          # higher score indicates more trust.
          sig { returns(T.nilable(Integer)) }
          attr_accessor :account_score

          # How much the digital wallet trusts the device the card is being added to, from 1
          # to 5. A higher score indicates more trust.
          sig { returns(T.nilable(Integer)) }
          attr_accessor :device_score

          # A hash of the email address on the cardholder's digital wallet account.
          sig { returns(T.nilable(String)) }
          attr_accessor :email_hash

          # Details about the digital wallet.
          sig do
            params(
              account_email_age_days: T.nilable(Integer),
              account_identifier: T.nilable(String),
              account_score: T.nilable(Integer),
              device_score: T.nilable(Integer),
              email_hash: T.nilable(String)
            ).returns(T.attached_class)
          end
          def self.new(
            # The number of days since the email address was added to the cardholder's digital
            # wallet account, up to 999.
            account_email_age_days:,
            # An identifier for the cardholder's account with the digital wallet.
            account_identifier:,
            # How much the digital wallet trusts the cardholder's account, from 1 to 5. A
            # higher score indicates more trust.
            account_score:,
            # How much the digital wallet trusts the device the card is being added to, from 1
            # to 5. A higher score indicates more trust.
            device_score:,
            # A hash of the email address on the cardholder's digital wallet account.
            email_hash:
          )
          end

          sig do
            override.returns(
              {
                account_email_age_days: T.nilable(Integer),
                account_identifier: T.nilable(String),
                account_score: T.nilable(Integer),
                device_score: T.nilable(Integer),
                email_hash: T.nilable(String)
              }
            )
          end
          def to_hash
          end
        end
      end

      # The status of the Real-Time Decision.
      module Status
        extend Increase::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias { T.all(Symbol, Increase::RealTimeDecision::Status) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        # The decision is pending action via real-time webhook.
        PENDING =
          T.let(:pending, Increase::RealTimeDecision::Status::TaggedSymbol)

        # Your webhook actioned the real-time decision.
        RESPONDED =
          T.let(:responded, Increase::RealTimeDecision::Status::TaggedSymbol)

        # Your webhook failed to respond to the authorization in time.
        TIMED_OUT =
          T.let(:timed_out, Increase::RealTimeDecision::Status::TaggedSymbol)

        sig do
          override.returns(
            T::Array[Increase::RealTimeDecision::Status::TaggedSymbol]
          )
        end
        def self.values
        end
      end

      # A constant representing the object's type. For this resource it will always be
      # `real_time_decision`.
      module Type
        extend Increase::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias { T.all(Symbol, Increase::RealTimeDecision::Type) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        REAL_TIME_DECISION =
          T.let(
            :real_time_decision,
            Increase::RealTimeDecision::Type::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[Increase::RealTimeDecision::Type::TaggedSymbol]
          )
        end
        def self.values
        end
      end
    end
  end
end
