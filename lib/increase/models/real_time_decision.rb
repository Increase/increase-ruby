# frozen_string_literal: true

module Increase
  module Models
    # @see Increase::Resources::RealTimeDecisions#retrieve
    class RealTimeDecision < Increase::Internal::Type::BaseModel
      # @!attribute id
      #   The Real-Time Decision identifier.
      #
      #   @return [String]
      required :id, String

      # @!attribute card_authentication
      #   Fields related to a 3DS authentication attempt.
      #
      #   @return [Increase::Models::RealTimeDecision::CardAuthentication, nil]
      required :card_authentication, -> { Increase::RealTimeDecision::CardAuthentication }, nil?: true

      # @!attribute card_authentication_challenge
      #   Fields related to a 3DS authentication challenge.
      #
      #   @return [Increase::Models::RealTimeDecision::CardAuthenticationChallenge, nil]
      required :card_authentication_challenge,
               -> { Increase::RealTimeDecision::CardAuthenticationChallenge },
               nil?: true

      # @!attribute card_authorization
      #   Fields related to a card authorization.
      #
      #   @return [Increase::Models::RealTimeDecision::CardAuthorization, nil]
      required :card_authorization, -> { Increase::RealTimeDecision::CardAuthorization }, nil?: true

      # @!attribute card_balance_inquiry
      #   Fields related to a card balance inquiry.
      #
      #   @return [Increase::Models::RealTimeDecision::CardBalanceInquiry, nil]
      required :card_balance_inquiry, -> { Increase::RealTimeDecision::CardBalanceInquiry }, nil?: true

      # @!attribute category
      #   The category of the Real-Time Decision.
      #
      #   @return [Symbol, Increase::Models::RealTimeDecision::Category]
      required :category, enum: -> { Increase::RealTimeDecision::Category }

      # @!attribute created_at
      #   The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
      #   the Real-Time Decision was created.
      #
      #   @return [Time]
      required :created_at, Time

      # @!attribute digital_wallet_authentication
      #   Fields related to a digital wallet authentication attempt.
      #
      #   @return [Increase::Models::RealTimeDecision::DigitalWalletAuthentication, nil]
      required :digital_wallet_authentication,
               -> { Increase::RealTimeDecision::DigitalWalletAuthentication },
               nil?: true

      # @!attribute digital_wallet_token
      #   Fields related to a digital wallet token provisioning attempt.
      #
      #   @return [Increase::Models::RealTimeDecision::DigitalWalletToken, nil]
      required :digital_wallet_token, -> { Increase::RealTimeDecision::DigitalWalletToken }, nil?: true

      # @!attribute status
      #   The status of the Real-Time Decision.
      #
      #   @return [Symbol, Increase::Models::RealTimeDecision::Status]
      required :status, enum: -> { Increase::RealTimeDecision::Status }

      # @!attribute timeout_at
      #   The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
      #   your application can no longer respond to the Real-Time Decision.
      #
      #   @return [Time]
      required :timeout_at, Time

      # @!attribute type
      #   A constant representing the object's type. For this resource it will always be
      #   `real_time_decision`.
      #
      #   @return [Symbol, Increase::Models::RealTimeDecision::Type]
      required :type, enum: -> { Increase::RealTimeDecision::Type }

      # @!method initialize(id:, card_authentication:, card_authentication_challenge:, card_authorization:, card_balance_inquiry:, category:, created_at:, digital_wallet_authentication:, digital_wallet_token:, status:, timeout_at:, type:)
      #   Real Time Decisions are created when your application needs to take action in
      #   real-time to some event such as a card authorization. For more information, see
      #   our
      #   [Real-Time Decisions guide](https://increase.com/documentation/real-time-decisions).
      #
      #   @param id [String] The Real-Time Decision identifier.
      #
      #   @param card_authentication [Increase::Models::RealTimeDecision::CardAuthentication, nil]
      #     Fields related to a 3DS authentication attempt.
      #
      #   @param card_authentication_challenge [Increase::Models::RealTimeDecision::CardAuthenticationChallenge, nil]
      #     Fields related to a 3DS authentication challenge.
      #
      #   @param card_authorization [Increase::Models::RealTimeDecision::CardAuthorization, nil]
      #     Fields related to a card authorization.
      #
      #   @param card_balance_inquiry [Increase::Models::RealTimeDecision::CardBalanceInquiry, nil]
      #     Fields related to a card balance inquiry.
      #
      #   @param category [Symbol, Increase::Models::RealTimeDecision::Category]
      #     The category of the Real-Time Decision.
      #
      #   @param created_at [Time]
      #     The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
      #     the Real-Time Decision was created.
      #
      #   @param digital_wallet_authentication [Increase::Models::RealTimeDecision::DigitalWalletAuthentication, nil]
      #     Fields related to a digital wallet authentication attempt.
      #
      #   @param digital_wallet_token [Increase::Models::RealTimeDecision::DigitalWalletToken, nil]
      #     Fields related to a digital wallet token provisioning attempt.
      #
      #   @param status [Symbol, Increase::Models::RealTimeDecision::Status] The status of the Real-Time Decision.
      #
      #   @param timeout_at [Time]
      #     The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
      #     your application can no longer respond to the Real-Time Decision.
      #
      #   @param type [Symbol, Increase::Models::RealTimeDecision::Type]
      #     A constant representing the object's type. For this resource it will always be
      #     `real_time_decision`.

      # @see Increase::Models::RealTimeDecision#card_authentication
      class CardAuthentication < Increase::Internal::Type::BaseModel
        # @!attribute access_control_server_transaction_identifier
        #   A unique identifier assigned by the Access Control Server (us) for this
        #   transaction.
        #
        #   @return [String]
        required :access_control_server_transaction_identifier, String

        # @!attribute account_id
        #   The identifier of the Account the card belongs to.
        #
        #   @return [String]
        required :account_id, String

        # @!attribute billing_address_city
        #   The city of the cardholder billing address associated with the card used for
        #   this purchase.
        #
        #   @return [String, nil]
        required :billing_address_city, String, nil?: true

        # @!attribute billing_address_country
        #   The country of the cardholder billing address associated with the card used for
        #   this purchase.
        #
        #   @return [String, nil]
        required :billing_address_country, String, nil?: true

        # @!attribute billing_address_line1
        #   The first line of the cardholder billing address associated with the card used
        #   for this purchase.
        #
        #   @return [String, nil]
        required :billing_address_line1, String, nil?: true

        # @!attribute billing_address_line2
        #   The second line of the cardholder billing address associated with the card used
        #   for this purchase.
        #
        #   @return [String, nil]
        required :billing_address_line2, String, nil?: true

        # @!attribute billing_address_line3
        #   The third line of the cardholder billing address associated with the card used
        #   for this purchase.
        #
        #   @return [String, nil]
        required :billing_address_line3, String, nil?: true

        # @!attribute billing_address_postal_code
        #   The postal code of the cardholder billing address associated with the card used
        #   for this purchase.
        #
        #   @return [String, nil]
        required :billing_address_postal_code, String, nil?: true

        # @!attribute billing_address_state
        #   The US state of the cardholder billing address associated with the card used for
        #   this purchase.
        #
        #   @return [String, nil]
        required :billing_address_state, String, nil?: true

        # @!attribute card_id
        #   The identifier of the Card.
        #
        #   @return [String]
        required :card_id, String

        # @!attribute cardholder_email
        #   The email address of the cardholder.
        #
        #   @return [String, nil]
        required :cardholder_email, String, nil?: true

        # @!attribute cardholder_name
        #   The name of the cardholder.
        #
        #   @return [String, nil]
        required :cardholder_name, String, nil?: true

        # @!attribute decision
        #   Whether or not the authentication attempt was approved.
        #
        #   @return [Symbol, Increase::Models::RealTimeDecision::CardAuthentication::Decision, nil]
        required :decision, enum: -> { Increase::RealTimeDecision::CardAuthentication::Decision }, nil?: true

        # @!attribute device_channel
        #   The device channel of the card authentication attempt.
        #
        #   @return [Increase::Models::RealTimeDecision::CardAuthentication::DeviceChannel]
        required :device_channel, -> { Increase::RealTimeDecision::CardAuthentication::DeviceChannel }

        # @!attribute directory_server_transaction_identifier
        #   A unique identifier assigned by the Directory Server (the card network) for this
        #   transaction.
        #
        #   @return [String]
        required :directory_server_transaction_identifier, String

        # @!attribute merchant_acceptor_id
        #   The merchant identifier (commonly abbreviated as MID) of the merchant the card
        #   is transacting with.
        #
        #   @return [String, nil]
        required :merchant_acceptor_id, String, nil?: true

        # @!attribute merchant_category_code
        #   The Merchant Category Code (commonly abbreviated as MCC) of the merchant the
        #   card is transacting with.
        #
        #   @return [String, nil]
        required :merchant_category_code, String, nil?: true

        # @!attribute merchant_country
        #   The country the merchant resides in.
        #
        #   @return [String, nil]
        required :merchant_country, String, nil?: true

        # @!attribute merchant_name
        #   The name of the merchant.
        #
        #   @return [String, nil]
        required :merchant_name, String, nil?: true

        # @!attribute message_category
        #   The message category of the card authentication attempt.
        #
        #   @return [Increase::Models::RealTimeDecision::CardAuthentication::MessageCategory]
        required :message_category, -> { Increase::RealTimeDecision::CardAuthentication::MessageCategory }

        # @!attribute prior_authenticated_card_payment_id
        #   The ID of a prior Card Authentication that the requestor used to authenticate
        #   this cardholder for a previous transaction.
        #
        #   @return [String, nil]
        required :prior_authenticated_card_payment_id, String, nil?: true

        # @!attribute requestor_authentication_indicator
        #   The 3DS requestor authentication indicator describes why the authentication
        #   attempt is performed, such as for a recurring transaction.
        #
        #   @return [Symbol, Increase::Models::RealTimeDecision::CardAuthentication::RequestorAuthenticationIndicator, nil]
        required :requestor_authentication_indicator,
                 enum: -> {
                   Increase::RealTimeDecision::CardAuthentication::RequestorAuthenticationIndicator
                 },
                 nil?: true

        # @!attribute requestor_challenge_indicator
        #   Indicates whether a challenge is requested for this transaction.
        #
        #   @return [Symbol, Increase::Models::RealTimeDecision::CardAuthentication::RequestorChallengeIndicator, nil]
        required :requestor_challenge_indicator,
                 enum: -> { Increase::RealTimeDecision::CardAuthentication::RequestorChallengeIndicator },
                 nil?: true

        # @!attribute requestor_name
        #   The name of the 3DS requestor.
        #
        #   @return [String]
        required :requestor_name, String

        # @!attribute requestor_url
        #   The URL of the 3DS requestor.
        #
        #   @return [String]
        required :requestor_url, String

        # @!attribute shipping_address_city
        #   The city of the shipping address associated with this purchase.
        #
        #   @return [String, nil]
        required :shipping_address_city, String, nil?: true

        # @!attribute shipping_address_country
        #   The country of the shipping address associated with this purchase.
        #
        #   @return [String, nil]
        required :shipping_address_country, String, nil?: true

        # @!attribute shipping_address_line1
        #   The first line of the shipping address associated with this purchase.
        #
        #   @return [String, nil]
        required :shipping_address_line1, String, nil?: true

        # @!attribute shipping_address_line2
        #   The second line of the shipping address associated with this purchase.
        #
        #   @return [String, nil]
        required :shipping_address_line2, String, nil?: true

        # @!attribute shipping_address_line3
        #   The third line of the shipping address associated with this purchase.
        #
        #   @return [String, nil]
        required :shipping_address_line3, String, nil?: true

        # @!attribute shipping_address_postal_code
        #   The postal code of the shipping address associated with this purchase.
        #
        #   @return [String, nil]
        required :shipping_address_postal_code, String, nil?: true

        # @!attribute shipping_address_state
        #   The US state of the shipping address associated with this purchase.
        #
        #   @return [String, nil]
        required :shipping_address_state, String, nil?: true

        # @!attribute three_d_secure_server_transaction_identifier
        #   A unique identifier assigned by the 3DS Server initiating the authentication
        #   attempt for this transaction.
        #
        #   @return [String]
        required :three_d_secure_server_transaction_identifier, String

        # @!attribute upcoming_card_payment_id
        #   The identifier of the Card Payment this authentication attempt will belong to.
        #   Available in the API once the card authentication has completed.
        #
        #   @return [String]
        required :upcoming_card_payment_id, String

        # @!method initialize(access_control_server_transaction_identifier:, account_id:, billing_address_city:, billing_address_country:, billing_address_line1:, billing_address_line2:, billing_address_line3:, billing_address_postal_code:, billing_address_state:, card_id:, cardholder_email:, cardholder_name:, decision:, device_channel:, directory_server_transaction_identifier:, merchant_acceptor_id:, merchant_category_code:, merchant_country:, merchant_name:, message_category:, prior_authenticated_card_payment_id:, requestor_authentication_indicator:, requestor_challenge_indicator:, requestor_name:, requestor_url:, shipping_address_city:, shipping_address_country:, shipping_address_line1:, shipping_address_line2:, shipping_address_line3:, shipping_address_postal_code:, shipping_address_state:, three_d_secure_server_transaction_identifier:, upcoming_card_payment_id:)
        #   Fields related to a 3DS authentication attempt.
        #
        #   @param access_control_server_transaction_identifier [String]
        #     A unique identifier assigned by the Access Control Server (us) for this
        #     transaction.
        #
        #   @param account_id [String] The identifier of the Account the card belongs to.
        #
        #   @param billing_address_city [String, nil]
        #     The city of the cardholder billing address associated with the card used for
        #     this purchase.
        #
        #   @param billing_address_country [String, nil]
        #     The country of the cardholder billing address associated with the card used for
        #     this purchase.
        #
        #   @param billing_address_line1 [String, nil]
        #     The first line of the cardholder billing address associated with the card used
        #     for this purchase.
        #
        #   @param billing_address_line2 [String, nil]
        #     The second line of the cardholder billing address associated with the card used
        #     for this purchase.
        #
        #   @param billing_address_line3 [String, nil]
        #     The third line of the cardholder billing address associated with the card used
        #     for this purchase.
        #
        #   @param billing_address_postal_code [String, nil]
        #     The postal code of the cardholder billing address associated with the card used
        #     for this purchase.
        #
        #   @param billing_address_state [String, nil]
        #     The US state of the cardholder billing address associated with the card used for
        #     this purchase.
        #
        #   @param card_id [String] The identifier of the Card.
        #
        #   @param cardholder_email [String, nil] The email address of the cardholder.
        #
        #   @param cardholder_name [String, nil] The name of the cardholder.
        #
        #   @param decision [Symbol, Increase::Models::RealTimeDecision::CardAuthentication::Decision, nil]
        #     Whether or not the authentication attempt was approved.
        #
        #   @param device_channel [Increase::Models::RealTimeDecision::CardAuthentication::DeviceChannel]
        #     The device channel of the card authentication attempt.
        #
        #   @param directory_server_transaction_identifier [String]
        #     A unique identifier assigned by the Directory Server (the card network) for this
        #     transaction.
        #
        #   @param merchant_acceptor_id [String, nil]
        #     The merchant identifier (commonly abbreviated as MID) of the merchant the card
        #     is transacting with.
        #
        #   @param merchant_category_code [String, nil]
        #     The Merchant Category Code (commonly abbreviated as MCC) of the merchant the
        #     card is transacting with.
        #
        #   @param merchant_country [String, nil] The country the merchant resides in.
        #
        #   @param merchant_name [String, nil] The name of the merchant.
        #
        #   @param message_category [Increase::Models::RealTimeDecision::CardAuthentication::MessageCategory]
        #     The message category of the card authentication attempt.
        #
        #   @param prior_authenticated_card_payment_id [String, nil]
        #     The ID of a prior Card Authentication that the requestor used to authenticate
        #     this cardholder for a previous transaction.
        #
        #   @param requestor_authentication_indicator [Symbol, Increase::Models::RealTimeDecision::CardAuthentication::RequestorAuthenticationIndicator, nil]
        #     The 3DS requestor authentication indicator describes why the authentication
        #     attempt is performed, such as for a recurring transaction.
        #
        #   @param requestor_challenge_indicator [Symbol, Increase::Models::RealTimeDecision::CardAuthentication::RequestorChallengeIndicator, nil]
        #     Indicates whether a challenge is requested for this transaction.
        #
        #   @param requestor_name [String] The name of the 3DS requestor.
        #
        #   @param requestor_url [String] The URL of the 3DS requestor.
        #
        #   @param shipping_address_city [String, nil] The city of the shipping address associated with this purchase.
        #
        #   @param shipping_address_country [String, nil]
        #     The country of the shipping address associated with this purchase.
        #
        #   @param shipping_address_line1 [String, nil]
        #     The first line of the shipping address associated with this purchase.
        #
        #   @param shipping_address_line2 [String, nil]
        #     The second line of the shipping address associated with this purchase.
        #
        #   @param shipping_address_line3 [String, nil]
        #     The third line of the shipping address associated with this purchase.
        #
        #   @param shipping_address_postal_code [String, nil]
        #     The postal code of the shipping address associated with this purchase.
        #
        #   @param shipping_address_state [String, nil]
        #     The US state of the shipping address associated with this purchase.
        #
        #   @param three_d_secure_server_transaction_identifier [String]
        #     A unique identifier assigned by the 3DS Server initiating the authentication
        #     attempt for this transaction.
        #
        #   @param upcoming_card_payment_id [String]
        #     The identifier of the Card Payment this authentication attempt will belong to.
        #     Available in the API once the card authentication has completed.

        # Whether or not the authentication attempt was approved.
        #
        # @see Increase::Models::RealTimeDecision::CardAuthentication#decision
        module Decision
          extend Increase::Internal::Type::Enum

          # Approve the authentication attempt without triggering a challenge.
          APPROVE = :approve

          # Request further validation before approving the authentication attempt.
          CHALLENGE = :challenge

          # Deny the authentication attempt.
          DENY = :deny

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see Increase::Models::RealTimeDecision::CardAuthentication#device_channel
        class DeviceChannel < Increase::Internal::Type::BaseModel
          # @!attribute browser
          #   Fields specific to the browser device channel.
          #
          #   @return [Increase::Models::RealTimeDecision::CardAuthentication::DeviceChannel::Browser, nil]
          required :browser,
                   -> { Increase::RealTimeDecision::CardAuthentication::DeviceChannel::Browser },
                   nil?: true

          # @!attribute category
          #   The category of the device channel.
          #
          #   @return [Symbol, Increase::Models::RealTimeDecision::CardAuthentication::DeviceChannel::Category]
          required :category, enum: -> { Increase::RealTimeDecision::CardAuthentication::DeviceChannel::Category }

          # @!attribute merchant_initiated
          #   Fields specific to merchant initiated transactions.
          #
          #   @return [Increase::Models::RealTimeDecision::CardAuthentication::DeviceChannel::MerchantInitiated, nil]
          required :merchant_initiated,
                   -> { Increase::RealTimeDecision::CardAuthentication::DeviceChannel::MerchantInitiated },
                   nil?: true

          # @!method initialize(browser:, category:, merchant_initiated:)
          #   The device channel of the card authentication attempt.
          #
          #   @param browser [Increase::Models::RealTimeDecision::CardAuthentication::DeviceChannel::Browser, nil]
          #     Fields specific to the browser device channel.
          #
          #   @param category [Symbol, Increase::Models::RealTimeDecision::CardAuthentication::DeviceChannel::Category]
          #     The category of the device channel.
          #
          #   @param merchant_initiated [Increase::Models::RealTimeDecision::CardAuthentication::DeviceChannel::MerchantInitiated, nil]
          #     Fields specific to merchant initiated transactions.

          # @see Increase::Models::RealTimeDecision::CardAuthentication::DeviceChannel#browser
          class Browser < Increase::Internal::Type::BaseModel
            # @!attribute accept_header
            #   The accept header from the cardholder's browser.
            #
            #   @return [String, nil]
            required :accept_header, String, nil?: true

            # @!attribute ip_address
            #   The IP address of the cardholder's browser.
            #
            #   @return [String, nil]
            required :ip_address, String, nil?: true

            # @!attribute javascript_enabled
            #   Whether JavaScript is enabled in the cardholder's browser.
            #
            #   @return [Symbol, Increase::Models::RealTimeDecision::CardAuthentication::DeviceChannel::Browser::JavascriptEnabled, nil]
            required :javascript_enabled,
                     enum: -> {
                       Increase::RealTimeDecision::CardAuthentication::DeviceChannel::Browser::JavascriptEnabled
                     },
                     nil?: true

            # @!attribute language
            #   The language of the cardholder's browser.
            #
            #   @return [String, nil]
            required :language, String, nil?: true

            # @!attribute user_agent
            #   The user agent of the cardholder's browser.
            #
            #   @return [String, nil]
            required :user_agent, String, nil?: true

            # @!method initialize(accept_header:, ip_address:, javascript_enabled:, language:, user_agent:)
            #   Fields specific to the browser device channel.
            #
            #   @param accept_header [String, nil] The accept header from the cardholder's browser.
            #
            #   @param ip_address [String, nil] The IP address of the cardholder's browser.
            #
            #   @param javascript_enabled [Symbol, Increase::Models::RealTimeDecision::CardAuthentication::DeviceChannel::Browser::JavascriptEnabled, nil]
            #     Whether JavaScript is enabled in the cardholder's browser.
            #
            #   @param language [String, nil] The language of the cardholder's browser.
            #
            #   @param user_agent [String, nil] The user agent of the cardholder's browser.

            # Whether JavaScript is enabled in the cardholder's browser.
            #
            # @see Increase::Models::RealTimeDecision::CardAuthentication::DeviceChannel::Browser#javascript_enabled
            module JavascriptEnabled
              extend Increase::Internal::Type::Enum

              # JavaScript is enabled in the cardholder's browser.
              ENABLED = :enabled

              # JavaScript is not enabled in the cardholder's browser.
              DISABLED = :disabled

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # The category of the device channel.
          #
          # @see Increase::Models::RealTimeDecision::CardAuthentication::DeviceChannel#category
          module Category
            extend Increase::Internal::Type::Enum

            # The authentication attempt was made from an app.
            APP = :app

            # The authentication attempt was made from a browser.
            BROWSER = :browser

            # The authentication attempt was initiated by the 3DS Requestor.
            THREE_DS_REQUESTOR_INITIATED = :three_ds_requestor_initiated

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see Increase::Models::RealTimeDecision::CardAuthentication::DeviceChannel#merchant_initiated
          class MerchantInitiated < Increase::Internal::Type::BaseModel
            # @!attribute indicator
            #   The merchant initiated indicator for the transaction.
            #
            #   @return [Symbol, Increase::Models::RealTimeDecision::CardAuthentication::DeviceChannel::MerchantInitiated::Indicator]
            required :indicator,
                     enum: -> { Increase::RealTimeDecision::CardAuthentication::DeviceChannel::MerchantInitiated::Indicator }

            # @!method initialize(indicator:)
            #   Fields specific to merchant initiated transactions.
            #
            #   @param indicator [Symbol, Increase::Models::RealTimeDecision::CardAuthentication::DeviceChannel::MerchantInitiated::Indicator]
            #     The merchant initiated indicator for the transaction.

            # The merchant initiated indicator for the transaction.
            #
            # @see Increase::Models::RealTimeDecision::CardAuthentication::DeviceChannel::MerchantInitiated#indicator
            module Indicator
              extend Increase::Internal::Type::Enum

              # Recurring transaction.
              RECURRING_TRANSACTION = :recurring_transaction

              # Installment transaction.
              INSTALLMENT_TRANSACTION = :installment_transaction

              # Add card.
              ADD_CARD = :add_card

              # Maintain card information.
              MAINTAIN_CARD_INFORMATION = :maintain_card_information

              # Account verification.
              ACCOUNT_VERIFICATION = :account_verification

              # Split or delayed shipment.
              SPLIT_DELAYED_SHIPMENT = :split_delayed_shipment

              # Top up.
              TOP_UP = :top_up

              # Mail order.
              MAIL_ORDER = :mail_order

              # Telephone order.
              TELEPHONE_ORDER = :telephone_order

              # Whitelist status check.
              WHITELIST_STATUS_CHECK = :whitelist_status_check

              # Other payment.
              OTHER_PAYMENT = :other_payment

              # Billing agreement.
              BILLING_AGREEMENT = :billing_agreement

              # Device binding status check.
              DEVICE_BINDING_STATUS_CHECK = :device_binding_status_check

              # Card security code status check.
              CARD_SECURITY_CODE_STATUS_CHECK = :card_security_code_status_check

              # Delayed shipment.
              DELAYED_SHIPMENT = :delayed_shipment

              # Split payment.
              SPLIT_PAYMENT = :split_payment

              # FIDO credential deletion.
              FIDO_CREDENTIAL_DELETION = :fido_credential_deletion

              # FIDO credential registration.
              FIDO_CREDENTIAL_REGISTRATION = :fido_credential_registration

              # Decoupled authentication fallback.
              DECOUPLED_AUTHENTICATION_FALLBACK = :decoupled_authentication_fallback

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end
        end

        # @see Increase::Models::RealTimeDecision::CardAuthentication#message_category
        class MessageCategory < Increase::Internal::Type::BaseModel
          # @!attribute category
          #   The category of the card authentication attempt.
          #
          #   @return [Symbol, Increase::Models::RealTimeDecision::CardAuthentication::MessageCategory::Category]
          required :category, enum: -> { Increase::RealTimeDecision::CardAuthentication::MessageCategory::Category }

          # @!attribute non_payment
          #   Fields specific to non-payment authentication attempts.
          #
          #   @return [Increase::Models::RealTimeDecision::CardAuthentication::MessageCategory::NonPayment, nil]
          required :non_payment,
                   -> { Increase::RealTimeDecision::CardAuthentication::MessageCategory::NonPayment },
                   nil?: true

          # @!attribute payment
          #   Fields specific to payment authentication attempts.
          #
          #   @return [Increase::Models::RealTimeDecision::CardAuthentication::MessageCategory::Payment, nil]
          required :payment,
                   -> { Increase::RealTimeDecision::CardAuthentication::MessageCategory::Payment },
                   nil?: true

          # @!method initialize(category:, non_payment:, payment:)
          #   The message category of the card authentication attempt.
          #
          #   @param category [Symbol, Increase::Models::RealTimeDecision::CardAuthentication::MessageCategory::Category]
          #     The category of the card authentication attempt.
          #
          #   @param non_payment [Increase::Models::RealTimeDecision::CardAuthentication::MessageCategory::NonPayment, nil]
          #     Fields specific to non-payment authentication attempts.
          #
          #   @param payment [Increase::Models::RealTimeDecision::CardAuthentication::MessageCategory::Payment, nil]
          #     Fields specific to payment authentication attempts.

          # The category of the card authentication attempt.
          #
          # @see Increase::Models::RealTimeDecision::CardAuthentication::MessageCategory#category
          module Category
            extend Increase::Internal::Type::Enum

            # The authentication attempt is for a payment.
            PAYMENT_AUTHENTICATION = :payment_authentication

            # The authentication attempt is not for a payment.
            NON_PAYMENT_AUTHENTICATION = :non_payment_authentication

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see Increase::Models::RealTimeDecision::CardAuthentication::MessageCategory#non_payment
          class NonPayment < Increase::Internal::Type::BaseModel
            # @!method initialize
            #   Fields specific to non-payment authentication attempts.
          end

          # @see Increase::Models::RealTimeDecision::CardAuthentication::MessageCategory#payment
          class Payment < Increase::Internal::Type::BaseModel
            # @!attribute purchase_amount
            #   The purchase amount in minor units.
            #
            #   @return [Integer]
            required :purchase_amount, Integer

            # @!attribute purchase_amount_cardholder_estimated
            #   The purchase amount in the cardholder's currency (i.e., USD) estimated using
            #   daily conversion rates from the card network.
            #
            #   @return [Integer, nil]
            required :purchase_amount_cardholder_estimated, Integer, nil?: true

            # @!attribute purchase_currency
            #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
            #   authentication attempt's purchase currency.
            #
            #   @return [String]
            required :purchase_currency, String

            # @!attribute transaction_type
            #   The type of transaction being authenticated.
            #
            #   @return [Symbol, Increase::Models::RealTimeDecision::CardAuthentication::MessageCategory::Payment::TransactionType, nil]
            required :transaction_type,
                     enum: -> {
                       Increase::RealTimeDecision::CardAuthentication::MessageCategory::Payment::TransactionType
                     },
                     nil?: true

            # @!method initialize(purchase_amount:, purchase_amount_cardholder_estimated:, purchase_currency:, transaction_type:)
            #   Fields specific to payment authentication attempts.
            #
            #   @param purchase_amount [Integer] The purchase amount in minor units.
            #
            #   @param purchase_amount_cardholder_estimated [Integer, nil]
            #     The purchase amount in the cardholder's currency (i.e., USD) estimated using
            #     daily conversion rates from the card network.
            #
            #   @param purchase_currency [String]
            #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
            #     authentication attempt's purchase currency.
            #
            #   @param transaction_type [Symbol, Increase::Models::RealTimeDecision::CardAuthentication::MessageCategory::Payment::TransactionType, nil]
            #     The type of transaction being authenticated.

            # The type of transaction being authenticated.
            #
            # @see Increase::Models::RealTimeDecision::CardAuthentication::MessageCategory::Payment#transaction_type
            module TransactionType
              extend Increase::Internal::Type::Enum

              # Purchase of goods or services.
              GOODS_SERVICE_PURCHASE = :goods_service_purchase

              # Check acceptance.
              CHECK_ACCEPTANCE = :check_acceptance

              # Account funding.
              ACCOUNT_FUNDING = :account_funding

              # Quasi-cash transaction.
              QUASI_CASH_TRANSACTION = :quasi_cash_transaction

              # Prepaid activation and load.
              PREPAID_ACTIVATION_AND_LOAD = :prepaid_activation_and_load

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end
        end

        # The 3DS requestor authentication indicator describes why the authentication
        # attempt is performed, such as for a recurring transaction.
        #
        # @see Increase::Models::RealTimeDecision::CardAuthentication#requestor_authentication_indicator
        module RequestorAuthenticationIndicator
          extend Increase::Internal::Type::Enum

          # The authentication is for a payment transaction.
          PAYMENT_TRANSACTION = :payment_transaction

          # The authentication is for a recurring transaction.
          RECURRING_TRANSACTION = :recurring_transaction

          # The authentication is for an installment transaction.
          INSTALLMENT_TRANSACTION = :installment_transaction

          # The authentication is for adding a card.
          ADD_CARD = :add_card

          # The authentication is for maintaining a card.
          MAINTAIN_CARD = :maintain_card

          # The authentication is for EMV token cardholder verification.
          EMV_TOKEN_CARDHOLDER_VERIFICATION = :emv_token_cardholder_verification

          # The authentication is for a billing agreement.
          BILLING_AGREEMENT = :billing_agreement

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # Indicates whether a challenge is requested for this transaction.
        #
        # @see Increase::Models::RealTimeDecision::CardAuthentication#requestor_challenge_indicator
        module RequestorChallengeIndicator
          extend Increase::Internal::Type::Enum

          # No preference.
          NO_PREFERENCE = :no_preference

          # No challenge requested.
          NO_CHALLENGE_REQUESTED = :no_challenge_requested

          # Challenge requested, 3DS Requestor preference.
          CHALLENGE_REQUESTED_3DS_REQUESTOR_PREFERENCE = :challenge_requested_3ds_requestor_preference

          # Challenge requested, mandate.
          CHALLENGE_REQUESTED_MANDATE = :challenge_requested_mandate

          # No challenge requested, transactional risk analysis already performed.
          NO_CHALLENGE_REQUESTED_TRANSACTIONAL_RISK_ANALYSIS_ALREADY_PERFORMED =
            :no_challenge_requested_transactional_risk_analysis_already_performed

          # No challenge requested, data share only.
          NO_CHALLENGE_REQUESTED_DATA_SHARE_ONLY = :no_challenge_requested_data_share_only

          # No challenge requested, strong consumer authentication already performed.
          NO_CHALLENGE_REQUESTED_STRONG_CONSUMER_AUTHENTICATION_ALREADY_PERFORMED =
            :no_challenge_requested_strong_consumer_authentication_already_performed

          # No challenge requested, utilize whitelist exemption if no challenge required.
          NO_CHALLENGE_REQUESTED_UTILIZE_WHITELIST_EXEMPTION_IF_NO_CHALLENGE_REQUIRED =
            :no_challenge_requested_utilize_whitelist_exemption_if_no_challenge_required

          # Challenge requested, whitelist prompt requested if challenge required.
          CHALLENGE_REQUESTED_WHITELIST_PROMPT_REQUESTED_IF_CHALLENGE_REQUIRED =
            :challenge_requested_whitelist_prompt_requested_if_challenge_required

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end

      # @see Increase::Models::RealTimeDecision#card_authentication_challenge
      class CardAuthenticationChallenge < Increase::Internal::Type::BaseModel
        # @!attribute account_id
        #   The identifier of the Account the card belongs to.
        #
        #   @return [String]
        required :account_id, String

        # @!attribute card_id
        #   The identifier of the Card that is being authenticated.
        #
        #   @return [String]
        required :card_id, String

        # @!attribute card_payment_id
        #   The identifier of the Card Payment this authentication challenge attempt belongs
        #   to.
        #
        #   @return [String]
        required :card_payment_id, String

        # @!attribute one_time_code
        #   The one-time code delivered to the cardholder.
        #
        #   @return [String]
        required :one_time_code, String

        # @!attribute result
        #   Whether or not the challenge was delivered to the cardholder.
        #
        #   @return [Symbol, Increase::Models::RealTimeDecision::CardAuthenticationChallenge::Result, nil]
        required :result,
                 enum: -> {
                   Increase::RealTimeDecision::CardAuthenticationChallenge::Result
                 },
                 nil?: true

        # @!method initialize(account_id:, card_id:, card_payment_id:, one_time_code:, result:)
        #   Fields related to a 3DS authentication challenge.
        #
        #   @param account_id [String] The identifier of the Account the card belongs to.
        #
        #   @param card_id [String] The identifier of the Card that is being authenticated.
        #
        #   @param card_payment_id [String]
        #     The identifier of the Card Payment this authentication challenge attempt belongs
        #     to.
        #
        #   @param one_time_code [String] The one-time code delivered to the cardholder.
        #
        #   @param result [Symbol, Increase::Models::RealTimeDecision::CardAuthenticationChallenge::Result, nil]
        #     Whether or not the challenge was delivered to the cardholder.

        # Whether or not the challenge was delivered to the cardholder.
        #
        # @see Increase::Models::RealTimeDecision::CardAuthenticationChallenge#result
        module Result
          extend Increase::Internal::Type::Enum

          # Your application successfully delivered the one-time code to the cardholder.
          SUCCESS = :success

          # Your application was unable to deliver the one-time code to the cardholder.
          FAILURE = :failure

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end

      # @see Increase::Models::RealTimeDecision#card_authorization
      class CardAuthorization < Increase::Internal::Type::BaseModel
        # @!attribute account_id
        #   The identifier of the Account the authorization will debit.
        #
        #   @return [String]
        required :account_id, String

        # @!attribute additional_amounts
        #   Additional amounts associated with the card authorization, such as ATM surcharge
        #   fees. These are usually a subset of the `amount` field and are used to provide
        #   more detailed information about the transaction.
        #
        #   @return [Increase::Models::RealTimeDecision::CardAuthorization::AdditionalAmounts]
        required :additional_amounts, -> { Increase::RealTimeDecision::CardAuthorization::AdditionalAmounts }

        # @!attribute approval
        #   Present if and only if `decision` is `approve`. Contains information related to
        #   the approval of the authorization.
        #
        #   @return [Increase::Models::RealTimeDecision::CardAuthorization::Approval, nil]
        required :approval, -> { Increase::RealTimeDecision::CardAuthorization::Approval }, nil?: true

        # @!attribute card_id
        #   The identifier of the Card that is being authorized.
        #
        #   @return [String]
        required :card_id, String

        # @!attribute decision
        #   Whether or not the authorization was approved.
        #
        #   @return [Symbol, Increase::Models::RealTimeDecision::CardAuthorization::Decision, nil]
        required :decision, enum: -> { Increase::RealTimeDecision::CardAuthorization::Decision }, nil?: true

        # @!attribute decline
        #   Present if and only if `decision` is `decline`. Contains information related to
        #   the reason the authorization was declined.
        #
        #   @return [Increase::Models::RealTimeDecision::CardAuthorization::Decline, nil]
        required :decline, -> { Increase::RealTimeDecision::CardAuthorization::Decline }, nil?: true

        # @!attribute digital_wallet_token_id
        #   If the authorization was made via a Digital Wallet Token (such as an Apple Pay
        #   purchase), the identifier of the token that was used.
        #
        #   @return [String, nil]
        required :digital_wallet_token_id, String, nil?: true

        # @!attribute direction
        #   The direction describes the direction the funds will move, either from the
        #   cardholder to the merchant or from the merchant to the cardholder.
        #
        #   @return [Symbol, Increase::Models::RealTimeDecision::CardAuthorization::Direction]
        required :direction, enum: -> { Increase::RealTimeDecision::CardAuthorization::Direction }

        # @!attribute healthcare
        #   The healthcare-related fields for this authorization. Only present for specific
        #   programs.
        #
        #   @return [Increase::Models::RealTimeDecision::CardAuthorization::Healthcare, nil]
        required :healthcare, -> { Increase::RealTimeDecision::CardAuthorization::Healthcare }, nil?: true

        # @!attribute merchant_acceptor_id
        #   The merchant identifier (commonly abbreviated as MID) of the merchant the card
        #   is transacting with.
        #
        #   @return [String]
        required :merchant_acceptor_id, String

        # @!attribute merchant_category_code
        #   The Merchant Category Code (commonly abbreviated as MCC) of the merchant the
        #   card is transacting with.
        #
        #   @return [String]
        required :merchant_category_code, String

        # @!attribute merchant_city
        #   The city the merchant resides in.
        #
        #   @return [String, nil]
        required :merchant_city, String, nil?: true

        # @!attribute merchant_country
        #   The country the merchant resides in.
        #
        #   @return [String]
        required :merchant_country, String

        # @!attribute merchant_descriptor
        #   The merchant descriptor of the merchant the card is transacting with.
        #
        #   @return [String]
        required :merchant_descriptor, String

        # @!attribute merchant_postal_code
        #   The merchant's postal code. For US merchants this is either a 5-digit or 9-digit
        #   ZIP code, where the first 5 and last 4 are separated by a dash.
        #
        #   @return [String, nil]
        required :merchant_postal_code, String, nil?: true

        # @!attribute merchant_state
        #   The state the merchant resides in.
        #
        #   @return [String, nil]
        required :merchant_state, String, nil?: true

        # @!attribute network_details
        #   Fields specific to the `network`.
        #
        #   @return [Increase::Models::RealTimeDecision::CardAuthorization::NetworkDetails]
        required :network_details, -> { Increase::RealTimeDecision::CardAuthorization::NetworkDetails }

        # @!attribute network_identifiers
        #   Network-specific identifiers for a specific request or transaction.
        #
        #   @return [Increase::Models::RealTimeDecision::CardAuthorization::NetworkIdentifiers]
        required :network_identifiers, -> { Increase::RealTimeDecision::CardAuthorization::NetworkIdentifiers }

        # @!attribute network_risk_score
        #   The risk score generated by the card network. For Visa this is the Visa Advanced
        #   Authorization risk score, from 0 to 99, where 99 is the riskiest. For Pulse the
        #   score is from 0 to 999, where 999 is the riskiest.
        #
        #   @return [Integer, nil]
        required :network_risk_score, Integer, nil?: true

        # @!attribute original_card_payment_id
        #   The identifier of the Card Payment containing the original authorization or card
        #   validation this transaction references. For a merchant-initiated transaction,
        #   this is the Card Payment from when the card was first stored, which is typically
        #   where the CVV2 was verified. The reference this is derived from is supplied by
        #   the merchant or their acquirer, so it is not guaranteed to be present.
        #
        #   @return [String, nil]
        required :original_card_payment_id, String, nil?: true

        # @!attribute partial_approval_capability
        #   Whether or not the authorization supports partial approvals.
        #
        #   @return [Symbol, Increase::Models::RealTimeDecision::CardAuthorization::PartialApprovalCapability]
        required :partial_approval_capability,
                 enum: -> { Increase::RealTimeDecision::CardAuthorization::PartialApprovalCapability }

        # @!attribute physical_card_id
        #   If the authorization was made in-person with a physical card, the Physical Card
        #   that was used.
        #
        #   @return [String, nil]
        required :physical_card_id, String, nil?: true

        # @!attribute presentment_amount
        #   The amount of the attempted authorization in the currency the card user sees at
        #   the time of purchase, in the minor unit of that currency. For dollars, for
        #   example, this is cents.
        #
        #   @return [Integer]
        required :presentment_amount, Integer

        # @!attribute presentment_currency
        #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the currency the
        #   user sees at the time of purchase.
        #
        #   @return [String]
        required :presentment_currency, String

        # @!attribute processing_category
        #   The processing category describes the intent behind the authorization, such as
        #   whether it was used for bill payments or an automatic fuel dispenser.
        #
        #   @return [Symbol, Increase::Models::RealTimeDecision::CardAuthorization::ProcessingCategory]
        required :processing_category,
                 enum: -> { Increase::RealTimeDecision::CardAuthorization::ProcessingCategory }

        # @!attribute request_details
        #   Fields specific to the type of request, such as an incremental authorization.
        #
        #   @return [Increase::Models::RealTimeDecision::CardAuthorization::RequestDetails]
        required :request_details, -> { Increase::RealTimeDecision::CardAuthorization::RequestDetails }

        # @!attribute settlement_amount
        #   The amount of the attempted authorization in the currency it will be settled in.
        #   This currency is the same as that of the Account the card belongs to.
        #
        #   @return [Integer]
        required :settlement_amount, Integer

        # @!attribute settlement_currency
        #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the currency the
        #   transaction will be settled in.
        #
        #   @return [String]
        required :settlement_currency, String

        # @!attribute terminal_id
        #   The terminal identifier (commonly abbreviated as TID) of the terminal the card
        #   is transacting with.
        #
        #   @return [String, nil]
        required :terminal_id, String, nil?: true

        # @!attribute upcoming_card_payment_id
        #   The identifier of the Card Payment this authorization will belong to. Available
        #   in the API once the card authorization has completed.
        #
        #   @return [String]
        required :upcoming_card_payment_id, String

        # @!attribute verification
        #   Fields related to verification of cardholder-provided values.
        #
        #   @return [Increase::Models::RealTimeDecision::CardAuthorization::Verification]
        required :verification, -> { Increase::RealTimeDecision::CardAuthorization::Verification }

        # @!method initialize(account_id:, additional_amounts:, approval:, card_id:, decision:, decline:, digital_wallet_token_id:, direction:, healthcare:, merchant_acceptor_id:, merchant_category_code:, merchant_city:, merchant_country:, merchant_descriptor:, merchant_postal_code:, merchant_state:, network_details:, network_identifiers:, network_risk_score:, original_card_payment_id:, partial_approval_capability:, physical_card_id:, presentment_amount:, presentment_currency:, processing_category:, request_details:, settlement_amount:, settlement_currency:, terminal_id:, upcoming_card_payment_id:, verification:)
        #   Fields related to a card authorization.
        #
        #   @param account_id [String] The identifier of the Account the authorization will debit.
        #
        #   @param additional_amounts [Increase::Models::RealTimeDecision::CardAuthorization::AdditionalAmounts]
        #     Additional amounts associated with the card authorization, such as ATM surcharge
        #     fees. These are usually a subset of the `amount` field and are used to provide
        #     more detailed information about the transaction.
        #
        #   @param approval [Increase::Models::RealTimeDecision::CardAuthorization::Approval, nil]
        #     Present if and only if `decision` is `approve`. Contains information related to
        #     the approval of the authorization.
        #
        #   @param card_id [String] The identifier of the Card that is being authorized.
        #
        #   @param decision [Symbol, Increase::Models::RealTimeDecision::CardAuthorization::Decision, nil]
        #     Whether or not the authorization was approved.
        #
        #   @param decline [Increase::Models::RealTimeDecision::CardAuthorization::Decline, nil]
        #     Present if and only if `decision` is `decline`. Contains information related to
        #     the reason the authorization was declined.
        #
        #   @param digital_wallet_token_id [String, nil]
        #     If the authorization was made via a Digital Wallet Token (such as an Apple Pay
        #     purchase), the identifier of the token that was used.
        #
        #   @param direction [Symbol, Increase::Models::RealTimeDecision::CardAuthorization::Direction]
        #     The direction describes the direction the funds will move, either from the
        #     cardholder to the merchant or from the merchant to the cardholder.
        #
        #   @param healthcare [Increase::Models::RealTimeDecision::CardAuthorization::Healthcare, nil]
        #     The healthcare-related fields for this authorization. Only present for specific
        #     programs.
        #
        #   @param merchant_acceptor_id [String]
        #     The merchant identifier (commonly abbreviated as MID) of the merchant the card
        #     is transacting with.
        #
        #   @param merchant_category_code [String]
        #     The Merchant Category Code (commonly abbreviated as MCC) of the merchant the
        #     card is transacting with.
        #
        #   @param merchant_city [String, nil] The city the merchant resides in.
        #
        #   @param merchant_country [String] The country the merchant resides in.
        #
        #   @param merchant_descriptor [String] The merchant descriptor of the merchant the card is transacting with.
        #
        #   @param merchant_postal_code [String, nil]
        #     The merchant's postal code. For US merchants this is either a 5-digit or 9-digit
        #     ZIP code, where the first 5 and last 4 are separated by a dash.
        #
        #   @param merchant_state [String, nil] The state the merchant resides in.
        #
        #   @param network_details [Increase::Models::RealTimeDecision::CardAuthorization::NetworkDetails]
        #     Fields specific to the `network`.
        #
        #   @param network_identifiers [Increase::Models::RealTimeDecision::CardAuthorization::NetworkIdentifiers]
        #     Network-specific identifiers for a specific request or transaction.
        #
        #   @param network_risk_score [Integer, nil]
        #     The risk score generated by the card network. For Visa this is the Visa Advanced
        #     Authorization risk score, from 0 to 99, where 99 is the riskiest. For Pulse the
        #     score is from 0 to 999, where 999 is the riskiest.
        #
        #   @param original_card_payment_id [String, nil]
        #     The identifier of the Card Payment containing the original authorization or card
        #     validation this transaction references. For a merchant-initiated transaction,
        #     this is the Card Payment from when the card was first stored, which is typically
        #     where the CVV2 was verified. The reference this is derived from is supplied by
        #     the merchant or their acquirer, so it is not guaranteed to be present.
        #
        #   @param partial_approval_capability [Symbol, Increase::Models::RealTimeDecision::CardAuthorization::PartialApprovalCapability]
        #     Whether or not the authorization supports partial approvals.
        #
        #   @param physical_card_id [String, nil]
        #     If the authorization was made in-person with a physical card, the Physical Card
        #     that was used.
        #
        #   @param presentment_amount [Integer]
        #     The amount of the attempted authorization in the currency the card user sees at
        #     the time of purchase, in the minor unit of that currency. For dollars, for
        #     example, this is cents.
        #
        #   @param presentment_currency [String]
        #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the currency the
        #     user sees at the time of purchase.
        #
        #   @param processing_category [Symbol, Increase::Models::RealTimeDecision::CardAuthorization::ProcessingCategory]
        #     The processing category describes the intent behind the authorization, such as
        #     whether it was used for bill payments or an automatic fuel dispenser.
        #
        #   @param request_details [Increase::Models::RealTimeDecision::CardAuthorization::RequestDetails]
        #     Fields specific to the type of request, such as an incremental authorization.
        #
        #   @param settlement_amount [Integer]
        #     The amount of the attempted authorization in the currency it will be settled in.
        #     This currency is the same as that of the Account the card belongs to.
        #
        #   @param settlement_currency [String]
        #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the currency the
        #     transaction will be settled in.
        #
        #   @param terminal_id [String, nil]
        #     The terminal identifier (commonly abbreviated as TID) of the terminal the card
        #     is transacting with.
        #
        #   @param upcoming_card_payment_id [String]
        #     The identifier of the Card Payment this authorization will belong to. Available
        #     in the API once the card authorization has completed.
        #
        #   @param verification [Increase::Models::RealTimeDecision::CardAuthorization::Verification]
        #     Fields related to verification of cardholder-provided values.

        # @see Increase::Models::RealTimeDecision::CardAuthorization#additional_amounts
        class AdditionalAmounts < Increase::Internal::Type::BaseModel
          # @!attribute clinic
          #   The part of this transaction amount that was for clinic-related services.
          #
          #   @return [Increase::Models::RealTimeDecision::CardAuthorization::AdditionalAmounts::Clinic, nil]
          required :clinic,
                   -> { Increase::RealTimeDecision::CardAuthorization::AdditionalAmounts::Clinic },
                   nil?: true

          # @!attribute dental
          #   The part of this transaction amount that was for dental-related services.
          #
          #   @return [Increase::Models::RealTimeDecision::CardAuthorization::AdditionalAmounts::Dental, nil]
          required :dental,
                   -> { Increase::RealTimeDecision::CardAuthorization::AdditionalAmounts::Dental },
                   nil?: true

          # @!attribute original
          #   The original pre-authorized amount.
          #
          #   @return [Increase::Models::RealTimeDecision::CardAuthorization::AdditionalAmounts::Original, nil]
          required :original,
                   -> { Increase::RealTimeDecision::CardAuthorization::AdditionalAmounts::Original },
                   nil?: true

          # @!attribute prescription
          #   The part of this transaction amount that was for healthcare prescriptions.
          #
          #   @return [Increase::Models::RealTimeDecision::CardAuthorization::AdditionalAmounts::Prescription, nil]
          required :prescription,
                   -> { Increase::RealTimeDecision::CardAuthorization::AdditionalAmounts::Prescription },
                   nil?: true

          # @!attribute surcharge
          #   The surcharge amount charged for this transaction by the merchant.
          #
          #   @return [Increase::Models::RealTimeDecision::CardAuthorization::AdditionalAmounts::Surcharge, nil]
          required :surcharge,
                   -> { Increase::RealTimeDecision::CardAuthorization::AdditionalAmounts::Surcharge },
                   nil?: true

          # @!attribute total_cumulative
          #   The total amount of a series of incremental authorizations, optionally provided.
          #
          #   @return [Increase::Models::RealTimeDecision::CardAuthorization::AdditionalAmounts::TotalCumulative, nil]
          required :total_cumulative,
                   -> { Increase::RealTimeDecision::CardAuthorization::AdditionalAmounts::TotalCumulative },
                   nil?: true

          # @!attribute total_healthcare
          #   The total amount of healthcare-related additional amounts.
          #
          #   @return [Increase::Models::RealTimeDecision::CardAuthorization::AdditionalAmounts::TotalHealthcare, nil]
          required :total_healthcare,
                   -> { Increase::RealTimeDecision::CardAuthorization::AdditionalAmounts::TotalHealthcare },
                   nil?: true

          # @!attribute transit
          #   The part of this transaction amount that was for transit-related services.
          #
          #   @return [Increase::Models::RealTimeDecision::CardAuthorization::AdditionalAmounts::Transit, nil]
          required :transit,
                   -> { Increase::RealTimeDecision::CardAuthorization::AdditionalAmounts::Transit },
                   nil?: true

          # @!attribute unknown
          #   An unknown additional amount.
          #
          #   @return [Increase::Models::RealTimeDecision::CardAuthorization::AdditionalAmounts::Unknown, nil]
          required :unknown,
                   -> { Increase::RealTimeDecision::CardAuthorization::AdditionalAmounts::Unknown },
                   nil?: true

          # @!attribute vision
          #   The part of this transaction amount that was for vision-related services.
          #
          #   @return [Increase::Models::RealTimeDecision::CardAuthorization::AdditionalAmounts::Vision, nil]
          required :vision,
                   -> { Increase::RealTimeDecision::CardAuthorization::AdditionalAmounts::Vision },
                   nil?: true

          # @!method initialize(clinic:, dental:, original:, prescription:, surcharge:, total_cumulative:, total_healthcare:, transit:, unknown:, vision:)
          #   Additional amounts associated with the card authorization, such as ATM surcharge
          #   fees. These are usually a subset of the `amount` field and are used to provide
          #   more detailed information about the transaction.
          #
          #   @param clinic [Increase::Models::RealTimeDecision::CardAuthorization::AdditionalAmounts::Clinic, nil]
          #     The part of this transaction amount that was for clinic-related services.
          #
          #   @param dental [Increase::Models::RealTimeDecision::CardAuthorization::AdditionalAmounts::Dental, nil]
          #     The part of this transaction amount that was for dental-related services.
          #
          #   @param original [Increase::Models::RealTimeDecision::CardAuthorization::AdditionalAmounts::Original, nil]
          #     The original pre-authorized amount.
          #
          #   @param prescription [Increase::Models::RealTimeDecision::CardAuthorization::AdditionalAmounts::Prescription, nil]
          #     The part of this transaction amount that was for healthcare prescriptions.
          #
          #   @param surcharge [Increase::Models::RealTimeDecision::CardAuthorization::AdditionalAmounts::Surcharge, nil]
          #     The surcharge amount charged for this transaction by the merchant.
          #
          #   @param total_cumulative [Increase::Models::RealTimeDecision::CardAuthorization::AdditionalAmounts::TotalCumulative, nil]
          #     The total amount of a series of incremental authorizations, optionally provided.
          #
          #   @param total_healthcare [Increase::Models::RealTimeDecision::CardAuthorization::AdditionalAmounts::TotalHealthcare, nil]
          #     The total amount of healthcare-related additional amounts.
          #
          #   @param transit [Increase::Models::RealTimeDecision::CardAuthorization::AdditionalAmounts::Transit, nil]
          #     The part of this transaction amount that was for transit-related services.
          #
          #   @param unknown [Increase::Models::RealTimeDecision::CardAuthorization::AdditionalAmounts::Unknown, nil]
          #     An unknown additional amount.
          #
          #   @param vision [Increase::Models::RealTimeDecision::CardAuthorization::AdditionalAmounts::Vision, nil]
          #     The part of this transaction amount that was for vision-related services.

          # @see Increase::Models::RealTimeDecision::CardAuthorization::AdditionalAmounts#clinic
          class Clinic < Increase::Internal::Type::BaseModel
            # @!attribute amount
            #   The amount in minor units of the `currency` field. The amount is positive if it
            #   is added to the amount (such as an ATM surcharge fee) and negative if it is
            #   subtracted from the amount (such as a discount).
            #
            #   @return [Integer]
            required :amount, Integer

            # @!attribute currency
            #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
            #   amount's currency.
            #
            #   @return [String]
            required :currency, String

            # @!method initialize(amount:, currency:)
            #   The part of this transaction amount that was for clinic-related services.
            #
            #   @param amount [Integer]
            #     The amount in minor units of the `currency` field. The amount is positive if it
            #     is added to the amount (such as an ATM surcharge fee) and negative if it is
            #     subtracted from the amount (such as a discount).
            #
            #   @param currency [String]
            #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
            #     amount's currency.
          end

          # @see Increase::Models::RealTimeDecision::CardAuthorization::AdditionalAmounts#dental
          class Dental < Increase::Internal::Type::BaseModel
            # @!attribute amount
            #   The amount in minor units of the `currency` field. The amount is positive if it
            #   is added to the amount (such as an ATM surcharge fee) and negative if it is
            #   subtracted from the amount (such as a discount).
            #
            #   @return [Integer]
            required :amount, Integer

            # @!attribute currency
            #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
            #   amount's currency.
            #
            #   @return [String]
            required :currency, String

            # @!method initialize(amount:, currency:)
            #   The part of this transaction amount that was for dental-related services.
            #
            #   @param amount [Integer]
            #     The amount in minor units of the `currency` field. The amount is positive if it
            #     is added to the amount (such as an ATM surcharge fee) and negative if it is
            #     subtracted from the amount (such as a discount).
            #
            #   @param currency [String]
            #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
            #     amount's currency.
          end

          # @see Increase::Models::RealTimeDecision::CardAuthorization::AdditionalAmounts#original
          class Original < Increase::Internal::Type::BaseModel
            # @!attribute amount
            #   The amount in minor units of the `currency` field. The amount is positive if it
            #   is added to the amount (such as an ATM surcharge fee) and negative if it is
            #   subtracted from the amount (such as a discount).
            #
            #   @return [Integer]
            required :amount, Integer

            # @!attribute currency
            #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
            #   amount's currency.
            #
            #   @return [String]
            required :currency, String

            # @!method initialize(amount:, currency:)
            #   The original pre-authorized amount.
            #
            #   @param amount [Integer]
            #     The amount in minor units of the `currency` field. The amount is positive if it
            #     is added to the amount (such as an ATM surcharge fee) and negative if it is
            #     subtracted from the amount (such as a discount).
            #
            #   @param currency [String]
            #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
            #     amount's currency.
          end

          # @see Increase::Models::RealTimeDecision::CardAuthorization::AdditionalAmounts#prescription
          class Prescription < Increase::Internal::Type::BaseModel
            # @!attribute amount
            #   The amount in minor units of the `currency` field. The amount is positive if it
            #   is added to the amount (such as an ATM surcharge fee) and negative if it is
            #   subtracted from the amount (such as a discount).
            #
            #   @return [Integer]
            required :amount, Integer

            # @!attribute currency
            #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
            #   amount's currency.
            #
            #   @return [String]
            required :currency, String

            # @!method initialize(amount:, currency:)
            #   The part of this transaction amount that was for healthcare prescriptions.
            #
            #   @param amount [Integer]
            #     The amount in minor units of the `currency` field. The amount is positive if it
            #     is added to the amount (such as an ATM surcharge fee) and negative if it is
            #     subtracted from the amount (such as a discount).
            #
            #   @param currency [String]
            #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
            #     amount's currency.
          end

          # @see Increase::Models::RealTimeDecision::CardAuthorization::AdditionalAmounts#surcharge
          class Surcharge < Increase::Internal::Type::BaseModel
            # @!attribute amount
            #   The amount in minor units of the `currency` field. The amount is positive if it
            #   is added to the amount (such as an ATM surcharge fee) and negative if it is
            #   subtracted from the amount (such as a discount).
            #
            #   @return [Integer]
            required :amount, Integer

            # @!attribute currency
            #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
            #   amount's currency.
            #
            #   @return [String]
            required :currency, String

            # @!method initialize(amount:, currency:)
            #   The surcharge amount charged for this transaction by the merchant.
            #
            #   @param amount [Integer]
            #     The amount in minor units of the `currency` field. The amount is positive if it
            #     is added to the amount (such as an ATM surcharge fee) and negative if it is
            #     subtracted from the amount (such as a discount).
            #
            #   @param currency [String]
            #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
            #     amount's currency.
          end

          # @see Increase::Models::RealTimeDecision::CardAuthorization::AdditionalAmounts#total_cumulative
          class TotalCumulative < Increase::Internal::Type::BaseModel
            # @!attribute amount
            #   The amount in minor units of the `currency` field. The amount is positive if it
            #   is added to the amount (such as an ATM surcharge fee) and negative if it is
            #   subtracted from the amount (such as a discount).
            #
            #   @return [Integer]
            required :amount, Integer

            # @!attribute currency
            #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
            #   amount's currency.
            #
            #   @return [String]
            required :currency, String

            # @!method initialize(amount:, currency:)
            #   The total amount of a series of incremental authorizations, optionally provided.
            #
            #   @param amount [Integer]
            #     The amount in minor units of the `currency` field. The amount is positive if it
            #     is added to the amount (such as an ATM surcharge fee) and negative if it is
            #     subtracted from the amount (such as a discount).
            #
            #   @param currency [String]
            #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
            #     amount's currency.
          end

          # @see Increase::Models::RealTimeDecision::CardAuthorization::AdditionalAmounts#total_healthcare
          class TotalHealthcare < Increase::Internal::Type::BaseModel
            # @!attribute amount
            #   The amount in minor units of the `currency` field. The amount is positive if it
            #   is added to the amount (such as an ATM surcharge fee) and negative if it is
            #   subtracted from the amount (such as a discount).
            #
            #   @return [Integer]
            required :amount, Integer

            # @!attribute currency
            #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
            #   amount's currency.
            #
            #   @return [String]
            required :currency, String

            # @!method initialize(amount:, currency:)
            #   The total amount of healthcare-related additional amounts.
            #
            #   @param amount [Integer]
            #     The amount in minor units of the `currency` field. The amount is positive if it
            #     is added to the amount (such as an ATM surcharge fee) and negative if it is
            #     subtracted from the amount (such as a discount).
            #
            #   @param currency [String]
            #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
            #     amount's currency.
          end

          # @see Increase::Models::RealTimeDecision::CardAuthorization::AdditionalAmounts#transit
          class Transit < Increase::Internal::Type::BaseModel
            # @!attribute amount
            #   The amount in minor units of the `currency` field. The amount is positive if it
            #   is added to the amount (such as an ATM surcharge fee) and negative if it is
            #   subtracted from the amount (such as a discount).
            #
            #   @return [Integer]
            required :amount, Integer

            # @!attribute currency
            #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
            #   amount's currency.
            #
            #   @return [String]
            required :currency, String

            # @!method initialize(amount:, currency:)
            #   The part of this transaction amount that was for transit-related services.
            #
            #   @param amount [Integer]
            #     The amount in minor units of the `currency` field. The amount is positive if it
            #     is added to the amount (such as an ATM surcharge fee) and negative if it is
            #     subtracted from the amount (such as a discount).
            #
            #   @param currency [String]
            #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
            #     amount's currency.
          end

          # @see Increase::Models::RealTimeDecision::CardAuthorization::AdditionalAmounts#unknown
          class Unknown < Increase::Internal::Type::BaseModel
            # @!attribute amount
            #   The amount in minor units of the `currency` field. The amount is positive if it
            #   is added to the amount (such as an ATM surcharge fee) and negative if it is
            #   subtracted from the amount (such as a discount).
            #
            #   @return [Integer]
            required :amount, Integer

            # @!attribute currency
            #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
            #   amount's currency.
            #
            #   @return [String]
            required :currency, String

            # @!method initialize(amount:, currency:)
            #   An unknown additional amount.
            #
            #   @param amount [Integer]
            #     The amount in minor units of the `currency` field. The amount is positive if it
            #     is added to the amount (such as an ATM surcharge fee) and negative if it is
            #     subtracted from the amount (such as a discount).
            #
            #   @param currency [String]
            #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
            #     amount's currency.
          end

          # @see Increase::Models::RealTimeDecision::CardAuthorization::AdditionalAmounts#vision
          class Vision < Increase::Internal::Type::BaseModel
            # @!attribute amount
            #   The amount in minor units of the `currency` field. The amount is positive if it
            #   is added to the amount (such as an ATM surcharge fee) and negative if it is
            #   subtracted from the amount (such as a discount).
            #
            #   @return [Integer]
            required :amount, Integer

            # @!attribute currency
            #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
            #   amount's currency.
            #
            #   @return [String]
            required :currency, String

            # @!method initialize(amount:, currency:)
            #   The part of this transaction amount that was for vision-related services.
            #
            #   @param amount [Integer]
            #     The amount in minor units of the `currency` field. The amount is positive if it
            #     is added to the amount (such as an ATM surcharge fee) and negative if it is
            #     subtracted from the amount (such as a discount).
            #
            #   @param currency [String]
            #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
            #     amount's currency.
          end
        end

        # @see Increase::Models::RealTimeDecision::CardAuthorization#approval
        class Approval < Increase::Internal::Type::BaseModel
          # @!attribute partial_amount
          #   If the authorization was partially approved, this field contains the approved
          #   amount in the minor unit of the settlement currency.
          #
          #   @return [Integer, nil]
          required :partial_amount, Integer, nil?: true

          # @!method initialize(partial_amount:)
          #   Present if and only if `decision` is `approve`. Contains information related to
          #   the approval of the authorization.
          #
          #   @param partial_amount [Integer, nil]
          #     If the authorization was partially approved, this field contains the approved
          #     amount in the minor unit of the settlement currency.
        end

        # Whether or not the authorization was approved.
        #
        # @see Increase::Models::RealTimeDecision::CardAuthorization#decision
        module Decision
          extend Increase::Internal::Type::Enum

          # Approve the authorization.
          APPROVE = :approve

          # Decline the authorization.
          DECLINE = :decline

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see Increase::Models::RealTimeDecision::CardAuthorization#decline
        class Decline < Increase::Internal::Type::BaseModel
          # @!attribute reason
          #   The reason the authorization was declined.
          #
          #   @return [Symbol, Increase::Models::RealTimeDecision::CardAuthorization::Decline::Reason]
          required :reason, enum: -> { Increase::RealTimeDecision::CardAuthorization::Decline::Reason }

          # @!method initialize(reason:)
          #   Present if and only if `decision` is `decline`. Contains information related to
          #   the reason the authorization was declined.
          #
          #   @param reason [Symbol, Increase::Models::RealTimeDecision::CardAuthorization::Decline::Reason]
          #     The reason the authorization was declined.

          # The reason the authorization was declined.
          #
          # @see Increase::Models::RealTimeDecision::CardAuthorization::Decline#reason
          module Reason
            extend Increase::Internal::Type::Enum

            # The cardholder does not have sufficient funds to cover the transaction. The merchant may attempt to process the transaction again.
            INSUFFICIENT_FUNDS = :insufficient_funds

            # This type of transaction is not allowed for this card. This transaction should not be retried.
            TRANSACTION_NEVER_ALLOWED = :transaction_never_allowed

            # The transaction amount exceeds the cardholder's approval limit. The merchant may attempt to process the transaction again.
            EXCEEDS_APPROVAL_LIMIT = :exceeds_approval_limit

            # The card has been temporarily disabled or not yet activated. The merchant may attempt to process the transaction again.
            CARD_TEMPORARILY_DISABLED = :card_temporarily_disabled

            # The transaction is suspected to be fraudulent. The merchant may attempt to process the transaction again.
            SUSPECTED_FRAUD = :suspected_fraud

            # Additional customer authentication is required to complete the transaction, such as 3DS.
            ADDITIONAL_CUSTOMER_AUTHENTICATION_REQUIRED = :additional_customer_authentication_required

            # The transaction was declined for another reason. The merchant may attempt to process the transaction again. This should be used sparingly.
            OTHER = :other

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # The direction describes the direction the funds will move, either from the
        # cardholder to the merchant or from the merchant to the cardholder.
        #
        # @see Increase::Models::RealTimeDecision::CardAuthorization#direction
        module Direction
          extend Increase::Internal::Type::Enum

          # A regular card authorization where funds are debited from the cardholder.
          SETTLEMENT = :settlement

          # A refund card authorization, sometimes referred to as a credit voucher authorization, where funds are credited to the cardholder.
          REFUND = :refund

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see Increase::Models::RealTimeDecision::CardAuthorization#healthcare
        class Healthcare < Increase::Internal::Type::BaseModel
          # @!attribute merchant_ninety_percent_eligibility
          #   The merchant's eligibility under the Internal Revenue Service's 90% Rule for
          #   Flexible Spending Account (FSA) and Health Savings Account (HSA) eligible
          #   products. The eligibility is determined based on the list of merchants
          #   maintained by the Special Interest Group for IIAS Standards (SIGIS).
          #
          #   @return [Symbol, Increase::Models::RealTimeDecision::CardAuthorization::Healthcare::MerchantNinetyPercentEligibility]
          required :merchant_ninety_percent_eligibility,
                   enum: -> { Increase::RealTimeDecision::CardAuthorization::Healthcare::MerchantNinetyPercentEligibility }

          # @!method initialize(merchant_ninety_percent_eligibility:)
          #   The healthcare-related fields for this authorization. Only present for specific
          #   programs.
          #
          #   @param merchant_ninety_percent_eligibility [Symbol, Increase::Models::RealTimeDecision::CardAuthorization::Healthcare::MerchantNinetyPercentEligibility]
          #     The merchant's eligibility under the Internal Revenue Service's 90% Rule for
          #     Flexible Spending Account (FSA) and Health Savings Account (HSA) eligible
          #     products. The eligibility is determined based on the list of merchants
          #     maintained by the Special Interest Group for IIAS Standards (SIGIS).

          # The merchant's eligibility under the Internal Revenue Service's 90% Rule for
          # Flexible Spending Account (FSA) and Health Savings Account (HSA) eligible
          # products. The eligibility is determined based on the list of merchants
          # maintained by the Special Interest Group for IIAS Standards (SIGIS).
          #
          # @see Increase::Models::RealTimeDecision::CardAuthorization::Healthcare#merchant_ninety_percent_eligibility
          module MerchantNinetyPercentEligibility
            extend Increase::Internal::Type::Enum

            # The merchant is eligible for treatment under the 90% rule.
            ELIGIBLE = :eligible

            # The merchant is not eligible for treatment under the 90% rule.
            NOT_ELIGIBLE = :not_eligible

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # @see Increase::Models::RealTimeDecision::CardAuthorization#network_details
        class NetworkDetails < Increase::Internal::Type::BaseModel
          # @!attribute category
          #   The payment network used to process this card authorization.
          #
          #   @return [Symbol, Increase::Models::RealTimeDecision::CardAuthorization::NetworkDetails::Category]
          required :category, enum: -> { Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Category }

          # @!attribute pulse
          #   Fields specific to the `pulse` network.
          #
          #   @return [Increase::Models::RealTimeDecision::CardAuthorization::NetworkDetails::Pulse, nil]
          required :pulse,
                   -> {
                     Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Pulse
                   },
                   nil?: true

          # @!attribute visa
          #   Fields specific to the `visa` network.
          #
          #   @return [Increase::Models::RealTimeDecision::CardAuthorization::NetworkDetails::Visa, nil]
          required :visa,
                   -> {
                     Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa
                   },
                   nil?: true

          # @!method initialize(category:, pulse:, visa:)
          #   Fields specific to the `network`.
          #
          #   @param category [Symbol, Increase::Models::RealTimeDecision::CardAuthorization::NetworkDetails::Category]
          #     The payment network used to process this card authorization.
          #
          #   @param pulse [Increase::Models::RealTimeDecision::CardAuthorization::NetworkDetails::Pulse, nil]
          #     Fields specific to the `pulse` network.
          #
          #   @param visa [Increase::Models::RealTimeDecision::CardAuthorization::NetworkDetails::Visa, nil]
          #     Fields specific to the `visa` network.

          # The payment network used to process this card authorization.
          #
          # @see Increase::Models::RealTimeDecision::CardAuthorization::NetworkDetails#category
          module Category
            extend Increase::Internal::Type::Enum

            # Visa
            VISA = :visa

            # Pulse
            PULSE = :pulse

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see Increase::Models::RealTimeDecision::CardAuthorization::NetworkDetails#pulse
          class Pulse < Increase::Internal::Type::BaseModel
            # @!method initialize
            #   Fields specific to the `pulse` network.
          end

          # @see Increase::Models::RealTimeDecision::CardAuthorization::NetworkDetails#visa
          class Visa < Increase::Internal::Type::BaseModel
            # @!attribute electronic_commerce_indicator
            #   For electronic commerce transactions, this identifies the level of security used
            #   in obtaining the customer's payment credential. For mail or telephone order
            #   transactions, identifies the type of mail or telephone order.
            #
            #   @return [Symbol, Increase::Models::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::ElectronicCommerceIndicator, nil]
            required :electronic_commerce_indicator,
                     enum: -> {
                       Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::ElectronicCommerceIndicator
                     },
                     nil?: true

            # @!attribute fleet
            #   Fleet details reported by the merchant with the authorization request. The
            #   quantity and type of fuel are not known until fueling completes and are reported
            #   on the Card Fuel Confirmation and Card Settlement.
            #
            #   @return [Increase::Models::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet, nil]
            required :fleet,
                     -> { Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet },
                     nil?: true

            # @!attribute point_of_service_entry_mode
            #   The method used to enter the cardholder's primary account number and card
            #   expiration date.
            #
            #   @return [Symbol, Increase::Models::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::PointOfServiceEntryMode, nil]
            required :point_of_service_entry_mode,
                     enum: -> {
                       Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::PointOfServiceEntryMode
                     },
                     nil?: true

            # @!attribute stand_in_processing_reason
            #   Only present when `actioner: network`. Describes why a card authorization was
            #   approved or declined by Visa through stand-in processing.
            #
            #   @return [Symbol, Increase::Models::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::StandInProcessingReason, nil]
            required :stand_in_processing_reason,
                     enum: -> {
                       Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::StandInProcessingReason
                     },
                     nil?: true

            # @!attribute terminal_entry_capability
            #   The capability of the terminal being used to read the card. Shows whether a
            #   terminal can e.g., accept chip cards or if it only supports magnetic stripe
            #   reads. This reflects the highest capability of the terminal — for example, a
            #   terminal that supports both chip and magnetic stripe will be identified as
            #   chip-capable.
            #
            #   @return [Symbol, Increase::Models::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::TerminalEntryCapability, nil]
            required :terminal_entry_capability,
                     enum: -> {
                       Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::TerminalEntryCapability
                     },
                     nil?: true

            # @!method initialize(electronic_commerce_indicator:, fleet:, point_of_service_entry_mode:, stand_in_processing_reason:, terminal_entry_capability:)
            #   Fields specific to the `visa` network.
            #
            #   @param electronic_commerce_indicator [Symbol, Increase::Models::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::ElectronicCommerceIndicator, nil]
            #     For electronic commerce transactions, this identifies the level of security used
            #     in obtaining the customer's payment credential. For mail or telephone order
            #     transactions, identifies the type of mail or telephone order.
            #
            #   @param fleet [Increase::Models::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet, nil]
            #     Fleet details reported by the merchant with the authorization request. The
            #     quantity and type of fuel are not known until fueling completes and are reported
            #     on the Card Fuel Confirmation and Card Settlement.
            #
            #   @param point_of_service_entry_mode [Symbol, Increase::Models::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::PointOfServiceEntryMode, nil]
            #     The method used to enter the cardholder's primary account number and card
            #     expiration date.
            #
            #   @param stand_in_processing_reason [Symbol, Increase::Models::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::StandInProcessingReason, nil]
            #     Only present when `actioner: network`. Describes why a card authorization was
            #     approved or declined by Visa through stand-in processing.
            #
            #   @param terminal_entry_capability [Symbol, Increase::Models::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::TerminalEntryCapability, nil]
            #     The capability of the terminal being used to read the card. Shows whether a
            #     terminal can e.g., accept chip cards or if it only supports magnetic stripe
            #     reads. This reflects the highest capability of the terminal — for example, a
            #     terminal that supports both chip and magnetic stripe will be identified as
            #     chip-capable.

            # For electronic commerce transactions, this identifies the level of security used
            # in obtaining the customer's payment credential. For mail or telephone order
            # transactions, identifies the type of mail or telephone order.
            #
            # @see Increase::Models::RealTimeDecision::CardAuthorization::NetworkDetails::Visa#electronic_commerce_indicator
            module ElectronicCommerceIndicator
              extend Increase::Internal::Type::Enum

              # Single transaction of a mail/phone order: Use to indicate that the transaction is a mail/phone order purchase, not a recurring transaction or installment payment. For domestic transactions in the US region, this value may also indicate one bill payment transaction in the card-present or card-absent environments.
              MAIL_PHONE_ORDER = :mail_phone_order

              # Recurring transaction: Payment indicator used to indicate a recurring transaction that originates from an acquirer in the US region.
              RECURRING = :recurring

              # Installment payment: Payment indicator used to indicate one purchase of goods or services that is billed to the account in multiple charges over a period of time agreed upon by the cardholder and merchant from transactions that originate from an acquirer in the US region.
              INSTALLMENT = :installment

              # Unknown classification: other mail order: Use to indicate that the type of mail/telephone order is unknown.
              UNKNOWN_MAIL_PHONE_ORDER = :unknown_mail_phone_order

              # Secure electronic commerce transaction: Use to indicate that the electronic commerce transaction has been authenticated using e.g., 3-D Secure
              SECURE_ELECTRONIC_COMMERCE = :secure_electronic_commerce

              # Non-authenticated security transaction at a 3-D Secure-capable merchant, and merchant attempted to authenticate the cardholder using 3-D Secure: Use to identify an electronic commerce transaction where the merchant attempted to authenticate the cardholder using 3-D Secure, but was unable to complete the authentication because the issuer or cardholder does not participate in the 3-D Secure program.
              NON_AUTHENTICATED_SECURITY_TRANSACTION_AT_3DS_CAPABLE_MERCHANT =
                :non_authenticated_security_transaction_at_3ds_capable_merchant

              # Non-authenticated security transaction: Use to identify an electronic commerce transaction that uses data encryption for security however, cardholder authentication is not performed using 3-D Secure.
              NON_AUTHENTICATED_SECURITY_TRANSACTION = :non_authenticated_security_transaction

              # Non-secure transaction: Use to identify an electronic commerce transaction that has no data protection.
              NON_SECURE_TRANSACTION = :non_secure_transaction

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # @see Increase::Models::RealTimeDecision::CardAuthorization::NetworkDetails::Visa#fleet
            class Fleet < Increase::Internal::Type::BaseModel
              # @!attribute driver_or_vehicle_identifier
              #   The driver or vehicle identifier entered at the terminal.
              #
              #   @return [String, nil]
              required :driver_or_vehicle_identifier, String, nil?: true

              # @!attribute non_fuel_product_codes
              #   The non-fuel products and services in the purchase, as reported by the merchant.
              #
              #   @return [Array<Symbol, Increase::Models::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode>, nil]
              required :non_fuel_product_codes,
                       -> {
                         Increase::Internal::Type::ArrayOf[enum: Increase::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode]
                       },
                       nil?: true

              # @!attribute odometer_reading
              #   The odometer reading entered at the terminal.
              #
              #   @return [Integer, nil]
              required :odometer_reading, Integer, nil?: true

              # @!method initialize(driver_or_vehicle_identifier:, non_fuel_product_codes:, odometer_reading:)
              #   Fleet details reported by the merchant with the authorization request. The
              #   quantity and type of fuel are not known until fueling completes and are reported
              #   on the Card Fuel Confirmation and Card Settlement.
              #
              #   @param driver_or_vehicle_identifier [String, nil]
              #     The driver or vehicle identifier entered at the terminal.
              #
              #   @param non_fuel_product_codes [Array<Symbol, Increase::Models::RealTimeDecision::CardAuthorization::NetworkDetails::Visa::Fleet::NonFuelProductCode>, nil]
              #     The non-fuel products and services in the purchase, as reported by the merchant.
              #
              #   @param odometer_reading [Integer, nil] The odometer reading entered at the terminal.

              module NonFuelProductCode
                extend Increase::Internal::Type::Enum

                # Motor oil
                MOTOR_OIL = :motor_oil

                # Oil change
                OIL_CHANGE = :oil_change

                # Engine service
                ENGINE_SERVICE = :engine_service

                # Transmission service
                TRANSMISSION_SERVICE = :transmission_service

                # Brake service
                BRAKE_SERVICE = :brake_service

                # Repairs
                REPAIRS = :repairs

                # Tires, batteries, and accessories
                TIRES_BATTERIES_AND_ACCESSORIES = :tires_batteries_and_accessories

                # Tires
                TIRES = :tires

                # Batteries
                BATTERIES = :batteries

                # Vehicle accessories
                VEHICLE_ACCESSORIES = :vehicle_accessories

                # Vehicle glass
                VEHICLE_GLASS = :vehicle_glass

                # Car wash
                CAR_WASH = :car_wash

                # De-icing
                DE_ICING = :de_icing

                # Auxiliary power unit or aircraft jump seat
                AUXILIARY_POWER_UNIT_OR_AIRCRAFT_JUMP_SEAT = :auxiliary_power_unit_or_aircraft_jump_seat

                # Hangar fee
                HANGAR_FEE = :hangar_fee

                # Landing fee
                LANDING_FEE = :landing_fee

                # Ramp fees
                RAMP_FEES = :ramp_fees

                # Call out fee
                CALL_OUT_FEE = :call_out_fee

                # Aircraft rental
                AIRCRAFT_RENTAL = :aircraft_rental

                # Instruction fee
                INSTRUCTION_FEE = :instruction_fee

                # Miscellaneous aviation products and services
                MISCELLANEOUS_AVIATION_PRODUCTS_SERVICES = :miscellaneous_aviation_products_services

                # Flight planning fees
                FLIGHT_PLANNING_FEES = :flight_planning_fees

                # Weather fees
                WEATHER_FEES = :weather_fees

                # Charter fee
                CHARTER_FEE = :charter_fee

                # Aircraft ground hauling
                AIRCRAFT_GROUND_HAULING = :aircraft_ground_hauling

                # Communication fee
                COMMUNICATION_FEE = :communication_fee

                # Aircraft cleaning
                AIRCRAFT_CLEANING = :aircraft_cleaning

                # Cargo handling
                CARGO_HANDLING = :cargo_handling

                # Aircraft accessories
                AIRCRAFT_ACCESSORIES = :aircraft_accessories

                # Avionics
                AVIONICS = :avionics

                # Aircraft maintenance
                AIRCRAFT_MAINTENANCE = :aircraft_maintenance

                # Aircraft fuel additive
                AIRCRAFT_FUEL_ADDITIVE = :aircraft_fuel_additive

                # Catering
                CATERING = :catering

                # General health and beauty care
                GENERAL_HEALTH_BEAUTY_CARE = :general_health_beauty_care

                # General grocery
                GENERAL_GROCERY = :general_grocery

                # Soda
                SODA = :soda

                # Alcoholic beer
                BEER_ALCOHOLIC = :beer_alcoholic

                # General dairy
                GENERAL_DAIRY = :general_dairy

                # Miscellaneous
                MISCELLANEOUS = :miscellaneous

                # Sales tax
                SALES_TAX = :sales_tax

                # Storage
                STORAGE = :storage

                # Aircraft ground power unit
                AIRCRAFT_GROUND_POWER_UNIT = :aircraft_ground_power_unit

                # Aircraft labor
                AIRCRAFT_LABOR = :aircraft_labor

                # Aircraft work order
                AIRCRAFT_WORK_ORDER = :aircraft_work_order

                # Aircraft service
                AIRCRAFT_SERVICE = :aircraft_service

                # Transportation
                TRANSPORTATION = :transportation

                # Flight plans and weather brief
                FLIGHT_PLANS_WEATHER_BRIEF = :flight_plans_weather_brief

                # Pilot supplies
                PILOT_SUPPLIES = :pilot_supplies

                # Aircraft parking fees
                AIRCRAFT_PARKING_FEES = :aircraft_parking_fees

                # Aircraft tie down fees
                AIRCRAFT_TIE_DOWN_FEES = :aircraft_tie_down_fees

                # Aircraft sanitation fees
                AIRCRAFT_SANITATION_FEES = :aircraft_sanitation_fees

                # Aircraft parts
                AIRCRAFT_PARTS = :aircraft_parts

                # Oxygen
                OXYGEN = :oxygen

                # De-fuel
                DE_FUEL = :de_fuel

                # Re-service
                RE_SERVICE = :re_service

                # Static dissipater additive
                STATIC_DISSIPATER_ADDITIVE = :static_dissipater_additive

                # Corrosion inhibitor
                CORROSION_INHIBITOR = :corrosion_inhibitor

                # Airport fees
                AIRPORT_FEES = :airport_fees

                # Overtime fees
                OVERTIME_FEES = :overtime_fees

                # IT bladder
                IT_BLADDER = :it_bladder

                # Ground equipment service fees
                GROUND_EQUIPMENT_SERVICE_FEES = :ground_equipment_service_fees

                # Secure fees
                SECURE_FEES = :secure_fees

                # Flow fee
                FLOW_FEE = :flow_fee

                # General automotive merchandise
                GENERAL_AUTOMOTIVE_MERCHANDISE = :general_automotive_merchandise

                # Oil filter
                OIL_FILTER = :oil_filter

                # Work order
                WORK_ORDER = :work_order

                # Antifreeze
                ANTI_FREEZE = :anti_freeze

                # Washer fluid
                WASHER_FLUID = :washer_fluid

                # Brake fluid
                BRAKE_FLUID = :brake_fluid

                # Federal excise tax on tires
                FEDERAL_EXCISE_TAX_TIRES = :federal_excise_tax_tires

                # Tire rotation
                TIRE_ROTATION = :tire_rotation

                # Lube
                LUBE = :lube

                # Inspection
                INSPECTION = :inspection

                # Labor
                LABOR = :labor

                # Towing
                TOWING = :towing

                # Road service
                ROAD_SERVICE = :road_service

                # Vehicle parts
                VEHICLE_PARTS = :vehicle_parts

                # Preventative maintenance
                PREVENTATIVE_MAINTENANCE = :preventative_maintenance

                # Air conditioning service
                AIR_CONDITIONING_SERVICE = :air_conditioning_service

                # Exhaust service
                EXHAUST_SERVICE = :exhaust_service

                # Body work
                BODY_WORK = :body_work

                # Synthetic oil
                SYNTHETIC_OIL = :synthetic_oil

                # Lamps
                LAMPS = :lamps

                # Wipers
                WIPERS = :wipers

                # Hoses
                HOSES = :hoses

                # Tire-related services, such as wheel balancing and valve stems
                TIRE_RELATED_WHEEL_BALANCE_VALVE_STEM = :tire_related_wheel_balance_valve_stem

                # Service package
                SERVICE_PACKAGE = :service_package

                # Vehicle parking
                VEHICLE_PARKING = :vehicle_parking

                # Truck tank cleaning
                TRUCK_TANK_CLEANING = :truck_tank_cleaning

                # Other lubricants
                OTHER_LUBRICANTS = :other_lubricants

                # Injected vehicle fuel additives or treatment
                VEHICLE_FUEL_ADDITIVES_TREATMENT_INJECTED = :vehicle_fuel_additives_treatment_injected

                # Vehicle rental
                VEHICLE_RENTAL = :vehicle_rental

                # Air filter
                AIR_FILTER = :air_filter

                # Vehicle preparation
                VEHICLE_PREPARATION = :vehicle_preparation

                # Fuel system
                FUEL_SYSTEM = :fuel_system

                # Miscellaneous vehicle products and services
                MISCELLANEOUS_VEHICLE_PRODUCTS_SERVICES = :miscellaneous_vehicle_products_services

                # General dispensed beverage
                GENERAL_DISPENSED_BEVERAGE = :general_dispensed_beverage

                # Hot dispensed beverages
                HOT_DISPENSED_BEVERAGES = :hot_dispensed_beverages

                # Cold dispensed beverages
                COLD_DISPENSED_BEVERAGES = :cold_dispensed_beverages

                # Frozen dispensed beverages
                FROZEN_DISPENSED_BEVERAGES = :frozen_dispensed_beverages

                # Other dispensed beverages
                OTHER_DISPENSED_BEVERAGES = :other_dispensed_beverages

                # General snacks
                GENERAL_SNACKS = :general_snacks

                # Salty snacks
                SALTY_SNACKS = :salty_snacks

                # Alternative snacks
                ALTERNATIVE_SNACKS = :alternative_snacks

                # Packaged sweet snacks
                SWEET_SNACKS_PACKAGED = :sweet_snacks_packaged

                # General candy
                GENERAL_CANDY = :general_candy

                # Fluid milk products
                FLUID_MILK_PRODUCTS = :fluid_milk_products

                # Packaged ice cream and novelties
                PACKAGED_ICE_CREAM_NOVELTIES = :packaged_ice_cream_novelties

                # Other dairy
                OTHER_DAIRY = :other_dairy

                # Edible groceries
                GROCERIES_EDIBLE = :groceries_edible

                # Non-edible groceries
                GROCERIES_NON_EDIBLE = :groceries_non_edible

                # Perishable groceries
                GROCERIES_PERISHABLE = :groceries_perishable

                # Packaged bread
                BREAD_PACKAGED = :bread_packaged

                # Frozen foods
                FROZEN_FOODS = :frozen_foods

                # General alcohol
                GENERAL_ALCOHOL = :general_alcohol

                # Non-alcoholic beer
                BEER_NON_ALCOHOLIC = :beer_non_alcoholic

                # Wine
                WINE = :wine

                # Liquor
                LIQUOR = :liquor

                # General deli
                GENERAL_DELI = :general_deli

                # Packaged sandwiches and deli products
                PACKAGED_SANDWICHES_DELI_PRODUCTS = :packaged_sandwiches_deli_products

                # Prepared foods
                PREPARED_FOODS = :prepared_foods

                # Deli items
                DELI_ITEMS = :deli_items

                # General food service
                GENERAL_FOODSERVICE = :general_foodservice

                # General lottery
                GENERAL_LOTTERY = :general_lottery

                # Instant lottery
                LOTTERY_INSTANT = :lottery_instant

                # Online lottery
                LOTTERY_ONLINE = :lottery_online

                # Other lottery
                LOTTERY_OTHER = :lottery_other

                # General money order
                GENERAL_MONEY_ORDER = :general_money_order

                # Vendor payment money order
                MONEY_ORDER_VENDOR_PAYMENT = :money_order_vendor_payment

                # Payroll check money order
                MONEY_ORDER_PAYROLL_CHECK = :money_order_payroll_check

                # Gift certificate money order
                MONEY_ORDER_GIFT_CERTIFICATE = :money_order_gift_certificate

                # Refund check money order
                MONEY_ORDER_REFUND_CHECK = :money_order_refund_check

                # Official check money order
                MONEY_ORDER_OFFICIAL_CHECK = :money_order_official_check

                # Rebate check money order
                MONEY_ORDER_REBATE_CHECK = :money_order_rebate_check

                # Dividend check money order
                MONEY_ORDER_DIVIDEND_CHECK = :money_order_dividend_check

                # Utility check money order
                MONEY_ORDER_UTILITY_CHECK = :money_order_utility_check

                # General store service
                GENERAL_STORE_SERVICE = :general_store_service

                # Home delivery
                HOME_DELIVERY = :home_delivery

                # Prepaid card purchase
                PREPAID_CARDS_PURCHASE = :prepaid_cards_purchase

                # Prepaid card activation or recharge
                PREPAID_CARDS_ACTIVATION_RECHARGE = :prepaid_cards_activation_recharge

                # Membership or loyalty
                MEMBERSHIP_LOYALTY = :membership_loyalty

                # General publications
                GENERAL_PUBLICATIONS = :general_publications

                # PIN activation of a prepaid card
                PIN_ACTIVATE_PREPAID_CARD = :pin_activate_prepaid_card

                # PIN return of a prepaid card
                PIN_RETURN_PREPAID_CARD = :pin_return_prepaid_card

                # Enable device or handset unlock
                ENABLE_DEVICE_HANDSET_UNLOCK = :enable_device_handset_unlock

                # Disable device or handset lock
                DISABLE_DEVICE_HANDSET_LOCK = :disable_device_handset_lock

                # Third-party prepaid card activation
                THIRD_PARTY_PREPAID_CARD_ACTIVATE = :third_party_prepaid_card_activate

                # Third-party prepaid card reload
                THIRD_PARTY_PREPAID_CARD_RELOAD = :third_party_prepaid_card_reload

                # Financial prepaid card activation
                FINANCIAL_PREPAID_CARD_ACTIVATE = :financial_prepaid_card_activate

                # Financial prepaid card reload
                FINANCIAL_PREPAID_CARD_RELOAD = :financial_prepaid_card_reload

                # Proprietary prepaid card activation
                PROPRIETARY_PREPAID_CARD_ACTIVATE = :proprietary_prepaid_card_activate

                # Proprietary prepaid card reload
                PROPRIETARY_PREPAID_CARD_RELOAD = :proprietary_prepaid_card_reload

                # General purpose card activation
                GENERAL_PURPOSE_ACTIVATE = :general_purpose_activate

                # General purpose card reload
                GENERAL_PURPOSE_RELOAD = :general_purpose_reload

                # Real-time recharge
                REAL_TIME_RECHARGE = :real_time_recharge

                # Wireless real-time recharge
                WIRELESS_REAL_TIME_RECHARGE = :wireless_real_time_recharge

                # Single payee bill pay
                SINGLE_PAYEE_BILL_PAY = :single_payee_bill_pay

                # Multiple payee bill pay
                MULTIPLE_PAYEE_BILL_PAY = :multiple_payee_bill_pay

                # Packaged diesel exhaust fluid
                PACKAGED_DIESEL_EXHAUST_FLUID = :packaged_diesel_exhaust_fluid

                # Packaged B99 biodiesel
                PACKAGED_B99 = :packaged_b99

                # Packaged B100 biodiesel
                PACKAGED_B100 = :packaged_b100

                # Packaged additive
                PACKAGED_ADDITIVE = :packaged_additive

                # Packaged kerosene
                PACKAGED_KEROSENE = :packaged_kerosene

                # Packaged propane
                PACKAGED_PROPANE = :packaged_propane

                # Miscellaneous packaged fuels
                MISCELLANEOUS_PACKAGED_FUELS = :miscellaneous_packaged_fuels

                # Marine service
                MARINE_SERVICE = :marine_service

                # Marine labor
                MARINE_LABOR = :marine_labor

                # Marine work order
                MARINE_WORK_ORDER = :marine_work_order

                # Launch fee
                LAUNCH_FEE = :launch_fee

                # Slip rental
                SLIP_RENTAL = :slip_rental

                # Miscellaneous marine products and services
                MISCELLANEOUS_MARINE_PRODUCTS_SERVICES = :miscellaneous_marine_products_services

                # Scales
                SCALES = :scales

                # Shower
                SHOWER = :shower

                # Tire repair
                TIRE_REPAIR = :tire_repair

                # Lodging
                LODGING = :lodging

                # Wash out
                WASH_OUT = :wash_out

                # Trailer wash
                TRAILER_WASH = :trailer_wash

                # Recreational vehicle dump fee
                RECREATIONAL_VEHICLE_DUMP_FEE = :recreational_vehicle_dump_fee

                # Electric vehicle charging fee
                ELECTRIC_VEHICLE_CHARGING_FEE = :electric_vehicle_charging_fee

                # Electric vehicle battery exchanges
                ELECTRIC_VEHICLE_BATTERY_EXCHANGES = :electric_vehicle_battery_exchanges

                # Toll payments
                TOLL_PAYMENTS = :toll_payments

                # Self service car wash
                SELF_SERVICE_CAR_WASH = :self_service_car_wash

                # Car care and detailing
                CAR_CARE_DETAILING = :car_care_detailing

                # Cannabidiol
                CANNABIDIOL = :cannabidiol

                # Discount
                DISCOUNT = :discount

                # Coupon
                COUPON = :coupon

                # Instant lottery pay out
                LOTTERY_PAY_OUT_INSTANT = :lottery_pay_out_instant

                # Online lottery pay out
                LOTTERY_PAY_OUT_ONLINE = :lottery_pay_out_online

                # Other lottery pay out
                LOTTERY_PAY_OUT_OTHER = :lottery_pay_out_other

                # Split tender
                SPLIT_TENDER = :split_tender

                # Tax discount or forgiven tax
                TAX_DISCOUNT_FORGIVEN = :tax_discount_forgiven

                # Local discount
                LOCAL_DISCOUNT = :local_discount

                # Point-of-sale loyalty reserved discount
                POINT_OF_SALE_LOYALTY_RESERVED_DISCOUNT = :point_of_sale_loyalty_reserved_discount

                # Bottle deposit refund
                BOTTLE_DEPOSIT_REFUND = :bottle_deposit_refund

                # Miscellaneous negative administrative item
                MISCELLANEOUS_NEGATIVE_ADMINISTRATIVE = :miscellaneous_negative_administrative

                # Tax
                TAX = :tax

                # Cash back
                CASH_BACK = :cash_back

                # Cash back fee
                CASH_BACK_FEE = :cash_back_fee

                # Fee
                FEE = :fee

                # Miscellaneous aviation tax
                MISCELLANEOUS_AVIATION_TAX = :miscellaneous_aviation_tax

                # Canadian Goods and Services Tax, Harmonized Sales Tax, or value-added tax
                CANADIAN_GOODS_AND_SERVICES_TAX_OR_HARMONIZED_SALES_TAX_OR_VALUE_ADDED_TAX =
                  :canadian_goods_and_services_tax_or_harmonized_sales_tax_or_value_added_tax

                # Canadian Provincial Sales Tax, Quebec Sales Tax, or value-added tax
                CANADIAN_PROVINCIAL_SALES_TAX_OR_QUEBEC_SALES_TAX_OR_VALUE_ADDED_TAX =
                  :canadian_provincial_sales_tax_or_quebec_sales_tax_or_value_added_tax

                # Canadian SWT rate
                SWT_RATE_CANADIAN = :swt_rate_canadian

                # Jet fuel federal excise tax
                JET_FEDERAL_EXCISE_TAX = :jet_federal_excise_tax

                # Aviation gasoline federal excise tax
                AVIATION_GASOLINE_FEDERAL_EXCISE_TAX = :aviation_gasoline_federal_excise_tax

                # Charity
                CHARITY = :charity

                # Gratuity
                GRATUITY = :gratuity

                # Bottle deposit
                BOTTLE_DEPOSIT = :bottle_deposit

                # Miscellaneous administrative item
                MISCELLANEOUS_ADMINISTRATIVE = :miscellaneous_administrative

                # General merchandise
                GENERAL_MERCHANDISE = :general_merchandise

                # General ice
                GENERAL_ICE = :general_ice

                # General tobacco
                GENERAL_TOBACCO = :general_tobacco

                # Cigarettes
                CIGARETTES = :cigarettes

                # Other tobacco
                TOBACCO_OTHER = :tobacco_other

                # General packaged beverage
                GENERAL_PACKAGED_BEVERAGE = :general_packaged_beverage

                # Non-alcoholic packaged beverages
                PACKAGED_BEVERAGES_NON_ALCOHOLIC = :packaged_beverages_non_alcoholic

                # Packaged juice
                PACKAGED_JUICE = :packaged_juice

                # Other packaged beverages
                OTHER_PACKAGED_BEVERAGES = :other_packaged_beverages

                # Unknown
                UNKNOWN = :unknown

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end

            # The method used to enter the cardholder's primary account number and card
            # expiration date.
            #
            # @see Increase::Models::RealTimeDecision::CardAuthorization::NetworkDetails::Visa#point_of_service_entry_mode
            module PointOfServiceEntryMode
              extend Increase::Internal::Type::Enum

              # Unknown
              UNKNOWN = :unknown

              # Manual key entry
              MANUAL = :manual

              # Magnetic stripe read, without card verification value
              MAGNETIC_STRIPE_NO_CVV = :magnetic_stripe_no_cvv

              # Optical code
              OPTICAL_CODE = :optical_code

              # Contact chip card
              INTEGRATED_CIRCUIT_CARD = :integrated_circuit_card

              # Contactless read of chip card
              CONTACTLESS = :contactless

              # Transaction initiated using a credential that has previously been stored on file
              CREDENTIAL_ON_FILE = :credential_on_file

              # Magnetic stripe read
              MAGNETIC_STRIPE = :magnetic_stripe

              # Contactless read of magnetic stripe data
              CONTACTLESS_MAGNETIC_STRIPE = :contactless_magnetic_stripe

              # Contact chip card, without card verification value
              INTEGRATED_CIRCUIT_CARD_NO_CVV = :integrated_circuit_card_no_cvv

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # Only present when `actioner: network`. Describes why a card authorization was
            # approved or declined by Visa through stand-in processing.
            #
            # @see Increase::Models::RealTimeDecision::CardAuthorization::NetworkDetails::Visa#stand_in_processing_reason
            module StandInProcessingReason
              extend Increase::Internal::Type::Enum

              # Increase failed to process the authorization in a timely manner.
              ISSUER_ERROR = :issuer_error

              # The physical card read had an invalid CVV or dCVV.
              INVALID_PHYSICAL_CARD = :invalid_physical_card

              # The card's authorization request cryptogram was invalid. The cryptogram can be from a physical card or a Digital Wallet Token purchase.
              INVALID_CRYPTOGRAM = :invalid_cryptogram

              # The 3DS cardholder authentication verification value was invalid.
              INVALID_CARDHOLDER_AUTHENTICATION_VERIFICATION_VALUE =
                :invalid_cardholder_authentication_verification_value

              # An internal Visa error occurred. Visa uses this reason code for certain expected occurrences as well, such as Application Transaction Counter (ATC) replays.
              INTERNAL_VISA_ERROR = :internal_visa_error

              # The merchant has enabled Visa's Transaction Advisory Service and requires further authentication to perform the transaction. In practice this is often utilized at fuel pumps to tell the cardholder to see the cashier.
              MERCHANT_TRANSACTION_ADVISORY_SERVICE_AUTHENTICATION_REQUIRED =
                :merchant_transaction_advisory_service_authentication_required

              # The transaction was blocked by Visa's Payment Fraud Disruption service due to fraudulent Acquirer behavior, such as card testing.
              PAYMENT_FRAUD_DISRUPTION_ACQUIRER_BLOCK = :payment_fraud_disruption_acquirer_block

              # An unspecific reason for stand-in processing.
              OTHER = :other

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # The capability of the terminal being used to read the card. Shows whether a
            # terminal can e.g., accept chip cards or if it only supports magnetic stripe
            # reads. This reflects the highest capability of the terminal — for example, a
            # terminal that supports both chip and magnetic stripe will be identified as
            # chip-capable.
            #
            # @see Increase::Models::RealTimeDecision::CardAuthorization::NetworkDetails::Visa#terminal_entry_capability
            module TerminalEntryCapability
              extend Increase::Internal::Type::Enum

              # Unknown
              UNKNOWN = :unknown

              # No terminal was used for this transaction.
              TERMINAL_NOT_USED = :terminal_not_used

              # The terminal can only read magnetic stripes and does not have chip or contactless reading capability.
              MAGNETIC_STRIPE = :magnetic_stripe

              # The terminal can only read barcodes.
              BARCODE = :barcode

              # The terminal can only read cards via Optical Character Recognition.
              OPTICAL_CHARACTER_RECOGNITION = :optical_character_recognition

              # The terminal supports contact chip cards and can also read the magnetic stripe. If contact chip is supported, this value is used regardless of whether contactless is also supported.
              CHIP_OR_CONTACTLESS = :chip_or_contactless

              # The terminal supports contactless reads but does not support contact chip. Only used when the terminal lacks contact chip capability.
              CONTACTLESS_ONLY = :contactless_only

              # The terminal has no card reading capability.
              NO_CAPABILITY = :no_capability

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end
        end

        # @see Increase::Models::RealTimeDecision::CardAuthorization#network_identifiers
        class NetworkIdentifiers < Increase::Internal::Type::BaseModel
          # @!attribute authorization_identification_response
          #   The randomly generated 6-character Authorization Identification Response code
          #   sent back to the acquirer in an approved response.
          #
          #   @return [String, nil]
          required :authorization_identification_response, String, nil?: true

          # @!attribute retrieval_reference_number
          #   A life-cycle identifier used across e.g., an authorization and a reversal.
          #   Expected to be unique per acquirer within a window of time. For some card
          #   networks the retrieval reference number includes the trace counter.
          #
          #   @return [String, nil]
          required :retrieval_reference_number, String, nil?: true

          # @!attribute trace_number
          #   A counter used to verify an individual authorization. Expected to be unique per
          #   acquirer within a window of time.
          #
          #   @return [String, nil]
          required :trace_number, String, nil?: true

          # @!attribute transaction_id
          #   A globally unique transaction identifier provided by the card network, used
          #   across multiple life-cycle requests.
          #
          #   @return [String, nil]
          required :transaction_id, String, nil?: true

          # @!method initialize(authorization_identification_response:, retrieval_reference_number:, trace_number:, transaction_id:)
          #   Network-specific identifiers for a specific request or transaction.
          #
          #   @param authorization_identification_response [String, nil]
          #     The randomly generated 6-character Authorization Identification Response code
          #     sent back to the acquirer in an approved response.
          #
          #   @param retrieval_reference_number [String, nil]
          #     A life-cycle identifier used across e.g., an authorization and a reversal.
          #     Expected to be unique per acquirer within a window of time. For some card
          #     networks the retrieval reference number includes the trace counter.
          #
          #   @param trace_number [String, nil]
          #     A counter used to verify an individual authorization. Expected to be unique per
          #     acquirer within a window of time.
          #
          #   @param transaction_id [String, nil]
          #     A globally unique transaction identifier provided by the card network, used
          #     across multiple life-cycle requests.
        end

        # Whether or not the authorization supports partial approvals.
        #
        # @see Increase::Models::RealTimeDecision::CardAuthorization#partial_approval_capability
        module PartialApprovalCapability
          extend Increase::Internal::Type::Enum

          # This transaction supports partial approvals.
          SUPPORTED = :supported

          # This transaction does not support partial approvals.
          NOT_SUPPORTED = :not_supported

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # The processing category describes the intent behind the authorization, such as
        # whether it was used for bill payments or an automatic fuel dispenser.
        #
        # @see Increase::Models::RealTimeDecision::CardAuthorization#processing_category
        module ProcessingCategory
          extend Increase::Internal::Type::Enum

          # Account funding transactions are transactions used to e.g., fund an account or transfer funds between accounts.
          ACCOUNT_FUNDING = :account_funding

          # Automatic fuel dispenser authorizations occur when a card is used at a gas pump, prior to the actual transaction amount being known. They are followed by an advice message that updates the amount of the pending transaction.
          AUTOMATIC_FUEL_DISPENSER = :automatic_fuel_dispenser

          # A transaction used to pay a bill.
          BILL_PAYMENT = :bill_payment

          # Original credit transactions are used to send money to a cardholder.
          ORIGINAL_CREDIT = :original_credit

          # A regular purchase.
          PURCHASE = :purchase

          # Quasi-cash transactions represent purchases of items which may be convertible to cash.
          QUASI_CASH = :quasi_cash

          # A refund card authorization, sometimes referred to as a credit voucher authorization, where funds are credited to the cardholder.
          REFUND = :refund

          # Cash disbursement transactions are used to withdraw cash from an ATM or a point of sale.
          CASH_DISBURSEMENT = :cash_disbursement

          # Cash deposit transactions are used to deposit cash at an ATM or a point of sale.
          CASH_DEPOSIT = :cash_deposit

          # A balance inquiry transaction is used to check the balance of an account associated with a card.
          BALANCE_INQUIRY = :balance_inquiry

          # The processing category is unknown.
          UNKNOWN = :unknown

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see Increase::Models::RealTimeDecision::CardAuthorization#request_details
        class RequestDetails < Increase::Internal::Type::BaseModel
          # @!attribute category
          #   The type of this request (e.g., an initial authorization or an incremental
          #   authorization).
          #
          #   @return [Symbol, Increase::Models::RealTimeDecision::CardAuthorization::RequestDetails::Category]
          required :category, enum: -> { Increase::RealTimeDecision::CardAuthorization::RequestDetails::Category }

          # @!attribute incremental_authorization
          #   Fields specific to the category `incremental_authorization`.
          #
          #   @return [Increase::Models::RealTimeDecision::CardAuthorization::RequestDetails::IncrementalAuthorization, nil]
          required :incremental_authorization,
                   -> {
                     Increase::RealTimeDecision::CardAuthorization::RequestDetails::IncrementalAuthorization
                   },
                   nil?: true

          # @!attribute initial_authorization
          #   Fields specific to the category `initial_authorization`.
          #
          #   @return [Increase::Models::RealTimeDecision::CardAuthorization::RequestDetails::InitialAuthorization, nil]
          required :initial_authorization,
                   -> { Increase::RealTimeDecision::CardAuthorization::RequestDetails::InitialAuthorization },
                   nil?: true

          # @!method initialize(category:, incremental_authorization:, initial_authorization:)
          #   Fields specific to the type of request, such as an incremental authorization.
          #
          #   @param category [Symbol, Increase::Models::RealTimeDecision::CardAuthorization::RequestDetails::Category]
          #     The type of this request (e.g., an initial authorization or an incremental
          #     authorization).
          #
          #   @param incremental_authorization [Increase::Models::RealTimeDecision::CardAuthorization::RequestDetails::IncrementalAuthorization, nil]
          #     Fields specific to the category `incremental_authorization`.
          #
          #   @param initial_authorization [Increase::Models::RealTimeDecision::CardAuthorization::RequestDetails::InitialAuthorization, nil]
          #     Fields specific to the category `initial_authorization`.

          # The type of this request (e.g., an initial authorization or an incremental
          # authorization).
          #
          # @see Increase::Models::RealTimeDecision::CardAuthorization::RequestDetails#category
          module Category
            extend Increase::Internal::Type::Enum

            # A regular, standalone authorization.
            INITIAL_AUTHORIZATION = :initial_authorization

            # An incremental request to increase the amount of an existing authorization.
            INCREMENTAL_AUTHORIZATION = :incremental_authorization

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see Increase::Models::RealTimeDecision::CardAuthorization::RequestDetails#incremental_authorization
          class IncrementalAuthorization < Increase::Internal::Type::BaseModel
            # @!attribute card_payment_id
            #   The card payment for this authorization and increment.
            #
            #   @return [String]
            required :card_payment_id, String

            # @!attribute original_card_authorization_id
            #   The identifier of the card authorization this request is attempting to
            #   increment.
            #
            #   @return [String]
            required :original_card_authorization_id, String

            # @!method initialize(card_payment_id:, original_card_authorization_id:)
            #   Fields specific to the category `incremental_authorization`.
            #
            #   @param card_payment_id [String] The card payment for this authorization and increment.
            #
            #   @param original_card_authorization_id [String]
            #     The identifier of the card authorization this request is attempting to
            #     increment.
          end

          # @see Increase::Models::RealTimeDecision::CardAuthorization::RequestDetails#initial_authorization
          class InitialAuthorization < Increase::Internal::Type::BaseModel
            # @!method initialize
            #   Fields specific to the category `initial_authorization`.
          end
        end

        # @see Increase::Models::RealTimeDecision::CardAuthorization#verification
        class Verification < Increase::Internal::Type::BaseModel
          # @!attribute card_verification_code
          #   Fields related to verification of the Card Verification Code, a 3-digit code on
          #   the back of the card.
          #
          #   @return [Increase::Models::RealTimeDecision::CardAuthorization::Verification::CardVerificationCode]
          required :card_verification_code,
                   -> { Increase::RealTimeDecision::CardAuthorization::Verification::CardVerificationCode }

          # @!attribute cardholder_address
          #   Cardholder address provided in the authorization request and the address on file
          #   we verified it against.
          #
          #   @return [Increase::Models::RealTimeDecision::CardAuthorization::Verification::CardholderAddress]
          required :cardholder_address,
                   -> { Increase::RealTimeDecision::CardAuthorization::Verification::CardholderAddress }

          # @!attribute cardholder_name
          #   Cardholder name provided in the authorization request.
          #
          #   @return [Increase::Models::RealTimeDecision::CardAuthorization::Verification::CardholderName, nil]
          required :cardholder_name,
                   -> { Increase::RealTimeDecision::CardAuthorization::Verification::CardholderName },
                   nil?: true

          # @!method initialize(card_verification_code:, cardholder_address:, cardholder_name:)
          #   Fields related to verification of cardholder-provided values.
          #
          #   @param card_verification_code [Increase::Models::RealTimeDecision::CardAuthorization::Verification::CardVerificationCode]
          #     Fields related to verification of the Card Verification Code, a 3-digit code on
          #     the back of the card.
          #
          #   @param cardholder_address [Increase::Models::RealTimeDecision::CardAuthorization::Verification::CardholderAddress]
          #     Cardholder address provided in the authorization request and the address on file
          #     we verified it against.
          #
          #   @param cardholder_name [Increase::Models::RealTimeDecision::CardAuthorization::Verification::CardholderName, nil]
          #     Cardholder name provided in the authorization request.

          # @see Increase::Models::RealTimeDecision::CardAuthorization::Verification#card_verification_code
          class CardVerificationCode < Increase::Internal::Type::BaseModel
            # @!attribute result
            #   The result of verifying the Card Verification Code.
            #
            #   @return [Symbol, Increase::Models::RealTimeDecision::CardAuthorization::Verification::CardVerificationCode::Result]
            required :result,
                     enum: -> { Increase::RealTimeDecision::CardAuthorization::Verification::CardVerificationCode::Result }

            # @!method initialize(result:)
            #   Fields related to verification of the Card Verification Code, a 3-digit code on
            #   the back of the card.
            #
            #   @param result [Symbol, Increase::Models::RealTimeDecision::CardAuthorization::Verification::CardVerificationCode::Result]
            #     The result of verifying the Card Verification Code.

            # The result of verifying the Card Verification Code.
            #
            # @see Increase::Models::RealTimeDecision::CardAuthorization::Verification::CardVerificationCode#result
            module Result
              extend Increase::Internal::Type::Enum

              # No card verification code was provided in the authorization request.
              NOT_CHECKED = :not_checked

              # The card verification code matched the one on file.
              MATCH = :match

              # The card verification code did not match the one on file.
              NO_MATCH = :no_match

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # @see Increase::Models::RealTimeDecision::CardAuthorization::Verification#cardholder_address
          class CardholderAddress < Increase::Internal::Type::BaseModel
            # @!attribute actual_line1
            #   Line 1 of the address on file for the cardholder.
            #
            #   @return [String, nil]
            required :actual_line1, String, nil?: true

            # @!attribute actual_postal_code
            #   The postal code of the address on file for the cardholder.
            #
            #   @return [String, nil]
            required :actual_postal_code, String, nil?: true

            # @!attribute provided_line1
            #   The cardholder address line 1 provided for verification in the authorization
            #   request.
            #
            #   @return [String, nil]
            required :provided_line1, String, nil?: true

            # @!attribute provided_postal_code
            #   The postal code provided for verification in the authorization request.
            #
            #   @return [String, nil]
            required :provided_postal_code, String, nil?: true

            # @!attribute result
            #   The address verification result returned to the card network.
            #
            #   @return [Symbol, Increase::Models::RealTimeDecision::CardAuthorization::Verification::CardholderAddress::Result]
            required :result,
                     enum: -> { Increase::RealTimeDecision::CardAuthorization::Verification::CardholderAddress::Result }

            # @!method initialize(actual_line1:, actual_postal_code:, provided_line1:, provided_postal_code:, result:)
            #   Cardholder address provided in the authorization request and the address on file
            #   we verified it against.
            #
            #   @param actual_line1 [String, nil] Line 1 of the address on file for the cardholder.
            #
            #   @param actual_postal_code [String, nil] The postal code of the address on file for the cardholder.
            #
            #   @param provided_line1 [String, nil]
            #     The cardholder address line 1 provided for verification in the authorization
            #     request.
            #
            #   @param provided_postal_code [String, nil]
            #     The postal code provided for verification in the authorization request.
            #
            #   @param result [Symbol, Increase::Models::RealTimeDecision::CardAuthorization::Verification::CardholderAddress::Result]
            #     The address verification result returned to the card network.

            # The address verification result returned to the card network.
            #
            # @see Increase::Models::RealTimeDecision::CardAuthorization::Verification::CardholderAddress#result
            module Result
              extend Increase::Internal::Type::Enum

              # No address information was provided in the authorization request.
              NOT_CHECKED = :not_checked

              # Postal code matches, but the street address does not match or was not provided.
              POSTAL_CODE_MATCH_ADDRESS_NO_MATCH = :postal_code_match_address_no_match

              # Postal code does not match, but the street address matches or was not provided.
              POSTAL_CODE_NO_MATCH_ADDRESS_MATCH = :postal_code_no_match_address_match

              # Postal code and street address match.
              MATCH = :match

              # Postal code and street address do not match.
              NO_MATCH = :no_match

              # Postal code matches, but the street address was not verified. (deprecated)
              POSTAL_CODE_MATCH_ADDRESS_NOT_CHECKED = :postal_code_match_address_not_checked

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # @see Increase::Models::RealTimeDecision::CardAuthorization::Verification#cardholder_name
          class CardholderName < Increase::Internal::Type::BaseModel
            # @!attribute provided_first_name
            #   The first name provided for verification in the authorization request.
            #
            #   @return [String, nil]
            required :provided_first_name, String, nil?: true

            # @!attribute provided_last_name
            #   The last name provided for verification in the authorization request.
            #
            #   @return [String, nil]
            required :provided_last_name, String, nil?: true

            # @!attribute provided_middle_name
            #   The middle name provided for verification in the authorization request.
            #
            #   @return [String, nil]
            required :provided_middle_name, String, nil?: true

            # @!method initialize(provided_first_name:, provided_last_name:, provided_middle_name:)
            #   Cardholder name provided in the authorization request.
            #
            #   @param provided_first_name [String, nil]
            #     The first name provided for verification in the authorization request.
            #
            #   @param provided_last_name [String, nil]
            #     The last name provided for verification in the authorization request.
            #
            #   @param provided_middle_name [String, nil]
            #     The middle name provided for verification in the authorization request.
          end
        end
      end

      # @see Increase::Models::RealTimeDecision#card_balance_inquiry
      class CardBalanceInquiry < Increase::Internal::Type::BaseModel
        # @!attribute account_id
        #   The identifier of the Account the card belongs to.
        #
        #   @return [String]
        required :account_id, String

        # @!attribute additional_amounts
        #   Additional amounts associated with the card authorization, such as ATM surcharge
        #   fees. These are usually a subset of the `amount` field and are used to provide
        #   more detailed information about the transaction.
        #
        #   @return [Increase::Models::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts]
        required :additional_amounts, -> { Increase::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts }

        # @!attribute approval
        #   Present if and only if `decision` is `approve`. Contains information related to
        #   the approval of the balance inquiry.
        #
        #   @return [Increase::Models::RealTimeDecision::CardBalanceInquiry::Approval, nil]
        required :approval, -> { Increase::RealTimeDecision::CardBalanceInquiry::Approval }, nil?: true

        # @!attribute card_id
        #   The identifier of the Card whose balance is being inquired.
        #
        #   @return [String]
        required :card_id, String

        # @!attribute decision
        #   Whether or not the balance inquiry was approved.
        #
        #   @return [Symbol, Increase::Models::RealTimeDecision::CardBalanceInquiry::Decision, nil]
        required :decision, enum: -> { Increase::RealTimeDecision::CardBalanceInquiry::Decision }, nil?: true

        # @!attribute digital_wallet_token_id
        #   If the authorization was made via a Digital Wallet Token (such as an Apple Pay
        #   purchase), the identifier of the token that was used.
        #
        #   @return [String, nil]
        required :digital_wallet_token_id, String, nil?: true

        # @!attribute merchant_acceptor_id
        #   The merchant identifier (commonly abbreviated as MID) of the merchant the card
        #   is transacting with.
        #
        #   @return [String]
        required :merchant_acceptor_id, String

        # @!attribute merchant_category_code
        #   The Merchant Category Code (commonly abbreviated as MCC) of the merchant the
        #   card is transacting with.
        #
        #   @return [String]
        required :merchant_category_code, String

        # @!attribute merchant_city
        #   The city the merchant resides in.
        #
        #   @return [String, nil]
        required :merchant_city, String, nil?: true

        # @!attribute merchant_country
        #   The country the merchant resides in.
        #
        #   @return [String]
        required :merchant_country, String

        # @!attribute merchant_descriptor
        #   The merchant descriptor of the merchant the card is transacting with.
        #
        #   @return [String]
        required :merchant_descriptor, String

        # @!attribute merchant_postal_code
        #   The merchant's postal code. For US merchants this is either a 5-digit or 9-digit
        #   ZIP code, where the first 5 and last 4 are separated by a dash.
        #
        #   @return [String, nil]
        required :merchant_postal_code, String, nil?: true

        # @!attribute merchant_state
        #   The state the merchant resides in.
        #
        #   @return [String, nil]
        required :merchant_state, String, nil?: true

        # @!attribute network_details
        #   Fields specific to the `network`.
        #
        #   @return [Increase::Models::RealTimeDecision::CardBalanceInquiry::NetworkDetails]
        required :network_details, -> { Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails }

        # @!attribute network_identifiers
        #   Network-specific identifiers for a specific request or transaction.
        #
        #   @return [Increase::Models::RealTimeDecision::CardBalanceInquiry::NetworkIdentifiers]
        required :network_identifiers, -> { Increase::RealTimeDecision::CardBalanceInquiry::NetworkIdentifiers }

        # @!attribute network_risk_score
        #   The risk score generated by the card network. For Visa this is the Visa Advanced
        #   Authorization risk score, from 0 to 99, where 99 is the riskiest. For Pulse the
        #   score is from 0 to 999, where 999 is the riskiest.
        #
        #   @return [Integer, nil]
        required :network_risk_score, Integer, nil?: true

        # @!attribute physical_card_id
        #   If the authorization was made in-person with a physical card, the Physical Card
        #   that was used.
        #
        #   @return [String, nil]
        required :physical_card_id, String, nil?: true

        # @!attribute terminal_id
        #   The terminal identifier (commonly abbreviated as TID) of the terminal the card
        #   is transacting with.
        #
        #   @return [String, nil]
        required :terminal_id, String, nil?: true

        # @!attribute upcoming_card_payment_id
        #   The identifier of the Card Payment this balance inquiry will belong to.
        #   Available in the API once the balance inquiry has completed.
        #
        #   @return [String]
        required :upcoming_card_payment_id, String

        # @!attribute verification
        #   Fields related to verification of cardholder-provided values.
        #
        #   @return [Increase::Models::RealTimeDecision::CardBalanceInquiry::Verification]
        required :verification, -> { Increase::RealTimeDecision::CardBalanceInquiry::Verification }

        # @!method initialize(account_id:, additional_amounts:, approval:, card_id:, decision:, digital_wallet_token_id:, merchant_acceptor_id:, merchant_category_code:, merchant_city:, merchant_country:, merchant_descriptor:, merchant_postal_code:, merchant_state:, network_details:, network_identifiers:, network_risk_score:, physical_card_id:, terminal_id:, upcoming_card_payment_id:, verification:)
        #   Fields related to a card balance inquiry.
        #
        #   @param account_id [String] The identifier of the Account the card belongs to.
        #
        #   @param additional_amounts [Increase::Models::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts]
        #     Additional amounts associated with the card authorization, such as ATM surcharge
        #     fees. These are usually a subset of the `amount` field and are used to provide
        #     more detailed information about the transaction.
        #
        #   @param approval [Increase::Models::RealTimeDecision::CardBalanceInquiry::Approval, nil]
        #     Present if and only if `decision` is `approve`. Contains information related to
        #     the approval of the balance inquiry.
        #
        #   @param card_id [String] The identifier of the Card whose balance is being inquired.
        #
        #   @param decision [Symbol, Increase::Models::RealTimeDecision::CardBalanceInquiry::Decision, nil]
        #     Whether or not the balance inquiry was approved.
        #
        #   @param digital_wallet_token_id [String, nil]
        #     If the authorization was made via a Digital Wallet Token (such as an Apple Pay
        #     purchase), the identifier of the token that was used.
        #
        #   @param merchant_acceptor_id [String]
        #     The merchant identifier (commonly abbreviated as MID) of the merchant the card
        #     is transacting with.
        #
        #   @param merchant_category_code [String]
        #     The Merchant Category Code (commonly abbreviated as MCC) of the merchant the
        #     card is transacting with.
        #
        #   @param merchant_city [String, nil] The city the merchant resides in.
        #
        #   @param merchant_country [String] The country the merchant resides in.
        #
        #   @param merchant_descriptor [String] The merchant descriptor of the merchant the card is transacting with.
        #
        #   @param merchant_postal_code [String, nil]
        #     The merchant's postal code. For US merchants this is either a 5-digit or 9-digit
        #     ZIP code, where the first 5 and last 4 are separated by a dash.
        #
        #   @param merchant_state [String, nil] The state the merchant resides in.
        #
        #   @param network_details [Increase::Models::RealTimeDecision::CardBalanceInquiry::NetworkDetails]
        #     Fields specific to the `network`.
        #
        #   @param network_identifiers [Increase::Models::RealTimeDecision::CardBalanceInquiry::NetworkIdentifiers]
        #     Network-specific identifiers for a specific request or transaction.
        #
        #   @param network_risk_score [Integer, nil]
        #     The risk score generated by the card network. For Visa this is the Visa Advanced
        #     Authorization risk score, from 0 to 99, where 99 is the riskiest. For Pulse the
        #     score is from 0 to 999, where 999 is the riskiest.
        #
        #   @param physical_card_id [String, nil]
        #     If the authorization was made in-person with a physical card, the Physical Card
        #     that was used.
        #
        #   @param terminal_id [String, nil]
        #     The terminal identifier (commonly abbreviated as TID) of the terminal the card
        #     is transacting with.
        #
        #   @param upcoming_card_payment_id [String]
        #     The identifier of the Card Payment this balance inquiry will belong to.
        #     Available in the API once the balance inquiry has completed.
        #
        #   @param verification [Increase::Models::RealTimeDecision::CardBalanceInquiry::Verification]
        #     Fields related to verification of cardholder-provided values.

        # @see Increase::Models::RealTimeDecision::CardBalanceInquiry#additional_amounts
        class AdditionalAmounts < Increase::Internal::Type::BaseModel
          # @!attribute clinic
          #   The part of this transaction amount that was for clinic-related services.
          #
          #   @return [Increase::Models::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::Clinic, nil]
          required :clinic,
                   -> { Increase::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::Clinic },
                   nil?: true

          # @!attribute dental
          #   The part of this transaction amount that was for dental-related services.
          #
          #   @return [Increase::Models::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::Dental, nil]
          required :dental,
                   -> { Increase::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::Dental },
                   nil?: true

          # @!attribute original
          #   The original pre-authorized amount.
          #
          #   @return [Increase::Models::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::Original, nil]
          required :original,
                   -> { Increase::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::Original },
                   nil?: true

          # @!attribute prescription
          #   The part of this transaction amount that was for healthcare prescriptions.
          #
          #   @return [Increase::Models::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::Prescription, nil]
          required :prescription,
                   -> { Increase::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::Prescription },
                   nil?: true

          # @!attribute surcharge
          #   The surcharge amount charged for this transaction by the merchant.
          #
          #   @return [Increase::Models::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::Surcharge, nil]
          required :surcharge,
                   -> { Increase::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::Surcharge },
                   nil?: true

          # @!attribute total_cumulative
          #   The total amount of a series of incremental authorizations, optionally provided.
          #
          #   @return [Increase::Models::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::TotalCumulative, nil]
          required :total_cumulative,
                   -> { Increase::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::TotalCumulative },
                   nil?: true

          # @!attribute total_healthcare
          #   The total amount of healthcare-related additional amounts.
          #
          #   @return [Increase::Models::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::TotalHealthcare, nil]
          required :total_healthcare,
                   -> { Increase::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::TotalHealthcare },
                   nil?: true

          # @!attribute transit
          #   The part of this transaction amount that was for transit-related services.
          #
          #   @return [Increase::Models::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::Transit, nil]
          required :transit,
                   -> { Increase::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::Transit },
                   nil?: true

          # @!attribute unknown
          #   An unknown additional amount.
          #
          #   @return [Increase::Models::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::Unknown, nil]
          required :unknown,
                   -> { Increase::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::Unknown },
                   nil?: true

          # @!attribute vision
          #   The part of this transaction amount that was for vision-related services.
          #
          #   @return [Increase::Models::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::Vision, nil]
          required :vision,
                   -> { Increase::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::Vision },
                   nil?: true

          # @!method initialize(clinic:, dental:, original:, prescription:, surcharge:, total_cumulative:, total_healthcare:, transit:, unknown:, vision:)
          #   Additional amounts associated with the card authorization, such as ATM surcharge
          #   fees. These are usually a subset of the `amount` field and are used to provide
          #   more detailed information about the transaction.
          #
          #   @param clinic [Increase::Models::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::Clinic, nil]
          #     The part of this transaction amount that was for clinic-related services.
          #
          #   @param dental [Increase::Models::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::Dental, nil]
          #     The part of this transaction amount that was for dental-related services.
          #
          #   @param original [Increase::Models::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::Original, nil]
          #     The original pre-authorized amount.
          #
          #   @param prescription [Increase::Models::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::Prescription, nil]
          #     The part of this transaction amount that was for healthcare prescriptions.
          #
          #   @param surcharge [Increase::Models::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::Surcharge, nil]
          #     The surcharge amount charged for this transaction by the merchant.
          #
          #   @param total_cumulative [Increase::Models::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::TotalCumulative, nil]
          #     The total amount of a series of incremental authorizations, optionally provided.
          #
          #   @param total_healthcare [Increase::Models::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::TotalHealthcare, nil]
          #     The total amount of healthcare-related additional amounts.
          #
          #   @param transit [Increase::Models::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::Transit, nil]
          #     The part of this transaction amount that was for transit-related services.
          #
          #   @param unknown [Increase::Models::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::Unknown, nil]
          #     An unknown additional amount.
          #
          #   @param vision [Increase::Models::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts::Vision, nil]
          #     The part of this transaction amount that was for vision-related services.

          # @see Increase::Models::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts#clinic
          class Clinic < Increase::Internal::Type::BaseModel
            # @!attribute amount
            #   The amount in minor units of the `currency` field. The amount is positive if it
            #   is added to the amount (such as an ATM surcharge fee) and negative if it is
            #   subtracted from the amount (such as a discount).
            #
            #   @return [Integer]
            required :amount, Integer

            # @!attribute currency
            #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
            #   amount's currency.
            #
            #   @return [String]
            required :currency, String

            # @!method initialize(amount:, currency:)
            #   The part of this transaction amount that was for clinic-related services.
            #
            #   @param amount [Integer]
            #     The amount in minor units of the `currency` field. The amount is positive if it
            #     is added to the amount (such as an ATM surcharge fee) and negative if it is
            #     subtracted from the amount (such as a discount).
            #
            #   @param currency [String]
            #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
            #     amount's currency.
          end

          # @see Increase::Models::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts#dental
          class Dental < Increase::Internal::Type::BaseModel
            # @!attribute amount
            #   The amount in minor units of the `currency` field. The amount is positive if it
            #   is added to the amount (such as an ATM surcharge fee) and negative if it is
            #   subtracted from the amount (such as a discount).
            #
            #   @return [Integer]
            required :amount, Integer

            # @!attribute currency
            #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
            #   amount's currency.
            #
            #   @return [String]
            required :currency, String

            # @!method initialize(amount:, currency:)
            #   The part of this transaction amount that was for dental-related services.
            #
            #   @param amount [Integer]
            #     The amount in minor units of the `currency` field. The amount is positive if it
            #     is added to the amount (such as an ATM surcharge fee) and negative if it is
            #     subtracted from the amount (such as a discount).
            #
            #   @param currency [String]
            #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
            #     amount's currency.
          end

          # @see Increase::Models::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts#original
          class Original < Increase::Internal::Type::BaseModel
            # @!attribute amount
            #   The amount in minor units of the `currency` field. The amount is positive if it
            #   is added to the amount (such as an ATM surcharge fee) and negative if it is
            #   subtracted from the amount (such as a discount).
            #
            #   @return [Integer]
            required :amount, Integer

            # @!attribute currency
            #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
            #   amount's currency.
            #
            #   @return [String]
            required :currency, String

            # @!method initialize(amount:, currency:)
            #   The original pre-authorized amount.
            #
            #   @param amount [Integer]
            #     The amount in minor units of the `currency` field. The amount is positive if it
            #     is added to the amount (such as an ATM surcharge fee) and negative if it is
            #     subtracted from the amount (such as a discount).
            #
            #   @param currency [String]
            #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
            #     amount's currency.
          end

          # @see Increase::Models::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts#prescription
          class Prescription < Increase::Internal::Type::BaseModel
            # @!attribute amount
            #   The amount in minor units of the `currency` field. The amount is positive if it
            #   is added to the amount (such as an ATM surcharge fee) and negative if it is
            #   subtracted from the amount (such as a discount).
            #
            #   @return [Integer]
            required :amount, Integer

            # @!attribute currency
            #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
            #   amount's currency.
            #
            #   @return [String]
            required :currency, String

            # @!method initialize(amount:, currency:)
            #   The part of this transaction amount that was for healthcare prescriptions.
            #
            #   @param amount [Integer]
            #     The amount in minor units of the `currency` field. The amount is positive if it
            #     is added to the amount (such as an ATM surcharge fee) and negative if it is
            #     subtracted from the amount (such as a discount).
            #
            #   @param currency [String]
            #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
            #     amount's currency.
          end

          # @see Increase::Models::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts#surcharge
          class Surcharge < Increase::Internal::Type::BaseModel
            # @!attribute amount
            #   The amount in minor units of the `currency` field. The amount is positive if it
            #   is added to the amount (such as an ATM surcharge fee) and negative if it is
            #   subtracted from the amount (such as a discount).
            #
            #   @return [Integer]
            required :amount, Integer

            # @!attribute currency
            #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
            #   amount's currency.
            #
            #   @return [String]
            required :currency, String

            # @!method initialize(amount:, currency:)
            #   The surcharge amount charged for this transaction by the merchant.
            #
            #   @param amount [Integer]
            #     The amount in minor units of the `currency` field. The amount is positive if it
            #     is added to the amount (such as an ATM surcharge fee) and negative if it is
            #     subtracted from the amount (such as a discount).
            #
            #   @param currency [String]
            #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
            #     amount's currency.
          end

          # @see Increase::Models::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts#total_cumulative
          class TotalCumulative < Increase::Internal::Type::BaseModel
            # @!attribute amount
            #   The amount in minor units of the `currency` field. The amount is positive if it
            #   is added to the amount (such as an ATM surcharge fee) and negative if it is
            #   subtracted from the amount (such as a discount).
            #
            #   @return [Integer]
            required :amount, Integer

            # @!attribute currency
            #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
            #   amount's currency.
            #
            #   @return [String]
            required :currency, String

            # @!method initialize(amount:, currency:)
            #   The total amount of a series of incremental authorizations, optionally provided.
            #
            #   @param amount [Integer]
            #     The amount in minor units of the `currency` field. The amount is positive if it
            #     is added to the amount (such as an ATM surcharge fee) and negative if it is
            #     subtracted from the amount (such as a discount).
            #
            #   @param currency [String]
            #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
            #     amount's currency.
          end

          # @see Increase::Models::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts#total_healthcare
          class TotalHealthcare < Increase::Internal::Type::BaseModel
            # @!attribute amount
            #   The amount in minor units of the `currency` field. The amount is positive if it
            #   is added to the amount (such as an ATM surcharge fee) and negative if it is
            #   subtracted from the amount (such as a discount).
            #
            #   @return [Integer]
            required :amount, Integer

            # @!attribute currency
            #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
            #   amount's currency.
            #
            #   @return [String]
            required :currency, String

            # @!method initialize(amount:, currency:)
            #   The total amount of healthcare-related additional amounts.
            #
            #   @param amount [Integer]
            #     The amount in minor units of the `currency` field. The amount is positive if it
            #     is added to the amount (such as an ATM surcharge fee) and negative if it is
            #     subtracted from the amount (such as a discount).
            #
            #   @param currency [String]
            #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
            #     amount's currency.
          end

          # @see Increase::Models::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts#transit
          class Transit < Increase::Internal::Type::BaseModel
            # @!attribute amount
            #   The amount in minor units of the `currency` field. The amount is positive if it
            #   is added to the amount (such as an ATM surcharge fee) and negative if it is
            #   subtracted from the amount (such as a discount).
            #
            #   @return [Integer]
            required :amount, Integer

            # @!attribute currency
            #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
            #   amount's currency.
            #
            #   @return [String]
            required :currency, String

            # @!method initialize(amount:, currency:)
            #   The part of this transaction amount that was for transit-related services.
            #
            #   @param amount [Integer]
            #     The amount in minor units of the `currency` field. The amount is positive if it
            #     is added to the amount (such as an ATM surcharge fee) and negative if it is
            #     subtracted from the amount (such as a discount).
            #
            #   @param currency [String]
            #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
            #     amount's currency.
          end

          # @see Increase::Models::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts#unknown
          class Unknown < Increase::Internal::Type::BaseModel
            # @!attribute amount
            #   The amount in minor units of the `currency` field. The amount is positive if it
            #   is added to the amount (such as an ATM surcharge fee) and negative if it is
            #   subtracted from the amount (such as a discount).
            #
            #   @return [Integer]
            required :amount, Integer

            # @!attribute currency
            #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
            #   amount's currency.
            #
            #   @return [String]
            required :currency, String

            # @!method initialize(amount:, currency:)
            #   An unknown additional amount.
            #
            #   @param amount [Integer]
            #     The amount in minor units of the `currency` field. The amount is positive if it
            #     is added to the amount (such as an ATM surcharge fee) and negative if it is
            #     subtracted from the amount (such as a discount).
            #
            #   @param currency [String]
            #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
            #     amount's currency.
          end

          # @see Increase::Models::RealTimeDecision::CardBalanceInquiry::AdditionalAmounts#vision
          class Vision < Increase::Internal::Type::BaseModel
            # @!attribute amount
            #   The amount in minor units of the `currency` field. The amount is positive if it
            #   is added to the amount (such as an ATM surcharge fee) and negative if it is
            #   subtracted from the amount (such as a discount).
            #
            #   @return [Integer]
            required :amount, Integer

            # @!attribute currency
            #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
            #   amount's currency.
            #
            #   @return [String]
            required :currency, String

            # @!method initialize(amount:, currency:)
            #   The part of this transaction amount that was for vision-related services.
            #
            #   @param amount [Integer]
            #     The amount in minor units of the `currency` field. The amount is positive if it
            #     is added to the amount (such as an ATM surcharge fee) and negative if it is
            #     subtracted from the amount (such as a discount).
            #
            #   @param currency [String]
            #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the additional
            #     amount's currency.
          end
        end

        # @see Increase::Models::RealTimeDecision::CardBalanceInquiry#approval
        class Approval < Increase::Internal::Type::BaseModel
          # @!attribute balance
          #   If the balance inquiry was approved, this field contains the balance in the
          #   minor unit of the settlement currency.
          #
          #   @return [Integer]
          required :balance, Integer

          # @!method initialize(balance:)
          #   Present if and only if `decision` is `approve`. Contains information related to
          #   the approval of the balance inquiry.
          #
          #   @param balance [Integer]
          #     If the balance inquiry was approved, this field contains the balance in the
          #     minor unit of the settlement currency.
        end

        # Whether or not the balance inquiry was approved.
        #
        # @see Increase::Models::RealTimeDecision::CardBalanceInquiry#decision
        module Decision
          extend Increase::Internal::Type::Enum

          # Approve the authorization.
          APPROVE = :approve

          # Decline the authorization.
          DECLINE = :decline

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see Increase::Models::RealTimeDecision::CardBalanceInquiry#network_details
        class NetworkDetails < Increase::Internal::Type::BaseModel
          # @!attribute category
          #   The payment network used to process this card authorization.
          #
          #   @return [Symbol, Increase::Models::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Category]
          required :category, enum: -> { Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Category }

          # @!attribute pulse
          #   Fields specific to the `pulse` network.
          #
          #   @return [Increase::Models::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Pulse, nil]
          required :pulse,
                   -> {
                     Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Pulse
                   },
                   nil?: true

          # @!attribute visa
          #   Fields specific to the `visa` network.
          #
          #   @return [Increase::Models::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa, nil]
          required :visa,
                   -> {
                     Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa
                   },
                   nil?: true

          # @!method initialize(category:, pulse:, visa:)
          #   Fields specific to the `network`.
          #
          #   @param category [Symbol, Increase::Models::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Category]
          #     The payment network used to process this card authorization.
          #
          #   @param pulse [Increase::Models::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Pulse, nil]
          #     Fields specific to the `pulse` network.
          #
          #   @param visa [Increase::Models::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa, nil]
          #     Fields specific to the `visa` network.

          # The payment network used to process this card authorization.
          #
          # @see Increase::Models::RealTimeDecision::CardBalanceInquiry::NetworkDetails#category
          module Category
            extend Increase::Internal::Type::Enum

            # Visa
            VISA = :visa

            # Pulse
            PULSE = :pulse

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see Increase::Models::RealTimeDecision::CardBalanceInquiry::NetworkDetails#pulse
          class Pulse < Increase::Internal::Type::BaseModel
            # @!method initialize
            #   Fields specific to the `pulse` network.
          end

          # @see Increase::Models::RealTimeDecision::CardBalanceInquiry::NetworkDetails#visa
          class Visa < Increase::Internal::Type::BaseModel
            # @!attribute electronic_commerce_indicator
            #   For electronic commerce transactions, this identifies the level of security used
            #   in obtaining the customer's payment credential. For mail or telephone order
            #   transactions, identifies the type of mail or telephone order.
            #
            #   @return [Symbol, Increase::Models::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::ElectronicCommerceIndicator, nil]
            required :electronic_commerce_indicator,
                     enum: -> {
                       Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::ElectronicCommerceIndicator
                     },
                     nil?: true

            # @!attribute fleet
            #   Fleet details reported by the merchant with the authorization request. The
            #   quantity and type of fuel are not known until fueling completes and are reported
            #   on the Card Fuel Confirmation and Card Settlement.
            #
            #   @return [Increase::Models::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet, nil]
            required :fleet,
                     -> { Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet },
                     nil?: true

            # @!attribute point_of_service_entry_mode
            #   The method used to enter the cardholder's primary account number and card
            #   expiration date.
            #
            #   @return [Symbol, Increase::Models::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::PointOfServiceEntryMode, nil]
            required :point_of_service_entry_mode,
                     enum: -> {
                       Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::PointOfServiceEntryMode
                     },
                     nil?: true

            # @!attribute stand_in_processing_reason
            #   Only present when `actioner: network`. Describes why a card authorization was
            #   approved or declined by Visa through stand-in processing.
            #
            #   @return [Symbol, Increase::Models::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::StandInProcessingReason, nil]
            required :stand_in_processing_reason,
                     enum: -> {
                       Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::StandInProcessingReason
                     },
                     nil?: true

            # @!attribute terminal_entry_capability
            #   The capability of the terminal being used to read the card. Shows whether a
            #   terminal can e.g., accept chip cards or if it only supports magnetic stripe
            #   reads. This reflects the highest capability of the terminal — for example, a
            #   terminal that supports both chip and magnetic stripe will be identified as
            #   chip-capable.
            #
            #   @return [Symbol, Increase::Models::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::TerminalEntryCapability, nil]
            required :terminal_entry_capability,
                     enum: -> {
                       Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::TerminalEntryCapability
                     },
                     nil?: true

            # @!method initialize(electronic_commerce_indicator:, fleet:, point_of_service_entry_mode:, stand_in_processing_reason:, terminal_entry_capability:)
            #   Fields specific to the `visa` network.
            #
            #   @param electronic_commerce_indicator [Symbol, Increase::Models::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::ElectronicCommerceIndicator, nil]
            #     For electronic commerce transactions, this identifies the level of security used
            #     in obtaining the customer's payment credential. For mail or telephone order
            #     transactions, identifies the type of mail or telephone order.
            #
            #   @param fleet [Increase::Models::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet, nil]
            #     Fleet details reported by the merchant with the authorization request. The
            #     quantity and type of fuel are not known until fueling completes and are reported
            #     on the Card Fuel Confirmation and Card Settlement.
            #
            #   @param point_of_service_entry_mode [Symbol, Increase::Models::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::PointOfServiceEntryMode, nil]
            #     The method used to enter the cardholder's primary account number and card
            #     expiration date.
            #
            #   @param stand_in_processing_reason [Symbol, Increase::Models::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::StandInProcessingReason, nil]
            #     Only present when `actioner: network`. Describes why a card authorization was
            #     approved or declined by Visa through stand-in processing.
            #
            #   @param terminal_entry_capability [Symbol, Increase::Models::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::TerminalEntryCapability, nil]
            #     The capability of the terminal being used to read the card. Shows whether a
            #     terminal can e.g., accept chip cards or if it only supports magnetic stripe
            #     reads. This reflects the highest capability of the terminal — for example, a
            #     terminal that supports both chip and magnetic stripe will be identified as
            #     chip-capable.

            # For electronic commerce transactions, this identifies the level of security used
            # in obtaining the customer's payment credential. For mail or telephone order
            # transactions, identifies the type of mail or telephone order.
            #
            # @see Increase::Models::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa#electronic_commerce_indicator
            module ElectronicCommerceIndicator
              extend Increase::Internal::Type::Enum

              # Single transaction of a mail/phone order: Use to indicate that the transaction is a mail/phone order purchase, not a recurring transaction or installment payment. For domestic transactions in the US region, this value may also indicate one bill payment transaction in the card-present or card-absent environments.
              MAIL_PHONE_ORDER = :mail_phone_order

              # Recurring transaction: Payment indicator used to indicate a recurring transaction that originates from an acquirer in the US region.
              RECURRING = :recurring

              # Installment payment: Payment indicator used to indicate one purchase of goods or services that is billed to the account in multiple charges over a period of time agreed upon by the cardholder and merchant from transactions that originate from an acquirer in the US region.
              INSTALLMENT = :installment

              # Unknown classification: other mail order: Use to indicate that the type of mail/telephone order is unknown.
              UNKNOWN_MAIL_PHONE_ORDER = :unknown_mail_phone_order

              # Secure electronic commerce transaction: Use to indicate that the electronic commerce transaction has been authenticated using e.g., 3-D Secure
              SECURE_ELECTRONIC_COMMERCE = :secure_electronic_commerce

              # Non-authenticated security transaction at a 3-D Secure-capable merchant, and merchant attempted to authenticate the cardholder using 3-D Secure: Use to identify an electronic commerce transaction where the merchant attempted to authenticate the cardholder using 3-D Secure, but was unable to complete the authentication because the issuer or cardholder does not participate in the 3-D Secure program.
              NON_AUTHENTICATED_SECURITY_TRANSACTION_AT_3DS_CAPABLE_MERCHANT =
                :non_authenticated_security_transaction_at_3ds_capable_merchant

              # Non-authenticated security transaction: Use to identify an electronic commerce transaction that uses data encryption for security however, cardholder authentication is not performed using 3-D Secure.
              NON_AUTHENTICATED_SECURITY_TRANSACTION = :non_authenticated_security_transaction

              # Non-secure transaction: Use to identify an electronic commerce transaction that has no data protection.
              NON_SECURE_TRANSACTION = :non_secure_transaction

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # @see Increase::Models::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa#fleet
            class Fleet < Increase::Internal::Type::BaseModel
              # @!attribute driver_or_vehicle_identifier
              #   The driver or vehicle identifier entered at the terminal.
              #
              #   @return [String, nil]
              required :driver_or_vehicle_identifier, String, nil?: true

              # @!attribute non_fuel_product_codes
              #   The non-fuel products and services in the purchase, as reported by the merchant.
              #
              #   @return [Array<Symbol, Increase::Models::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode>, nil]
              required :non_fuel_product_codes,
                       -> {
                         Increase::Internal::Type::ArrayOf[enum: Increase::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode]
                       },
                       nil?: true

              # @!attribute odometer_reading
              #   The odometer reading entered at the terminal.
              #
              #   @return [Integer, nil]
              required :odometer_reading, Integer, nil?: true

              # @!method initialize(driver_or_vehicle_identifier:, non_fuel_product_codes:, odometer_reading:)
              #   Fleet details reported by the merchant with the authorization request. The
              #   quantity and type of fuel are not known until fueling completes and are reported
              #   on the Card Fuel Confirmation and Card Settlement.
              #
              #   @param driver_or_vehicle_identifier [String, nil]
              #     The driver or vehicle identifier entered at the terminal.
              #
              #   @param non_fuel_product_codes [Array<Symbol, Increase::Models::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa::Fleet::NonFuelProductCode>, nil]
              #     The non-fuel products and services in the purchase, as reported by the merchant.
              #
              #   @param odometer_reading [Integer, nil] The odometer reading entered at the terminal.

              module NonFuelProductCode
                extend Increase::Internal::Type::Enum

                # Motor oil
                MOTOR_OIL = :motor_oil

                # Oil change
                OIL_CHANGE = :oil_change

                # Engine service
                ENGINE_SERVICE = :engine_service

                # Transmission service
                TRANSMISSION_SERVICE = :transmission_service

                # Brake service
                BRAKE_SERVICE = :brake_service

                # Repairs
                REPAIRS = :repairs

                # Tires, batteries, and accessories
                TIRES_BATTERIES_AND_ACCESSORIES = :tires_batteries_and_accessories

                # Tires
                TIRES = :tires

                # Batteries
                BATTERIES = :batteries

                # Vehicle accessories
                VEHICLE_ACCESSORIES = :vehicle_accessories

                # Vehicle glass
                VEHICLE_GLASS = :vehicle_glass

                # Car wash
                CAR_WASH = :car_wash

                # De-icing
                DE_ICING = :de_icing

                # Auxiliary power unit or aircraft jump seat
                AUXILIARY_POWER_UNIT_OR_AIRCRAFT_JUMP_SEAT = :auxiliary_power_unit_or_aircraft_jump_seat

                # Hangar fee
                HANGAR_FEE = :hangar_fee

                # Landing fee
                LANDING_FEE = :landing_fee

                # Ramp fees
                RAMP_FEES = :ramp_fees

                # Call out fee
                CALL_OUT_FEE = :call_out_fee

                # Aircraft rental
                AIRCRAFT_RENTAL = :aircraft_rental

                # Instruction fee
                INSTRUCTION_FEE = :instruction_fee

                # Miscellaneous aviation products and services
                MISCELLANEOUS_AVIATION_PRODUCTS_SERVICES = :miscellaneous_aviation_products_services

                # Flight planning fees
                FLIGHT_PLANNING_FEES = :flight_planning_fees

                # Weather fees
                WEATHER_FEES = :weather_fees

                # Charter fee
                CHARTER_FEE = :charter_fee

                # Aircraft ground hauling
                AIRCRAFT_GROUND_HAULING = :aircraft_ground_hauling

                # Communication fee
                COMMUNICATION_FEE = :communication_fee

                # Aircraft cleaning
                AIRCRAFT_CLEANING = :aircraft_cleaning

                # Cargo handling
                CARGO_HANDLING = :cargo_handling

                # Aircraft accessories
                AIRCRAFT_ACCESSORIES = :aircraft_accessories

                # Avionics
                AVIONICS = :avionics

                # Aircraft maintenance
                AIRCRAFT_MAINTENANCE = :aircraft_maintenance

                # Aircraft fuel additive
                AIRCRAFT_FUEL_ADDITIVE = :aircraft_fuel_additive

                # Catering
                CATERING = :catering

                # General health and beauty care
                GENERAL_HEALTH_BEAUTY_CARE = :general_health_beauty_care

                # General grocery
                GENERAL_GROCERY = :general_grocery

                # Soda
                SODA = :soda

                # Alcoholic beer
                BEER_ALCOHOLIC = :beer_alcoholic

                # General dairy
                GENERAL_DAIRY = :general_dairy

                # Miscellaneous
                MISCELLANEOUS = :miscellaneous

                # Sales tax
                SALES_TAX = :sales_tax

                # Storage
                STORAGE = :storage

                # Aircraft ground power unit
                AIRCRAFT_GROUND_POWER_UNIT = :aircraft_ground_power_unit

                # Aircraft labor
                AIRCRAFT_LABOR = :aircraft_labor

                # Aircraft work order
                AIRCRAFT_WORK_ORDER = :aircraft_work_order

                # Aircraft service
                AIRCRAFT_SERVICE = :aircraft_service

                # Transportation
                TRANSPORTATION = :transportation

                # Flight plans and weather brief
                FLIGHT_PLANS_WEATHER_BRIEF = :flight_plans_weather_brief

                # Pilot supplies
                PILOT_SUPPLIES = :pilot_supplies

                # Aircraft parking fees
                AIRCRAFT_PARKING_FEES = :aircraft_parking_fees

                # Aircraft tie down fees
                AIRCRAFT_TIE_DOWN_FEES = :aircraft_tie_down_fees

                # Aircraft sanitation fees
                AIRCRAFT_SANITATION_FEES = :aircraft_sanitation_fees

                # Aircraft parts
                AIRCRAFT_PARTS = :aircraft_parts

                # Oxygen
                OXYGEN = :oxygen

                # De-fuel
                DE_FUEL = :de_fuel

                # Re-service
                RE_SERVICE = :re_service

                # Static dissipater additive
                STATIC_DISSIPATER_ADDITIVE = :static_dissipater_additive

                # Corrosion inhibitor
                CORROSION_INHIBITOR = :corrosion_inhibitor

                # Airport fees
                AIRPORT_FEES = :airport_fees

                # Overtime fees
                OVERTIME_FEES = :overtime_fees

                # IT bladder
                IT_BLADDER = :it_bladder

                # Ground equipment service fees
                GROUND_EQUIPMENT_SERVICE_FEES = :ground_equipment_service_fees

                # Secure fees
                SECURE_FEES = :secure_fees

                # Flow fee
                FLOW_FEE = :flow_fee

                # General automotive merchandise
                GENERAL_AUTOMOTIVE_MERCHANDISE = :general_automotive_merchandise

                # Oil filter
                OIL_FILTER = :oil_filter

                # Work order
                WORK_ORDER = :work_order

                # Antifreeze
                ANTI_FREEZE = :anti_freeze

                # Washer fluid
                WASHER_FLUID = :washer_fluid

                # Brake fluid
                BRAKE_FLUID = :brake_fluid

                # Federal excise tax on tires
                FEDERAL_EXCISE_TAX_TIRES = :federal_excise_tax_tires

                # Tire rotation
                TIRE_ROTATION = :tire_rotation

                # Lube
                LUBE = :lube

                # Inspection
                INSPECTION = :inspection

                # Labor
                LABOR = :labor

                # Towing
                TOWING = :towing

                # Road service
                ROAD_SERVICE = :road_service

                # Vehicle parts
                VEHICLE_PARTS = :vehicle_parts

                # Preventative maintenance
                PREVENTATIVE_MAINTENANCE = :preventative_maintenance

                # Air conditioning service
                AIR_CONDITIONING_SERVICE = :air_conditioning_service

                # Exhaust service
                EXHAUST_SERVICE = :exhaust_service

                # Body work
                BODY_WORK = :body_work

                # Synthetic oil
                SYNTHETIC_OIL = :synthetic_oil

                # Lamps
                LAMPS = :lamps

                # Wipers
                WIPERS = :wipers

                # Hoses
                HOSES = :hoses

                # Tire-related services, such as wheel balancing and valve stems
                TIRE_RELATED_WHEEL_BALANCE_VALVE_STEM = :tire_related_wheel_balance_valve_stem

                # Service package
                SERVICE_PACKAGE = :service_package

                # Vehicle parking
                VEHICLE_PARKING = :vehicle_parking

                # Truck tank cleaning
                TRUCK_TANK_CLEANING = :truck_tank_cleaning

                # Other lubricants
                OTHER_LUBRICANTS = :other_lubricants

                # Injected vehicle fuel additives or treatment
                VEHICLE_FUEL_ADDITIVES_TREATMENT_INJECTED = :vehicle_fuel_additives_treatment_injected

                # Vehicle rental
                VEHICLE_RENTAL = :vehicle_rental

                # Air filter
                AIR_FILTER = :air_filter

                # Vehicle preparation
                VEHICLE_PREPARATION = :vehicle_preparation

                # Fuel system
                FUEL_SYSTEM = :fuel_system

                # Miscellaneous vehicle products and services
                MISCELLANEOUS_VEHICLE_PRODUCTS_SERVICES = :miscellaneous_vehicle_products_services

                # General dispensed beverage
                GENERAL_DISPENSED_BEVERAGE = :general_dispensed_beverage

                # Hot dispensed beverages
                HOT_DISPENSED_BEVERAGES = :hot_dispensed_beverages

                # Cold dispensed beverages
                COLD_DISPENSED_BEVERAGES = :cold_dispensed_beverages

                # Frozen dispensed beverages
                FROZEN_DISPENSED_BEVERAGES = :frozen_dispensed_beverages

                # Other dispensed beverages
                OTHER_DISPENSED_BEVERAGES = :other_dispensed_beverages

                # General snacks
                GENERAL_SNACKS = :general_snacks

                # Salty snacks
                SALTY_SNACKS = :salty_snacks

                # Alternative snacks
                ALTERNATIVE_SNACKS = :alternative_snacks

                # Packaged sweet snacks
                SWEET_SNACKS_PACKAGED = :sweet_snacks_packaged

                # General candy
                GENERAL_CANDY = :general_candy

                # Fluid milk products
                FLUID_MILK_PRODUCTS = :fluid_milk_products

                # Packaged ice cream and novelties
                PACKAGED_ICE_CREAM_NOVELTIES = :packaged_ice_cream_novelties

                # Other dairy
                OTHER_DAIRY = :other_dairy

                # Edible groceries
                GROCERIES_EDIBLE = :groceries_edible

                # Non-edible groceries
                GROCERIES_NON_EDIBLE = :groceries_non_edible

                # Perishable groceries
                GROCERIES_PERISHABLE = :groceries_perishable

                # Packaged bread
                BREAD_PACKAGED = :bread_packaged

                # Frozen foods
                FROZEN_FOODS = :frozen_foods

                # General alcohol
                GENERAL_ALCOHOL = :general_alcohol

                # Non-alcoholic beer
                BEER_NON_ALCOHOLIC = :beer_non_alcoholic

                # Wine
                WINE = :wine

                # Liquor
                LIQUOR = :liquor

                # General deli
                GENERAL_DELI = :general_deli

                # Packaged sandwiches and deli products
                PACKAGED_SANDWICHES_DELI_PRODUCTS = :packaged_sandwiches_deli_products

                # Prepared foods
                PREPARED_FOODS = :prepared_foods

                # Deli items
                DELI_ITEMS = :deli_items

                # General food service
                GENERAL_FOODSERVICE = :general_foodservice

                # General lottery
                GENERAL_LOTTERY = :general_lottery

                # Instant lottery
                LOTTERY_INSTANT = :lottery_instant

                # Online lottery
                LOTTERY_ONLINE = :lottery_online

                # Other lottery
                LOTTERY_OTHER = :lottery_other

                # General money order
                GENERAL_MONEY_ORDER = :general_money_order

                # Vendor payment money order
                MONEY_ORDER_VENDOR_PAYMENT = :money_order_vendor_payment

                # Payroll check money order
                MONEY_ORDER_PAYROLL_CHECK = :money_order_payroll_check

                # Gift certificate money order
                MONEY_ORDER_GIFT_CERTIFICATE = :money_order_gift_certificate

                # Refund check money order
                MONEY_ORDER_REFUND_CHECK = :money_order_refund_check

                # Official check money order
                MONEY_ORDER_OFFICIAL_CHECK = :money_order_official_check

                # Rebate check money order
                MONEY_ORDER_REBATE_CHECK = :money_order_rebate_check

                # Dividend check money order
                MONEY_ORDER_DIVIDEND_CHECK = :money_order_dividend_check

                # Utility check money order
                MONEY_ORDER_UTILITY_CHECK = :money_order_utility_check

                # General store service
                GENERAL_STORE_SERVICE = :general_store_service

                # Home delivery
                HOME_DELIVERY = :home_delivery

                # Prepaid card purchase
                PREPAID_CARDS_PURCHASE = :prepaid_cards_purchase

                # Prepaid card activation or recharge
                PREPAID_CARDS_ACTIVATION_RECHARGE = :prepaid_cards_activation_recharge

                # Membership or loyalty
                MEMBERSHIP_LOYALTY = :membership_loyalty

                # General publications
                GENERAL_PUBLICATIONS = :general_publications

                # PIN activation of a prepaid card
                PIN_ACTIVATE_PREPAID_CARD = :pin_activate_prepaid_card

                # PIN return of a prepaid card
                PIN_RETURN_PREPAID_CARD = :pin_return_prepaid_card

                # Enable device or handset unlock
                ENABLE_DEVICE_HANDSET_UNLOCK = :enable_device_handset_unlock

                # Disable device or handset lock
                DISABLE_DEVICE_HANDSET_LOCK = :disable_device_handset_lock

                # Third-party prepaid card activation
                THIRD_PARTY_PREPAID_CARD_ACTIVATE = :third_party_prepaid_card_activate

                # Third-party prepaid card reload
                THIRD_PARTY_PREPAID_CARD_RELOAD = :third_party_prepaid_card_reload

                # Financial prepaid card activation
                FINANCIAL_PREPAID_CARD_ACTIVATE = :financial_prepaid_card_activate

                # Financial prepaid card reload
                FINANCIAL_PREPAID_CARD_RELOAD = :financial_prepaid_card_reload

                # Proprietary prepaid card activation
                PROPRIETARY_PREPAID_CARD_ACTIVATE = :proprietary_prepaid_card_activate

                # Proprietary prepaid card reload
                PROPRIETARY_PREPAID_CARD_RELOAD = :proprietary_prepaid_card_reload

                # General purpose card activation
                GENERAL_PURPOSE_ACTIVATE = :general_purpose_activate

                # General purpose card reload
                GENERAL_PURPOSE_RELOAD = :general_purpose_reload

                # Real-time recharge
                REAL_TIME_RECHARGE = :real_time_recharge

                # Wireless real-time recharge
                WIRELESS_REAL_TIME_RECHARGE = :wireless_real_time_recharge

                # Single payee bill pay
                SINGLE_PAYEE_BILL_PAY = :single_payee_bill_pay

                # Multiple payee bill pay
                MULTIPLE_PAYEE_BILL_PAY = :multiple_payee_bill_pay

                # Packaged diesel exhaust fluid
                PACKAGED_DIESEL_EXHAUST_FLUID = :packaged_diesel_exhaust_fluid

                # Packaged B99 biodiesel
                PACKAGED_B99 = :packaged_b99

                # Packaged B100 biodiesel
                PACKAGED_B100 = :packaged_b100

                # Packaged additive
                PACKAGED_ADDITIVE = :packaged_additive

                # Packaged kerosene
                PACKAGED_KEROSENE = :packaged_kerosene

                # Packaged propane
                PACKAGED_PROPANE = :packaged_propane

                # Miscellaneous packaged fuels
                MISCELLANEOUS_PACKAGED_FUELS = :miscellaneous_packaged_fuels

                # Marine service
                MARINE_SERVICE = :marine_service

                # Marine labor
                MARINE_LABOR = :marine_labor

                # Marine work order
                MARINE_WORK_ORDER = :marine_work_order

                # Launch fee
                LAUNCH_FEE = :launch_fee

                # Slip rental
                SLIP_RENTAL = :slip_rental

                # Miscellaneous marine products and services
                MISCELLANEOUS_MARINE_PRODUCTS_SERVICES = :miscellaneous_marine_products_services

                # Scales
                SCALES = :scales

                # Shower
                SHOWER = :shower

                # Tire repair
                TIRE_REPAIR = :tire_repair

                # Lodging
                LODGING = :lodging

                # Wash out
                WASH_OUT = :wash_out

                # Trailer wash
                TRAILER_WASH = :trailer_wash

                # Recreational vehicle dump fee
                RECREATIONAL_VEHICLE_DUMP_FEE = :recreational_vehicle_dump_fee

                # Electric vehicle charging fee
                ELECTRIC_VEHICLE_CHARGING_FEE = :electric_vehicle_charging_fee

                # Electric vehicle battery exchanges
                ELECTRIC_VEHICLE_BATTERY_EXCHANGES = :electric_vehicle_battery_exchanges

                # Toll payments
                TOLL_PAYMENTS = :toll_payments

                # Self service car wash
                SELF_SERVICE_CAR_WASH = :self_service_car_wash

                # Car care and detailing
                CAR_CARE_DETAILING = :car_care_detailing

                # Cannabidiol
                CANNABIDIOL = :cannabidiol

                # Discount
                DISCOUNT = :discount

                # Coupon
                COUPON = :coupon

                # Instant lottery pay out
                LOTTERY_PAY_OUT_INSTANT = :lottery_pay_out_instant

                # Online lottery pay out
                LOTTERY_PAY_OUT_ONLINE = :lottery_pay_out_online

                # Other lottery pay out
                LOTTERY_PAY_OUT_OTHER = :lottery_pay_out_other

                # Split tender
                SPLIT_TENDER = :split_tender

                # Tax discount or forgiven tax
                TAX_DISCOUNT_FORGIVEN = :tax_discount_forgiven

                # Local discount
                LOCAL_DISCOUNT = :local_discount

                # Point-of-sale loyalty reserved discount
                POINT_OF_SALE_LOYALTY_RESERVED_DISCOUNT = :point_of_sale_loyalty_reserved_discount

                # Bottle deposit refund
                BOTTLE_DEPOSIT_REFUND = :bottle_deposit_refund

                # Miscellaneous negative administrative item
                MISCELLANEOUS_NEGATIVE_ADMINISTRATIVE = :miscellaneous_negative_administrative

                # Tax
                TAX = :tax

                # Cash back
                CASH_BACK = :cash_back

                # Cash back fee
                CASH_BACK_FEE = :cash_back_fee

                # Fee
                FEE = :fee

                # Miscellaneous aviation tax
                MISCELLANEOUS_AVIATION_TAX = :miscellaneous_aviation_tax

                # Canadian Goods and Services Tax, Harmonized Sales Tax, or value-added tax
                CANADIAN_GOODS_AND_SERVICES_TAX_OR_HARMONIZED_SALES_TAX_OR_VALUE_ADDED_TAX =
                  :canadian_goods_and_services_tax_or_harmonized_sales_tax_or_value_added_tax

                # Canadian Provincial Sales Tax, Quebec Sales Tax, or value-added tax
                CANADIAN_PROVINCIAL_SALES_TAX_OR_QUEBEC_SALES_TAX_OR_VALUE_ADDED_TAX =
                  :canadian_provincial_sales_tax_or_quebec_sales_tax_or_value_added_tax

                # Canadian SWT rate
                SWT_RATE_CANADIAN = :swt_rate_canadian

                # Jet fuel federal excise tax
                JET_FEDERAL_EXCISE_TAX = :jet_federal_excise_tax

                # Aviation gasoline federal excise tax
                AVIATION_GASOLINE_FEDERAL_EXCISE_TAX = :aviation_gasoline_federal_excise_tax

                # Charity
                CHARITY = :charity

                # Gratuity
                GRATUITY = :gratuity

                # Bottle deposit
                BOTTLE_DEPOSIT = :bottle_deposit

                # Miscellaneous administrative item
                MISCELLANEOUS_ADMINISTRATIVE = :miscellaneous_administrative

                # General merchandise
                GENERAL_MERCHANDISE = :general_merchandise

                # General ice
                GENERAL_ICE = :general_ice

                # General tobacco
                GENERAL_TOBACCO = :general_tobacco

                # Cigarettes
                CIGARETTES = :cigarettes

                # Other tobacco
                TOBACCO_OTHER = :tobacco_other

                # General packaged beverage
                GENERAL_PACKAGED_BEVERAGE = :general_packaged_beverage

                # Non-alcoholic packaged beverages
                PACKAGED_BEVERAGES_NON_ALCOHOLIC = :packaged_beverages_non_alcoholic

                # Packaged juice
                PACKAGED_JUICE = :packaged_juice

                # Other packaged beverages
                OTHER_PACKAGED_BEVERAGES = :other_packaged_beverages

                # Unknown
                UNKNOWN = :unknown

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end

            # The method used to enter the cardholder's primary account number and card
            # expiration date.
            #
            # @see Increase::Models::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa#point_of_service_entry_mode
            module PointOfServiceEntryMode
              extend Increase::Internal::Type::Enum

              # Unknown
              UNKNOWN = :unknown

              # Manual key entry
              MANUAL = :manual

              # Magnetic stripe read, without card verification value
              MAGNETIC_STRIPE_NO_CVV = :magnetic_stripe_no_cvv

              # Optical code
              OPTICAL_CODE = :optical_code

              # Contact chip card
              INTEGRATED_CIRCUIT_CARD = :integrated_circuit_card

              # Contactless read of chip card
              CONTACTLESS = :contactless

              # Transaction initiated using a credential that has previously been stored on file
              CREDENTIAL_ON_FILE = :credential_on_file

              # Magnetic stripe read
              MAGNETIC_STRIPE = :magnetic_stripe

              # Contactless read of magnetic stripe data
              CONTACTLESS_MAGNETIC_STRIPE = :contactless_magnetic_stripe

              # Contact chip card, without card verification value
              INTEGRATED_CIRCUIT_CARD_NO_CVV = :integrated_circuit_card_no_cvv

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # Only present when `actioner: network`. Describes why a card authorization was
            # approved or declined by Visa through stand-in processing.
            #
            # @see Increase::Models::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa#stand_in_processing_reason
            module StandInProcessingReason
              extend Increase::Internal::Type::Enum

              # Increase failed to process the authorization in a timely manner.
              ISSUER_ERROR = :issuer_error

              # The physical card read had an invalid CVV or dCVV.
              INVALID_PHYSICAL_CARD = :invalid_physical_card

              # The card's authorization request cryptogram was invalid. The cryptogram can be from a physical card or a Digital Wallet Token purchase.
              INVALID_CRYPTOGRAM = :invalid_cryptogram

              # The 3DS cardholder authentication verification value was invalid.
              INVALID_CARDHOLDER_AUTHENTICATION_VERIFICATION_VALUE =
                :invalid_cardholder_authentication_verification_value

              # An internal Visa error occurred. Visa uses this reason code for certain expected occurrences as well, such as Application Transaction Counter (ATC) replays.
              INTERNAL_VISA_ERROR = :internal_visa_error

              # The merchant has enabled Visa's Transaction Advisory Service and requires further authentication to perform the transaction. In practice this is often utilized at fuel pumps to tell the cardholder to see the cashier.
              MERCHANT_TRANSACTION_ADVISORY_SERVICE_AUTHENTICATION_REQUIRED =
                :merchant_transaction_advisory_service_authentication_required

              # The transaction was blocked by Visa's Payment Fraud Disruption service due to fraudulent Acquirer behavior, such as card testing.
              PAYMENT_FRAUD_DISRUPTION_ACQUIRER_BLOCK = :payment_fraud_disruption_acquirer_block

              # An unspecific reason for stand-in processing.
              OTHER = :other

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # The capability of the terminal being used to read the card. Shows whether a
            # terminal can e.g., accept chip cards or if it only supports magnetic stripe
            # reads. This reflects the highest capability of the terminal — for example, a
            # terminal that supports both chip and magnetic stripe will be identified as
            # chip-capable.
            #
            # @see Increase::Models::RealTimeDecision::CardBalanceInquiry::NetworkDetails::Visa#terminal_entry_capability
            module TerminalEntryCapability
              extend Increase::Internal::Type::Enum

              # Unknown
              UNKNOWN = :unknown

              # No terminal was used for this transaction.
              TERMINAL_NOT_USED = :terminal_not_used

              # The terminal can only read magnetic stripes and does not have chip or contactless reading capability.
              MAGNETIC_STRIPE = :magnetic_stripe

              # The terminal can only read barcodes.
              BARCODE = :barcode

              # The terminal can only read cards via Optical Character Recognition.
              OPTICAL_CHARACTER_RECOGNITION = :optical_character_recognition

              # The terminal supports contact chip cards and can also read the magnetic stripe. If contact chip is supported, this value is used regardless of whether contactless is also supported.
              CHIP_OR_CONTACTLESS = :chip_or_contactless

              # The terminal supports contactless reads but does not support contact chip. Only used when the terminal lacks contact chip capability.
              CONTACTLESS_ONLY = :contactless_only

              # The terminal has no card reading capability.
              NO_CAPABILITY = :no_capability

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end
        end

        # @see Increase::Models::RealTimeDecision::CardBalanceInquiry#network_identifiers
        class NetworkIdentifiers < Increase::Internal::Type::BaseModel
          # @!attribute authorization_identification_response
          #   The randomly generated 6-character Authorization Identification Response code
          #   sent back to the acquirer in an approved response.
          #
          #   @return [String, nil]
          required :authorization_identification_response, String, nil?: true

          # @!attribute retrieval_reference_number
          #   A life-cycle identifier used across e.g., an authorization and a reversal.
          #   Expected to be unique per acquirer within a window of time. For some card
          #   networks the retrieval reference number includes the trace counter.
          #
          #   @return [String, nil]
          required :retrieval_reference_number, String, nil?: true

          # @!attribute trace_number
          #   A counter used to verify an individual authorization. Expected to be unique per
          #   acquirer within a window of time.
          #
          #   @return [String, nil]
          required :trace_number, String, nil?: true

          # @!attribute transaction_id
          #   A globally unique transaction identifier provided by the card network, used
          #   across multiple life-cycle requests.
          #
          #   @return [String, nil]
          required :transaction_id, String, nil?: true

          # @!method initialize(authorization_identification_response:, retrieval_reference_number:, trace_number:, transaction_id:)
          #   Network-specific identifiers for a specific request or transaction.
          #
          #   @param authorization_identification_response [String, nil]
          #     The randomly generated 6-character Authorization Identification Response code
          #     sent back to the acquirer in an approved response.
          #
          #   @param retrieval_reference_number [String, nil]
          #     A life-cycle identifier used across e.g., an authorization and a reversal.
          #     Expected to be unique per acquirer within a window of time. For some card
          #     networks the retrieval reference number includes the trace counter.
          #
          #   @param trace_number [String, nil]
          #     A counter used to verify an individual authorization. Expected to be unique per
          #     acquirer within a window of time.
          #
          #   @param transaction_id [String, nil]
          #     A globally unique transaction identifier provided by the card network, used
          #     across multiple life-cycle requests.
        end

        # @see Increase::Models::RealTimeDecision::CardBalanceInquiry#verification
        class Verification < Increase::Internal::Type::BaseModel
          # @!attribute card_verification_code
          #   Fields related to verification of the Card Verification Code, a 3-digit code on
          #   the back of the card.
          #
          #   @return [Increase::Models::RealTimeDecision::CardBalanceInquiry::Verification::CardVerificationCode]
          required :card_verification_code,
                   -> { Increase::RealTimeDecision::CardBalanceInquiry::Verification::CardVerificationCode }

          # @!attribute cardholder_address
          #   Cardholder address provided in the authorization request and the address on file
          #   we verified it against.
          #
          #   @return [Increase::Models::RealTimeDecision::CardBalanceInquiry::Verification::CardholderAddress]
          required :cardholder_address,
                   -> { Increase::RealTimeDecision::CardBalanceInquiry::Verification::CardholderAddress }

          # @!attribute cardholder_name
          #   Cardholder name provided in the authorization request.
          #
          #   @return [Increase::Models::RealTimeDecision::CardBalanceInquiry::Verification::CardholderName, nil]
          required :cardholder_name,
                   -> { Increase::RealTimeDecision::CardBalanceInquiry::Verification::CardholderName },
                   nil?: true

          # @!method initialize(card_verification_code:, cardholder_address:, cardholder_name:)
          #   Fields related to verification of cardholder-provided values.
          #
          #   @param card_verification_code [Increase::Models::RealTimeDecision::CardBalanceInquiry::Verification::CardVerificationCode]
          #     Fields related to verification of the Card Verification Code, a 3-digit code on
          #     the back of the card.
          #
          #   @param cardholder_address [Increase::Models::RealTimeDecision::CardBalanceInquiry::Verification::CardholderAddress]
          #     Cardholder address provided in the authorization request and the address on file
          #     we verified it against.
          #
          #   @param cardholder_name [Increase::Models::RealTimeDecision::CardBalanceInquiry::Verification::CardholderName, nil]
          #     Cardholder name provided in the authorization request.

          # @see Increase::Models::RealTimeDecision::CardBalanceInquiry::Verification#card_verification_code
          class CardVerificationCode < Increase::Internal::Type::BaseModel
            # @!attribute result
            #   The result of verifying the Card Verification Code.
            #
            #   @return [Symbol, Increase::Models::RealTimeDecision::CardBalanceInquiry::Verification::CardVerificationCode::Result]
            required :result,
                     enum: -> { Increase::RealTimeDecision::CardBalanceInquiry::Verification::CardVerificationCode::Result }

            # @!method initialize(result:)
            #   Fields related to verification of the Card Verification Code, a 3-digit code on
            #   the back of the card.
            #
            #   @param result [Symbol, Increase::Models::RealTimeDecision::CardBalanceInquiry::Verification::CardVerificationCode::Result]
            #     The result of verifying the Card Verification Code.

            # The result of verifying the Card Verification Code.
            #
            # @see Increase::Models::RealTimeDecision::CardBalanceInquiry::Verification::CardVerificationCode#result
            module Result
              extend Increase::Internal::Type::Enum

              # No card verification code was provided in the authorization request.
              NOT_CHECKED = :not_checked

              # The card verification code matched the one on file.
              MATCH = :match

              # The card verification code did not match the one on file.
              NO_MATCH = :no_match

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # @see Increase::Models::RealTimeDecision::CardBalanceInquiry::Verification#cardholder_address
          class CardholderAddress < Increase::Internal::Type::BaseModel
            # @!attribute actual_line1
            #   Line 1 of the address on file for the cardholder.
            #
            #   @return [String, nil]
            required :actual_line1, String, nil?: true

            # @!attribute actual_postal_code
            #   The postal code of the address on file for the cardholder.
            #
            #   @return [String, nil]
            required :actual_postal_code, String, nil?: true

            # @!attribute provided_line1
            #   The cardholder address line 1 provided for verification in the authorization
            #   request.
            #
            #   @return [String, nil]
            required :provided_line1, String, nil?: true

            # @!attribute provided_postal_code
            #   The postal code provided for verification in the authorization request.
            #
            #   @return [String, nil]
            required :provided_postal_code, String, nil?: true

            # @!attribute result
            #   The address verification result returned to the card network.
            #
            #   @return [Symbol, Increase::Models::RealTimeDecision::CardBalanceInquiry::Verification::CardholderAddress::Result]
            required :result,
                     enum: -> { Increase::RealTimeDecision::CardBalanceInquiry::Verification::CardholderAddress::Result }

            # @!method initialize(actual_line1:, actual_postal_code:, provided_line1:, provided_postal_code:, result:)
            #   Cardholder address provided in the authorization request and the address on file
            #   we verified it against.
            #
            #   @param actual_line1 [String, nil] Line 1 of the address on file for the cardholder.
            #
            #   @param actual_postal_code [String, nil] The postal code of the address on file for the cardholder.
            #
            #   @param provided_line1 [String, nil]
            #     The cardholder address line 1 provided for verification in the authorization
            #     request.
            #
            #   @param provided_postal_code [String, nil]
            #     The postal code provided for verification in the authorization request.
            #
            #   @param result [Symbol, Increase::Models::RealTimeDecision::CardBalanceInquiry::Verification::CardholderAddress::Result]
            #     The address verification result returned to the card network.

            # The address verification result returned to the card network.
            #
            # @see Increase::Models::RealTimeDecision::CardBalanceInquiry::Verification::CardholderAddress#result
            module Result
              extend Increase::Internal::Type::Enum

              # No address information was provided in the authorization request.
              NOT_CHECKED = :not_checked

              # Postal code matches, but the street address does not match or was not provided.
              POSTAL_CODE_MATCH_ADDRESS_NO_MATCH = :postal_code_match_address_no_match

              # Postal code does not match, but the street address matches or was not provided.
              POSTAL_CODE_NO_MATCH_ADDRESS_MATCH = :postal_code_no_match_address_match

              # Postal code and street address match.
              MATCH = :match

              # Postal code and street address do not match.
              NO_MATCH = :no_match

              # Postal code matches, but the street address was not verified. (deprecated)
              POSTAL_CODE_MATCH_ADDRESS_NOT_CHECKED = :postal_code_match_address_not_checked

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # @see Increase::Models::RealTimeDecision::CardBalanceInquiry::Verification#cardholder_name
          class CardholderName < Increase::Internal::Type::BaseModel
            # @!attribute provided_first_name
            #   The first name provided for verification in the authorization request.
            #
            #   @return [String, nil]
            required :provided_first_name, String, nil?: true

            # @!attribute provided_last_name
            #   The last name provided for verification in the authorization request.
            #
            #   @return [String, nil]
            required :provided_last_name, String, nil?: true

            # @!attribute provided_middle_name
            #   The middle name provided for verification in the authorization request.
            #
            #   @return [String, nil]
            required :provided_middle_name, String, nil?: true

            # @!method initialize(provided_first_name:, provided_last_name:, provided_middle_name:)
            #   Cardholder name provided in the authorization request.
            #
            #   @param provided_first_name [String, nil]
            #     The first name provided for verification in the authorization request.
            #
            #   @param provided_last_name [String, nil]
            #     The last name provided for verification in the authorization request.
            #
            #   @param provided_middle_name [String, nil]
            #     The middle name provided for verification in the authorization request.
          end
        end
      end

      # The category of the Real-Time Decision.
      #
      # @see Increase::Models::RealTimeDecision#category
      module Category
        extend Increase::Internal::Type::Enum

        # A card is being authorized.
        CARD_AUTHORIZATION_REQUESTED = :card_authorization_requested

        # A balance inquiry is being made on a card.
        CARD_BALANCE_INQUIRY_REQUESTED = :card_balance_inquiry_requested

        # 3DS authentication is requested.
        CARD_AUTHENTICATION_REQUESTED = :card_authentication_requested

        # 3DS authentication challenge requires cardholder involvement.
        CARD_AUTHENTICATION_CHALLENGE_REQUESTED = :card_authentication_challenge_requested

        # A card is being loaded into a digital wallet.
        DIGITAL_WALLET_TOKEN_REQUESTED = :digital_wallet_token_requested

        # A card is being loaded into a digital wallet and requires cardholder authentication.
        DIGITAL_WALLET_AUTHENTICATION_REQUESTED = :digital_wallet_authentication_requested

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # @see Increase::Models::RealTimeDecision#digital_wallet_authentication
      class DigitalWalletAuthentication < Increase::Internal::Type::BaseModel
        # @!attribute card_id
        #   The identifier of the Card that is being tokenized.
        #
        #   @return [String]
        required :card_id, String

        # @!attribute channel
        #   The channel to send the card user their one-time passcode.
        #
        #   @return [Symbol, Increase::Models::RealTimeDecision::DigitalWalletAuthentication::Channel]
        required :channel, enum: -> { Increase::RealTimeDecision::DigitalWalletAuthentication::Channel }

        # @!attribute digital_wallet
        #   The digital wallet app being used.
        #
        #   @return [Symbol, Increase::Models::RealTimeDecision::DigitalWalletAuthentication::DigitalWallet]
        required :digital_wallet,
                 enum: -> { Increase::RealTimeDecision::DigitalWalletAuthentication::DigitalWallet }

        # @!attribute email
        #   The email to send the one-time passcode to if `channel` is equal to `email`.
        #
        #   @return [String, nil]
        required :email, String, nil?: true

        # @!attribute one_time_passcode
        #   The one-time passcode to send the card user.
        #
        #   @return [String]
        required :one_time_passcode, String

        # @!attribute phone
        #   The phone number to send the one-time passcode to if `channel` is equal to
        #   `sms`.
        #
        #   @return [String, nil]
        required :phone, String, nil?: true

        # @!attribute result
        #   Whether your application successfully delivered the one-time passcode.
        #
        #   @return [Symbol, Increase::Models::RealTimeDecision::DigitalWalletAuthentication::Result, nil]
        required :result,
                 enum: -> {
                   Increase::RealTimeDecision::DigitalWalletAuthentication::Result
                 },
                 nil?: true

        # @!method initialize(card_id:, channel:, digital_wallet:, email:, one_time_passcode:, phone:, result:)
        #   Fields related to a digital wallet authentication attempt.
        #
        #   @param card_id [String] The identifier of the Card that is being tokenized.
        #
        #   @param channel [Symbol, Increase::Models::RealTimeDecision::DigitalWalletAuthentication::Channel]
        #     The channel to send the card user their one-time passcode.
        #
        #   @param digital_wallet [Symbol, Increase::Models::RealTimeDecision::DigitalWalletAuthentication::DigitalWallet]
        #     The digital wallet app being used.
        #
        #   @param email [String, nil] The email to send the one-time passcode to if `channel` is equal to `email`.
        #
        #   @param one_time_passcode [String] The one-time passcode to send the card user.
        #
        #   @param phone [String, nil]
        #     The phone number to send the one-time passcode to if `channel` is equal to
        #     `sms`.
        #
        #   @param result [Symbol, Increase::Models::RealTimeDecision::DigitalWalletAuthentication::Result, nil]
        #     Whether your application successfully delivered the one-time passcode.

        # The channel to send the card user their one-time passcode.
        #
        # @see Increase::Models::RealTimeDecision::DigitalWalletAuthentication#channel
        module Channel
          extend Increase::Internal::Type::Enum

          # Send one-time passcodes over SMS.
          SMS = :sms

          # Send one-time passcodes over email.
          EMAIL = :email

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # The digital wallet app being used.
        #
        # @see Increase::Models::RealTimeDecision::DigitalWalletAuthentication#digital_wallet
        module DigitalWallet
          extend Increase::Internal::Type::Enum

          # Apple Pay
          APPLE_PAY = :apple_pay

          # Google Pay
          GOOGLE_PAY = :google_pay

          # Samsung Pay
          SAMSUNG_PAY = :samsung_pay

          # Garmin Pay
          GARMIN_PAY = :garmin_pay

          # Unknown
          UNKNOWN = :unknown

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # Whether your application successfully delivered the one-time passcode.
        #
        # @see Increase::Models::RealTimeDecision::DigitalWalletAuthentication#result
        module Result
          extend Increase::Internal::Type::Enum

          # Your application successfully delivered the one-time passcode to the cardholder.
          SUCCESS = :success

          # Your application failed to deliver the one-time passcode to the cardholder.
          FAILURE = :failure

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end

      # @see Increase::Models::RealTimeDecision#digital_wallet_token
      class DigitalWalletToken < Increase::Internal::Type::BaseModel
        # @!attribute card_id
        #   The identifier of the Card that is being tokenized.
        #
        #   @return [String]
        required :card_id, String

        # @!attribute cardholder
        #   The cardholder adding the card to the digital wallet.
        #
        #   @return [Increase::Models::RealTimeDecision::DigitalWalletToken::Cardholder]
        required :cardholder, -> { Increase::RealTimeDecision::DigitalWalletToken::Cardholder }

        # @!attribute decision
        #   Whether or not the provisioning request was approved. This will be null until
        #   the real time decision is responded to.
        #
        #   @return [Symbol, Increase::Models::RealTimeDecision::DigitalWalletToken::Decision, nil]
        required :decision, enum: -> { Increase::RealTimeDecision::DigitalWalletToken::Decision }, nil?: true

        # @!attribute device
        #   Device that is being used to provision the digital wallet token.
        #
        #   @return [Increase::Models::RealTimeDecision::DigitalWalletToken::Device]
        required :device, -> { Increase::RealTimeDecision::DigitalWalletToken::Device }

        # @!attribute digital_wallet
        #   The digital wallet app being used.
        #
        #   @return [Symbol, Increase::Models::RealTimeDecision::DigitalWalletToken::DigitalWallet]
        required :digital_wallet, enum: -> { Increase::RealTimeDecision::DigitalWalletToken::DigitalWallet }

        # @!attribute network
        #   The card network the token is being provisioned on.
        #
        #   @return [Symbol, Increase::Models::RealTimeDecision::DigitalWalletToken::Network]
        required :network, enum: -> { Increase::RealTimeDecision::DigitalWalletToken::Network }

        # @!attribute primary_account_number_source
        #   How the card number was provided to the digital wallet.
        #
        #   @return [Symbol, Increase::Models::RealTimeDecision::DigitalWalletToken::PrimaryAccountNumberSource, nil]
        required :primary_account_number_source,
                 enum: -> { Increase::RealTimeDecision::DigitalWalletToken::PrimaryAccountNumberSource },
                 nil?: true

        # @!attribute token_requestor_details
        #   The digital wallet or merchant that requested the token.
        #
        #   @return [Increase::Models::RealTimeDecision::DigitalWalletToken::TokenRequestorDetails]
        required :token_requestor_details,
                 -> { Increase::RealTimeDecision::DigitalWalletToken::TokenRequestorDetails }

        # @!attribute verification
        #   Fields related to verification of cardholder-provided values.
        #
        #   @return [Increase::Models::RealTimeDecision::DigitalWalletToken::Verification]
        required :verification, -> { Increase::RealTimeDecision::DigitalWalletToken::Verification }

        # @!attribute visa
        #   Risk scores provided by Visa for the provisioning request. This field will be
        #   present in the JSON response if and only if `network` is equal to `visa`.
        #
        #   @return [Increase::Models::RealTimeDecision::DigitalWalletToken::Visa, nil]
        required :visa, -> { Increase::RealTimeDecision::DigitalWalletToken::Visa }, nil?: true

        # @!attribute wallet
        #   Details about the digital wallet.
        #
        #   @return [Increase::Models::RealTimeDecision::DigitalWalletToken::Wallet]
        required :wallet, -> { Increase::RealTimeDecision::DigitalWalletToken::Wallet }

        # @!method initialize(card_id:, cardholder:, decision:, device:, digital_wallet:, network:, primary_account_number_source:, token_requestor_details:, verification:, visa:, wallet:)
        #   Fields related to a digital wallet token provisioning attempt.
        #
        #   @param card_id [String] The identifier of the Card that is being tokenized.
        #
        #   @param cardholder [Increase::Models::RealTimeDecision::DigitalWalletToken::Cardholder]
        #     The cardholder adding the card to the digital wallet.
        #
        #   @param decision [Symbol, Increase::Models::RealTimeDecision::DigitalWalletToken::Decision, nil]
        #     Whether or not the provisioning request was approved. This will be null until
        #     the real time decision is responded to.
        #
        #   @param device [Increase::Models::RealTimeDecision::DigitalWalletToken::Device]
        #     Device that is being used to provision the digital wallet token.
        #
        #   @param digital_wallet [Symbol, Increase::Models::RealTimeDecision::DigitalWalletToken::DigitalWallet]
        #     The digital wallet app being used.
        #
        #   @param network [Symbol, Increase::Models::RealTimeDecision::DigitalWalletToken::Network]
        #     The card network the token is being provisioned on.
        #
        #   @param primary_account_number_source [Symbol, Increase::Models::RealTimeDecision::DigitalWalletToken::PrimaryAccountNumberSource, nil]
        #     How the card number was provided to the digital wallet.
        #
        #   @param token_requestor_details [Increase::Models::RealTimeDecision::DigitalWalletToken::TokenRequestorDetails]
        #     The digital wallet or merchant that requested the token.
        #
        #   @param verification [Increase::Models::RealTimeDecision::DigitalWalletToken::Verification]
        #     Fields related to verification of cardholder-provided values.
        #
        #   @param visa [Increase::Models::RealTimeDecision::DigitalWalletToken::Visa, nil]
        #     Risk scores provided by Visa for the provisioning request. This field will be
        #     present in the JSON response if and only if `network` is equal to `visa`.
        #
        #   @param wallet [Increase::Models::RealTimeDecision::DigitalWalletToken::Wallet]
        #     Details about the digital wallet.

        # @see Increase::Models::RealTimeDecision::DigitalWalletToken#cardholder
        class Cardholder < Increase::Internal::Type::BaseModel
          # @!attribute name
          #   The cardholder's name, as entered in the digital wallet.
          #
          #   @return [String, nil]
          required :name, String, nil?: true

          # @!method initialize(name:)
          #   The cardholder adding the card to the digital wallet.
          #
          #   @param name [String, nil] The cardholder's name, as entered in the digital wallet.
        end

        # Whether or not the provisioning request was approved. This will be null until
        # the real time decision is responded to.
        #
        # @see Increase::Models::RealTimeDecision::DigitalWalletToken#decision
        module Decision
          extend Increase::Internal::Type::Enum

          # Approve the provisioning request.
          APPROVE = :approve

          # Decline the provisioning request.
          DECLINE = :decline

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see Increase::Models::RealTimeDecision::DigitalWalletToken#device
        class Device < Increase::Internal::Type::BaseModel
          # @!attribute device_type
          #   Device type.
          #
          #   @return [Symbol, Increase::Models::RealTimeDecision::DigitalWalletToken::Device::DeviceType, nil]
          required :device_type,
                   enum: -> { Increase::RealTimeDecision::DigitalWalletToken::Device::DeviceType },
                   nil?: true

          # @!attribute identifier
          #   ID assigned to the device by the digital wallet provider.
          #
          #   @return [String, nil]
          required :identifier, String, nil?: true

          # @!attribute ip_address
          #   IP address of the device.
          #
          #   @return [String, nil]
          required :ip_address, String, nil?: true

          # @!attribute name
          #   Name of the device, for example "My Work Phone".
          #
          #   @return [String, nil]
          required :name, String, nil?: true

          # @!method initialize(device_type:, identifier:, ip_address:, name:)
          #   Device that is being used to provision the digital wallet token.
          #
          #   @param device_type [Symbol, Increase::Models::RealTimeDecision::DigitalWalletToken::Device::DeviceType, nil]
          #     Device type.
          #
          #   @param identifier [String, nil] ID assigned to the device by the digital wallet provider.
          #
          #   @param ip_address [String, nil] IP address of the device.
          #
          #   @param name [String, nil] Name of the device, for example "My Work Phone".

          # Device type.
          #
          # @see Increase::Models::RealTimeDecision::DigitalWalletToken::Device#device_type
          module DeviceType
            extend Increase::Internal::Type::Enum

            # Unknown
            UNKNOWN = :unknown

            # Mobile Phone
            MOBILE_PHONE = :mobile_phone

            # Tablet
            TABLET = :tablet

            # Watch
            WATCH = :watch

            # Mobile Phone or Tablet
            MOBILEPHONE_OR_TABLET = :mobilephone_or_tablet

            # PC
            PC = :pc

            # Household Device
            HOUSEHOLD_DEVICE = :household_device

            # Wearable Device
            WEARABLE_DEVICE = :wearable_device

            # Automobile Device
            AUTOMOBILE_DEVICE = :automobile_device

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # The digital wallet app being used.
        #
        # @see Increase::Models::RealTimeDecision::DigitalWalletToken#digital_wallet
        module DigitalWallet
          extend Increase::Internal::Type::Enum

          # Apple Pay
          APPLE_PAY = :apple_pay

          # Google Pay
          GOOGLE_PAY = :google_pay

          # Samsung Pay
          SAMSUNG_PAY = :samsung_pay

          # Garmin Pay
          GARMIN_PAY = :garmin_pay

          # Unknown
          UNKNOWN = :unknown

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # The card network the token is being provisioned on.
        #
        # @see Increase::Models::RealTimeDecision::DigitalWalletToken#network
        module Network
          extend Increase::Internal::Type::Enum

          # Visa
          VISA = :visa

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # How the card number was provided to the digital wallet.
        #
        # @see Increase::Models::RealTimeDecision::DigitalWalletToken#primary_account_number_source
        module PrimaryAccountNumberSource
          extend Increase::Internal::Type::Enum

          # The cardholder entered the card number manually.
          KEY_ENTERED = :key_entered

          # The card number was already on file with the token requestor.
          ON_FILE = :on_file

          # The card was added from your mobile app using push provisioning.
          MOBILE_APP = :mobile_app

          # The card number was sourced from an existing token.
          TOKEN = :token

          # The card number was read from the chip of the physical card.
          CHIP_DIP = :chip_dip

          # The card number was read by tapping the physical card on the device.
          CONTACTLESS_TAP = :contactless_tap

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see Increase::Models::RealTimeDecision::DigitalWalletToken#token_requestor_details
        class TokenRequestorDetails < Increase::Internal::Type::BaseModel
          # @!attribute identifier
          #   The identifier assigned to the token requestor by the card network.
          #
          #   @return [String]
          required :identifier, String

          # @!attribute name
          #   The name of the token requestor, for example "Apple Inc.".
          #
          #   @return [String, nil]
          required :name, String, nil?: true

          # @!method initialize(identifier:, name:)
          #   The digital wallet or merchant that requested the token.
          #
          #   @param identifier [String] The identifier assigned to the token requestor by the card network.
          #
          #   @param name [String, nil] The name of the token requestor, for example "Apple Inc.".
        end

        # @see Increase::Models::RealTimeDecision::DigitalWalletToken#verification
        class Verification < Increase::Internal::Type::BaseModel
          # @!attribute cardholder_address
          #   Cardholder address provided in the provisioning request and the address on file
          #   we verified it against.
          #
          #   @return [Increase::Models::RealTimeDecision::DigitalWalletToken::Verification::CardholderAddress]
          required :cardholder_address,
                   -> { Increase::RealTimeDecision::DigitalWalletToken::Verification::CardholderAddress }

          # @!method initialize(cardholder_address:)
          #   Fields related to verification of cardholder-provided values.
          #
          #   @param cardholder_address [Increase::Models::RealTimeDecision::DigitalWalletToken::Verification::CardholderAddress]
          #     Cardholder address provided in the provisioning request and the address on file
          #     we verified it against.

          # @see Increase::Models::RealTimeDecision::DigitalWalletToken::Verification#cardholder_address
          class CardholderAddress < Increase::Internal::Type::BaseModel
            # @!attribute actual_line1
            #   Line 1 of the address on file for the cardholder.
            #
            #   @return [String, nil]
            required :actual_line1, String, nil?: true

            # @!attribute actual_postal_code
            #   The postal code of the address on file for the cardholder.
            #
            #   @return [String, nil]
            required :actual_postal_code, String, nil?: true

            # @!attribute provided_line1
            #   The cardholder address line 1 provided for verification in the provisioning
            #   request.
            #
            #   @return [String, nil]
            required :provided_line1, String, nil?: true

            # @!attribute provided_postal_code
            #   The postal code provided for verification in the provisioning request.
            #
            #   @return [String, nil]
            required :provided_postal_code, String, nil?: true

            # @!attribute result
            #   The address verification result.
            #
            #   @return [Symbol, Increase::Models::RealTimeDecision::DigitalWalletToken::Verification::CardholderAddress::Result]
            required :result,
                     enum: -> { Increase::RealTimeDecision::DigitalWalletToken::Verification::CardholderAddress::Result }

            # @!method initialize(actual_line1:, actual_postal_code:, provided_line1:, provided_postal_code:, result:)
            #   Cardholder address provided in the provisioning request and the address on file
            #   we verified it against.
            #
            #   @param actual_line1 [String, nil] Line 1 of the address on file for the cardholder.
            #
            #   @param actual_postal_code [String, nil] The postal code of the address on file for the cardholder.
            #
            #   @param provided_line1 [String, nil]
            #     The cardholder address line 1 provided for verification in the provisioning
            #     request.
            #
            #   @param provided_postal_code [String, nil]
            #     The postal code provided for verification in the provisioning request.
            #
            #   @param result [Symbol, Increase::Models::RealTimeDecision::DigitalWalletToken::Verification::CardholderAddress::Result]
            #     The address verification result.

            # The address verification result.
            #
            # @see Increase::Models::RealTimeDecision::DigitalWalletToken::Verification::CardholderAddress#result
            module Result
              extend Increase::Internal::Type::Enum

              # No address information was provided in the authorization request.
              NOT_CHECKED = :not_checked

              # Postal code matches, but the street address does not match or was not provided.
              POSTAL_CODE_MATCH_ADDRESS_NO_MATCH = :postal_code_match_address_no_match

              # Postal code does not match, but the street address matches or was not provided.
              POSTAL_CODE_NO_MATCH_ADDRESS_MATCH = :postal_code_no_match_address_match

              # Postal code and street address match.
              MATCH = :match

              # Postal code and street address do not match.
              NO_MATCH = :no_match

              # Postal code matches, but the street address was not verified. (deprecated)
              POSTAL_CODE_MATCH_ADDRESS_NOT_CHECKED = :postal_code_match_address_not_checked

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end
        end

        # @see Increase::Models::RealTimeDecision::DigitalWalletToken#visa
        class Visa < Increase::Internal::Type::BaseModel
          # @!attribute network_risk_score
          #   Visa's risk score for the card, based on its transaction history, from 0 to 99.
          #   A higher score indicates a higher risk.
          #
          #   @return [Integer, nil]
          required :network_risk_score, Integer, nil?: true

          # @!attribute provisioning_risk_score
          #   Visa's risk score for the provisioning request, from 1 to 99. A higher score
          #   indicates a higher risk.
          #
          #   @return [Integer, nil]
          required :provisioning_risk_score, Integer, nil?: true

          # @!method initialize(network_risk_score:, provisioning_risk_score:)
          #   Risk scores provided by Visa for the provisioning request. This field will be
          #   present in the JSON response if and only if `network` is equal to `visa`.
          #
          #   @param network_risk_score [Integer, nil]
          #     Visa's risk score for the card, based on its transaction history, from 0 to 99.
          #     A higher score indicates a higher risk.
          #
          #   @param provisioning_risk_score [Integer, nil]
          #     Visa's risk score for the provisioning request, from 1 to 99. A higher score
          #     indicates a higher risk.
        end

        # @see Increase::Models::RealTimeDecision::DigitalWalletToken#wallet
        class Wallet < Increase::Internal::Type::BaseModel
          # @!attribute account_email_age_days
          #   The number of days since the email address was added to the cardholder's digital
          #   wallet account, up to 999.
          #
          #   @return [Integer, nil]
          required :account_email_age_days, Integer, nil?: true

          # @!attribute account_identifier
          #   An identifier for the cardholder's account with the digital wallet.
          #
          #   @return [String, nil]
          required :account_identifier, String, nil?: true

          # @!attribute account_score
          #   How much the digital wallet trusts the cardholder's account, from 1 to 5. A
          #   higher score indicates more trust.
          #
          #   @return [Integer, nil]
          required :account_score, Integer, nil?: true

          # @!attribute device_score
          #   How much the digital wallet trusts the device the card is being added to, from 1
          #   to 5. A higher score indicates more trust.
          #
          #   @return [Integer, nil]
          required :device_score, Integer, nil?: true

          # @!attribute email_hash
          #   A hash of the email address on the cardholder's digital wallet account.
          #
          #   @return [String, nil]
          required :email_hash, String, nil?: true

          # @!method initialize(account_email_age_days:, account_identifier:, account_score:, device_score:, email_hash:)
          #   Details about the digital wallet.
          #
          #   @param account_email_age_days [Integer, nil]
          #     The number of days since the email address was added to the cardholder's digital
          #     wallet account, up to 999.
          #
          #   @param account_identifier [String, nil]
          #     An identifier for the cardholder's account with the digital wallet.
          #
          #   @param account_score [Integer, nil]
          #     How much the digital wallet trusts the cardholder's account, from 1 to 5. A
          #     higher score indicates more trust.
          #
          #   @param device_score [Integer, nil]
          #     How much the digital wallet trusts the device the card is being added to, from 1
          #     to 5. A higher score indicates more trust.
          #
          #   @param email_hash [String, nil] A hash of the email address on the cardholder's digital wallet account.
        end
      end

      # The status of the Real-Time Decision.
      #
      # @see Increase::Models::RealTimeDecision#status
      module Status
        extend Increase::Internal::Type::Enum

        # The decision is pending action via real-time webhook.
        PENDING = :pending

        # Your webhook actioned the real-time decision.
        RESPONDED = :responded

        # Your webhook failed to respond to the authorization in time.
        TIMED_OUT = :timed_out

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # A constant representing the object's type. For this resource it will always be
      # `real_time_decision`.
      #
      # @see Increase::Models::RealTimeDecision#type
      module Type
        extend Increase::Internal::Type::Enum

        REAL_TIME_DECISION = :real_time_decision

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
