# frozen_string_literal: true

module Increase
  module Models
    # @see Increase::Resources::CardPayments#retrieve
    class CardPayment < Increase::Internal::Type::BaseModel
      # @!attribute id
      #   The Card Payment identifier.
      #
      #   @return [String]
      required :id, String

      # @!attribute account_id
      #   The identifier for the Account the Transaction belongs to.
      #
      #   @return [String]
      required :account_id, String

      # @!attribute card_id
      #   The Card identifier for this payment.
      #
      #   @return [String]
      required :card_id, String

      # @!attribute created_at
      #   The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) time at which the Card
      #   Payment was created.
      #
      #   @return [Time]
      required :created_at, Time

      # @!attribute digital_wallet_token_id
      #   The Digital Wallet Token identifier for this payment.
      #
      #   @return [String, nil]
      required :digital_wallet_token_id, String, nil?: true

      # @!attribute elements
      #   The interactions related to this card payment.
      #
      #   @return [Array<Increase::Models::CardPayment::Element>]
      required :elements, -> { Increase::Internal::Type::ArrayOf[Increase::CardPayment::Element] }

      # @!attribute physical_card_id
      #   The Physical Card identifier for this payment.
      #
      #   @return [String, nil]
      required :physical_card_id, String, nil?: true

      # @!attribute state
      #   The summarized state of this card payment.
      #
      #   @return [Increase::Models::CardPayment::State]
      required :state, -> { Increase::CardPayment::State }

      # @!attribute type
      #   A constant representing the object's type. For this resource it will always be
      #   `card_payment`.
      #
      #   @return [Symbol, Increase::Models::CardPayment::Type]
      required :type, enum: -> { Increase::CardPayment::Type }

      # @!method initialize(id:, account_id:, card_id:, created_at:, digital_wallet_token_id:, elements:, physical_card_id:, state:, type:)
      #   Card Payments group together interactions related to a single card payment, such
      #   as an authorization and its corresponding settlement. For more information, see
      #   our guide on the
      #   [Card Payment lifecycle](https://increase.com/documentation/card-payment-lifecycle).
      #
      #   @param id [String] The Card Payment identifier.
      #
      #   @param account_id [String] The identifier for the Account the Transaction belongs to.
      #
      #   @param card_id [String] The Card identifier for this payment.
      #
      #   @param created_at [Time]
      #     The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) time at which the Card
      #     Payment was created.
      #
      #   @param digital_wallet_token_id [String, nil] The Digital Wallet Token identifier for this payment.
      #
      #   @param elements [Array<Increase::Models::CardPayment::Element>]
      #     The interactions related to this card payment.
      #
      #   @param physical_card_id [String, nil] The Physical Card identifier for this payment.
      #
      #   @param state [Increase::Models::CardPayment::State] The summarized state of this card payment.
      #
      #   @param type [Symbol, Increase::Models::CardPayment::Type]
      #     A constant representing the object's type. For this resource it will always be
      #     `card_payment`.

      class Element < Increase::Internal::Type::BaseModel
        # @!attribute category
        #   The type of the resource. We may add additional possible values for this enum
        #   over time; your application should be able to handle such additions gracefully.
        #
        #   @return [Symbol, Increase::Models::CardPayment::Element::Category]
        required :category, enum: -> { Increase::CardPayment::Element::Category }

        # @!attribute created_at
        #   The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
        #   the card payment element was created.
        #
        #   @return [Time]
        required :created_at, Time

        # @!attribute card_authentication
        #   A Card Authentication object. This field will be present in the JSON response if
        #   and only if `category` is equal to `card_authentication`. Card Authentications
        #   are attempts to authenticate a transaction or a card with 3DS.
        #
        #   @return [Increase::Models::CardPayment::Element::CardAuthentication, nil]
        optional :card_authentication, -> { Increase::CardPayment::Element::CardAuthentication }, nil?: true

        # @!attribute card_authorization
        #   A Card Authorization object. This field will be present in the JSON response if
        #   and only if `category` is equal to `card_authorization`. Card Authorizations are
        #   temporary holds placed on a customer's funds with the intent to later clear a
        #   transaction.
        #
        #   @return [Increase::Models::CardPayment::Element::CardAuthorization, nil]
        optional :card_authorization, -> { Increase::CardPayment::Element::CardAuthorization }, nil?: true

        # @!attribute card_authorization_expiration
        #   A Card Authorization Expiration object. This field will be present in the JSON
        #   response if and only if `category` is equal to `card_authorization_expiration`.
        #   Card Authorization Expirations are cancellations of authorizations that were
        #   never settled by the acquirer.
        #
        #   @return [Increase::Models::CardPayment::Element::CardAuthorizationExpiration, nil]
        optional :card_authorization_expiration,
                 -> { Increase::CardPayment::Element::CardAuthorizationExpiration },
                 nil?: true

        # @!attribute card_balance_inquiry
        #   A Card Balance Inquiry object. This field will be present in the JSON response
        #   if and only if `category` is equal to `card_balance_inquiry`. Card Balance
        #   Inquiries are transactions that allow merchants to check the available balance
        #   on a card without placing a hold on funds, commonly used when a customer
        #   requests their balance at an ATM.
        #
        #   @return [Increase::Models::CardPayment::Element::CardBalanceInquiry, nil]
        optional :card_balance_inquiry, -> { Increase::CardPayment::Element::CardBalanceInquiry }, nil?: true

        # @!attribute card_decline
        #   A Card Decline object. This field will be present in the JSON response if and
        #   only if `category` is equal to `card_decline`.
        #
        #   @return [Increase::Models::CardPayment::Element::CardDecline, nil]
        optional :card_decline, -> { Increase::CardPayment::Element::CardDecline }, nil?: true

        # @!attribute card_financial
        #   A Card Financial object. This field will be present in the JSON response if and
        #   only if `category` is equal to `card_financial`. Card Financials are card
        #   transactions that have cleared and settled. Unlike a Card Settlement, which
        #   clears a previous authorization, a Card Financial is usually authorized and
        #   cleared in a single message. On single-message networks, an acquirer can instead
        #   send an authorization followed by a non-declinable advice to complete it. In
        #   that case, the Card Financial has an `actioner` of `network` and completes the
        #   earlier Card Authorization on the same Card Payment.
        #
        #   @return [Increase::Models::CardPayment::Element::CardFinancial, nil]
        optional :card_financial, -> { Increase::CardPayment::Element::CardFinancial }, nil?: true

        # @!attribute card_fuel_confirmation
        #   A Card Fuel Confirmation object. This field will be present in the JSON response
        #   if and only if `category` is equal to `card_fuel_confirmation`. Card Fuel
        #   Confirmations update the amount of a Card Authorization after a fuel pump
        #   transaction is completed.
        #
        #   @return [Increase::Models::CardPayment::Element::CardFuelConfirmation, nil]
        optional :card_fuel_confirmation,
                 -> {
                   Increase::CardPayment::Element::CardFuelConfirmation
                 },
                 nil?: true

        # @!attribute card_increment
        #   A Card Increment object. This field will be present in the JSON response if and
        #   only if `category` is equal to `card_increment`. Card Increments increase the
        #   pending amount of an authorized transaction.
        #
        #   @return [Increase::Models::CardPayment::Element::CardIncrement, nil]
        optional :card_increment, -> { Increase::CardPayment::Element::CardIncrement }, nil?: true

        # @!attribute card_refund
        #   A Card Refund object. This field will be present in the JSON response if and
        #   only if `category` is equal to `card_refund`. Card Refunds move money back to
        #   the cardholder. While they are usually connected to a Card Settlement, an
        #   acquirer can also refund money directly to a card without relation to a
        #   transaction.
        #
        #   @return [Increase::Models::CardPayment::Element::CardRefund, nil]
        optional :card_refund, -> { Increase::CardPayment::Element::CardRefund }, nil?: true

        # @!attribute card_reversal
        #   A Card Reversal object. This field will be present in the JSON response if and
        #   only if `category` is equal to `card_reversal`. Card Reversals cancel parts of
        #   or the entirety of an existing Card Authorization.
        #
        #   @return [Increase::Models::CardPayment::Element::CardReversal, nil]
        optional :card_reversal, -> { Increase::CardPayment::Element::CardReversal }, nil?: true

        # @!attribute card_settlement
        #   A Card Settlement object. This field will be present in the JSON response if and
        #   only if `category` is equal to `card_settlement`. Card Settlements are card
        #   transactions that have cleared and settled. While a settlement is usually
        #   preceded by an authorization, an acquirer can also directly clear a transaction
        #   without first authorizing it.
        #
        #   @return [Increase::Models::CardPayment::Element::CardSettlement, nil]
        optional :card_settlement, -> { Increase::CardPayment::Element::CardSettlement }, nil?: true

        # @!attribute card_validation
        #   An Inbound Card Validation object. This field will be present in the JSON
        #   response if and only if `category` is equal to `card_validation`. Inbound Card
        #   Validations are requests from a merchant to verify that a card number and
        #   optionally its address and/or Card Verification Value are valid.
        #
        #   @return [Increase::Models::CardPayment::Element::CardValidation, nil]
        optional :card_validation, -> { Increase::CardPayment::Element::CardValidation }, nil?: true

        # @!attribute other
        #   If the category of this Transaction source is equal to `other`, this field will
        #   contain an empty object, otherwise it will contain null.
        #
        #   @return [Increase::Models::CardPayment::Element::Other, nil]
        optional :other, -> { Increase::CardPayment::Element::Other }, nil?: true

        # @!method initialize(category:, created_at:, card_authentication: nil, card_authorization: nil, card_authorization_expiration: nil, card_balance_inquiry: nil, card_decline: nil, card_financial: nil, card_fuel_confirmation: nil, card_increment: nil, card_refund: nil, card_reversal: nil, card_settlement: nil, card_validation: nil, other: nil)
        #   @param category [Symbol, Increase::Models::CardPayment::Element::Category]
        #     The type of the resource. We may add additional possible values for this enum
        #     over time; your application should be able to handle such additions gracefully.
        #
        #   @param created_at [Time]
        #     The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
        #     the card payment element was created.
        #
        #   @param card_authentication [Increase::Models::CardPayment::Element::CardAuthentication, nil]
        #     A Card Authentication object. This field will be present in the JSON response if
        #     and only if `category` is equal to `card_authentication`. Card Authentications
        #     are attempts to authenticate a transaction or a card with 3DS.
        #
        #   @param card_authorization [Increase::Models::CardPayment::Element::CardAuthorization, nil]
        #     A Card Authorization object. This field will be present in the JSON response if
        #     and only if `category` is equal to `card_authorization`. Card Authorizations are
        #     temporary holds placed on a customer's funds with the intent to later clear a
        #     transaction.
        #
        #   @param card_authorization_expiration [Increase::Models::CardPayment::Element::CardAuthorizationExpiration, nil]
        #     A Card Authorization Expiration object. This field will be present in the JSON
        #     response if and only if `category` is equal to `card_authorization_expiration`.
        #     Card Authorization Expirations are cancellations of authorizations that were
        #     never settled by the acquirer.
        #
        #   @param card_balance_inquiry [Increase::Models::CardPayment::Element::CardBalanceInquiry, nil]
        #     A Card Balance Inquiry object. This field will be present in the JSON response
        #     if and only if `category` is equal to `card_balance_inquiry`. Card Balance
        #     Inquiries are transactions that allow merchants to check the available balance
        #     on a card without placing a hold on funds, commonly used when a customer
        #     requests their balance at an ATM.
        #
        #   @param card_decline [Increase::Models::CardPayment::Element::CardDecline, nil]
        #     A Card Decline object. This field will be present in the JSON response if and
        #     only if `category` is equal to `card_decline`.
        #
        #   @param card_financial [Increase::Models::CardPayment::Element::CardFinancial, nil]
        #     A Card Financial object. This field will be present in the JSON response if and
        #     only if `category` is equal to `card_financial`. Card Financials are card
        #     transactions that have cleared and settled. Unlike a Card Settlement, which
        #     clears a previous authorization, a Card Financial is usually authorized and
        #     cleared in a single message. On single-message networks, an acquirer can instead
        #     send an authorization followed by a non-declinable advice to complete it. In
        #     that case, the Card Financial has an `actioner` of `network` and completes the
        #     earlier Card Authorization on the same Card Payment.
        #
        #   @param card_fuel_confirmation [Increase::Models::CardPayment::Element::CardFuelConfirmation, nil]
        #     A Card Fuel Confirmation object. This field will be present in the JSON response
        #     if and only if `category` is equal to `card_fuel_confirmation`. Card Fuel
        #     Confirmations update the amount of a Card Authorization after a fuel pump
        #     transaction is completed.
        #
        #   @param card_increment [Increase::Models::CardPayment::Element::CardIncrement, nil]
        #     A Card Increment object. This field will be present in the JSON response if and
        #     only if `category` is equal to `card_increment`. Card Increments increase the
        #     pending amount of an authorized transaction.
        #
        #   @param card_refund [Increase::Models::CardPayment::Element::CardRefund, nil]
        #     A Card Refund object. This field will be present in the JSON response if and
        #     only if `category` is equal to `card_refund`. Card Refunds move money back to
        #     the cardholder. While they are usually connected to a Card Settlement, an
        #     acquirer can also refund money directly to a card without relation to a
        #     transaction.
        #
        #   @param card_reversal [Increase::Models::CardPayment::Element::CardReversal, nil]
        #     A Card Reversal object. This field will be present in the JSON response if and
        #     only if `category` is equal to `card_reversal`. Card Reversals cancel parts of
        #     or the entirety of an existing Card Authorization.
        #
        #   @param card_settlement [Increase::Models::CardPayment::Element::CardSettlement, nil]
        #     A Card Settlement object. This field will be present in the JSON response if and
        #     only if `category` is equal to `card_settlement`. Card Settlements are card
        #     transactions that have cleared and settled. While a settlement is usually
        #     preceded by an authorization, an acquirer can also directly clear a transaction
        #     without first authorizing it.
        #
        #   @param card_validation [Increase::Models::CardPayment::Element::CardValidation, nil]
        #     An Inbound Card Validation object. This field will be present in the JSON
        #     response if and only if `category` is equal to `card_validation`. Inbound Card
        #     Validations are requests from a merchant to verify that a card number and
        #     optionally its address and/or Card Verification Value are valid.
        #
        #   @param other [Increase::Models::CardPayment::Element::Other, nil]
        #     If the category of this Transaction source is equal to `other`, this field will
        #     contain an empty object, otherwise it will contain null.

        # The type of the resource. We may add additional possible values for this enum
        # over time; your application should be able to handle such additions gracefully.
        #
        # @see Increase::Models::CardPayment::Element#category
        module Category
          extend Increase::Internal::Type::Enum

          # Card Authorization: details will be under the `card_authorization` object.
          CARD_AUTHORIZATION = :card_authorization

          # Card Authentication: details will be under the `card_authentication` object.
          CARD_AUTHENTICATION = :card_authentication

          # Card Balance Inquiry: details will be under the `card_balance_inquiry` object.
          CARD_BALANCE_INQUIRY = :card_balance_inquiry

          # Inbound Card Validation: details will be under the `card_validation` object.
          CARD_VALIDATION = :card_validation

          # Card Decline: details will be under the `card_decline` object.
          CARD_DECLINE = :card_decline

          # Card Reversal: details will be under the `card_reversal` object.
          CARD_REVERSAL = :card_reversal

          # Card Authorization Expiration: details will be under the `card_authorization_expiration` object.
          CARD_AUTHORIZATION_EXPIRATION = :card_authorization_expiration

          # Card Increment: details will be under the `card_increment` object.
          CARD_INCREMENT = :card_increment

          # Card Settlement: details will be under the `card_settlement` object.
          CARD_SETTLEMENT = :card_settlement

          # Card Refund: details will be under the `card_refund` object.
          CARD_REFUND = :card_refund

          # Card Fuel Confirmation: details will be under the `card_fuel_confirmation` object.
          CARD_FUEL_CONFIRMATION = :card_fuel_confirmation

          # Card Financial: details will be under the `card_financial` object.
          CARD_FINANCIAL = :card_financial

          # Unknown card payment element.
          OTHER = :other

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see Increase::Models::CardPayment::Element#card_authentication
        class CardAuthentication < Increase::Internal::Type::BaseModel
          # @!attribute id
          #   The Card Authentication identifier.
          #
          #   @return [String]
          required :id, String

          # @!attribute access_control_server_transaction_identifier
          #   A unique identifier assigned by the Access Control Server (us) for this
          #   transaction.
          #
          #   @return [String]
          required :access_control_server_transaction_identifier, String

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

          # @!attribute card_payment_id
          #   The ID of the Card Payment this transaction belongs to.
          #
          #   @return [String]
          required :card_payment_id, String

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

          # @!attribute challenge
          #   Details about the challenge, if one was requested.
          #
          #   @return [Increase::Models::CardPayment::Element::CardAuthentication::Challenge, nil]
          required :challenge,
                   -> {
                     Increase::CardPayment::Element::CardAuthentication::Challenge
                   },
                   nil?: true

          # @!attribute created_at
          #   The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) time at which the Card
          #   Authentication was attempted.
          #
          #   @return [Time]
          required :created_at, Time

          # @!attribute deny_reason
          #   The reason why this authentication attempt was denied, if it was.
          #
          #   @return [Symbol, Increase::Models::CardPayment::Element::CardAuthentication::DenyReason, nil]
          required :deny_reason,
                   enum: -> { Increase::CardPayment::Element::CardAuthentication::DenyReason },
                   nil?: true

          # @!attribute device_channel
          #   The device channel of the card authentication attempt.
          #
          #   @return [Increase::Models::CardPayment::Element::CardAuthentication::DeviceChannel]
          required :device_channel, -> { Increase::CardPayment::Element::CardAuthentication::DeviceChannel }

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
          #   @return [Increase::Models::CardPayment::Element::CardAuthentication::MessageCategory]
          required :message_category, -> { Increase::CardPayment::Element::CardAuthentication::MessageCategory }

          # @!attribute prior_authenticated_card_payment_id
          #   The ID of a prior Card Authentication that the requestor used to authenticate
          #   this cardholder for a previous transaction.
          #
          #   @return [String, nil]
          required :prior_authenticated_card_payment_id, String, nil?: true

          # @!attribute real_time_decision_id
          #   The identifier of the Real-Time Decision sent to approve or decline this
          #   authentication attempt.
          #
          #   @return [String, nil]
          required :real_time_decision_id, String, nil?: true

          # @!attribute requestor_authentication_indicator
          #   The 3DS requestor authentication indicator describes why the authentication
          #   attempt is performed, such as for a recurring transaction.
          #
          #   @return [Symbol, Increase::Models::CardPayment::Element::CardAuthentication::RequestorAuthenticationIndicator, nil]
          required :requestor_authentication_indicator,
                   enum: -> {
                     Increase::CardPayment::Element::CardAuthentication::RequestorAuthenticationIndicator
                   },
                   nil?: true

          # @!attribute requestor_challenge_indicator
          #   Indicates whether a challenge is requested for this transaction.
          #
          #   @return [Symbol, Increase::Models::CardPayment::Element::CardAuthentication::RequestorChallengeIndicator, nil]
          required :requestor_challenge_indicator,
                   enum: -> {
                     Increase::CardPayment::Element::CardAuthentication::RequestorChallengeIndicator
                   },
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

          # @!attribute status
          #   The status of the card authentication.
          #
          #   @return [Symbol, Increase::Models::CardPayment::Element::CardAuthentication::Status]
          required :status, enum: -> { Increase::CardPayment::Element::CardAuthentication::Status }

          # @!attribute three_d_secure_server_transaction_identifier
          #   A unique identifier assigned by the 3DS Server initiating the authentication
          #   attempt for this transaction.
          #
          #   @return [String]
          required :three_d_secure_server_transaction_identifier, String

          # @!attribute type
          #   A constant representing the object's type. For this resource it will always be
          #   `card_authentication`.
          #
          #   @return [Symbol, Increase::Models::CardPayment::Element::CardAuthentication::Type]
          required :type, enum: -> { Increase::CardPayment::Element::CardAuthentication::Type }

          # @!method initialize(id:, access_control_server_transaction_identifier:, billing_address_city:, billing_address_country:, billing_address_line1:, billing_address_line2:, billing_address_line3:, billing_address_postal_code:, billing_address_state:, card_id:, card_payment_id:, cardholder_email:, cardholder_name:, challenge:, created_at:, deny_reason:, device_channel:, directory_server_transaction_identifier:, merchant_acceptor_id:, merchant_category_code:, merchant_country:, merchant_name:, message_category:, prior_authenticated_card_payment_id:, real_time_decision_id:, requestor_authentication_indicator:, requestor_challenge_indicator:, requestor_name:, requestor_url:, shipping_address_city:, shipping_address_country:, shipping_address_line1:, shipping_address_line2:, shipping_address_line3:, shipping_address_postal_code:, shipping_address_state:, status:, three_d_secure_server_transaction_identifier:, type:)
          #   A Card Authentication object. This field will be present in the JSON response if
          #   and only if `category` is equal to `card_authentication`. Card Authentications
          #   are attempts to authenticate a transaction or a card with 3DS.
          #
          #   @param id [String] The Card Authentication identifier.
          #
          #   @param access_control_server_transaction_identifier [String]
          #     A unique identifier assigned by the Access Control Server (us) for this
          #     transaction.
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
          #   @param card_payment_id [String] The ID of the Card Payment this transaction belongs to.
          #
          #   @param cardholder_email [String, nil] The email address of the cardholder.
          #
          #   @param cardholder_name [String, nil] The name of the cardholder.
          #
          #   @param challenge [Increase::Models::CardPayment::Element::CardAuthentication::Challenge, nil]
          #     Details about the challenge, if one was requested.
          #
          #   @param created_at [Time]
          #     The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) time at which the Card
          #     Authentication was attempted.
          #
          #   @param deny_reason [Symbol, Increase::Models::CardPayment::Element::CardAuthentication::DenyReason, nil]
          #     The reason why this authentication attempt was denied, if it was.
          #
          #   @param device_channel [Increase::Models::CardPayment::Element::CardAuthentication::DeviceChannel]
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
          #   @param message_category [Increase::Models::CardPayment::Element::CardAuthentication::MessageCategory]
          #     The message category of the card authentication attempt.
          #
          #   @param prior_authenticated_card_payment_id [String, nil]
          #     The ID of a prior Card Authentication that the requestor used to authenticate
          #     this cardholder for a previous transaction.
          #
          #   @param real_time_decision_id [String, nil]
          #     The identifier of the Real-Time Decision sent to approve or decline this
          #     authentication attempt.
          #
          #   @param requestor_authentication_indicator [Symbol, Increase::Models::CardPayment::Element::CardAuthentication::RequestorAuthenticationIndicator, nil]
          #     The 3DS requestor authentication indicator describes why the authentication
          #     attempt is performed, such as for a recurring transaction.
          #
          #   @param requestor_challenge_indicator [Symbol, Increase::Models::CardPayment::Element::CardAuthentication::RequestorChallengeIndicator, nil]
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
          #   @param status [Symbol, Increase::Models::CardPayment::Element::CardAuthentication::Status]
          #     The status of the card authentication.
          #
          #   @param three_d_secure_server_transaction_identifier [String]
          #     A unique identifier assigned by the 3DS Server initiating the authentication
          #     attempt for this transaction.
          #
          #   @param type [Symbol, Increase::Models::CardPayment::Element::CardAuthentication::Type]
          #     A constant representing the object's type. For this resource it will always be
          #     `card_authentication`.

          # @see Increase::Models::CardPayment::Element::CardAuthentication#challenge
          class Challenge < Increase::Internal::Type::BaseModel
            # @!attribute attempts
            #   Details about the challenge verification attempts, if any happened.
            #
            #   @return [Array<Increase::Models::CardPayment::Element::CardAuthentication::Challenge::Attempt>]
            required :attempts,
                     -> { Increase::Internal::Type::ArrayOf[Increase::CardPayment::Element::CardAuthentication::Challenge::Attempt] }

            # @!attribute created_at
            #   The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) time at which the Card
            #   Authentication Challenge was started.
            #
            #   @return [Time]
            required :created_at, Time

            # @!attribute one_time_code
            #   The one-time code used for the Card Authentication Challenge.
            #
            #   @return [String]
            required :one_time_code, String

            # @!attribute real_time_decision_id
            #   The identifier of the Real-Time Decision used to deliver this challenge.
            #
            #   @return [String, nil]
            required :real_time_decision_id, String, nil?: true

            # @!attribute verification_method
            #   The method used to verify the Card Authentication Challenge.
            #
            #   @return [Symbol, Increase::Models::CardPayment::Element::CardAuthentication::Challenge::VerificationMethod]
            required :verification_method,
                     enum: -> { Increase::CardPayment::Element::CardAuthentication::Challenge::VerificationMethod }

            # @!attribute verification_value
            #   E.g., the email address or phone number used for the Card Authentication
            #   Challenge.
            #
            #   @return [String, nil]
            required :verification_value, String, nil?: true

            # @!method initialize(attempts:, created_at:, one_time_code:, real_time_decision_id:, verification_method:, verification_value:)
            #   Details about the challenge, if one was requested.
            #
            #   @param attempts [Array<Increase::Models::CardPayment::Element::CardAuthentication::Challenge::Attempt>]
            #     Details about the challenge verification attempts, if any happened.
            #
            #   @param created_at [Time]
            #     The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) time at which the Card
            #     Authentication Challenge was started.
            #
            #   @param one_time_code [String] The one-time code used for the Card Authentication Challenge.
            #
            #   @param real_time_decision_id [String, nil]
            #     The identifier of the Real-Time Decision used to deliver this challenge.
            #
            #   @param verification_method [Symbol, Increase::Models::CardPayment::Element::CardAuthentication::Challenge::VerificationMethod]
            #     The method used to verify the Card Authentication Challenge.
            #
            #   @param verification_value [String, nil]
            #     E.g., the email address or phone number used for the Card Authentication
            #     Challenge.

            class Attempt < Increase::Internal::Type::BaseModel
              # @!attribute created_at
              #   The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) time of the Card
              #   Authentication Challenge Attempt.
              #
              #   @return [Time]
              required :created_at, Time

              # @!attribute outcome
              #   The outcome of the Card Authentication Challenge Attempt.
              #
              #   @return [Symbol, Increase::Models::CardPayment::Element::CardAuthentication::Challenge::Attempt::Outcome]
              required :outcome,
                       enum: -> { Increase::CardPayment::Element::CardAuthentication::Challenge::Attempt::Outcome }

              # @!method initialize(created_at:, outcome:)
              #   @param created_at [Time]
              #     The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) time of the Card
              #     Authentication Challenge Attempt.
              #
              #   @param outcome [Symbol, Increase::Models::CardPayment::Element::CardAuthentication::Challenge::Attempt::Outcome]
              #     The outcome of the Card Authentication Challenge Attempt.

              # The outcome of the Card Authentication Challenge Attempt.
              #
              # @see Increase::Models::CardPayment::Element::CardAuthentication::Challenge::Attempt#outcome
              module Outcome
                extend Increase::Internal::Type::Enum

                # The attempt was successful.
                SUCCESSFUL = :successful

                # The attempt was unsuccessful.
                FAILED = :failed

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end

            # The method used to verify the Card Authentication Challenge.
            #
            # @see Increase::Models::CardPayment::Element::CardAuthentication::Challenge#verification_method
            module VerificationMethod
              extend Increase::Internal::Type::Enum

              # The one-time code was sent via text message.
              TEXT_MESSAGE = :text_message

              # The one-time code was sent via email.
              EMAIL = :email

              # The one-time code could not be delivered because the card has no phone number or email on file.
              NONE_AVAILABLE = :none_available

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # The reason why this authentication attempt was denied, if it was.
          #
          # @see Increase::Models::CardPayment::Element::CardAuthentication#deny_reason
          module DenyReason
            extend Increase::Internal::Type::Enum

            # The group was locked.
            GROUP_LOCKED = :group_locked

            # The card was not active.
            CARD_NOT_ACTIVE = :card_not_active

            # The entity was not active.
            ENTITY_NOT_ACTIVE = :entity_not_active

            # The transaction was not allowed.
            TRANSACTION_NOT_ALLOWED = :transaction_not_allowed

            # The webhook was denied.
            WEBHOOK_DENIED = :webhook_denied

            # The webhook timed out.
            WEBHOOK_TIMED_OUT = :webhook_timed_out

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see Increase::Models::CardPayment::Element::CardAuthentication#device_channel
          class DeviceChannel < Increase::Internal::Type::BaseModel
            # @!attribute browser
            #   Fields specific to the browser device channel.
            #
            #   @return [Increase::Models::CardPayment::Element::CardAuthentication::DeviceChannel::Browser, nil]
            required :browser,
                     -> { Increase::CardPayment::Element::CardAuthentication::DeviceChannel::Browser },
                     nil?: true

            # @!attribute category
            #   The category of the device channel.
            #
            #   @return [Symbol, Increase::Models::CardPayment::Element::CardAuthentication::DeviceChannel::Category]
            required :category,
                     enum: -> { Increase::CardPayment::Element::CardAuthentication::DeviceChannel::Category }

            # @!attribute merchant_initiated
            #   Fields specific to merchant initiated transactions.
            #
            #   @return [Increase::Models::CardPayment::Element::CardAuthentication::DeviceChannel::MerchantInitiated, nil]
            required :merchant_initiated,
                     -> {
                       Increase::CardPayment::Element::CardAuthentication::DeviceChannel::MerchantInitiated
                     },
                     nil?: true

            # @!method initialize(browser:, category:, merchant_initiated:)
            #   The device channel of the card authentication attempt.
            #
            #   @param browser [Increase::Models::CardPayment::Element::CardAuthentication::DeviceChannel::Browser, nil]
            #     Fields specific to the browser device channel.
            #
            #   @param category [Symbol, Increase::Models::CardPayment::Element::CardAuthentication::DeviceChannel::Category]
            #     The category of the device channel.
            #
            #   @param merchant_initiated [Increase::Models::CardPayment::Element::CardAuthentication::DeviceChannel::MerchantInitiated, nil]
            #     Fields specific to merchant initiated transactions.

            # @see Increase::Models::CardPayment::Element::CardAuthentication::DeviceChannel#browser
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
              #   @return [Symbol, Increase::Models::CardPayment::Element::CardAuthentication::DeviceChannel::Browser::JavascriptEnabled, nil]
              required :javascript_enabled,
                       enum: -> {
                         Increase::CardPayment::Element::CardAuthentication::DeviceChannel::Browser::JavascriptEnabled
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
              #   @param javascript_enabled [Symbol, Increase::Models::CardPayment::Element::CardAuthentication::DeviceChannel::Browser::JavascriptEnabled, nil]
              #     Whether JavaScript is enabled in the cardholder's browser.
              #
              #   @param language [String, nil] The language of the cardholder's browser.
              #
              #   @param user_agent [String, nil] The user agent of the cardholder's browser.

              # Whether JavaScript is enabled in the cardholder's browser.
              #
              # @see Increase::Models::CardPayment::Element::CardAuthentication::DeviceChannel::Browser#javascript_enabled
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
            # @see Increase::Models::CardPayment::Element::CardAuthentication::DeviceChannel#category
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

            # @see Increase::Models::CardPayment::Element::CardAuthentication::DeviceChannel#merchant_initiated
            class MerchantInitiated < Increase::Internal::Type::BaseModel
              # @!attribute indicator
              #   The merchant initiated indicator for the transaction.
              #
              #   @return [Symbol, Increase::Models::CardPayment::Element::CardAuthentication::DeviceChannel::MerchantInitiated::Indicator]
              required :indicator,
                       enum: -> { Increase::CardPayment::Element::CardAuthentication::DeviceChannel::MerchantInitiated::Indicator }

              # @!method initialize(indicator:)
              #   Fields specific to merchant initiated transactions.
              #
              #   @param indicator [Symbol, Increase::Models::CardPayment::Element::CardAuthentication::DeviceChannel::MerchantInitiated::Indicator]
              #     The merchant initiated indicator for the transaction.

              # The merchant initiated indicator for the transaction.
              #
              # @see Increase::Models::CardPayment::Element::CardAuthentication::DeviceChannel::MerchantInitiated#indicator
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

          # @see Increase::Models::CardPayment::Element::CardAuthentication#message_category
          class MessageCategory < Increase::Internal::Type::BaseModel
            # @!attribute category
            #   The category of the card authentication attempt.
            #
            #   @return [Symbol, Increase::Models::CardPayment::Element::CardAuthentication::MessageCategory::Category]
            required :category,
                     enum: -> { Increase::CardPayment::Element::CardAuthentication::MessageCategory::Category }

            # @!attribute non_payment
            #   Fields specific to non-payment authentication attempts.
            #
            #   @return [Increase::Models::CardPayment::Element::CardAuthentication::MessageCategory::NonPayment, nil]
            required :non_payment,
                     -> { Increase::CardPayment::Element::CardAuthentication::MessageCategory::NonPayment },
                     nil?: true

            # @!attribute payment
            #   Fields specific to payment authentication attempts.
            #
            #   @return [Increase::Models::CardPayment::Element::CardAuthentication::MessageCategory::Payment, nil]
            required :payment,
                     -> { Increase::CardPayment::Element::CardAuthentication::MessageCategory::Payment },
                     nil?: true

            # @!method initialize(category:, non_payment:, payment:)
            #   The message category of the card authentication attempt.
            #
            #   @param category [Symbol, Increase::Models::CardPayment::Element::CardAuthentication::MessageCategory::Category]
            #     The category of the card authentication attempt.
            #
            #   @param non_payment [Increase::Models::CardPayment::Element::CardAuthentication::MessageCategory::NonPayment, nil]
            #     Fields specific to non-payment authentication attempts.
            #
            #   @param payment [Increase::Models::CardPayment::Element::CardAuthentication::MessageCategory::Payment, nil]
            #     Fields specific to payment authentication attempts.

            # The category of the card authentication attempt.
            #
            # @see Increase::Models::CardPayment::Element::CardAuthentication::MessageCategory#category
            module Category
              extend Increase::Internal::Type::Enum

              # The authentication attempt is for a payment.
              PAYMENT_AUTHENTICATION = :payment_authentication

              # The authentication attempt is not for a payment.
              NON_PAYMENT_AUTHENTICATION = :non_payment_authentication

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # @see Increase::Models::CardPayment::Element::CardAuthentication::MessageCategory#non_payment
            class NonPayment < Increase::Internal::Type::BaseModel
              # @!method initialize
              #   Fields specific to non-payment authentication attempts.
            end

            # @see Increase::Models::CardPayment::Element::CardAuthentication::MessageCategory#payment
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
              #   @return [Symbol, Increase::Models::CardPayment::Element::CardAuthentication::MessageCategory::Payment::TransactionType, nil]
              required :transaction_type,
                       enum: -> {
                         Increase::CardPayment::Element::CardAuthentication::MessageCategory::Payment::TransactionType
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
              #   @param transaction_type [Symbol, Increase::Models::CardPayment::Element::CardAuthentication::MessageCategory::Payment::TransactionType, nil]
              #     The type of transaction being authenticated.

              # The type of transaction being authenticated.
              #
              # @see Increase::Models::CardPayment::Element::CardAuthentication::MessageCategory::Payment#transaction_type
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
          # @see Increase::Models::CardPayment::Element::CardAuthentication#requestor_authentication_indicator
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
          # @see Increase::Models::CardPayment::Element::CardAuthentication#requestor_challenge_indicator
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

          # The status of the card authentication.
          #
          # @see Increase::Models::CardPayment::Element::CardAuthentication#status
          module Status
            extend Increase::Internal::Type::Enum

            # The authentication attempt was denied.
            DENIED = :denied

            # The authentication attempt was authenticated with a challenge.
            AUTHENTICATED_WITH_CHALLENGE = :authenticated_with_challenge

            # The authentication attempt was authenticated without a challenge.
            AUTHENTICATED_WITHOUT_CHALLENGE = :authenticated_without_challenge

            # The authentication attempt is awaiting a challenge.
            AWAITING_CHALLENGE = :awaiting_challenge

            # The authentication attempt is validating a challenge.
            VALIDATING_CHALLENGE = :validating_challenge

            # The authentication attempt was canceled.
            CANCELED = :canceled

            # The authentication attempt timed out while awaiting a challenge.
            TIMED_OUT_AWAITING_CHALLENGE = :timed_out_awaiting_challenge

            # The authentication attempt errored.
            ERRORED = :errored

            # The authentication attempt exceeded the attempt threshold.
            EXCEEDED_ATTEMPT_THRESHOLD = :exceeded_attempt_threshold

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # A constant representing the object's type. For this resource it will always be
          # `card_authentication`.
          #
          # @see Increase::Models::CardPayment::Element::CardAuthentication#type
          module Type
            extend Increase::Internal::Type::Enum

            CARD_AUTHENTICATION = :card_authentication

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # @see Increase::Models::CardPayment::Element#card_authorization
        class CardAuthorization < Increase::Internal::Type::BaseModel
          # @!attribute id
          #   The Card Authorization identifier.
          #
          #   @return [String]
          required :id, String

          # @!attribute actioner
          #   Whether this authorization was approved by Increase, the card network through
          #   stand-in processing, or the user through a real-time decision.
          #
          #   @return [Symbol, Increase::Models::CardPayment::Element::CardAuthorization::Actioner]
          required :actioner, enum: -> { Increase::CardPayment::Element::CardAuthorization::Actioner }

          # @!attribute additional_amounts
          #   Additional amounts associated with the card authorization, such as ATM surcharge
          #   fees. These are usually a subset of the `amount` field and are used to provide
          #   more detailed information about the transaction.
          #
          #   @return [Increase::Models::CardPayment::Element::CardAuthorization::AdditionalAmounts]
          required :additional_amounts, -> { Increase::CardPayment::Element::CardAuthorization::AdditionalAmounts }

          # @!attribute amount
          #   The pending amount in the minor unit of the transaction's currency. For dollars,
          #   for example, this is cents.
          #
          #   @return [Integer]
          required :amount, Integer

          # @!attribute card_payment_id
          #   The ID of the Card Payment this transaction belongs to.
          #
          #   @return [String]
          required :card_payment_id, String

          # @!attribute currency
          #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
          #   transaction's currency.
          #
          #   @return [Symbol, Increase::Models::CardPayment::Element::CardAuthorization::Currency]
          required :currency, enum: -> { Increase::CardPayment::Element::CardAuthorization::Currency }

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
          #   @return [Symbol, Increase::Models::CardPayment::Element::CardAuthorization::Direction]
          required :direction, enum: -> { Increase::CardPayment::Element::CardAuthorization::Direction }

          # @!attribute expires_at
          #   The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) time at which this
          #   authorization will expire and the pending transaction will be released.
          #
          #   @return [Time]
          required :expires_at, Time

          # @!attribute healthcare
          #   The healthcare-related fields for this authorization. Only present for specific
          #   programs.
          #
          #   @return [Increase::Models::CardPayment::Element::CardAuthorization::Healthcare, nil]
          required :healthcare,
                   -> {
                     Increase::CardPayment::Element::CardAuthorization::Healthcare
                   },
                   nil?: true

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
          #   @return [Increase::Models::CardPayment::Element::CardAuthorization::NetworkDetails]
          required :network_details, -> { Increase::CardPayment::Element::CardAuthorization::NetworkDetails }

          # @!attribute network_identifiers
          #   Network-specific identifiers for a specific request or transaction.
          #
          #   @return [Increase::Models::CardPayment::Element::CardAuthorization::NetworkIdentifiers]
          required :network_identifiers,
                   -> { Increase::CardPayment::Element::CardAuthorization::NetworkIdentifiers }

          # @!attribute network_risk_score
          #   The risk score generated by the card network. For Visa this is the Visa Advanced
          #   Authorization risk score, from 0 to 99, where 99 is the riskiest. For Pulse the
          #   score is from 0 to 999, where 999 is the riskiest.
          #
          #   @return [Integer, nil]
          required :network_risk_score, Integer, nil?: true

          # @!attribute original_card_payment_id
          #   The ID of the Card Payment containing the original authorization or card
          #   validation this transaction references. For a merchant-initiated transaction,
          #   this is the Card Payment from when the card was first stored, which is typically
          #   where the CVV2 was verified. The reference this is derived from is supplied by
          #   the merchant or their acquirer, so it is not guaranteed to be present.
          #
          #   @return [String, nil]
          required :original_card_payment_id, String, nil?: true

          # @!attribute pending_transaction_id
          #   The identifier of the Pending Transaction associated with this Transaction.
          #
          #   @return [String, nil]
          required :pending_transaction_id, String, nil?: true

          # @!attribute physical_card_id
          #   If the authorization was made in-person with a physical card, the Physical Card
          #   that was used.
          #
          #   @return [String, nil]
          required :physical_card_id, String, nil?: true

          # @!attribute presentment_amount
          #   The pending amount in the minor unit of the transaction's presentment currency.
          #
          #   @return [Integer]
          required :presentment_amount, Integer

          # @!attribute presentment_currency
          #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
          #   transaction's presentment currency.
          #
          #   @return [String]
          required :presentment_currency, String

          # @!attribute processing_category
          #   The processing category describes the intent behind the authorization, such as
          #   whether it was used for bill payments or an automatic fuel dispenser.
          #
          #   @return [Symbol, Increase::Models::CardPayment::Element::CardAuthorization::ProcessingCategory]
          required :processing_category,
                   enum: -> { Increase::CardPayment::Element::CardAuthorization::ProcessingCategory }

          # @!attribute real_time_decision_id
          #   The identifier of the Real-Time Decision sent to approve or decline this
          #   transaction.
          #
          #   @return [String, nil]
          required :real_time_decision_id, String, nil?: true

          # @!attribute scheme_fees
          #   The scheme fees associated with this card authorization.
          #
          #   @return [Array<Increase::Models::CardPayment::Element::CardAuthorization::SchemeFee>]
          required :scheme_fees,
                   -> { Increase::Internal::Type::ArrayOf[Increase::CardPayment::Element::CardAuthorization::SchemeFee] }

          # @!attribute terminal_id
          #   The terminal identifier (commonly abbreviated as TID) of the terminal the card
          #   is transacting with.
          #
          #   @return [String, nil]
          required :terminal_id, String, nil?: true

          # @!attribute type
          #   A constant representing the object's type. For this resource it will always be
          #   `card_authorization`.
          #
          #   @return [Symbol, Increase::Models::CardPayment::Element::CardAuthorization::Type]
          required :type, enum: -> { Increase::CardPayment::Element::CardAuthorization::Type }

          # @!attribute verification
          #   Fields related to verification of cardholder-provided values.
          #
          #   @return [Increase::Models::CardPayment::Element::CardAuthorization::Verification]
          required :verification, -> { Increase::CardPayment::Element::CardAuthorization::Verification }

          # @!method initialize(id:, actioner:, additional_amounts:, amount:, card_payment_id:, currency:, digital_wallet_token_id:, direction:, expires_at:, healthcare:, merchant_acceptor_id:, merchant_category_code:, merchant_city:, merchant_country:, merchant_descriptor:, merchant_postal_code:, merchant_state:, network_details:, network_identifiers:, network_risk_score:, original_card_payment_id:, pending_transaction_id:, physical_card_id:, presentment_amount:, presentment_currency:, processing_category:, real_time_decision_id:, scheme_fees:, terminal_id:, type:, verification:)
          #   A Card Authorization object. This field will be present in the JSON response if
          #   and only if `category` is equal to `card_authorization`. Card Authorizations are
          #   temporary holds placed on a customer's funds with the intent to later clear a
          #   transaction.
          #
          #   @param id [String] The Card Authorization identifier.
          #
          #   @param actioner [Symbol, Increase::Models::CardPayment::Element::CardAuthorization::Actioner]
          #     Whether this authorization was approved by Increase, the card network through
          #     stand-in processing, or the user through a real-time decision.
          #
          #   @param additional_amounts [Increase::Models::CardPayment::Element::CardAuthorization::AdditionalAmounts]
          #     Additional amounts associated with the card authorization, such as ATM surcharge
          #     fees. These are usually a subset of the `amount` field and are used to provide
          #     more detailed information about the transaction.
          #
          #   @param amount [Integer]
          #     The pending amount in the minor unit of the transaction's currency. For dollars,
          #     for example, this is cents.
          #
          #   @param card_payment_id [String] The ID of the Card Payment this transaction belongs to.
          #
          #   @param currency [Symbol, Increase::Models::CardPayment::Element::CardAuthorization::Currency]
          #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
          #     transaction's currency.
          #
          #   @param digital_wallet_token_id [String, nil]
          #     If the authorization was made via a Digital Wallet Token (such as an Apple Pay
          #     purchase), the identifier of the token that was used.
          #
          #   @param direction [Symbol, Increase::Models::CardPayment::Element::CardAuthorization::Direction]
          #     The direction describes the direction the funds will move, either from the
          #     cardholder to the merchant or from the merchant to the cardholder.
          #
          #   @param expires_at [Time]
          #     The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) time at which this
          #     authorization will expire and the pending transaction will be released.
          #
          #   @param healthcare [Increase::Models::CardPayment::Element::CardAuthorization::Healthcare, nil]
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
          #   @param network_details [Increase::Models::CardPayment::Element::CardAuthorization::NetworkDetails]
          #     Fields specific to the `network`.
          #
          #   @param network_identifiers [Increase::Models::CardPayment::Element::CardAuthorization::NetworkIdentifiers]
          #     Network-specific identifiers for a specific request or transaction.
          #
          #   @param network_risk_score [Integer, nil]
          #     The risk score generated by the card network. For Visa this is the Visa Advanced
          #     Authorization risk score, from 0 to 99, where 99 is the riskiest. For Pulse the
          #     score is from 0 to 999, where 999 is the riskiest.
          #
          #   @param original_card_payment_id [String, nil]
          #     The ID of the Card Payment containing the original authorization or card
          #     validation this transaction references. For a merchant-initiated transaction,
          #     this is the Card Payment from when the card was first stored, which is typically
          #     where the CVV2 was verified. The reference this is derived from is supplied by
          #     the merchant or their acquirer, so it is not guaranteed to be present.
          #
          #   @param pending_transaction_id [String, nil]
          #     The identifier of the Pending Transaction associated with this Transaction.
          #
          #   @param physical_card_id [String, nil]
          #     If the authorization was made in-person with a physical card, the Physical Card
          #     that was used.
          #
          #   @param presentment_amount [Integer]
          #     The pending amount in the minor unit of the transaction's presentment currency.
          #
          #   @param presentment_currency [String]
          #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
          #     transaction's presentment currency.
          #
          #   @param processing_category [Symbol, Increase::Models::CardPayment::Element::CardAuthorization::ProcessingCategory]
          #     The processing category describes the intent behind the authorization, such as
          #     whether it was used for bill payments or an automatic fuel dispenser.
          #
          #   @param real_time_decision_id [String, nil]
          #     The identifier of the Real-Time Decision sent to approve or decline this
          #     transaction.
          #
          #   @param scheme_fees [Array<Increase::Models::CardPayment::Element::CardAuthorization::SchemeFee>]
          #     The scheme fees associated with this card authorization.
          #
          #   @param terminal_id [String, nil]
          #     The terminal identifier (commonly abbreviated as TID) of the terminal the card
          #     is transacting with.
          #
          #   @param type [Symbol, Increase::Models::CardPayment::Element::CardAuthorization::Type]
          #     A constant representing the object's type. For this resource it will always be
          #     `card_authorization`.
          #
          #   @param verification [Increase::Models::CardPayment::Element::CardAuthorization::Verification]
          #     Fields related to verification of cardholder-provided values.

          # Whether this authorization was approved by Increase, the card network through
          # stand-in processing, or the user through a real-time decision.
          #
          # @see Increase::Models::CardPayment::Element::CardAuthorization#actioner
          module Actioner
            extend Increase::Internal::Type::Enum

            # This object was actioned by the user through a real-time decision.
            USER = :user

            # This object was actioned by Increase without user intervention.
            INCREASE = :increase

            # This object was actioned by the network, through stand-in processing.
            NETWORK = :network

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see Increase::Models::CardPayment::Element::CardAuthorization#additional_amounts
          class AdditionalAmounts < Increase::Internal::Type::BaseModel
            # @!attribute clinic
            #   The part of this transaction amount that was for clinic-related services.
            #
            #   @return [Increase::Models::CardPayment::Element::CardAuthorization::AdditionalAmounts::Clinic, nil]
            required :clinic,
                     -> { Increase::CardPayment::Element::CardAuthorization::AdditionalAmounts::Clinic },
                     nil?: true

            # @!attribute dental
            #   The part of this transaction amount that was for dental-related services.
            #
            #   @return [Increase::Models::CardPayment::Element::CardAuthorization::AdditionalAmounts::Dental, nil]
            required :dental,
                     -> { Increase::CardPayment::Element::CardAuthorization::AdditionalAmounts::Dental },
                     nil?: true

            # @!attribute original
            #   The original pre-authorized amount.
            #
            #   @return [Increase::Models::CardPayment::Element::CardAuthorization::AdditionalAmounts::Original, nil]
            required :original,
                     -> { Increase::CardPayment::Element::CardAuthorization::AdditionalAmounts::Original },
                     nil?: true

            # @!attribute prescription
            #   The part of this transaction amount that was for healthcare prescriptions.
            #
            #   @return [Increase::Models::CardPayment::Element::CardAuthorization::AdditionalAmounts::Prescription, nil]
            required :prescription,
                     -> {
                       Increase::CardPayment::Element::CardAuthorization::AdditionalAmounts::Prescription
                     },
                     nil?: true

            # @!attribute surcharge
            #   The surcharge amount charged for this transaction by the merchant.
            #
            #   @return [Increase::Models::CardPayment::Element::CardAuthorization::AdditionalAmounts::Surcharge, nil]
            required :surcharge,
                     -> { Increase::CardPayment::Element::CardAuthorization::AdditionalAmounts::Surcharge },
                     nil?: true

            # @!attribute total_cumulative
            #   The total amount of a series of incremental authorizations, optionally provided.
            #
            #   @return [Increase::Models::CardPayment::Element::CardAuthorization::AdditionalAmounts::TotalCumulative, nil]
            required :total_cumulative,
                     -> {
                       Increase::CardPayment::Element::CardAuthorization::AdditionalAmounts::TotalCumulative
                     },
                     nil?: true

            # @!attribute total_healthcare
            #   The total amount of healthcare-related additional amounts.
            #
            #   @return [Increase::Models::CardPayment::Element::CardAuthorization::AdditionalAmounts::TotalHealthcare, nil]
            required :total_healthcare,
                     -> {
                       Increase::CardPayment::Element::CardAuthorization::AdditionalAmounts::TotalHealthcare
                     },
                     nil?: true

            # @!attribute transit
            #   The part of this transaction amount that was for transit-related services.
            #
            #   @return [Increase::Models::CardPayment::Element::CardAuthorization::AdditionalAmounts::Transit, nil]
            required :transit,
                     -> { Increase::CardPayment::Element::CardAuthorization::AdditionalAmounts::Transit },
                     nil?: true

            # @!attribute unknown
            #   An unknown additional amount.
            #
            #   @return [Increase::Models::CardPayment::Element::CardAuthorization::AdditionalAmounts::Unknown, nil]
            required :unknown,
                     -> { Increase::CardPayment::Element::CardAuthorization::AdditionalAmounts::Unknown },
                     nil?: true

            # @!attribute vision
            #   The part of this transaction amount that was for vision-related services.
            #
            #   @return [Increase::Models::CardPayment::Element::CardAuthorization::AdditionalAmounts::Vision, nil]
            required :vision,
                     -> { Increase::CardPayment::Element::CardAuthorization::AdditionalAmounts::Vision },
                     nil?: true

            # @!method initialize(clinic:, dental:, original:, prescription:, surcharge:, total_cumulative:, total_healthcare:, transit:, unknown:, vision:)
            #   Additional amounts associated with the card authorization, such as ATM surcharge
            #   fees. These are usually a subset of the `amount` field and are used to provide
            #   more detailed information about the transaction.
            #
            #   @param clinic [Increase::Models::CardPayment::Element::CardAuthorization::AdditionalAmounts::Clinic, nil]
            #     The part of this transaction amount that was for clinic-related services.
            #
            #   @param dental [Increase::Models::CardPayment::Element::CardAuthorization::AdditionalAmounts::Dental, nil]
            #     The part of this transaction amount that was for dental-related services.
            #
            #   @param original [Increase::Models::CardPayment::Element::CardAuthorization::AdditionalAmounts::Original, nil]
            #     The original pre-authorized amount.
            #
            #   @param prescription [Increase::Models::CardPayment::Element::CardAuthorization::AdditionalAmounts::Prescription, nil]
            #     The part of this transaction amount that was for healthcare prescriptions.
            #
            #   @param surcharge [Increase::Models::CardPayment::Element::CardAuthorization::AdditionalAmounts::Surcharge, nil]
            #     The surcharge amount charged for this transaction by the merchant.
            #
            #   @param total_cumulative [Increase::Models::CardPayment::Element::CardAuthorization::AdditionalAmounts::TotalCumulative, nil]
            #     The total amount of a series of incremental authorizations, optionally provided.
            #
            #   @param total_healthcare [Increase::Models::CardPayment::Element::CardAuthorization::AdditionalAmounts::TotalHealthcare, nil]
            #     The total amount of healthcare-related additional amounts.
            #
            #   @param transit [Increase::Models::CardPayment::Element::CardAuthorization::AdditionalAmounts::Transit, nil]
            #     The part of this transaction amount that was for transit-related services.
            #
            #   @param unknown [Increase::Models::CardPayment::Element::CardAuthorization::AdditionalAmounts::Unknown, nil]
            #     An unknown additional amount.
            #
            #   @param vision [Increase::Models::CardPayment::Element::CardAuthorization::AdditionalAmounts::Vision, nil]
            #     The part of this transaction amount that was for vision-related services.

            # @see Increase::Models::CardPayment::Element::CardAuthorization::AdditionalAmounts#clinic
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

            # @see Increase::Models::CardPayment::Element::CardAuthorization::AdditionalAmounts#dental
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

            # @see Increase::Models::CardPayment::Element::CardAuthorization::AdditionalAmounts#original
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

            # @see Increase::Models::CardPayment::Element::CardAuthorization::AdditionalAmounts#prescription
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

            # @see Increase::Models::CardPayment::Element::CardAuthorization::AdditionalAmounts#surcharge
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

            # @see Increase::Models::CardPayment::Element::CardAuthorization::AdditionalAmounts#total_cumulative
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

            # @see Increase::Models::CardPayment::Element::CardAuthorization::AdditionalAmounts#total_healthcare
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

            # @see Increase::Models::CardPayment::Element::CardAuthorization::AdditionalAmounts#transit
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

            # @see Increase::Models::CardPayment::Element::CardAuthorization::AdditionalAmounts#unknown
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

            # @see Increase::Models::CardPayment::Element::CardAuthorization::AdditionalAmounts#vision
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

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
          # transaction's currency.
          #
          # @see Increase::Models::CardPayment::Element::CardAuthorization#currency
          module Currency
            extend Increase::Internal::Type::Enum

            # US Dollar (USD)
            USD = :USD

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # The direction describes the direction the funds will move, either from the
          # cardholder to the merchant or from the merchant to the cardholder.
          #
          # @see Increase::Models::CardPayment::Element::CardAuthorization#direction
          module Direction
            extend Increase::Internal::Type::Enum

            # A regular card authorization where funds are debited from the cardholder.
            SETTLEMENT = :settlement

            # A refund card authorization, sometimes referred to as a credit voucher authorization, where funds are credited to the cardholder.
            REFUND = :refund

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see Increase::Models::CardPayment::Element::CardAuthorization#healthcare
          class Healthcare < Increase::Internal::Type::BaseModel
            # @!attribute merchant_ninety_percent_eligibility
            #   The merchant's eligibility under the Internal Revenue Service's 90% Rule for
            #   Flexible Spending Account (FSA) and Health Savings Account (HSA) eligible
            #   products. The eligibility is determined based on the list of merchants
            #   maintained by the Special Interest Group for IIAS Standards (SIGIS).
            #
            #   @return [Symbol, Increase::Models::CardPayment::Element::CardAuthorization::Healthcare::MerchantNinetyPercentEligibility]
            required :merchant_ninety_percent_eligibility,
                     enum: -> { Increase::CardPayment::Element::CardAuthorization::Healthcare::MerchantNinetyPercentEligibility }

            # @!method initialize(merchant_ninety_percent_eligibility:)
            #   The healthcare-related fields for this authorization. Only present for specific
            #   programs.
            #
            #   @param merchant_ninety_percent_eligibility [Symbol, Increase::Models::CardPayment::Element::CardAuthorization::Healthcare::MerchantNinetyPercentEligibility]
            #     The merchant's eligibility under the Internal Revenue Service's 90% Rule for
            #     Flexible Spending Account (FSA) and Health Savings Account (HSA) eligible
            #     products. The eligibility is determined based on the list of merchants
            #     maintained by the Special Interest Group for IIAS Standards (SIGIS).

            # The merchant's eligibility under the Internal Revenue Service's 90% Rule for
            # Flexible Spending Account (FSA) and Health Savings Account (HSA) eligible
            # products. The eligibility is determined based on the list of merchants
            # maintained by the Special Interest Group for IIAS Standards (SIGIS).
            #
            # @see Increase::Models::CardPayment::Element::CardAuthorization::Healthcare#merchant_ninety_percent_eligibility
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

          # @see Increase::Models::CardPayment::Element::CardAuthorization#network_details
          class NetworkDetails < Increase::Internal::Type::BaseModel
            # @!attribute category
            #   The payment network used to process this card authorization.
            #
            #   @return [Symbol, Increase::Models::CardPayment::Element::CardAuthorization::NetworkDetails::Category]
            required :category,
                     enum: -> { Increase::CardPayment::Element::CardAuthorization::NetworkDetails::Category }

            # @!attribute pulse
            #   Fields specific to the `pulse` network.
            #
            #   @return [Increase::Models::CardPayment::Element::CardAuthorization::NetworkDetails::Pulse, nil]
            required :pulse,
                     -> { Increase::CardPayment::Element::CardAuthorization::NetworkDetails::Pulse },
                     nil?: true

            # @!attribute visa
            #   Fields specific to the `visa` network.
            #
            #   @return [Increase::Models::CardPayment::Element::CardAuthorization::NetworkDetails::Visa, nil]
            required :visa,
                     -> {
                       Increase::CardPayment::Element::CardAuthorization::NetworkDetails::Visa
                     },
                     nil?: true

            # @!method initialize(category:, pulse:, visa:)
            #   Fields specific to the `network`.
            #
            #   @param category [Symbol, Increase::Models::CardPayment::Element::CardAuthorization::NetworkDetails::Category]
            #     The payment network used to process this card authorization.
            #
            #   @param pulse [Increase::Models::CardPayment::Element::CardAuthorization::NetworkDetails::Pulse, nil]
            #     Fields specific to the `pulse` network.
            #
            #   @param visa [Increase::Models::CardPayment::Element::CardAuthorization::NetworkDetails::Visa, nil]
            #     Fields specific to the `visa` network.

            # The payment network used to process this card authorization.
            #
            # @see Increase::Models::CardPayment::Element::CardAuthorization::NetworkDetails#category
            module Category
              extend Increase::Internal::Type::Enum

              # Visa
              VISA = :visa

              # Pulse
              PULSE = :pulse

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # @see Increase::Models::CardPayment::Element::CardAuthorization::NetworkDetails#pulse
            class Pulse < Increase::Internal::Type::BaseModel
              # @!method initialize
              #   Fields specific to the `pulse` network.
            end

            # @see Increase::Models::CardPayment::Element::CardAuthorization::NetworkDetails#visa
            class Visa < Increase::Internal::Type::BaseModel
              # @!attribute electronic_commerce_indicator
              #   For electronic commerce transactions, this identifies the level of security used
              #   in obtaining the customer's payment credential. For mail or telephone order
              #   transactions, identifies the type of mail or telephone order.
              #
              #   @return [Symbol, Increase::Models::CardPayment::Element::CardAuthorization::NetworkDetails::Visa::ElectronicCommerceIndicator, nil]
              required :electronic_commerce_indicator,
                       enum: -> {
                         Increase::CardPayment::Element::CardAuthorization::NetworkDetails::Visa::ElectronicCommerceIndicator
                       },
                       nil?: true

              # @!attribute fleet
              #   Fleet details reported by the merchant with the authorization request. The
              #   quantity and type of fuel are not known until fueling completes and are reported
              #   on the Card Fuel Confirmation and Card Settlement.
              #
              #   @return [Increase::Models::CardPayment::Element::CardAuthorization::NetworkDetails::Visa::Fleet, nil]
              required :fleet,
                       -> { Increase::CardPayment::Element::CardAuthorization::NetworkDetails::Visa::Fleet },
                       nil?: true

              # @!attribute point_of_service_entry_mode
              #   The method used to enter the cardholder's primary account number and card
              #   expiration date.
              #
              #   @return [Symbol, Increase::Models::CardPayment::Element::CardAuthorization::NetworkDetails::Visa::PointOfServiceEntryMode, nil]
              required :point_of_service_entry_mode,
                       enum: -> {
                         Increase::CardPayment::Element::CardAuthorization::NetworkDetails::Visa::PointOfServiceEntryMode
                       },
                       nil?: true

              # @!attribute stand_in_processing_reason
              #   Only present when `actioner: network`. Describes why a card authorization was
              #   approved or declined by Visa through stand-in processing.
              #
              #   @return [Symbol, Increase::Models::CardPayment::Element::CardAuthorization::NetworkDetails::Visa::StandInProcessingReason, nil]
              required :stand_in_processing_reason,
                       enum: -> {
                         Increase::CardPayment::Element::CardAuthorization::NetworkDetails::Visa::StandInProcessingReason
                       },
                       nil?: true

              # @!attribute terminal_entry_capability
              #   The capability of the terminal being used to read the card. Shows whether a
              #   terminal can e.g., accept chip cards or if it only supports magnetic stripe
              #   reads. This reflects the highest capability of the terminal — for example, a
              #   terminal that supports both chip and magnetic stripe will be identified as
              #   chip-capable.
              #
              #   @return [Symbol, Increase::Models::CardPayment::Element::CardAuthorization::NetworkDetails::Visa::TerminalEntryCapability, nil]
              required :terminal_entry_capability,
                       enum: -> {
                         Increase::CardPayment::Element::CardAuthorization::NetworkDetails::Visa::TerminalEntryCapability
                       },
                       nil?: true

              # @!method initialize(electronic_commerce_indicator:, fleet:, point_of_service_entry_mode:, stand_in_processing_reason:, terminal_entry_capability:)
              #   Fields specific to the `visa` network.
              #
              #   @param electronic_commerce_indicator [Symbol, Increase::Models::CardPayment::Element::CardAuthorization::NetworkDetails::Visa::ElectronicCommerceIndicator, nil]
              #     For electronic commerce transactions, this identifies the level of security used
              #     in obtaining the customer's payment credential. For mail or telephone order
              #     transactions, identifies the type of mail or telephone order.
              #
              #   @param fleet [Increase::Models::CardPayment::Element::CardAuthorization::NetworkDetails::Visa::Fleet, nil]
              #     Fleet details reported by the merchant with the authorization request. The
              #     quantity and type of fuel are not known until fueling completes and are reported
              #     on the Card Fuel Confirmation and Card Settlement.
              #
              #   @param point_of_service_entry_mode [Symbol, Increase::Models::CardPayment::Element::CardAuthorization::NetworkDetails::Visa::PointOfServiceEntryMode, nil]
              #     The method used to enter the cardholder's primary account number and card
              #     expiration date.
              #
              #   @param stand_in_processing_reason [Symbol, Increase::Models::CardPayment::Element::CardAuthorization::NetworkDetails::Visa::StandInProcessingReason, nil]
              #     Only present when `actioner: network`. Describes why a card authorization was
              #     approved or declined by Visa through stand-in processing.
              #
              #   @param terminal_entry_capability [Symbol, Increase::Models::CardPayment::Element::CardAuthorization::NetworkDetails::Visa::TerminalEntryCapability, nil]
              #     The capability of the terminal being used to read the card. Shows whether a
              #     terminal can e.g., accept chip cards or if it only supports magnetic stripe
              #     reads. This reflects the highest capability of the terminal — for example, a
              #     terminal that supports both chip and magnetic stripe will be identified as
              #     chip-capable.

              # For electronic commerce transactions, this identifies the level of security used
              # in obtaining the customer's payment credential. For mail or telephone order
              # transactions, identifies the type of mail or telephone order.
              #
              # @see Increase::Models::CardPayment::Element::CardAuthorization::NetworkDetails::Visa#electronic_commerce_indicator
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

              # @see Increase::Models::CardPayment::Element::CardAuthorization::NetworkDetails::Visa#fleet
              class Fleet < Increase::Internal::Type::BaseModel
                # @!attribute driver_or_vehicle_identifier
                #   The driver or vehicle identifier entered at the terminal.
                #
                #   @return [String, nil]
                required :driver_or_vehicle_identifier, String, nil?: true

                # @!attribute odometer_reading
                #   The odometer reading entered at the terminal.
                #
                #   @return [Integer, nil]
                required :odometer_reading, Integer, nil?: true

                # @!method initialize(driver_or_vehicle_identifier:, odometer_reading:)
                #   Fleet details reported by the merchant with the authorization request. The
                #   quantity and type of fuel are not known until fueling completes and are reported
                #   on the Card Fuel Confirmation and Card Settlement.
                #
                #   @param driver_or_vehicle_identifier [String, nil]
                #     The driver or vehicle identifier entered at the terminal.
                #
                #   @param odometer_reading [Integer, nil] The odometer reading entered at the terminal.
              end

              # The method used to enter the cardholder's primary account number and card
              # expiration date.
              #
              # @see Increase::Models::CardPayment::Element::CardAuthorization::NetworkDetails::Visa#point_of_service_entry_mode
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
              # @see Increase::Models::CardPayment::Element::CardAuthorization::NetworkDetails::Visa#stand_in_processing_reason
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
              # @see Increase::Models::CardPayment::Element::CardAuthorization::NetworkDetails::Visa#terminal_entry_capability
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

          # @see Increase::Models::CardPayment::Element::CardAuthorization#network_identifiers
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

          # The processing category describes the intent behind the authorization, such as
          # whether it was used for bill payments or an automatic fuel dispenser.
          #
          # @see Increase::Models::CardPayment::Element::CardAuthorization#processing_category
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

          class SchemeFee < Increase::Internal::Type::BaseModel
            # @!attribute amount
            #   The fee amount given as a string containing a decimal number.
            #
            #   @return [String]
            required :amount, String

            # @!attribute created_at
            #   The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) time at which the fee was
            #   created.
            #
            #   @return [Time]
            required :created_at, Time

            # @!attribute currency
            #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the fee
            #   reimbursement.
            #
            #   @return [Symbol, Increase::Models::CardPayment::Element::CardAuthorization::SchemeFee::Currency]
            required :currency, enum: -> { Increase::CardPayment::Element::CardAuthorization::SchemeFee::Currency }

            # @!attribute fee_type
            #   The type of fee being assessed.
            #
            #   @return [Symbol, Increase::Models::CardPayment::Element::CardAuthorization::SchemeFee::FeeType]
            required :fee_type, enum: -> { Increase::CardPayment::Element::CardAuthorization::SchemeFee::FeeType }

            # @!attribute fixed_component
            #   The fixed component of the fee, if applicable, given in major units of the fee
            #   amount.
            #
            #   @return [String, nil]
            required :fixed_component, String, nil?: true

            # @!attribute variable_rate
            #   The variable rate component of the fee, if applicable, given as a decimal (e.g.,
            #   0.015 for 1.5%).
            #
            #   @return [String, nil]
            required :variable_rate, String, nil?: true

            # @!method initialize(amount:, created_at:, currency:, fee_type:, fixed_component:, variable_rate:)
            #   @param amount [String] The fee amount given as a string containing a decimal number.
            #
            #   @param created_at [Time]
            #     The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) time at which the fee was
            #     created.
            #
            #   @param currency [Symbol, Increase::Models::CardPayment::Element::CardAuthorization::SchemeFee::Currency]
            #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the fee
            #     reimbursement.
            #
            #   @param fee_type [Symbol, Increase::Models::CardPayment::Element::CardAuthorization::SchemeFee::FeeType]
            #     The type of fee being assessed.
            #
            #   @param fixed_component [String, nil]
            #     The fixed component of the fee, if applicable, given in major units of the fee
            #     amount.
            #
            #   @param variable_rate [String, nil]
            #     The variable rate component of the fee, if applicable, given as a decimal (e.g.,
            #     0.015 for 1.5%).

            # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the fee
            # reimbursement.
            #
            # @see Increase::Models::CardPayment::Element::CardAuthorization::SchemeFee#currency
            module Currency
              extend Increase::Internal::Type::Enum

              # US Dollar (USD)
              USD = :USD

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # The type of fee being assessed.
            #
            # @see Increase::Models::CardPayment::Element::CardAuthorization::SchemeFee#fee_type
            module FeeType
              extend Increase::Internal::Type::Enum

              # International Service Assessment (ISA) single-currency is a fee assessed by the card network for cross-border transactions presented and settled in the same currency.
              VISA_INTERNATIONAL_SERVICE_ASSESSMENT_SINGLE_CURRENCY =
                :visa_international_service_assessment_single_currency

              # International Service Assessment (ISA) cross-currency is a fee assessed by the card network for cross-border transactions presented and settled in different currencies.
              VISA_INTERNATIONAL_SERVICE_ASSESSMENT_CROSS_CURRENCY =
                :visa_international_service_assessment_cross_currency

              # Activity and charges for Visa Settlement System processing for POS (Point-Of-Sale) authorization transactions. Authorization is the process of approving or declining the transaction amount specified. The fee is assessed to the Issuer.
              VISA_AUTHORIZATION_DOMESTIC_POINT_OF_SALE = :visa_authorization_domestic_point_of_sale

              # Activity and charges for Visa Settlement System processing for POS (Point-Of-Sale) International authorization transactions. Authorization is the process of approving or declining the transaction amount specified. The fee is assessed to the Issuer.
              VISA_AUTHORIZATION_INTERNATIONAL_POINT_OF_SALE = :visa_authorization_international_point_of_sale

              # Activity and charges for Visa Settlement System processing for Canada Region POS (Point-of-Sale) authorization transactions. Authorization is the process of approving or declining the transaction amount specified.
              VISA_AUTHORIZATION_CANADA_POINT_OF_SALE = :visa_authorization_canada_point_of_sale

              # Activity only for Visa Settlement System authorization processing of POS (Point-Of-Sale) reversal transactions. Authorization reversal represents a VSS message that undoes the complete or partial actions of a previous authorization request.
              VISA_AUTHORIZATION_REVERSAL_POINT_OF_SALE = :visa_authorization_reversal_point_of_sale

              # Activity only for Visa Settlement System authorization processing of POS (Point-Of-Sale) International reversal transactions. Authorization reversal represents a VSS message that undoes the complete or partial actions of a previous authorization request.
              VISA_AUTHORIZATION_REVERSAL_INTERNATIONAL_POINT_OF_SALE =
                :visa_authorization_reversal_international_point_of_sale

              # A per Address Verification Service (AVS) result fee. Applies to all usable AVS result codes.
              VISA_AUTHORIZATION_ADDRESS_VERIFICATION_SERVICE = :visa_authorization_address_verification_service

              # Advanced Authorization is a fraud detection tool that monitors and risk evaluates 100 percent of US VisaNet authorizations in real-time. Activity related to Purchase (includes Signature Authenticated Visa and PIN Authenticated Visa Debit (PAVD) transactions) and ATM transactions.
              VISA_ADVANCED_AUTHORIZATION = :visa_advanced_authorization

              # Issuer Transactions Visa represents a charge based on total actual monthly processing (Visa transactions only) through a VisaNet Access Point (VAP). Charges are assessed to the processor for each VisaNet Access Point.
              VISA_MESSAGE_TRANSMISSION = :visa_message_transmission

              # Activity, per inquiry, related to the domestic Issuer for Account Number Verification.
              VISA_ACCOUNT_VERIFICATION_DOMESTIC = :visa_account_verification_domestic

              # Activity, per inquiry, related to the international Issuer for Account Number Verification.
              VISA_ACCOUNT_VERIFICATION_INTERNATIONAL = :visa_account_verification_international

              # Activity, per inquiry, related to the US-Canada Issuer for Account Number Verification.
              VISA_ACCOUNT_VERIFICATION_CANADA = :visa_account_verification_canada

              # The Corporate Acceptance Fee is charged to issuers and is based on the monthly sales volume on Commercial and Government Debit, Prepaid, Credit, Charge, or Deferred Debit card transactions.
              VISA_CORPORATE_ACCEPTANCE_FEE = :visa_corporate_acceptance_fee

              # The Consumer Debit Acceptance Fee is charged to issuers and is based on the monthly sales volume of Consumer Debit or Prepaid card transactions. The cashback portion of a Debit and Prepaid card transaction is excluded from the sales volume calculation.
              VISA_CONSUMER_DEBIT_ACCEPTANCE_FEE = :visa_consumer_debit_acceptance_fee

              # The Business Acceptance Fee is charged to issuers and is based on the monthly sales volume on Business Debit, Prepaid, Credit, Charge, or Deferred Debit card transactions. The cashback portion is included in the sales volume calculation with the exception of a Debit and Prepaid card transactions.
              VISA_BUSINESS_DEBIT_ACCEPTANCE_FEE = :visa_business_debit_acceptance_fee

              # The Business Credit Acceptance Fee is charged to issuers and is based on the monthly sales volume on Business Credit card transactions.
              VISA_BUSINESS_CREDIT_ACCEPTANCE_FEE = :visa_business_credit_acceptance_fee

              # The Purchasing Card Acceptance Fee is charged to issuers and is based on the monthly sales volume on Commercial and Government Debit, Prepaid, Credit, Charge, or Deferred Debit card transactions.
              VISA_PURCHASING_ACCEPTANCE_FEE = :visa_purchasing_acceptance_fee

              # Activity and fees for the processing of a sales draft original for a purchase transaction.
              VISA_PURCHASE_DOMESTIC = :visa_purchase_domestic

              # Activity and fees for the processing of an international sales draft original for a purchase transaction.
              VISA_PURCHASE_INTERNATIONAL = :visa_purchase_international

              # Apple Pay Credit Product Token Purchase Original Transactions. This fee is billed by Visa on behalf of Apple Inc. for Apple Pay transactions.
              VISA_CREDIT_PURCHASE_TOKEN = :visa_credit_purchase_token

              # Apple Pay Debit Product Token Purchase Original Transactions. This fee is billed by Visa on behalf of Apple Inc. for Apple Pay transactions.
              VISA_DEBIT_PURCHASE_TOKEN = :visa_debit_purchase_token

              # A per transaction fee assessed for Base II financial draft - Issuer.
              VISA_CLEARING_TRANSMISSION = :visa_clearing_transmission

              # Issuer charge for Non-Financial OCT/AFT Authorization 0100 and Declined Financial OCT/AFT 0200 transactions.
              VISA_DIRECT_AUTHORIZATION = :visa_direct_authorization

              # Data processing charge for Visa Direct OCTs for all business application identifiers (BAIs) other than money transfer-bank initiated (BI). BASE II transactions.
              VISA_DIRECT_TRANSACTION_DOMESTIC = :visa_direct_transaction_domestic

              # Issuer card service fee for Commercial Credit cards.
              VISA_SERVICE_COMMERCIAL_CREDIT = :visa_service_commercial_credit

              # Issuer Advertising Service Fee for Commercial Credit cards.
              VISA_ADVERTISING_SERVICE_COMMERCIAL_CREDIT = :visa_advertising_service_commercial_credit

              # Issuer Community Growth Acceleration Program Fee.
              VISA_COMMUNITY_GROWTH_ACCELERATION_PROGRAM = :visa_community_growth_acceleration_program

              # Issuer Processing Guarantee for Commercial Credit cards.
              VISA_PROCESSING_GUARANTEE_COMMERCIAL_CREDIT = :visa_processing_guarantee_commercial_credit

              # Activity and fees for the processing of an original cash withdrawal at a domestic ATM.
              VISA_ATM_CASH_WITHDRAWAL_DOMESTIC = :visa_atm_cash_withdrawal_domestic

              # Activity and fees for the processing of an original cash withdrawal at an international ATM.
              VISA_ATM_CASH_WITHDRAWAL_INTERNATIONAL = :visa_atm_cash_withdrawal_international

              # Activity and fees for the processing of an original deposit at a domestic ATM.
              VISA_ATM_CASH_DEPOSIT_DOMESTIC = :visa_atm_cash_deposit_domestic

              # Pulse Switch Fee is a fee charged by the Pulse network for processing transactions on its network.
              PULSE_SWITCH_FEE = :pulse_switch_fee

              # Pulse Switch Fee Credit is a credit of the Pulse Switch Fee charged for an authorization that was subsequently reversed in full.
              PULSE_SWITCH_FEE_CREDIT = :pulse_switch_fee_credit

              # Pulse Tokenization Fee is a fee charged by the Pulse network for processing tokenized transactions on its network.
              PULSE_TOKENIZATION_FEE = :pulse_tokenization_fee

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # A constant representing the object's type. For this resource it will always be
          # `card_authorization`.
          #
          # @see Increase::Models::CardPayment::Element::CardAuthorization#type
          module Type
            extend Increase::Internal::Type::Enum

            CARD_AUTHORIZATION = :card_authorization

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see Increase::Models::CardPayment::Element::CardAuthorization#verification
          class Verification < Increase::Internal::Type::BaseModel
            # @!attribute card_verification_code
            #   Fields related to verification of the Card Verification Code, a 3-digit code on
            #   the back of the card.
            #
            #   @return [Increase::Models::CardPayment::Element::CardAuthorization::Verification::CardVerificationCode]
            required :card_verification_code,
                     -> { Increase::CardPayment::Element::CardAuthorization::Verification::CardVerificationCode }

            # @!attribute cardholder_address
            #   Cardholder address provided in the authorization request and the address on file
            #   we verified it against.
            #
            #   @return [Increase::Models::CardPayment::Element::CardAuthorization::Verification::CardholderAddress]
            required :cardholder_address,
                     -> { Increase::CardPayment::Element::CardAuthorization::Verification::CardholderAddress }

            # @!attribute cardholder_name
            #   Cardholder name provided in the authorization request.
            #
            #   @return [Increase::Models::CardPayment::Element::CardAuthorization::Verification::CardholderName, nil]
            required :cardholder_name,
                     -> { Increase::CardPayment::Element::CardAuthorization::Verification::CardholderName },
                     nil?: true

            # @!method initialize(card_verification_code:, cardholder_address:, cardholder_name:)
            #   Fields related to verification of cardholder-provided values.
            #
            #   @param card_verification_code [Increase::Models::CardPayment::Element::CardAuthorization::Verification::CardVerificationCode]
            #     Fields related to verification of the Card Verification Code, a 3-digit code on
            #     the back of the card.
            #
            #   @param cardholder_address [Increase::Models::CardPayment::Element::CardAuthorization::Verification::CardholderAddress]
            #     Cardholder address provided in the authorization request and the address on file
            #     we verified it against.
            #
            #   @param cardholder_name [Increase::Models::CardPayment::Element::CardAuthorization::Verification::CardholderName, nil]
            #     Cardholder name provided in the authorization request.

            # @see Increase::Models::CardPayment::Element::CardAuthorization::Verification#card_verification_code
            class CardVerificationCode < Increase::Internal::Type::BaseModel
              # @!attribute result
              #   The result of verifying the Card Verification Code.
              #
              #   @return [Symbol, Increase::Models::CardPayment::Element::CardAuthorization::Verification::CardVerificationCode::Result]
              required :result,
                       enum: -> { Increase::CardPayment::Element::CardAuthorization::Verification::CardVerificationCode::Result }

              # @!method initialize(result:)
              #   Fields related to verification of the Card Verification Code, a 3-digit code on
              #   the back of the card.
              #
              #   @param result [Symbol, Increase::Models::CardPayment::Element::CardAuthorization::Verification::CardVerificationCode::Result]
              #     The result of verifying the Card Verification Code.

              # The result of verifying the Card Verification Code.
              #
              # @see Increase::Models::CardPayment::Element::CardAuthorization::Verification::CardVerificationCode#result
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

            # @see Increase::Models::CardPayment::Element::CardAuthorization::Verification#cardholder_address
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
              #   @return [Symbol, Increase::Models::CardPayment::Element::CardAuthorization::Verification::CardholderAddress::Result]
              required :result,
                       enum: -> { Increase::CardPayment::Element::CardAuthorization::Verification::CardholderAddress::Result }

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
              #   @param result [Symbol, Increase::Models::CardPayment::Element::CardAuthorization::Verification::CardholderAddress::Result]
              #     The address verification result returned to the card network.

              # The address verification result returned to the card network.
              #
              # @see Increase::Models::CardPayment::Element::CardAuthorization::Verification::CardholderAddress#result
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

            # @see Increase::Models::CardPayment::Element::CardAuthorization::Verification#cardholder_name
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

        # @see Increase::Models::CardPayment::Element#card_authorization_expiration
        class CardAuthorizationExpiration < Increase::Internal::Type::BaseModel
          # @!attribute id
          #   The Card Authorization Expiration identifier.
          #
          #   @return [String]
          required :id, String

          # @!attribute card_authorization_id
          #   The identifier for the Card Authorization this reverses.
          #
          #   @return [String]
          required :card_authorization_id, String

          # @!attribute currency
          #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the reversal's
          #   currency.
          #
          #   @return [Symbol, Increase::Models::CardPayment::Element::CardAuthorizationExpiration::Currency]
          required :currency, enum: -> { Increase::CardPayment::Element::CardAuthorizationExpiration::Currency }

          # @!attribute expired_amount
          #   The amount of this authorization expiration in the minor unit of the
          #   transaction's currency. For dollars, for example, this is cents.
          #
          #   @return [Integer]
          required :expired_amount, Integer

          # @!attribute network
          #   The card network used to process this card authorization.
          #
          #   @return [Symbol, Increase::Models::CardPayment::Element::CardAuthorizationExpiration::Network]
          required :network, enum: -> { Increase::CardPayment::Element::CardAuthorizationExpiration::Network }

          # @!attribute type
          #   A constant representing the object's type. For this resource it will always be
          #   `card_authorization_expiration`.
          #
          #   @return [Symbol, Increase::Models::CardPayment::Element::CardAuthorizationExpiration::Type]
          required :type, enum: -> { Increase::CardPayment::Element::CardAuthorizationExpiration::Type }

          # @!method initialize(id:, card_authorization_id:, currency:, expired_amount:, network:, type:)
          #   A Card Authorization Expiration object. This field will be present in the JSON
          #   response if and only if `category` is equal to `card_authorization_expiration`.
          #   Card Authorization Expirations are cancellations of authorizations that were
          #   never settled by the acquirer.
          #
          #   @param id [String] The Card Authorization Expiration identifier.
          #
          #   @param card_authorization_id [String] The identifier for the Card Authorization this reverses.
          #
          #   @param currency [Symbol, Increase::Models::CardPayment::Element::CardAuthorizationExpiration::Currency]
          #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the reversal's
          #     currency.
          #
          #   @param expired_amount [Integer]
          #     The amount of this authorization expiration in the minor unit of the
          #     transaction's currency. For dollars, for example, this is cents.
          #
          #   @param network [Symbol, Increase::Models::CardPayment::Element::CardAuthorizationExpiration::Network]
          #     The card network used to process this card authorization.
          #
          #   @param type [Symbol, Increase::Models::CardPayment::Element::CardAuthorizationExpiration::Type]
          #     A constant representing the object's type. For this resource it will always be
          #     `card_authorization_expiration`.

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the reversal's
          # currency.
          #
          # @see Increase::Models::CardPayment::Element::CardAuthorizationExpiration#currency
          module Currency
            extend Increase::Internal::Type::Enum

            # US Dollar (USD)
            USD = :USD

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # The card network used to process this card authorization.
          #
          # @see Increase::Models::CardPayment::Element::CardAuthorizationExpiration#network
          module Network
            extend Increase::Internal::Type::Enum

            # Visa
            VISA = :visa

            # Pulse
            PULSE = :pulse

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # A constant representing the object's type. For this resource it will always be
          # `card_authorization_expiration`.
          #
          # @see Increase::Models::CardPayment::Element::CardAuthorizationExpiration#type
          module Type
            extend Increase::Internal::Type::Enum

            CARD_AUTHORIZATION_EXPIRATION = :card_authorization_expiration

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # @see Increase::Models::CardPayment::Element#card_balance_inquiry
        class CardBalanceInquiry < Increase::Internal::Type::BaseModel
          # @!attribute id
          #   The Card Balance Inquiry identifier.
          #
          #   @return [String]
          required :id, String

          # @!attribute additional_amounts
          #   Additional amounts associated with the card authorization, such as ATM surcharge
          #   fees. These are usually a subset of the `amount` field and are used to provide
          #   more detailed information about the transaction.
          #
          #   @return [Increase::Models::CardPayment::Element::CardBalanceInquiry::AdditionalAmounts]
          required :additional_amounts, -> { Increase::CardPayment::Element::CardBalanceInquiry::AdditionalAmounts }

          # @!attribute balance
          #   The balance amount in the minor unit of the account's currency. For dollars, for
          #   example, this is cents.
          #
          #   @return [Integer]
          required :balance, Integer

          # @!attribute card_payment_id
          #   The ID of the Card Payment this transaction belongs to.
          #
          #   @return [String]
          required :card_payment_id, String

          # @!attribute currency
          #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the account's
          #   currency.
          #
          #   @return [Symbol, Increase::Models::CardPayment::Element::CardBalanceInquiry::Currency]
          required :currency, enum: -> { Increase::CardPayment::Element::CardBalanceInquiry::Currency }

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
          #   @return [Increase::Models::CardPayment::Element::CardBalanceInquiry::NetworkDetails]
          required :network_details, -> { Increase::CardPayment::Element::CardBalanceInquiry::NetworkDetails }

          # @!attribute network_identifiers
          #   Network-specific identifiers for a specific request or transaction.
          #
          #   @return [Increase::Models::CardPayment::Element::CardBalanceInquiry::NetworkIdentifiers]
          required :network_identifiers,
                   -> { Increase::CardPayment::Element::CardBalanceInquiry::NetworkIdentifiers }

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

          # @!attribute real_time_decision_id
          #   The identifier of the Real-Time Decision sent to approve or decline this
          #   transaction.
          #
          #   @return [String, nil]
          required :real_time_decision_id, String, nil?: true

          # @!attribute scheme_fees
          #   The scheme fees associated with this card balance inquiry.
          #
          #   @return [Array<Increase::Models::CardPayment::Element::CardBalanceInquiry::SchemeFee>]
          required :scheme_fees,
                   -> { Increase::Internal::Type::ArrayOf[Increase::CardPayment::Element::CardBalanceInquiry::SchemeFee] }

          # @!attribute terminal_id
          #   The terminal identifier (commonly abbreviated as TID) of the terminal the card
          #   is transacting with.
          #
          #   @return [String, nil]
          required :terminal_id, String, nil?: true

          # @!attribute type
          #   A constant representing the object's type. For this resource it will always be
          #   `card_balance_inquiry`.
          #
          #   @return [Symbol, Increase::Models::CardPayment::Element::CardBalanceInquiry::Type]
          required :type, enum: -> { Increase::CardPayment::Element::CardBalanceInquiry::Type }

          # @!attribute verification
          #   Fields related to verification of cardholder-provided values.
          #
          #   @return [Increase::Models::CardPayment::Element::CardBalanceInquiry::Verification]
          required :verification, -> { Increase::CardPayment::Element::CardBalanceInquiry::Verification }

          # @!method initialize(id:, additional_amounts:, balance:, card_payment_id:, currency:, digital_wallet_token_id:, merchant_acceptor_id:, merchant_category_code:, merchant_city:, merchant_country:, merchant_descriptor:, merchant_postal_code:, merchant_state:, network_details:, network_identifiers:, network_risk_score:, physical_card_id:, real_time_decision_id:, scheme_fees:, terminal_id:, type:, verification:)
          #   A Card Balance Inquiry object. This field will be present in the JSON response
          #   if and only if `category` is equal to `card_balance_inquiry`. Card Balance
          #   Inquiries are transactions that allow merchants to check the available balance
          #   on a card without placing a hold on funds, commonly used when a customer
          #   requests their balance at an ATM.
          #
          #   @param id [String] The Card Balance Inquiry identifier.
          #
          #   @param additional_amounts [Increase::Models::CardPayment::Element::CardBalanceInquiry::AdditionalAmounts]
          #     Additional amounts associated with the card authorization, such as ATM surcharge
          #     fees. These are usually a subset of the `amount` field and are used to provide
          #     more detailed information about the transaction.
          #
          #   @param balance [Integer]
          #     The balance amount in the minor unit of the account's currency. For dollars, for
          #     example, this is cents.
          #
          #   @param card_payment_id [String] The ID of the Card Payment this transaction belongs to.
          #
          #   @param currency [Symbol, Increase::Models::CardPayment::Element::CardBalanceInquiry::Currency]
          #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the account's
          #     currency.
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
          #   @param network_details [Increase::Models::CardPayment::Element::CardBalanceInquiry::NetworkDetails]
          #     Fields specific to the `network`.
          #
          #   @param network_identifiers [Increase::Models::CardPayment::Element::CardBalanceInquiry::NetworkIdentifiers]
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
          #   @param real_time_decision_id [String, nil]
          #     The identifier of the Real-Time Decision sent to approve or decline this
          #     transaction.
          #
          #   @param scheme_fees [Array<Increase::Models::CardPayment::Element::CardBalanceInquiry::SchemeFee>]
          #     The scheme fees associated with this card balance inquiry.
          #
          #   @param terminal_id [String, nil]
          #     The terminal identifier (commonly abbreviated as TID) of the terminal the card
          #     is transacting with.
          #
          #   @param type [Symbol, Increase::Models::CardPayment::Element::CardBalanceInquiry::Type]
          #     A constant representing the object's type. For this resource it will always be
          #     `card_balance_inquiry`.
          #
          #   @param verification [Increase::Models::CardPayment::Element::CardBalanceInquiry::Verification]
          #     Fields related to verification of cardholder-provided values.

          # @see Increase::Models::CardPayment::Element::CardBalanceInquiry#additional_amounts
          class AdditionalAmounts < Increase::Internal::Type::BaseModel
            # @!attribute clinic
            #   The part of this transaction amount that was for clinic-related services.
            #
            #   @return [Increase::Models::CardPayment::Element::CardBalanceInquiry::AdditionalAmounts::Clinic, nil]
            required :clinic,
                     -> { Increase::CardPayment::Element::CardBalanceInquiry::AdditionalAmounts::Clinic },
                     nil?: true

            # @!attribute dental
            #   The part of this transaction amount that was for dental-related services.
            #
            #   @return [Increase::Models::CardPayment::Element::CardBalanceInquiry::AdditionalAmounts::Dental, nil]
            required :dental,
                     -> { Increase::CardPayment::Element::CardBalanceInquiry::AdditionalAmounts::Dental },
                     nil?: true

            # @!attribute original
            #   The original pre-authorized amount.
            #
            #   @return [Increase::Models::CardPayment::Element::CardBalanceInquiry::AdditionalAmounts::Original, nil]
            required :original,
                     -> { Increase::CardPayment::Element::CardBalanceInquiry::AdditionalAmounts::Original },
                     nil?: true

            # @!attribute prescription
            #   The part of this transaction amount that was for healthcare prescriptions.
            #
            #   @return [Increase::Models::CardPayment::Element::CardBalanceInquiry::AdditionalAmounts::Prescription, nil]
            required :prescription,
                     -> {
                       Increase::CardPayment::Element::CardBalanceInquiry::AdditionalAmounts::Prescription
                     },
                     nil?: true

            # @!attribute surcharge
            #   The surcharge amount charged for this transaction by the merchant.
            #
            #   @return [Increase::Models::CardPayment::Element::CardBalanceInquiry::AdditionalAmounts::Surcharge, nil]
            required :surcharge,
                     -> { Increase::CardPayment::Element::CardBalanceInquiry::AdditionalAmounts::Surcharge },
                     nil?: true

            # @!attribute total_cumulative
            #   The total amount of a series of incremental authorizations, optionally provided.
            #
            #   @return [Increase::Models::CardPayment::Element::CardBalanceInquiry::AdditionalAmounts::TotalCumulative, nil]
            required :total_cumulative,
                     -> {
                       Increase::CardPayment::Element::CardBalanceInquiry::AdditionalAmounts::TotalCumulative
                     },
                     nil?: true

            # @!attribute total_healthcare
            #   The total amount of healthcare-related additional amounts.
            #
            #   @return [Increase::Models::CardPayment::Element::CardBalanceInquiry::AdditionalAmounts::TotalHealthcare, nil]
            required :total_healthcare,
                     -> {
                       Increase::CardPayment::Element::CardBalanceInquiry::AdditionalAmounts::TotalHealthcare
                     },
                     nil?: true

            # @!attribute transit
            #   The part of this transaction amount that was for transit-related services.
            #
            #   @return [Increase::Models::CardPayment::Element::CardBalanceInquiry::AdditionalAmounts::Transit, nil]
            required :transit,
                     -> { Increase::CardPayment::Element::CardBalanceInquiry::AdditionalAmounts::Transit },
                     nil?: true

            # @!attribute unknown
            #   An unknown additional amount.
            #
            #   @return [Increase::Models::CardPayment::Element::CardBalanceInquiry::AdditionalAmounts::Unknown, nil]
            required :unknown,
                     -> { Increase::CardPayment::Element::CardBalanceInquiry::AdditionalAmounts::Unknown },
                     nil?: true

            # @!attribute vision
            #   The part of this transaction amount that was for vision-related services.
            #
            #   @return [Increase::Models::CardPayment::Element::CardBalanceInquiry::AdditionalAmounts::Vision, nil]
            required :vision,
                     -> { Increase::CardPayment::Element::CardBalanceInquiry::AdditionalAmounts::Vision },
                     nil?: true

            # @!method initialize(clinic:, dental:, original:, prescription:, surcharge:, total_cumulative:, total_healthcare:, transit:, unknown:, vision:)
            #   Additional amounts associated with the card authorization, such as ATM surcharge
            #   fees. These are usually a subset of the `amount` field and are used to provide
            #   more detailed information about the transaction.
            #
            #   @param clinic [Increase::Models::CardPayment::Element::CardBalanceInquiry::AdditionalAmounts::Clinic, nil]
            #     The part of this transaction amount that was for clinic-related services.
            #
            #   @param dental [Increase::Models::CardPayment::Element::CardBalanceInquiry::AdditionalAmounts::Dental, nil]
            #     The part of this transaction amount that was for dental-related services.
            #
            #   @param original [Increase::Models::CardPayment::Element::CardBalanceInquiry::AdditionalAmounts::Original, nil]
            #     The original pre-authorized amount.
            #
            #   @param prescription [Increase::Models::CardPayment::Element::CardBalanceInquiry::AdditionalAmounts::Prescription, nil]
            #     The part of this transaction amount that was for healthcare prescriptions.
            #
            #   @param surcharge [Increase::Models::CardPayment::Element::CardBalanceInquiry::AdditionalAmounts::Surcharge, nil]
            #     The surcharge amount charged for this transaction by the merchant.
            #
            #   @param total_cumulative [Increase::Models::CardPayment::Element::CardBalanceInquiry::AdditionalAmounts::TotalCumulative, nil]
            #     The total amount of a series of incremental authorizations, optionally provided.
            #
            #   @param total_healthcare [Increase::Models::CardPayment::Element::CardBalanceInquiry::AdditionalAmounts::TotalHealthcare, nil]
            #     The total amount of healthcare-related additional amounts.
            #
            #   @param transit [Increase::Models::CardPayment::Element::CardBalanceInquiry::AdditionalAmounts::Transit, nil]
            #     The part of this transaction amount that was for transit-related services.
            #
            #   @param unknown [Increase::Models::CardPayment::Element::CardBalanceInquiry::AdditionalAmounts::Unknown, nil]
            #     An unknown additional amount.
            #
            #   @param vision [Increase::Models::CardPayment::Element::CardBalanceInquiry::AdditionalAmounts::Vision, nil]
            #     The part of this transaction amount that was for vision-related services.

            # @see Increase::Models::CardPayment::Element::CardBalanceInquiry::AdditionalAmounts#clinic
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

            # @see Increase::Models::CardPayment::Element::CardBalanceInquiry::AdditionalAmounts#dental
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

            # @see Increase::Models::CardPayment::Element::CardBalanceInquiry::AdditionalAmounts#original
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

            # @see Increase::Models::CardPayment::Element::CardBalanceInquiry::AdditionalAmounts#prescription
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

            # @see Increase::Models::CardPayment::Element::CardBalanceInquiry::AdditionalAmounts#surcharge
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

            # @see Increase::Models::CardPayment::Element::CardBalanceInquiry::AdditionalAmounts#total_cumulative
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

            # @see Increase::Models::CardPayment::Element::CardBalanceInquiry::AdditionalAmounts#total_healthcare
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

            # @see Increase::Models::CardPayment::Element::CardBalanceInquiry::AdditionalAmounts#transit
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

            # @see Increase::Models::CardPayment::Element::CardBalanceInquiry::AdditionalAmounts#unknown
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

            # @see Increase::Models::CardPayment::Element::CardBalanceInquiry::AdditionalAmounts#vision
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

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the account's
          # currency.
          #
          # @see Increase::Models::CardPayment::Element::CardBalanceInquiry#currency
          module Currency
            extend Increase::Internal::Type::Enum

            # US Dollar (USD)
            USD = :USD

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see Increase::Models::CardPayment::Element::CardBalanceInquiry#network_details
          class NetworkDetails < Increase::Internal::Type::BaseModel
            # @!attribute category
            #   The payment network used to process this card authorization.
            #
            #   @return [Symbol, Increase::Models::CardPayment::Element::CardBalanceInquiry::NetworkDetails::Category]
            required :category,
                     enum: -> { Increase::CardPayment::Element::CardBalanceInquiry::NetworkDetails::Category }

            # @!attribute pulse
            #   Fields specific to the `pulse` network.
            #
            #   @return [Increase::Models::CardPayment::Element::CardBalanceInquiry::NetworkDetails::Pulse, nil]
            required :pulse,
                     -> { Increase::CardPayment::Element::CardBalanceInquiry::NetworkDetails::Pulse },
                     nil?: true

            # @!attribute visa
            #   Fields specific to the `visa` network.
            #
            #   @return [Increase::Models::CardPayment::Element::CardBalanceInquiry::NetworkDetails::Visa, nil]
            required :visa,
                     -> { Increase::CardPayment::Element::CardBalanceInquiry::NetworkDetails::Visa },
                     nil?: true

            # @!method initialize(category:, pulse:, visa:)
            #   Fields specific to the `network`.
            #
            #   @param category [Symbol, Increase::Models::CardPayment::Element::CardBalanceInquiry::NetworkDetails::Category]
            #     The payment network used to process this card authorization.
            #
            #   @param pulse [Increase::Models::CardPayment::Element::CardBalanceInquiry::NetworkDetails::Pulse, nil]
            #     Fields specific to the `pulse` network.
            #
            #   @param visa [Increase::Models::CardPayment::Element::CardBalanceInquiry::NetworkDetails::Visa, nil]
            #     Fields specific to the `visa` network.

            # The payment network used to process this card authorization.
            #
            # @see Increase::Models::CardPayment::Element::CardBalanceInquiry::NetworkDetails#category
            module Category
              extend Increase::Internal::Type::Enum

              # Visa
              VISA = :visa

              # Pulse
              PULSE = :pulse

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # @see Increase::Models::CardPayment::Element::CardBalanceInquiry::NetworkDetails#pulse
            class Pulse < Increase::Internal::Type::BaseModel
              # @!method initialize
              #   Fields specific to the `pulse` network.
            end

            # @see Increase::Models::CardPayment::Element::CardBalanceInquiry::NetworkDetails#visa
            class Visa < Increase::Internal::Type::BaseModel
              # @!attribute electronic_commerce_indicator
              #   For electronic commerce transactions, this identifies the level of security used
              #   in obtaining the customer's payment credential. For mail or telephone order
              #   transactions, identifies the type of mail or telephone order.
              #
              #   @return [Symbol, Increase::Models::CardPayment::Element::CardBalanceInquiry::NetworkDetails::Visa::ElectronicCommerceIndicator, nil]
              required :electronic_commerce_indicator,
                       enum: -> {
                         Increase::CardPayment::Element::CardBalanceInquiry::NetworkDetails::Visa::ElectronicCommerceIndicator
                       },
                       nil?: true

              # @!attribute fleet
              #   Fleet details reported by the merchant with the authorization request. The
              #   quantity and type of fuel are not known until fueling completes and are reported
              #   on the Card Fuel Confirmation and Card Settlement.
              #
              #   @return [Increase::Models::CardPayment::Element::CardBalanceInquiry::NetworkDetails::Visa::Fleet, nil]
              required :fleet,
                       -> { Increase::CardPayment::Element::CardBalanceInquiry::NetworkDetails::Visa::Fleet },
                       nil?: true

              # @!attribute point_of_service_entry_mode
              #   The method used to enter the cardholder's primary account number and card
              #   expiration date.
              #
              #   @return [Symbol, Increase::Models::CardPayment::Element::CardBalanceInquiry::NetworkDetails::Visa::PointOfServiceEntryMode, nil]
              required :point_of_service_entry_mode,
                       enum: -> {
                         Increase::CardPayment::Element::CardBalanceInquiry::NetworkDetails::Visa::PointOfServiceEntryMode
                       },
                       nil?: true

              # @!attribute stand_in_processing_reason
              #   Only present when `actioner: network`. Describes why a card authorization was
              #   approved or declined by Visa through stand-in processing.
              #
              #   @return [Symbol, Increase::Models::CardPayment::Element::CardBalanceInquiry::NetworkDetails::Visa::StandInProcessingReason, nil]
              required :stand_in_processing_reason,
                       enum: -> {
                         Increase::CardPayment::Element::CardBalanceInquiry::NetworkDetails::Visa::StandInProcessingReason
                       },
                       nil?: true

              # @!attribute terminal_entry_capability
              #   The capability of the terminal being used to read the card. Shows whether a
              #   terminal can e.g., accept chip cards or if it only supports magnetic stripe
              #   reads. This reflects the highest capability of the terminal — for example, a
              #   terminal that supports both chip and magnetic stripe will be identified as
              #   chip-capable.
              #
              #   @return [Symbol, Increase::Models::CardPayment::Element::CardBalanceInquiry::NetworkDetails::Visa::TerminalEntryCapability, nil]
              required :terminal_entry_capability,
                       enum: -> {
                         Increase::CardPayment::Element::CardBalanceInquiry::NetworkDetails::Visa::TerminalEntryCapability
                       },
                       nil?: true

              # @!method initialize(electronic_commerce_indicator:, fleet:, point_of_service_entry_mode:, stand_in_processing_reason:, terminal_entry_capability:)
              #   Fields specific to the `visa` network.
              #
              #   @param electronic_commerce_indicator [Symbol, Increase::Models::CardPayment::Element::CardBalanceInquiry::NetworkDetails::Visa::ElectronicCommerceIndicator, nil]
              #     For electronic commerce transactions, this identifies the level of security used
              #     in obtaining the customer's payment credential. For mail or telephone order
              #     transactions, identifies the type of mail or telephone order.
              #
              #   @param fleet [Increase::Models::CardPayment::Element::CardBalanceInquiry::NetworkDetails::Visa::Fleet, nil]
              #     Fleet details reported by the merchant with the authorization request. The
              #     quantity and type of fuel are not known until fueling completes and are reported
              #     on the Card Fuel Confirmation and Card Settlement.
              #
              #   @param point_of_service_entry_mode [Symbol, Increase::Models::CardPayment::Element::CardBalanceInquiry::NetworkDetails::Visa::PointOfServiceEntryMode, nil]
              #     The method used to enter the cardholder's primary account number and card
              #     expiration date.
              #
              #   @param stand_in_processing_reason [Symbol, Increase::Models::CardPayment::Element::CardBalanceInquiry::NetworkDetails::Visa::StandInProcessingReason, nil]
              #     Only present when `actioner: network`. Describes why a card authorization was
              #     approved or declined by Visa through stand-in processing.
              #
              #   @param terminal_entry_capability [Symbol, Increase::Models::CardPayment::Element::CardBalanceInquiry::NetworkDetails::Visa::TerminalEntryCapability, nil]
              #     The capability of the terminal being used to read the card. Shows whether a
              #     terminal can e.g., accept chip cards or if it only supports magnetic stripe
              #     reads. This reflects the highest capability of the terminal — for example, a
              #     terminal that supports both chip and magnetic stripe will be identified as
              #     chip-capable.

              # For electronic commerce transactions, this identifies the level of security used
              # in obtaining the customer's payment credential. For mail or telephone order
              # transactions, identifies the type of mail or telephone order.
              #
              # @see Increase::Models::CardPayment::Element::CardBalanceInquiry::NetworkDetails::Visa#electronic_commerce_indicator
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

              # @see Increase::Models::CardPayment::Element::CardBalanceInquiry::NetworkDetails::Visa#fleet
              class Fleet < Increase::Internal::Type::BaseModel
                # @!attribute driver_or_vehicle_identifier
                #   The driver or vehicle identifier entered at the terminal.
                #
                #   @return [String, nil]
                required :driver_or_vehicle_identifier, String, nil?: true

                # @!attribute odometer_reading
                #   The odometer reading entered at the terminal.
                #
                #   @return [Integer, nil]
                required :odometer_reading, Integer, nil?: true

                # @!method initialize(driver_or_vehicle_identifier:, odometer_reading:)
                #   Fleet details reported by the merchant with the authorization request. The
                #   quantity and type of fuel are not known until fueling completes and are reported
                #   on the Card Fuel Confirmation and Card Settlement.
                #
                #   @param driver_or_vehicle_identifier [String, nil]
                #     The driver or vehicle identifier entered at the terminal.
                #
                #   @param odometer_reading [Integer, nil] The odometer reading entered at the terminal.
              end

              # The method used to enter the cardholder's primary account number and card
              # expiration date.
              #
              # @see Increase::Models::CardPayment::Element::CardBalanceInquiry::NetworkDetails::Visa#point_of_service_entry_mode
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
              # @see Increase::Models::CardPayment::Element::CardBalanceInquiry::NetworkDetails::Visa#stand_in_processing_reason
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
              # @see Increase::Models::CardPayment::Element::CardBalanceInquiry::NetworkDetails::Visa#terminal_entry_capability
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

          # @see Increase::Models::CardPayment::Element::CardBalanceInquiry#network_identifiers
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

          class SchemeFee < Increase::Internal::Type::BaseModel
            # @!attribute amount
            #   The fee amount given as a string containing a decimal number.
            #
            #   @return [String]
            required :amount, String

            # @!attribute created_at
            #   The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) time at which the fee was
            #   created.
            #
            #   @return [Time]
            required :created_at, Time

            # @!attribute currency
            #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the fee
            #   reimbursement.
            #
            #   @return [Symbol, Increase::Models::CardPayment::Element::CardBalanceInquiry::SchemeFee::Currency]
            required :currency, enum: -> { Increase::CardPayment::Element::CardBalanceInquiry::SchemeFee::Currency }

            # @!attribute fee_type
            #   The type of fee being assessed.
            #
            #   @return [Symbol, Increase::Models::CardPayment::Element::CardBalanceInquiry::SchemeFee::FeeType]
            required :fee_type, enum: -> { Increase::CardPayment::Element::CardBalanceInquiry::SchemeFee::FeeType }

            # @!attribute fixed_component
            #   The fixed component of the fee, if applicable, given in major units of the fee
            #   amount.
            #
            #   @return [String, nil]
            required :fixed_component, String, nil?: true

            # @!attribute variable_rate
            #   The variable rate component of the fee, if applicable, given as a decimal (e.g.,
            #   0.015 for 1.5%).
            #
            #   @return [String, nil]
            required :variable_rate, String, nil?: true

            # @!method initialize(amount:, created_at:, currency:, fee_type:, fixed_component:, variable_rate:)
            #   @param amount [String] The fee amount given as a string containing a decimal number.
            #
            #   @param created_at [Time]
            #     The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) time at which the fee was
            #     created.
            #
            #   @param currency [Symbol, Increase::Models::CardPayment::Element::CardBalanceInquiry::SchemeFee::Currency]
            #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the fee
            #     reimbursement.
            #
            #   @param fee_type [Symbol, Increase::Models::CardPayment::Element::CardBalanceInquiry::SchemeFee::FeeType]
            #     The type of fee being assessed.
            #
            #   @param fixed_component [String, nil]
            #     The fixed component of the fee, if applicable, given in major units of the fee
            #     amount.
            #
            #   @param variable_rate [String, nil]
            #     The variable rate component of the fee, if applicable, given as a decimal (e.g.,
            #     0.015 for 1.5%).

            # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the fee
            # reimbursement.
            #
            # @see Increase::Models::CardPayment::Element::CardBalanceInquiry::SchemeFee#currency
            module Currency
              extend Increase::Internal::Type::Enum

              # US Dollar (USD)
              USD = :USD

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # The type of fee being assessed.
            #
            # @see Increase::Models::CardPayment::Element::CardBalanceInquiry::SchemeFee#fee_type
            module FeeType
              extend Increase::Internal::Type::Enum

              # International Service Assessment (ISA) single-currency is a fee assessed by the card network for cross-border transactions presented and settled in the same currency.
              VISA_INTERNATIONAL_SERVICE_ASSESSMENT_SINGLE_CURRENCY =
                :visa_international_service_assessment_single_currency

              # International Service Assessment (ISA) cross-currency is a fee assessed by the card network for cross-border transactions presented and settled in different currencies.
              VISA_INTERNATIONAL_SERVICE_ASSESSMENT_CROSS_CURRENCY =
                :visa_international_service_assessment_cross_currency

              # Activity and charges for Visa Settlement System processing for POS (Point-Of-Sale) authorization transactions. Authorization is the process of approving or declining the transaction amount specified. The fee is assessed to the Issuer.
              VISA_AUTHORIZATION_DOMESTIC_POINT_OF_SALE = :visa_authorization_domestic_point_of_sale

              # Activity and charges for Visa Settlement System processing for POS (Point-Of-Sale) International authorization transactions. Authorization is the process of approving or declining the transaction amount specified. The fee is assessed to the Issuer.
              VISA_AUTHORIZATION_INTERNATIONAL_POINT_OF_SALE = :visa_authorization_international_point_of_sale

              # Activity and charges for Visa Settlement System processing for Canada Region POS (Point-of-Sale) authorization transactions. Authorization is the process of approving or declining the transaction amount specified.
              VISA_AUTHORIZATION_CANADA_POINT_OF_SALE = :visa_authorization_canada_point_of_sale

              # Activity only for Visa Settlement System authorization processing of POS (Point-Of-Sale) reversal transactions. Authorization reversal represents a VSS message that undoes the complete or partial actions of a previous authorization request.
              VISA_AUTHORIZATION_REVERSAL_POINT_OF_SALE = :visa_authorization_reversal_point_of_sale

              # Activity only for Visa Settlement System authorization processing of POS (Point-Of-Sale) International reversal transactions. Authorization reversal represents a VSS message that undoes the complete or partial actions of a previous authorization request.
              VISA_AUTHORIZATION_REVERSAL_INTERNATIONAL_POINT_OF_SALE =
                :visa_authorization_reversal_international_point_of_sale

              # A per Address Verification Service (AVS) result fee. Applies to all usable AVS result codes.
              VISA_AUTHORIZATION_ADDRESS_VERIFICATION_SERVICE = :visa_authorization_address_verification_service

              # Advanced Authorization is a fraud detection tool that monitors and risk evaluates 100 percent of US VisaNet authorizations in real-time. Activity related to Purchase (includes Signature Authenticated Visa and PIN Authenticated Visa Debit (PAVD) transactions) and ATM transactions.
              VISA_ADVANCED_AUTHORIZATION = :visa_advanced_authorization

              # Issuer Transactions Visa represents a charge based on total actual monthly processing (Visa transactions only) through a VisaNet Access Point (VAP). Charges are assessed to the processor for each VisaNet Access Point.
              VISA_MESSAGE_TRANSMISSION = :visa_message_transmission

              # Activity, per inquiry, related to the domestic Issuer for Account Number Verification.
              VISA_ACCOUNT_VERIFICATION_DOMESTIC = :visa_account_verification_domestic

              # Activity, per inquiry, related to the international Issuer for Account Number Verification.
              VISA_ACCOUNT_VERIFICATION_INTERNATIONAL = :visa_account_verification_international

              # Activity, per inquiry, related to the US-Canada Issuer for Account Number Verification.
              VISA_ACCOUNT_VERIFICATION_CANADA = :visa_account_verification_canada

              # The Corporate Acceptance Fee is charged to issuers and is based on the monthly sales volume on Commercial and Government Debit, Prepaid, Credit, Charge, or Deferred Debit card transactions.
              VISA_CORPORATE_ACCEPTANCE_FEE = :visa_corporate_acceptance_fee

              # The Consumer Debit Acceptance Fee is charged to issuers and is based on the monthly sales volume of Consumer Debit or Prepaid card transactions. The cashback portion of a Debit and Prepaid card transaction is excluded from the sales volume calculation.
              VISA_CONSUMER_DEBIT_ACCEPTANCE_FEE = :visa_consumer_debit_acceptance_fee

              # The Business Acceptance Fee is charged to issuers and is based on the monthly sales volume on Business Debit, Prepaid, Credit, Charge, or Deferred Debit card transactions. The cashback portion is included in the sales volume calculation with the exception of a Debit and Prepaid card transactions.
              VISA_BUSINESS_DEBIT_ACCEPTANCE_FEE = :visa_business_debit_acceptance_fee

              # The Business Credit Acceptance Fee is charged to issuers and is based on the monthly sales volume on Business Credit card transactions.
              VISA_BUSINESS_CREDIT_ACCEPTANCE_FEE = :visa_business_credit_acceptance_fee

              # The Purchasing Card Acceptance Fee is charged to issuers and is based on the monthly sales volume on Commercial and Government Debit, Prepaid, Credit, Charge, or Deferred Debit card transactions.
              VISA_PURCHASING_ACCEPTANCE_FEE = :visa_purchasing_acceptance_fee

              # Activity and fees for the processing of a sales draft original for a purchase transaction.
              VISA_PURCHASE_DOMESTIC = :visa_purchase_domestic

              # Activity and fees for the processing of an international sales draft original for a purchase transaction.
              VISA_PURCHASE_INTERNATIONAL = :visa_purchase_international

              # Apple Pay Credit Product Token Purchase Original Transactions. This fee is billed by Visa on behalf of Apple Inc. for Apple Pay transactions.
              VISA_CREDIT_PURCHASE_TOKEN = :visa_credit_purchase_token

              # Apple Pay Debit Product Token Purchase Original Transactions. This fee is billed by Visa on behalf of Apple Inc. for Apple Pay transactions.
              VISA_DEBIT_PURCHASE_TOKEN = :visa_debit_purchase_token

              # A per transaction fee assessed for Base II financial draft - Issuer.
              VISA_CLEARING_TRANSMISSION = :visa_clearing_transmission

              # Issuer charge for Non-Financial OCT/AFT Authorization 0100 and Declined Financial OCT/AFT 0200 transactions.
              VISA_DIRECT_AUTHORIZATION = :visa_direct_authorization

              # Data processing charge for Visa Direct OCTs for all business application identifiers (BAIs) other than money transfer-bank initiated (BI). BASE II transactions.
              VISA_DIRECT_TRANSACTION_DOMESTIC = :visa_direct_transaction_domestic

              # Issuer card service fee for Commercial Credit cards.
              VISA_SERVICE_COMMERCIAL_CREDIT = :visa_service_commercial_credit

              # Issuer Advertising Service Fee for Commercial Credit cards.
              VISA_ADVERTISING_SERVICE_COMMERCIAL_CREDIT = :visa_advertising_service_commercial_credit

              # Issuer Community Growth Acceleration Program Fee.
              VISA_COMMUNITY_GROWTH_ACCELERATION_PROGRAM = :visa_community_growth_acceleration_program

              # Issuer Processing Guarantee for Commercial Credit cards.
              VISA_PROCESSING_GUARANTEE_COMMERCIAL_CREDIT = :visa_processing_guarantee_commercial_credit

              # Activity and fees for the processing of an original cash withdrawal at a domestic ATM.
              VISA_ATM_CASH_WITHDRAWAL_DOMESTIC = :visa_atm_cash_withdrawal_domestic

              # Activity and fees for the processing of an original cash withdrawal at an international ATM.
              VISA_ATM_CASH_WITHDRAWAL_INTERNATIONAL = :visa_atm_cash_withdrawal_international

              # Activity and fees for the processing of an original deposit at a domestic ATM.
              VISA_ATM_CASH_DEPOSIT_DOMESTIC = :visa_atm_cash_deposit_domestic

              # Pulse Switch Fee is a fee charged by the Pulse network for processing transactions on its network.
              PULSE_SWITCH_FEE = :pulse_switch_fee

              # Pulse Switch Fee Credit is a credit of the Pulse Switch Fee charged for an authorization that was subsequently reversed in full.
              PULSE_SWITCH_FEE_CREDIT = :pulse_switch_fee_credit

              # Pulse Tokenization Fee is a fee charged by the Pulse network for processing tokenized transactions on its network.
              PULSE_TOKENIZATION_FEE = :pulse_tokenization_fee

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # A constant representing the object's type. For this resource it will always be
          # `card_balance_inquiry`.
          #
          # @see Increase::Models::CardPayment::Element::CardBalanceInquiry#type
          module Type
            extend Increase::Internal::Type::Enum

            CARD_BALANCE_INQUIRY = :card_balance_inquiry

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see Increase::Models::CardPayment::Element::CardBalanceInquiry#verification
          class Verification < Increase::Internal::Type::BaseModel
            # @!attribute card_verification_code
            #   Fields related to verification of the Card Verification Code, a 3-digit code on
            #   the back of the card.
            #
            #   @return [Increase::Models::CardPayment::Element::CardBalanceInquiry::Verification::CardVerificationCode]
            required :card_verification_code,
                     -> { Increase::CardPayment::Element::CardBalanceInquiry::Verification::CardVerificationCode }

            # @!attribute cardholder_address
            #   Cardholder address provided in the authorization request and the address on file
            #   we verified it against.
            #
            #   @return [Increase::Models::CardPayment::Element::CardBalanceInquiry::Verification::CardholderAddress]
            required :cardholder_address,
                     -> { Increase::CardPayment::Element::CardBalanceInquiry::Verification::CardholderAddress }

            # @!attribute cardholder_name
            #   Cardholder name provided in the authorization request.
            #
            #   @return [Increase::Models::CardPayment::Element::CardBalanceInquiry::Verification::CardholderName, nil]
            required :cardholder_name,
                     -> { Increase::CardPayment::Element::CardBalanceInquiry::Verification::CardholderName },
                     nil?: true

            # @!method initialize(card_verification_code:, cardholder_address:, cardholder_name:)
            #   Fields related to verification of cardholder-provided values.
            #
            #   @param card_verification_code [Increase::Models::CardPayment::Element::CardBalanceInquiry::Verification::CardVerificationCode]
            #     Fields related to verification of the Card Verification Code, a 3-digit code on
            #     the back of the card.
            #
            #   @param cardholder_address [Increase::Models::CardPayment::Element::CardBalanceInquiry::Verification::CardholderAddress]
            #     Cardholder address provided in the authorization request and the address on file
            #     we verified it against.
            #
            #   @param cardholder_name [Increase::Models::CardPayment::Element::CardBalanceInquiry::Verification::CardholderName, nil]
            #     Cardholder name provided in the authorization request.

            # @see Increase::Models::CardPayment::Element::CardBalanceInquiry::Verification#card_verification_code
            class CardVerificationCode < Increase::Internal::Type::BaseModel
              # @!attribute result
              #   The result of verifying the Card Verification Code.
              #
              #   @return [Symbol, Increase::Models::CardPayment::Element::CardBalanceInquiry::Verification::CardVerificationCode::Result]
              required :result,
                       enum: -> { Increase::CardPayment::Element::CardBalanceInquiry::Verification::CardVerificationCode::Result }

              # @!method initialize(result:)
              #   Fields related to verification of the Card Verification Code, a 3-digit code on
              #   the back of the card.
              #
              #   @param result [Symbol, Increase::Models::CardPayment::Element::CardBalanceInquiry::Verification::CardVerificationCode::Result]
              #     The result of verifying the Card Verification Code.

              # The result of verifying the Card Verification Code.
              #
              # @see Increase::Models::CardPayment::Element::CardBalanceInquiry::Verification::CardVerificationCode#result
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

            # @see Increase::Models::CardPayment::Element::CardBalanceInquiry::Verification#cardholder_address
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
              #   @return [Symbol, Increase::Models::CardPayment::Element::CardBalanceInquiry::Verification::CardholderAddress::Result]
              required :result,
                       enum: -> { Increase::CardPayment::Element::CardBalanceInquiry::Verification::CardholderAddress::Result }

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
              #   @param result [Symbol, Increase::Models::CardPayment::Element::CardBalanceInquiry::Verification::CardholderAddress::Result]
              #     The address verification result returned to the card network.

              # The address verification result returned to the card network.
              #
              # @see Increase::Models::CardPayment::Element::CardBalanceInquiry::Verification::CardholderAddress#result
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

            # @see Increase::Models::CardPayment::Element::CardBalanceInquiry::Verification#cardholder_name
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

        # @see Increase::Models::CardPayment::Element#card_decline
        class CardDecline < Increase::Internal::Type::BaseModel
          # @!attribute id
          #   The Card Decline identifier.
          #
          #   @return [String]
          required :id, String

          # @!attribute actioner
          #   Whether this authorization was approved by Increase, the card network through
          #   stand-in processing, or the user through a real-time decision.
          #
          #   @return [Symbol, Increase::Models::CardPayment::Element::CardDecline::Actioner]
          required :actioner, enum: -> { Increase::CardPayment::Element::CardDecline::Actioner }

          # @!attribute additional_amounts
          #   Additional amounts associated with the card authorization, such as ATM surcharge
          #   fees. These are usually a subset of the `amount` field and are used to provide
          #   more detailed information about the transaction.
          #
          #   @return [Increase::Models::CardPayment::Element::CardDecline::AdditionalAmounts]
          required :additional_amounts, -> { Increase::CardPayment::Element::CardDecline::AdditionalAmounts }

          # @!attribute amount
          #   The declined amount in the minor unit of the destination account currency. For
          #   dollars, for example, this is cents.
          #
          #   @return [Integer]
          required :amount, Integer

          # @!attribute card_payment_id
          #   The ID of the Card Payment this transaction belongs to.
          #
          #   @return [String]
          required :card_payment_id, String

          # @!attribute currency
          #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the destination
          #   account currency.
          #
          #   @return [Symbol, Increase::Models::CardPayment::Element::CardDecline::Currency]
          required :currency, enum: -> { Increase::CardPayment::Element::CardDecline::Currency }

          # @!attribute declined_transaction_id
          #   The identifier of the declined transaction created for this Card Decline.
          #
          #   @return [String]
          required :declined_transaction_id, String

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
          #   @return [Symbol, Increase::Models::CardPayment::Element::CardDecline::Direction]
          required :direction, enum: -> { Increase::CardPayment::Element::CardDecline::Direction }

          # @!attribute incremented_card_authorization_id
          #   The identifier of the card authorization this request attempted to incrementally
          #   authorize.
          #
          #   @return [String, nil]
          required :incremented_card_authorization_id, String, nil?: true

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
          #   @return [Increase::Models::CardPayment::Element::CardDecline::NetworkDetails]
          required :network_details, -> { Increase::CardPayment::Element::CardDecline::NetworkDetails }

          # @!attribute network_identifiers
          #   Network-specific identifiers for a specific request or transaction.
          #
          #   @return [Increase::Models::CardPayment::Element::CardDecline::NetworkIdentifiers]
          required :network_identifiers, -> { Increase::CardPayment::Element::CardDecline::NetworkIdentifiers }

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

          # @!attribute presentment_amount
          #   The declined amount in the minor unit of the transaction's presentment currency.
          #
          #   @return [Integer]
          required :presentment_amount, Integer

          # @!attribute presentment_currency
          #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
          #   transaction's presentment currency.
          #
          #   @return [String]
          required :presentment_currency, String

          # @!attribute processing_category
          #   The processing category describes the intent behind the authorization, such as
          #   whether it was used for bill payments or an automatic fuel dispenser.
          #
          #   @return [Symbol, Increase::Models::CardPayment::Element::CardDecline::ProcessingCategory]
          required :processing_category,
                   enum: -> { Increase::CardPayment::Element::CardDecline::ProcessingCategory }

          # @!attribute real_time_decision_id
          #   The identifier of the Real-Time Decision sent to approve or decline this
          #   transaction.
          #
          #   @return [String, nil]
          required :real_time_decision_id, String, nil?: true

          # @!attribute real_time_decision_reason
          #   This is present if a specific decline reason was given in the real-time
          #   decision.
          #
          #   @return [Symbol, Increase::Models::CardPayment::Element::CardDecline::RealTimeDecisionReason, nil]
          required :real_time_decision_reason,
                   enum: -> { Increase::CardPayment::Element::CardDecline::RealTimeDecisionReason },
                   nil?: true

          # @!attribute reason
          #   Why the transaction was declined.
          #
          #   @return [Symbol, Increase::Models::CardPayment::Element::CardDecline::Reason]
          required :reason, enum: -> { Increase::CardPayment::Element::CardDecline::Reason }

          # @!attribute scheme_fees
          #   The scheme fees associated with this card decline.
          #
          #   @return [Array<Increase::Models::CardPayment::Element::CardDecline::SchemeFee>]
          required :scheme_fees,
                   -> { Increase::Internal::Type::ArrayOf[Increase::CardPayment::Element::CardDecline::SchemeFee] }

          # @!attribute terminal_id
          #   The terminal identifier (commonly abbreviated as TID) of the terminal the card
          #   is transacting with.
          #
          #   @return [String, nil]
          required :terminal_id, String, nil?: true

          # @!attribute verification
          #   Fields related to verification of cardholder-provided values.
          #
          #   @return [Increase::Models::CardPayment::Element::CardDecline::Verification]
          required :verification, -> { Increase::CardPayment::Element::CardDecline::Verification }

          # @!method initialize(id:, actioner:, additional_amounts:, amount:, card_payment_id:, currency:, declined_transaction_id:, digital_wallet_token_id:, direction:, incremented_card_authorization_id:, merchant_acceptor_id:, merchant_category_code:, merchant_city:, merchant_country:, merchant_descriptor:, merchant_postal_code:, merchant_state:, network_details:, network_identifiers:, network_risk_score:, physical_card_id:, presentment_amount:, presentment_currency:, processing_category:, real_time_decision_id:, real_time_decision_reason:, reason:, scheme_fees:, terminal_id:, verification:)
          #   A Card Decline object. This field will be present in the JSON response if and
          #   only if `category` is equal to `card_decline`.
          #
          #   @param id [String] The Card Decline identifier.
          #
          #   @param actioner [Symbol, Increase::Models::CardPayment::Element::CardDecline::Actioner]
          #     Whether this authorization was approved by Increase, the card network through
          #     stand-in processing, or the user through a real-time decision.
          #
          #   @param additional_amounts [Increase::Models::CardPayment::Element::CardDecline::AdditionalAmounts]
          #     Additional amounts associated with the card authorization, such as ATM surcharge
          #     fees. These are usually a subset of the `amount` field and are used to provide
          #     more detailed information about the transaction.
          #
          #   @param amount [Integer]
          #     The declined amount in the minor unit of the destination account currency. For
          #     dollars, for example, this is cents.
          #
          #   @param card_payment_id [String] The ID of the Card Payment this transaction belongs to.
          #
          #   @param currency [Symbol, Increase::Models::CardPayment::Element::CardDecline::Currency]
          #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the destination
          #     account currency.
          #
          #   @param declined_transaction_id [String]
          #     The identifier of the declined transaction created for this Card Decline.
          #
          #   @param digital_wallet_token_id [String, nil]
          #     If the authorization was made via a Digital Wallet Token (such as an Apple Pay
          #     purchase), the identifier of the token that was used.
          #
          #   @param direction [Symbol, Increase::Models::CardPayment::Element::CardDecline::Direction]
          #     The direction describes the direction the funds will move, either from the
          #     cardholder to the merchant or from the merchant to the cardholder.
          #
          #   @param incremented_card_authorization_id [String, nil]
          #     The identifier of the card authorization this request attempted to incrementally
          #     authorize.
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
          #   @param network_details [Increase::Models::CardPayment::Element::CardDecline::NetworkDetails]
          #     Fields specific to the `network`.
          #
          #   @param network_identifiers [Increase::Models::CardPayment::Element::CardDecline::NetworkIdentifiers]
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
          #   @param presentment_amount [Integer]
          #     The declined amount in the minor unit of the transaction's presentment currency.
          #
          #   @param presentment_currency [String]
          #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
          #     transaction's presentment currency.
          #
          #   @param processing_category [Symbol, Increase::Models::CardPayment::Element::CardDecline::ProcessingCategory]
          #     The processing category describes the intent behind the authorization, such as
          #     whether it was used for bill payments or an automatic fuel dispenser.
          #
          #   @param real_time_decision_id [String, nil]
          #     The identifier of the Real-Time Decision sent to approve or decline this
          #     transaction.
          #
          #   @param real_time_decision_reason [Symbol, Increase::Models::CardPayment::Element::CardDecline::RealTimeDecisionReason, nil]
          #     This is present if a specific decline reason was given in the real-time
          #     decision.
          #
          #   @param reason [Symbol, Increase::Models::CardPayment::Element::CardDecline::Reason]
          #     Why the transaction was declined.
          #
          #   @param scheme_fees [Array<Increase::Models::CardPayment::Element::CardDecline::SchemeFee>]
          #     The scheme fees associated with this card decline.
          #
          #   @param terminal_id [String, nil]
          #     The terminal identifier (commonly abbreviated as TID) of the terminal the card
          #     is transacting with.
          #
          #   @param verification [Increase::Models::CardPayment::Element::CardDecline::Verification]
          #     Fields related to verification of cardholder-provided values.

          # Whether this authorization was approved by Increase, the card network through
          # stand-in processing, or the user through a real-time decision.
          #
          # @see Increase::Models::CardPayment::Element::CardDecline#actioner
          module Actioner
            extend Increase::Internal::Type::Enum

            # This object was actioned by the user through a real-time decision.
            USER = :user

            # This object was actioned by Increase without user intervention.
            INCREASE = :increase

            # This object was actioned by the network, through stand-in processing.
            NETWORK = :network

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see Increase::Models::CardPayment::Element::CardDecline#additional_amounts
          class AdditionalAmounts < Increase::Internal::Type::BaseModel
            # @!attribute clinic
            #   The part of this transaction amount that was for clinic-related services.
            #
            #   @return [Increase::Models::CardPayment::Element::CardDecline::AdditionalAmounts::Clinic, nil]
            required :clinic,
                     -> { Increase::CardPayment::Element::CardDecline::AdditionalAmounts::Clinic },
                     nil?: true

            # @!attribute dental
            #   The part of this transaction amount that was for dental-related services.
            #
            #   @return [Increase::Models::CardPayment::Element::CardDecline::AdditionalAmounts::Dental, nil]
            required :dental,
                     -> { Increase::CardPayment::Element::CardDecline::AdditionalAmounts::Dental },
                     nil?: true

            # @!attribute original
            #   The original pre-authorized amount.
            #
            #   @return [Increase::Models::CardPayment::Element::CardDecline::AdditionalAmounts::Original, nil]
            required :original,
                     -> { Increase::CardPayment::Element::CardDecline::AdditionalAmounts::Original },
                     nil?: true

            # @!attribute prescription
            #   The part of this transaction amount that was for healthcare prescriptions.
            #
            #   @return [Increase::Models::CardPayment::Element::CardDecline::AdditionalAmounts::Prescription, nil]
            required :prescription,
                     -> { Increase::CardPayment::Element::CardDecline::AdditionalAmounts::Prescription },
                     nil?: true

            # @!attribute surcharge
            #   The surcharge amount charged for this transaction by the merchant.
            #
            #   @return [Increase::Models::CardPayment::Element::CardDecline::AdditionalAmounts::Surcharge, nil]
            required :surcharge,
                     -> { Increase::CardPayment::Element::CardDecline::AdditionalAmounts::Surcharge },
                     nil?: true

            # @!attribute total_cumulative
            #   The total amount of a series of incremental authorizations, optionally provided.
            #
            #   @return [Increase::Models::CardPayment::Element::CardDecline::AdditionalAmounts::TotalCumulative, nil]
            required :total_cumulative,
                     -> { Increase::CardPayment::Element::CardDecline::AdditionalAmounts::TotalCumulative },
                     nil?: true

            # @!attribute total_healthcare
            #   The total amount of healthcare-related additional amounts.
            #
            #   @return [Increase::Models::CardPayment::Element::CardDecline::AdditionalAmounts::TotalHealthcare, nil]
            required :total_healthcare,
                     -> { Increase::CardPayment::Element::CardDecline::AdditionalAmounts::TotalHealthcare },
                     nil?: true

            # @!attribute transit
            #   The part of this transaction amount that was for transit-related services.
            #
            #   @return [Increase::Models::CardPayment::Element::CardDecline::AdditionalAmounts::Transit, nil]
            required :transit,
                     -> { Increase::CardPayment::Element::CardDecline::AdditionalAmounts::Transit },
                     nil?: true

            # @!attribute unknown
            #   An unknown additional amount.
            #
            #   @return [Increase::Models::CardPayment::Element::CardDecline::AdditionalAmounts::Unknown, nil]
            required :unknown,
                     -> { Increase::CardPayment::Element::CardDecline::AdditionalAmounts::Unknown },
                     nil?: true

            # @!attribute vision
            #   The part of this transaction amount that was for vision-related services.
            #
            #   @return [Increase::Models::CardPayment::Element::CardDecline::AdditionalAmounts::Vision, nil]
            required :vision,
                     -> { Increase::CardPayment::Element::CardDecline::AdditionalAmounts::Vision },
                     nil?: true

            # @!method initialize(clinic:, dental:, original:, prescription:, surcharge:, total_cumulative:, total_healthcare:, transit:, unknown:, vision:)
            #   Additional amounts associated with the card authorization, such as ATM surcharge
            #   fees. These are usually a subset of the `amount` field and are used to provide
            #   more detailed information about the transaction.
            #
            #   @param clinic [Increase::Models::CardPayment::Element::CardDecline::AdditionalAmounts::Clinic, nil]
            #     The part of this transaction amount that was for clinic-related services.
            #
            #   @param dental [Increase::Models::CardPayment::Element::CardDecline::AdditionalAmounts::Dental, nil]
            #     The part of this transaction amount that was for dental-related services.
            #
            #   @param original [Increase::Models::CardPayment::Element::CardDecline::AdditionalAmounts::Original, nil]
            #     The original pre-authorized amount.
            #
            #   @param prescription [Increase::Models::CardPayment::Element::CardDecline::AdditionalAmounts::Prescription, nil]
            #     The part of this transaction amount that was for healthcare prescriptions.
            #
            #   @param surcharge [Increase::Models::CardPayment::Element::CardDecline::AdditionalAmounts::Surcharge, nil]
            #     The surcharge amount charged for this transaction by the merchant.
            #
            #   @param total_cumulative [Increase::Models::CardPayment::Element::CardDecline::AdditionalAmounts::TotalCumulative, nil]
            #     The total amount of a series of incremental authorizations, optionally provided.
            #
            #   @param total_healthcare [Increase::Models::CardPayment::Element::CardDecline::AdditionalAmounts::TotalHealthcare, nil]
            #     The total amount of healthcare-related additional amounts.
            #
            #   @param transit [Increase::Models::CardPayment::Element::CardDecline::AdditionalAmounts::Transit, nil]
            #     The part of this transaction amount that was for transit-related services.
            #
            #   @param unknown [Increase::Models::CardPayment::Element::CardDecline::AdditionalAmounts::Unknown, nil]
            #     An unknown additional amount.
            #
            #   @param vision [Increase::Models::CardPayment::Element::CardDecline::AdditionalAmounts::Vision, nil]
            #     The part of this transaction amount that was for vision-related services.

            # @see Increase::Models::CardPayment::Element::CardDecline::AdditionalAmounts#clinic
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

            # @see Increase::Models::CardPayment::Element::CardDecline::AdditionalAmounts#dental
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

            # @see Increase::Models::CardPayment::Element::CardDecline::AdditionalAmounts#original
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

            # @see Increase::Models::CardPayment::Element::CardDecline::AdditionalAmounts#prescription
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

            # @see Increase::Models::CardPayment::Element::CardDecline::AdditionalAmounts#surcharge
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

            # @see Increase::Models::CardPayment::Element::CardDecline::AdditionalAmounts#total_cumulative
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

            # @see Increase::Models::CardPayment::Element::CardDecline::AdditionalAmounts#total_healthcare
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

            # @see Increase::Models::CardPayment::Element::CardDecline::AdditionalAmounts#transit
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

            # @see Increase::Models::CardPayment::Element::CardDecline::AdditionalAmounts#unknown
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

            # @see Increase::Models::CardPayment::Element::CardDecline::AdditionalAmounts#vision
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

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the destination
          # account currency.
          #
          # @see Increase::Models::CardPayment::Element::CardDecline#currency
          module Currency
            extend Increase::Internal::Type::Enum

            # US Dollar (USD)
            USD = :USD

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # The direction describes the direction the funds will move, either from the
          # cardholder to the merchant or from the merchant to the cardholder.
          #
          # @see Increase::Models::CardPayment::Element::CardDecline#direction
          module Direction
            extend Increase::Internal::Type::Enum

            # A regular card authorization where funds are debited from the cardholder.
            SETTLEMENT = :settlement

            # A refund card authorization, sometimes referred to as a credit voucher authorization, where funds are credited to the cardholder.
            REFUND = :refund

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see Increase::Models::CardPayment::Element::CardDecline#network_details
          class NetworkDetails < Increase::Internal::Type::BaseModel
            # @!attribute category
            #   The payment network used to process this card authorization.
            #
            #   @return [Symbol, Increase::Models::CardPayment::Element::CardDecline::NetworkDetails::Category]
            required :category, enum: -> { Increase::CardPayment::Element::CardDecline::NetworkDetails::Category }

            # @!attribute pulse
            #   Fields specific to the `pulse` network.
            #
            #   @return [Increase::Models::CardPayment::Element::CardDecline::NetworkDetails::Pulse, nil]
            required :pulse,
                     -> {
                       Increase::CardPayment::Element::CardDecline::NetworkDetails::Pulse
                     },
                     nil?: true

            # @!attribute visa
            #   Fields specific to the `visa` network.
            #
            #   @return [Increase::Models::CardPayment::Element::CardDecline::NetworkDetails::Visa, nil]
            required :visa,
                     -> {
                       Increase::CardPayment::Element::CardDecline::NetworkDetails::Visa
                     },
                     nil?: true

            # @!method initialize(category:, pulse:, visa:)
            #   Fields specific to the `network`.
            #
            #   @param category [Symbol, Increase::Models::CardPayment::Element::CardDecline::NetworkDetails::Category]
            #     The payment network used to process this card authorization.
            #
            #   @param pulse [Increase::Models::CardPayment::Element::CardDecline::NetworkDetails::Pulse, nil]
            #     Fields specific to the `pulse` network.
            #
            #   @param visa [Increase::Models::CardPayment::Element::CardDecline::NetworkDetails::Visa, nil]
            #     Fields specific to the `visa` network.

            # The payment network used to process this card authorization.
            #
            # @see Increase::Models::CardPayment::Element::CardDecline::NetworkDetails#category
            module Category
              extend Increase::Internal::Type::Enum

              # Visa
              VISA = :visa

              # Pulse
              PULSE = :pulse

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # @see Increase::Models::CardPayment::Element::CardDecline::NetworkDetails#pulse
            class Pulse < Increase::Internal::Type::BaseModel
              # @!method initialize
              #   Fields specific to the `pulse` network.
            end

            # @see Increase::Models::CardPayment::Element::CardDecline::NetworkDetails#visa
            class Visa < Increase::Internal::Type::BaseModel
              # @!attribute electronic_commerce_indicator
              #   For electronic commerce transactions, this identifies the level of security used
              #   in obtaining the customer's payment credential. For mail or telephone order
              #   transactions, identifies the type of mail or telephone order.
              #
              #   @return [Symbol, Increase::Models::CardPayment::Element::CardDecline::NetworkDetails::Visa::ElectronicCommerceIndicator, nil]
              required :electronic_commerce_indicator,
                       enum: -> {
                         Increase::CardPayment::Element::CardDecline::NetworkDetails::Visa::ElectronicCommerceIndicator
                       },
                       nil?: true

              # @!attribute fleet
              #   Fleet details reported by the merchant with the authorization request. The
              #   quantity and type of fuel are not known until fueling completes and are reported
              #   on the Card Fuel Confirmation and Card Settlement.
              #
              #   @return [Increase::Models::CardPayment::Element::CardDecline::NetworkDetails::Visa::Fleet, nil]
              required :fleet,
                       -> { Increase::CardPayment::Element::CardDecline::NetworkDetails::Visa::Fleet },
                       nil?: true

              # @!attribute point_of_service_entry_mode
              #   The method used to enter the cardholder's primary account number and card
              #   expiration date.
              #
              #   @return [Symbol, Increase::Models::CardPayment::Element::CardDecline::NetworkDetails::Visa::PointOfServiceEntryMode, nil]
              required :point_of_service_entry_mode,
                       enum: -> {
                         Increase::CardPayment::Element::CardDecline::NetworkDetails::Visa::PointOfServiceEntryMode
                       },
                       nil?: true

              # @!attribute stand_in_processing_reason
              #   Only present when `actioner: network`. Describes why a card authorization was
              #   approved or declined by Visa through stand-in processing.
              #
              #   @return [Symbol, Increase::Models::CardPayment::Element::CardDecline::NetworkDetails::Visa::StandInProcessingReason, nil]
              required :stand_in_processing_reason,
                       enum: -> {
                         Increase::CardPayment::Element::CardDecline::NetworkDetails::Visa::StandInProcessingReason
                       },
                       nil?: true

              # @!attribute terminal_entry_capability
              #   The capability of the terminal being used to read the card. Shows whether a
              #   terminal can e.g., accept chip cards or if it only supports magnetic stripe
              #   reads. This reflects the highest capability of the terminal — for example, a
              #   terminal that supports both chip and magnetic stripe will be identified as
              #   chip-capable.
              #
              #   @return [Symbol, Increase::Models::CardPayment::Element::CardDecline::NetworkDetails::Visa::TerminalEntryCapability, nil]
              required :terminal_entry_capability,
                       enum: -> {
                         Increase::CardPayment::Element::CardDecline::NetworkDetails::Visa::TerminalEntryCapability
                       },
                       nil?: true

              # @!method initialize(electronic_commerce_indicator:, fleet:, point_of_service_entry_mode:, stand_in_processing_reason:, terminal_entry_capability:)
              #   Fields specific to the `visa` network.
              #
              #   @param electronic_commerce_indicator [Symbol, Increase::Models::CardPayment::Element::CardDecline::NetworkDetails::Visa::ElectronicCommerceIndicator, nil]
              #     For electronic commerce transactions, this identifies the level of security used
              #     in obtaining the customer's payment credential. For mail or telephone order
              #     transactions, identifies the type of mail or telephone order.
              #
              #   @param fleet [Increase::Models::CardPayment::Element::CardDecline::NetworkDetails::Visa::Fleet, nil]
              #     Fleet details reported by the merchant with the authorization request. The
              #     quantity and type of fuel are not known until fueling completes and are reported
              #     on the Card Fuel Confirmation and Card Settlement.
              #
              #   @param point_of_service_entry_mode [Symbol, Increase::Models::CardPayment::Element::CardDecline::NetworkDetails::Visa::PointOfServiceEntryMode, nil]
              #     The method used to enter the cardholder's primary account number and card
              #     expiration date.
              #
              #   @param stand_in_processing_reason [Symbol, Increase::Models::CardPayment::Element::CardDecline::NetworkDetails::Visa::StandInProcessingReason, nil]
              #     Only present when `actioner: network`. Describes why a card authorization was
              #     approved or declined by Visa through stand-in processing.
              #
              #   @param terminal_entry_capability [Symbol, Increase::Models::CardPayment::Element::CardDecline::NetworkDetails::Visa::TerminalEntryCapability, nil]
              #     The capability of the terminal being used to read the card. Shows whether a
              #     terminal can e.g., accept chip cards or if it only supports magnetic stripe
              #     reads. This reflects the highest capability of the terminal — for example, a
              #     terminal that supports both chip and magnetic stripe will be identified as
              #     chip-capable.

              # For electronic commerce transactions, this identifies the level of security used
              # in obtaining the customer's payment credential. For mail or telephone order
              # transactions, identifies the type of mail or telephone order.
              #
              # @see Increase::Models::CardPayment::Element::CardDecline::NetworkDetails::Visa#electronic_commerce_indicator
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

              # @see Increase::Models::CardPayment::Element::CardDecline::NetworkDetails::Visa#fleet
              class Fleet < Increase::Internal::Type::BaseModel
                # @!attribute driver_or_vehicle_identifier
                #   The driver or vehicle identifier entered at the terminal.
                #
                #   @return [String, nil]
                required :driver_or_vehicle_identifier, String, nil?: true

                # @!attribute odometer_reading
                #   The odometer reading entered at the terminal.
                #
                #   @return [Integer, nil]
                required :odometer_reading, Integer, nil?: true

                # @!method initialize(driver_or_vehicle_identifier:, odometer_reading:)
                #   Fleet details reported by the merchant with the authorization request. The
                #   quantity and type of fuel are not known until fueling completes and are reported
                #   on the Card Fuel Confirmation and Card Settlement.
                #
                #   @param driver_or_vehicle_identifier [String, nil]
                #     The driver or vehicle identifier entered at the terminal.
                #
                #   @param odometer_reading [Integer, nil] The odometer reading entered at the terminal.
              end

              # The method used to enter the cardholder's primary account number and card
              # expiration date.
              #
              # @see Increase::Models::CardPayment::Element::CardDecline::NetworkDetails::Visa#point_of_service_entry_mode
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
              # @see Increase::Models::CardPayment::Element::CardDecline::NetworkDetails::Visa#stand_in_processing_reason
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
              # @see Increase::Models::CardPayment::Element::CardDecline::NetworkDetails::Visa#terminal_entry_capability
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

          # @see Increase::Models::CardPayment::Element::CardDecline#network_identifiers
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

          # The processing category describes the intent behind the authorization, such as
          # whether it was used for bill payments or an automatic fuel dispenser.
          #
          # @see Increase::Models::CardPayment::Element::CardDecline#processing_category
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

          # This is present if a specific decline reason was given in the real-time
          # decision.
          #
          # @see Increase::Models::CardPayment::Element::CardDecline#real_time_decision_reason
          module RealTimeDecisionReason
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

          # Why the transaction was declined.
          #
          # @see Increase::Models::CardPayment::Element::CardDecline#reason
          module Reason
            extend Increase::Internal::Type::Enum

            # The account has been closed.
            ACCOUNT_CLOSED = :account_closed

            # The Card was not active.
            CARD_NOT_ACTIVE = :card_not_active

            # The Card has been canceled.
            CARD_CANCELED = :card_canceled

            # The Physical Card was not active.
            PHYSICAL_CARD_NOT_ACTIVE = :physical_card_not_active

            # The account's entity was not active.
            ENTITY_NOT_ACTIVE = :entity_not_active

            # The account was inactive.
            GROUP_LOCKED = :group_locked

            # The Card's Account did not have a sufficient available balance.
            INSUFFICIENT_FUNDS = :insufficient_funds

            # The given CVV2 did not match the card's value.
            CVV2_MISMATCH = :cvv2_mismatch

            # The given PIN did not match the card's value.
            PIN_MISMATCH = :pin_mismatch

            # The given expiration date did not match the card's value. Only applies when a CVV2 is present.
            CARD_EXPIRATION_MISMATCH = :card_expiration_mismatch

            # The attempted card transaction is not allowed per Increase's terms.
            TRANSACTION_NOT_ALLOWED = :transaction_not_allowed

            # The transaction was blocked by a limit or an authorization control.
            BREACHES_LIMIT = :breaches_limit

            # Your application declined the transaction via webhook.
            WEBHOOK_DECLINED = :webhook_declined

            # Your application webhook did not respond without the required timeout.
            WEBHOOK_TIMED_OUT = :webhook_timed_out

            # Declined by stand-in processing.
            DECLINED_BY_STAND_IN_PROCESSING = :declined_by_stand_in_processing

            # The card read had an invalid CVV or dCVV.
            INVALID_PHYSICAL_CARD = :invalid_physical_card

            # The original card authorization for this incremental authorization does not exist.
            MISSING_ORIGINAL_AUTHORIZATION = :missing_original_authorization

            # The card's authorization request cryptogram was invalid. The cryptogram can be from a physical card or a Digital Wallet Token purchase.
            INVALID_CRYPTOGRAM = :invalid_cryptogram

            # The transaction was declined because the 3DS authentication failed.
            FAILED_3DS_AUTHENTICATION = :failed_3ds_authentication

            # The transaction was suspected to be used by a card tester to test for valid card numbers.
            SUSPECTED_CARD_TESTING = :suspected_card_testing

            # The transaction was suspected to be fraudulent. Please reach out to support@increase.com for more information.
            SUSPECTED_FRAUD = :suspected_fraud

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          class SchemeFee < Increase::Internal::Type::BaseModel
            # @!attribute amount
            #   The fee amount given as a string containing a decimal number.
            #
            #   @return [String]
            required :amount, String

            # @!attribute created_at
            #   The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) time at which the fee was
            #   created.
            #
            #   @return [Time]
            required :created_at, Time

            # @!attribute currency
            #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the fee
            #   reimbursement.
            #
            #   @return [Symbol, Increase::Models::CardPayment::Element::CardDecline::SchemeFee::Currency]
            required :currency, enum: -> { Increase::CardPayment::Element::CardDecline::SchemeFee::Currency }

            # @!attribute fee_type
            #   The type of fee being assessed.
            #
            #   @return [Symbol, Increase::Models::CardPayment::Element::CardDecline::SchemeFee::FeeType]
            required :fee_type, enum: -> { Increase::CardPayment::Element::CardDecline::SchemeFee::FeeType }

            # @!attribute fixed_component
            #   The fixed component of the fee, if applicable, given in major units of the fee
            #   amount.
            #
            #   @return [String, nil]
            required :fixed_component, String, nil?: true

            # @!attribute variable_rate
            #   The variable rate component of the fee, if applicable, given as a decimal (e.g.,
            #   0.015 for 1.5%).
            #
            #   @return [String, nil]
            required :variable_rate, String, nil?: true

            # @!method initialize(amount:, created_at:, currency:, fee_type:, fixed_component:, variable_rate:)
            #   @param amount [String] The fee amount given as a string containing a decimal number.
            #
            #   @param created_at [Time]
            #     The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) time at which the fee was
            #     created.
            #
            #   @param currency [Symbol, Increase::Models::CardPayment::Element::CardDecline::SchemeFee::Currency]
            #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the fee
            #     reimbursement.
            #
            #   @param fee_type [Symbol, Increase::Models::CardPayment::Element::CardDecline::SchemeFee::FeeType]
            #     The type of fee being assessed.
            #
            #   @param fixed_component [String, nil]
            #     The fixed component of the fee, if applicable, given in major units of the fee
            #     amount.
            #
            #   @param variable_rate [String, nil]
            #     The variable rate component of the fee, if applicable, given as a decimal (e.g.,
            #     0.015 for 1.5%).

            # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the fee
            # reimbursement.
            #
            # @see Increase::Models::CardPayment::Element::CardDecline::SchemeFee#currency
            module Currency
              extend Increase::Internal::Type::Enum

              # US Dollar (USD)
              USD = :USD

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # The type of fee being assessed.
            #
            # @see Increase::Models::CardPayment::Element::CardDecline::SchemeFee#fee_type
            module FeeType
              extend Increase::Internal::Type::Enum

              # International Service Assessment (ISA) single-currency is a fee assessed by the card network for cross-border transactions presented and settled in the same currency.
              VISA_INTERNATIONAL_SERVICE_ASSESSMENT_SINGLE_CURRENCY =
                :visa_international_service_assessment_single_currency

              # International Service Assessment (ISA) cross-currency is a fee assessed by the card network for cross-border transactions presented and settled in different currencies.
              VISA_INTERNATIONAL_SERVICE_ASSESSMENT_CROSS_CURRENCY =
                :visa_international_service_assessment_cross_currency

              # Activity and charges for Visa Settlement System processing for POS (Point-Of-Sale) authorization transactions. Authorization is the process of approving or declining the transaction amount specified. The fee is assessed to the Issuer.
              VISA_AUTHORIZATION_DOMESTIC_POINT_OF_SALE = :visa_authorization_domestic_point_of_sale

              # Activity and charges for Visa Settlement System processing for POS (Point-Of-Sale) International authorization transactions. Authorization is the process of approving or declining the transaction amount specified. The fee is assessed to the Issuer.
              VISA_AUTHORIZATION_INTERNATIONAL_POINT_OF_SALE = :visa_authorization_international_point_of_sale

              # Activity and charges for Visa Settlement System processing for Canada Region POS (Point-of-Sale) authorization transactions. Authorization is the process of approving or declining the transaction amount specified.
              VISA_AUTHORIZATION_CANADA_POINT_OF_SALE = :visa_authorization_canada_point_of_sale

              # Activity only for Visa Settlement System authorization processing of POS (Point-Of-Sale) reversal transactions. Authorization reversal represents a VSS message that undoes the complete or partial actions of a previous authorization request.
              VISA_AUTHORIZATION_REVERSAL_POINT_OF_SALE = :visa_authorization_reversal_point_of_sale

              # Activity only for Visa Settlement System authorization processing of POS (Point-Of-Sale) International reversal transactions. Authorization reversal represents a VSS message that undoes the complete or partial actions of a previous authorization request.
              VISA_AUTHORIZATION_REVERSAL_INTERNATIONAL_POINT_OF_SALE =
                :visa_authorization_reversal_international_point_of_sale

              # A per Address Verification Service (AVS) result fee. Applies to all usable AVS result codes.
              VISA_AUTHORIZATION_ADDRESS_VERIFICATION_SERVICE = :visa_authorization_address_verification_service

              # Advanced Authorization is a fraud detection tool that monitors and risk evaluates 100 percent of US VisaNet authorizations in real-time. Activity related to Purchase (includes Signature Authenticated Visa and PIN Authenticated Visa Debit (PAVD) transactions) and ATM transactions.
              VISA_ADVANCED_AUTHORIZATION = :visa_advanced_authorization

              # Issuer Transactions Visa represents a charge based on total actual monthly processing (Visa transactions only) through a VisaNet Access Point (VAP). Charges are assessed to the processor for each VisaNet Access Point.
              VISA_MESSAGE_TRANSMISSION = :visa_message_transmission

              # Activity, per inquiry, related to the domestic Issuer for Account Number Verification.
              VISA_ACCOUNT_VERIFICATION_DOMESTIC = :visa_account_verification_domestic

              # Activity, per inquiry, related to the international Issuer for Account Number Verification.
              VISA_ACCOUNT_VERIFICATION_INTERNATIONAL = :visa_account_verification_international

              # Activity, per inquiry, related to the US-Canada Issuer for Account Number Verification.
              VISA_ACCOUNT_VERIFICATION_CANADA = :visa_account_verification_canada

              # The Corporate Acceptance Fee is charged to issuers and is based on the monthly sales volume on Commercial and Government Debit, Prepaid, Credit, Charge, or Deferred Debit card transactions.
              VISA_CORPORATE_ACCEPTANCE_FEE = :visa_corporate_acceptance_fee

              # The Consumer Debit Acceptance Fee is charged to issuers and is based on the monthly sales volume of Consumer Debit or Prepaid card transactions. The cashback portion of a Debit and Prepaid card transaction is excluded from the sales volume calculation.
              VISA_CONSUMER_DEBIT_ACCEPTANCE_FEE = :visa_consumer_debit_acceptance_fee

              # The Business Acceptance Fee is charged to issuers and is based on the monthly sales volume on Business Debit, Prepaid, Credit, Charge, or Deferred Debit card transactions. The cashback portion is included in the sales volume calculation with the exception of a Debit and Prepaid card transactions.
              VISA_BUSINESS_DEBIT_ACCEPTANCE_FEE = :visa_business_debit_acceptance_fee

              # The Business Credit Acceptance Fee is charged to issuers and is based on the monthly sales volume on Business Credit card transactions.
              VISA_BUSINESS_CREDIT_ACCEPTANCE_FEE = :visa_business_credit_acceptance_fee

              # The Purchasing Card Acceptance Fee is charged to issuers and is based on the monthly sales volume on Commercial and Government Debit, Prepaid, Credit, Charge, or Deferred Debit card transactions.
              VISA_PURCHASING_ACCEPTANCE_FEE = :visa_purchasing_acceptance_fee

              # Activity and fees for the processing of a sales draft original for a purchase transaction.
              VISA_PURCHASE_DOMESTIC = :visa_purchase_domestic

              # Activity and fees for the processing of an international sales draft original for a purchase transaction.
              VISA_PURCHASE_INTERNATIONAL = :visa_purchase_international

              # Apple Pay Credit Product Token Purchase Original Transactions. This fee is billed by Visa on behalf of Apple Inc. for Apple Pay transactions.
              VISA_CREDIT_PURCHASE_TOKEN = :visa_credit_purchase_token

              # Apple Pay Debit Product Token Purchase Original Transactions. This fee is billed by Visa on behalf of Apple Inc. for Apple Pay transactions.
              VISA_DEBIT_PURCHASE_TOKEN = :visa_debit_purchase_token

              # A per transaction fee assessed for Base II financial draft - Issuer.
              VISA_CLEARING_TRANSMISSION = :visa_clearing_transmission

              # Issuer charge for Non-Financial OCT/AFT Authorization 0100 and Declined Financial OCT/AFT 0200 transactions.
              VISA_DIRECT_AUTHORIZATION = :visa_direct_authorization

              # Data processing charge for Visa Direct OCTs for all business application identifiers (BAIs) other than money transfer-bank initiated (BI). BASE II transactions.
              VISA_DIRECT_TRANSACTION_DOMESTIC = :visa_direct_transaction_domestic

              # Issuer card service fee for Commercial Credit cards.
              VISA_SERVICE_COMMERCIAL_CREDIT = :visa_service_commercial_credit

              # Issuer Advertising Service Fee for Commercial Credit cards.
              VISA_ADVERTISING_SERVICE_COMMERCIAL_CREDIT = :visa_advertising_service_commercial_credit

              # Issuer Community Growth Acceleration Program Fee.
              VISA_COMMUNITY_GROWTH_ACCELERATION_PROGRAM = :visa_community_growth_acceleration_program

              # Issuer Processing Guarantee for Commercial Credit cards.
              VISA_PROCESSING_GUARANTEE_COMMERCIAL_CREDIT = :visa_processing_guarantee_commercial_credit

              # Activity and fees for the processing of an original cash withdrawal at a domestic ATM.
              VISA_ATM_CASH_WITHDRAWAL_DOMESTIC = :visa_atm_cash_withdrawal_domestic

              # Activity and fees for the processing of an original cash withdrawal at an international ATM.
              VISA_ATM_CASH_WITHDRAWAL_INTERNATIONAL = :visa_atm_cash_withdrawal_international

              # Activity and fees for the processing of an original deposit at a domestic ATM.
              VISA_ATM_CASH_DEPOSIT_DOMESTIC = :visa_atm_cash_deposit_domestic

              # Pulse Switch Fee is a fee charged by the Pulse network for processing transactions on its network.
              PULSE_SWITCH_FEE = :pulse_switch_fee

              # Pulse Switch Fee Credit is a credit of the Pulse Switch Fee charged for an authorization that was subsequently reversed in full.
              PULSE_SWITCH_FEE_CREDIT = :pulse_switch_fee_credit

              # Pulse Tokenization Fee is a fee charged by the Pulse network for processing tokenized transactions on its network.
              PULSE_TOKENIZATION_FEE = :pulse_tokenization_fee

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # @see Increase::Models::CardPayment::Element::CardDecline#verification
          class Verification < Increase::Internal::Type::BaseModel
            # @!attribute card_verification_code
            #   Fields related to verification of the Card Verification Code, a 3-digit code on
            #   the back of the card.
            #
            #   @return [Increase::Models::CardPayment::Element::CardDecline::Verification::CardVerificationCode]
            required :card_verification_code,
                     -> { Increase::CardPayment::Element::CardDecline::Verification::CardVerificationCode }

            # @!attribute cardholder_address
            #   Cardholder address provided in the authorization request and the address on file
            #   we verified it against.
            #
            #   @return [Increase::Models::CardPayment::Element::CardDecline::Verification::CardholderAddress]
            required :cardholder_address,
                     -> { Increase::CardPayment::Element::CardDecline::Verification::CardholderAddress }

            # @!attribute cardholder_name
            #   Cardholder name provided in the authorization request.
            #
            #   @return [Increase::Models::CardPayment::Element::CardDecline::Verification::CardholderName, nil]
            required :cardholder_name,
                     -> { Increase::CardPayment::Element::CardDecline::Verification::CardholderName },
                     nil?: true

            # @!method initialize(card_verification_code:, cardholder_address:, cardholder_name:)
            #   Fields related to verification of cardholder-provided values.
            #
            #   @param card_verification_code [Increase::Models::CardPayment::Element::CardDecline::Verification::CardVerificationCode]
            #     Fields related to verification of the Card Verification Code, a 3-digit code on
            #     the back of the card.
            #
            #   @param cardholder_address [Increase::Models::CardPayment::Element::CardDecline::Verification::CardholderAddress]
            #     Cardholder address provided in the authorization request and the address on file
            #     we verified it against.
            #
            #   @param cardholder_name [Increase::Models::CardPayment::Element::CardDecline::Verification::CardholderName, nil]
            #     Cardholder name provided in the authorization request.

            # @see Increase::Models::CardPayment::Element::CardDecline::Verification#card_verification_code
            class CardVerificationCode < Increase::Internal::Type::BaseModel
              # @!attribute result
              #   The result of verifying the Card Verification Code.
              #
              #   @return [Symbol, Increase::Models::CardPayment::Element::CardDecline::Verification::CardVerificationCode::Result]
              required :result,
                       enum: -> { Increase::CardPayment::Element::CardDecline::Verification::CardVerificationCode::Result }

              # @!method initialize(result:)
              #   Fields related to verification of the Card Verification Code, a 3-digit code on
              #   the back of the card.
              #
              #   @param result [Symbol, Increase::Models::CardPayment::Element::CardDecline::Verification::CardVerificationCode::Result]
              #     The result of verifying the Card Verification Code.

              # The result of verifying the Card Verification Code.
              #
              # @see Increase::Models::CardPayment::Element::CardDecline::Verification::CardVerificationCode#result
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

            # @see Increase::Models::CardPayment::Element::CardDecline::Verification#cardholder_address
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
              #   @return [Symbol, Increase::Models::CardPayment::Element::CardDecline::Verification::CardholderAddress::Result]
              required :result,
                       enum: -> { Increase::CardPayment::Element::CardDecline::Verification::CardholderAddress::Result }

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
              #   @param result [Symbol, Increase::Models::CardPayment::Element::CardDecline::Verification::CardholderAddress::Result]
              #     The address verification result returned to the card network.

              # The address verification result returned to the card network.
              #
              # @see Increase::Models::CardPayment::Element::CardDecline::Verification::CardholderAddress#result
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

            # @see Increase::Models::CardPayment::Element::CardDecline::Verification#cardholder_name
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

        # @see Increase::Models::CardPayment::Element#card_financial
        class CardFinancial < Increase::Internal::Type::BaseModel
          # @!attribute id
          #   The Card Financial identifier.
          #
          #   @return [String]
          required :id, String

          # @!attribute actioner
          #   Whether this financial was approved by Increase, the card network through a
          #   completion advice or through stand-in processing, or the user through a
          #   real-time decision.
          #
          #   @return [Symbol, Increase::Models::CardPayment::Element::CardFinancial::Actioner]
          required :actioner, enum: -> { Increase::CardPayment::Element::CardFinancial::Actioner }

          # @!attribute additional_amounts
          #   Additional amounts associated with the card authorization, such as ATM surcharge
          #   fees. These are usually a subset of the `amount` field and are used to provide
          #   more detailed information about the transaction.
          #
          #   @return [Increase::Models::CardPayment::Element::CardFinancial::AdditionalAmounts]
          required :additional_amounts, -> { Increase::CardPayment::Element::CardFinancial::AdditionalAmounts }

          # @!attribute amount
          #   The pending amount in the minor unit of the transaction's currency. For dollars,
          #   for example, this is cents.
          #
          #   @return [Integer]
          required :amount, Integer

          # @!attribute card_payment_id
          #   The ID of the Card Payment this transaction belongs to.
          #
          #   @return [String]
          required :card_payment_id, String

          # @!attribute currency
          #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
          #   transaction's currency.
          #
          #   @return [Symbol, Increase::Models::CardPayment::Element::CardFinancial::Currency]
          required :currency, enum: -> { Increase::CardPayment::Element::CardFinancial::Currency }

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
          #   @return [Symbol, Increase::Models::CardPayment::Element::CardFinancial::Direction]
          required :direction, enum: -> { Increase::CardPayment::Element::CardFinancial::Direction }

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
          #   @return [Increase::Models::CardPayment::Element::CardFinancial::NetworkDetails]
          required :network_details, -> { Increase::CardPayment::Element::CardFinancial::NetworkDetails }

          # @!attribute network_identifiers
          #   Network-specific identifiers for a specific request or transaction.
          #
          #   @return [Increase::Models::CardPayment::Element::CardFinancial::NetworkIdentifiers]
          required :network_identifiers, -> { Increase::CardPayment::Element::CardFinancial::NetworkIdentifiers }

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

          # @!attribute presentment_amount
          #   The pending amount in the minor unit of the transaction's presentment currency.
          #
          #   @return [Integer]
          required :presentment_amount, Integer

          # @!attribute presentment_currency
          #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
          #   transaction's presentment currency.
          #
          #   @return [String]
          required :presentment_currency, String

          # @!attribute processing_category
          #   The processing category describes the intent behind the financial, such as
          #   whether it was used for bill payments or an automatic fuel dispenser.
          #
          #   @return [Symbol, Increase::Models::CardPayment::Element::CardFinancial::ProcessingCategory]
          required :processing_category,
                   enum: -> { Increase::CardPayment::Element::CardFinancial::ProcessingCategory }

          # @!attribute real_time_decision_id
          #   The identifier of the Real-Time Decision sent to approve or decline this
          #   transaction.
          #
          #   @return [String, nil]
          required :real_time_decision_id, String, nil?: true

          # @!attribute scheme_fees
          #   The scheme fees associated with this card financial.
          #
          #   @return [Array<Increase::Models::CardPayment::Element::CardFinancial::SchemeFee>]
          required :scheme_fees,
                   -> { Increase::Internal::Type::ArrayOf[Increase::CardPayment::Element::CardFinancial::SchemeFee] }

          # @!attribute terminal_id
          #   The terminal identifier (commonly abbreviated as TID) of the terminal the card
          #   is transacting with.
          #
          #   @return [String, nil]
          required :terminal_id, String, nil?: true

          # @!attribute transaction_id
          #   The identifier of the Transaction associated with this Transaction.
          #
          #   @return [String]
          required :transaction_id, String

          # @!attribute type
          #   A constant representing the object's type. For this resource it will always be
          #   `card_financial`.
          #
          #   @return [Symbol, Increase::Models::CardPayment::Element::CardFinancial::Type]
          required :type, enum: -> { Increase::CardPayment::Element::CardFinancial::Type }

          # @!attribute verification
          #   Fields related to verification of cardholder-provided values.
          #
          #   @return [Increase::Models::CardPayment::Element::CardFinancial::Verification]
          required :verification, -> { Increase::CardPayment::Element::CardFinancial::Verification }

          # @!method initialize(id:, actioner:, additional_amounts:, amount:, card_payment_id:, currency:, digital_wallet_token_id:, direction:, merchant_acceptor_id:, merchant_category_code:, merchant_city:, merchant_country:, merchant_descriptor:, merchant_postal_code:, merchant_state:, network_details:, network_identifiers:, network_risk_score:, physical_card_id:, presentment_amount:, presentment_currency:, processing_category:, real_time_decision_id:, scheme_fees:, terminal_id:, transaction_id:, type:, verification:)
          #   A Card Financial object. This field will be present in the JSON response if and
          #   only if `category` is equal to `card_financial`. Card Financials are card
          #   transactions that have cleared and settled. Unlike a Card Settlement, which
          #   clears a previous authorization, a Card Financial is usually authorized and
          #   cleared in a single message. On single-message networks, an acquirer can instead
          #   send an authorization followed by a non-declinable advice to complete it. In
          #   that case, the Card Financial has an `actioner` of `network` and completes the
          #   earlier Card Authorization on the same Card Payment.
          #
          #   @param id [String] The Card Financial identifier.
          #
          #   @param actioner [Symbol, Increase::Models::CardPayment::Element::CardFinancial::Actioner]
          #     Whether this financial was approved by Increase, the card network through a
          #     completion advice or through stand-in processing, or the user through a
          #     real-time decision.
          #
          #   @param additional_amounts [Increase::Models::CardPayment::Element::CardFinancial::AdditionalAmounts]
          #     Additional amounts associated with the card authorization, such as ATM surcharge
          #     fees. These are usually a subset of the `amount` field and are used to provide
          #     more detailed information about the transaction.
          #
          #   @param amount [Integer]
          #     The pending amount in the minor unit of the transaction's currency. For dollars,
          #     for example, this is cents.
          #
          #   @param card_payment_id [String] The ID of the Card Payment this transaction belongs to.
          #
          #   @param currency [Symbol, Increase::Models::CardPayment::Element::CardFinancial::Currency]
          #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
          #     transaction's currency.
          #
          #   @param digital_wallet_token_id [String, nil]
          #     If the authorization was made via a Digital Wallet Token (such as an Apple Pay
          #     purchase), the identifier of the token that was used.
          #
          #   @param direction [Symbol, Increase::Models::CardPayment::Element::CardFinancial::Direction]
          #     The direction describes the direction the funds will move, either from the
          #     cardholder to the merchant or from the merchant to the cardholder.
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
          #   @param network_details [Increase::Models::CardPayment::Element::CardFinancial::NetworkDetails]
          #     Fields specific to the `network`.
          #
          #   @param network_identifiers [Increase::Models::CardPayment::Element::CardFinancial::NetworkIdentifiers]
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
          #   @param presentment_amount [Integer]
          #     The pending amount in the minor unit of the transaction's presentment currency.
          #
          #   @param presentment_currency [String]
          #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
          #     transaction's presentment currency.
          #
          #   @param processing_category [Symbol, Increase::Models::CardPayment::Element::CardFinancial::ProcessingCategory]
          #     The processing category describes the intent behind the financial, such as
          #     whether it was used for bill payments or an automatic fuel dispenser.
          #
          #   @param real_time_decision_id [String, nil]
          #     The identifier of the Real-Time Decision sent to approve or decline this
          #     transaction.
          #
          #   @param scheme_fees [Array<Increase::Models::CardPayment::Element::CardFinancial::SchemeFee>]
          #     The scheme fees associated with this card financial.
          #
          #   @param terminal_id [String, nil]
          #     The terminal identifier (commonly abbreviated as TID) of the terminal the card
          #     is transacting with.
          #
          #   @param transaction_id [String] The identifier of the Transaction associated with this Transaction.
          #
          #   @param type [Symbol, Increase::Models::CardPayment::Element::CardFinancial::Type]
          #     A constant representing the object's type. For this resource it will always be
          #     `card_financial`.
          #
          #   @param verification [Increase::Models::CardPayment::Element::CardFinancial::Verification]
          #     Fields related to verification of cardholder-provided values.

          # Whether this financial was approved by Increase, the card network through a
          # completion advice or through stand-in processing, or the user through a
          # real-time decision.
          #
          # @see Increase::Models::CardPayment::Element::CardFinancial#actioner
          module Actioner
            extend Increase::Internal::Type::Enum

            # This object was actioned by the user through a real-time decision.
            USER = :user

            # This object was actioned by Increase without user intervention.
            INCREASE = :increase

            # This object was actioned by the network, through stand-in processing.
            NETWORK = :network

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see Increase::Models::CardPayment::Element::CardFinancial#additional_amounts
          class AdditionalAmounts < Increase::Internal::Type::BaseModel
            # @!attribute clinic
            #   The part of this transaction amount that was for clinic-related services.
            #
            #   @return [Increase::Models::CardPayment::Element::CardFinancial::AdditionalAmounts::Clinic, nil]
            required :clinic,
                     -> { Increase::CardPayment::Element::CardFinancial::AdditionalAmounts::Clinic },
                     nil?: true

            # @!attribute dental
            #   The part of this transaction amount that was for dental-related services.
            #
            #   @return [Increase::Models::CardPayment::Element::CardFinancial::AdditionalAmounts::Dental, nil]
            required :dental,
                     -> { Increase::CardPayment::Element::CardFinancial::AdditionalAmounts::Dental },
                     nil?: true

            # @!attribute original
            #   The original pre-authorized amount.
            #
            #   @return [Increase::Models::CardPayment::Element::CardFinancial::AdditionalAmounts::Original, nil]
            required :original,
                     -> { Increase::CardPayment::Element::CardFinancial::AdditionalAmounts::Original },
                     nil?: true

            # @!attribute prescription
            #   The part of this transaction amount that was for healthcare prescriptions.
            #
            #   @return [Increase::Models::CardPayment::Element::CardFinancial::AdditionalAmounts::Prescription, nil]
            required :prescription,
                     -> { Increase::CardPayment::Element::CardFinancial::AdditionalAmounts::Prescription },
                     nil?: true

            # @!attribute surcharge
            #   The surcharge amount charged for this transaction by the merchant.
            #
            #   @return [Increase::Models::CardPayment::Element::CardFinancial::AdditionalAmounts::Surcharge, nil]
            required :surcharge,
                     -> { Increase::CardPayment::Element::CardFinancial::AdditionalAmounts::Surcharge },
                     nil?: true

            # @!attribute total_cumulative
            #   The total amount of a series of incremental authorizations, optionally provided.
            #
            #   @return [Increase::Models::CardPayment::Element::CardFinancial::AdditionalAmounts::TotalCumulative, nil]
            required :total_cumulative,
                     -> { Increase::CardPayment::Element::CardFinancial::AdditionalAmounts::TotalCumulative },
                     nil?: true

            # @!attribute total_healthcare
            #   The total amount of healthcare-related additional amounts.
            #
            #   @return [Increase::Models::CardPayment::Element::CardFinancial::AdditionalAmounts::TotalHealthcare, nil]
            required :total_healthcare,
                     -> { Increase::CardPayment::Element::CardFinancial::AdditionalAmounts::TotalHealthcare },
                     nil?: true

            # @!attribute transit
            #   The part of this transaction amount that was for transit-related services.
            #
            #   @return [Increase::Models::CardPayment::Element::CardFinancial::AdditionalAmounts::Transit, nil]
            required :transit,
                     -> { Increase::CardPayment::Element::CardFinancial::AdditionalAmounts::Transit },
                     nil?: true

            # @!attribute unknown
            #   An unknown additional amount.
            #
            #   @return [Increase::Models::CardPayment::Element::CardFinancial::AdditionalAmounts::Unknown, nil]
            required :unknown,
                     -> { Increase::CardPayment::Element::CardFinancial::AdditionalAmounts::Unknown },
                     nil?: true

            # @!attribute vision
            #   The part of this transaction amount that was for vision-related services.
            #
            #   @return [Increase::Models::CardPayment::Element::CardFinancial::AdditionalAmounts::Vision, nil]
            required :vision,
                     -> { Increase::CardPayment::Element::CardFinancial::AdditionalAmounts::Vision },
                     nil?: true

            # @!method initialize(clinic:, dental:, original:, prescription:, surcharge:, total_cumulative:, total_healthcare:, transit:, unknown:, vision:)
            #   Additional amounts associated with the card authorization, such as ATM surcharge
            #   fees. These are usually a subset of the `amount` field and are used to provide
            #   more detailed information about the transaction.
            #
            #   @param clinic [Increase::Models::CardPayment::Element::CardFinancial::AdditionalAmounts::Clinic, nil]
            #     The part of this transaction amount that was for clinic-related services.
            #
            #   @param dental [Increase::Models::CardPayment::Element::CardFinancial::AdditionalAmounts::Dental, nil]
            #     The part of this transaction amount that was for dental-related services.
            #
            #   @param original [Increase::Models::CardPayment::Element::CardFinancial::AdditionalAmounts::Original, nil]
            #     The original pre-authorized amount.
            #
            #   @param prescription [Increase::Models::CardPayment::Element::CardFinancial::AdditionalAmounts::Prescription, nil]
            #     The part of this transaction amount that was for healthcare prescriptions.
            #
            #   @param surcharge [Increase::Models::CardPayment::Element::CardFinancial::AdditionalAmounts::Surcharge, nil]
            #     The surcharge amount charged for this transaction by the merchant.
            #
            #   @param total_cumulative [Increase::Models::CardPayment::Element::CardFinancial::AdditionalAmounts::TotalCumulative, nil]
            #     The total amount of a series of incremental authorizations, optionally provided.
            #
            #   @param total_healthcare [Increase::Models::CardPayment::Element::CardFinancial::AdditionalAmounts::TotalHealthcare, nil]
            #     The total amount of healthcare-related additional amounts.
            #
            #   @param transit [Increase::Models::CardPayment::Element::CardFinancial::AdditionalAmounts::Transit, nil]
            #     The part of this transaction amount that was for transit-related services.
            #
            #   @param unknown [Increase::Models::CardPayment::Element::CardFinancial::AdditionalAmounts::Unknown, nil]
            #     An unknown additional amount.
            #
            #   @param vision [Increase::Models::CardPayment::Element::CardFinancial::AdditionalAmounts::Vision, nil]
            #     The part of this transaction amount that was for vision-related services.

            # @see Increase::Models::CardPayment::Element::CardFinancial::AdditionalAmounts#clinic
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

            # @see Increase::Models::CardPayment::Element::CardFinancial::AdditionalAmounts#dental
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

            # @see Increase::Models::CardPayment::Element::CardFinancial::AdditionalAmounts#original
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

            # @see Increase::Models::CardPayment::Element::CardFinancial::AdditionalAmounts#prescription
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

            # @see Increase::Models::CardPayment::Element::CardFinancial::AdditionalAmounts#surcharge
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

            # @see Increase::Models::CardPayment::Element::CardFinancial::AdditionalAmounts#total_cumulative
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

            # @see Increase::Models::CardPayment::Element::CardFinancial::AdditionalAmounts#total_healthcare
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

            # @see Increase::Models::CardPayment::Element::CardFinancial::AdditionalAmounts#transit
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

            # @see Increase::Models::CardPayment::Element::CardFinancial::AdditionalAmounts#unknown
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

            # @see Increase::Models::CardPayment::Element::CardFinancial::AdditionalAmounts#vision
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

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
          # transaction's currency.
          #
          # @see Increase::Models::CardPayment::Element::CardFinancial#currency
          module Currency
            extend Increase::Internal::Type::Enum

            # US Dollar (USD)
            USD = :USD

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # The direction describes the direction the funds will move, either from the
          # cardholder to the merchant or from the merchant to the cardholder.
          #
          # @see Increase::Models::CardPayment::Element::CardFinancial#direction
          module Direction
            extend Increase::Internal::Type::Enum

            # A regular card authorization where funds are debited from the cardholder.
            SETTLEMENT = :settlement

            # A refund card authorization, sometimes referred to as a credit voucher authorization, where funds are credited to the cardholder.
            REFUND = :refund

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see Increase::Models::CardPayment::Element::CardFinancial#network_details
          class NetworkDetails < Increase::Internal::Type::BaseModel
            # @!attribute category
            #   The payment network used to process this card authorization.
            #
            #   @return [Symbol, Increase::Models::CardPayment::Element::CardFinancial::NetworkDetails::Category]
            required :category, enum: -> { Increase::CardPayment::Element::CardFinancial::NetworkDetails::Category }

            # @!attribute pulse
            #   Fields specific to the `pulse` network.
            #
            #   @return [Increase::Models::CardPayment::Element::CardFinancial::NetworkDetails::Pulse, nil]
            required :pulse,
                     -> {
                       Increase::CardPayment::Element::CardFinancial::NetworkDetails::Pulse
                     },
                     nil?: true

            # @!attribute visa
            #   Fields specific to the `visa` network.
            #
            #   @return [Increase::Models::CardPayment::Element::CardFinancial::NetworkDetails::Visa, nil]
            required :visa,
                     -> {
                       Increase::CardPayment::Element::CardFinancial::NetworkDetails::Visa
                     },
                     nil?: true

            # @!method initialize(category:, pulse:, visa:)
            #   Fields specific to the `network`.
            #
            #   @param category [Symbol, Increase::Models::CardPayment::Element::CardFinancial::NetworkDetails::Category]
            #     The payment network used to process this card authorization.
            #
            #   @param pulse [Increase::Models::CardPayment::Element::CardFinancial::NetworkDetails::Pulse, nil]
            #     Fields specific to the `pulse` network.
            #
            #   @param visa [Increase::Models::CardPayment::Element::CardFinancial::NetworkDetails::Visa, nil]
            #     Fields specific to the `visa` network.

            # The payment network used to process this card authorization.
            #
            # @see Increase::Models::CardPayment::Element::CardFinancial::NetworkDetails#category
            module Category
              extend Increase::Internal::Type::Enum

              # Visa
              VISA = :visa

              # Pulse
              PULSE = :pulse

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # @see Increase::Models::CardPayment::Element::CardFinancial::NetworkDetails#pulse
            class Pulse < Increase::Internal::Type::BaseModel
              # @!method initialize
              #   Fields specific to the `pulse` network.
            end

            # @see Increase::Models::CardPayment::Element::CardFinancial::NetworkDetails#visa
            class Visa < Increase::Internal::Type::BaseModel
              # @!attribute electronic_commerce_indicator
              #   For electronic commerce transactions, this identifies the level of security used
              #   in obtaining the customer's payment credential. For mail or telephone order
              #   transactions, identifies the type of mail or telephone order.
              #
              #   @return [Symbol, Increase::Models::CardPayment::Element::CardFinancial::NetworkDetails::Visa::ElectronicCommerceIndicator, nil]
              required :electronic_commerce_indicator,
                       enum: -> {
                         Increase::CardPayment::Element::CardFinancial::NetworkDetails::Visa::ElectronicCommerceIndicator
                       },
                       nil?: true

              # @!attribute fleet
              #   Fleet details reported by the merchant with the authorization request. The
              #   quantity and type of fuel are not known until fueling completes and are reported
              #   on the Card Fuel Confirmation and Card Settlement.
              #
              #   @return [Increase::Models::CardPayment::Element::CardFinancial::NetworkDetails::Visa::Fleet, nil]
              required :fleet,
                       -> { Increase::CardPayment::Element::CardFinancial::NetworkDetails::Visa::Fleet },
                       nil?: true

              # @!attribute point_of_service_entry_mode
              #   The method used to enter the cardholder's primary account number and card
              #   expiration date.
              #
              #   @return [Symbol, Increase::Models::CardPayment::Element::CardFinancial::NetworkDetails::Visa::PointOfServiceEntryMode, nil]
              required :point_of_service_entry_mode,
                       enum: -> {
                         Increase::CardPayment::Element::CardFinancial::NetworkDetails::Visa::PointOfServiceEntryMode
                       },
                       nil?: true

              # @!attribute stand_in_processing_reason
              #   Only present when `actioner: network`. Describes why a card authorization was
              #   approved or declined by Visa through stand-in processing.
              #
              #   @return [Symbol, Increase::Models::CardPayment::Element::CardFinancial::NetworkDetails::Visa::StandInProcessingReason, nil]
              required :stand_in_processing_reason,
                       enum: -> {
                         Increase::CardPayment::Element::CardFinancial::NetworkDetails::Visa::StandInProcessingReason
                       },
                       nil?: true

              # @!attribute terminal_entry_capability
              #   The capability of the terminal being used to read the card. Shows whether a
              #   terminal can e.g., accept chip cards or if it only supports magnetic stripe
              #   reads. This reflects the highest capability of the terminal — for example, a
              #   terminal that supports both chip and magnetic stripe will be identified as
              #   chip-capable.
              #
              #   @return [Symbol, Increase::Models::CardPayment::Element::CardFinancial::NetworkDetails::Visa::TerminalEntryCapability, nil]
              required :terminal_entry_capability,
                       enum: -> {
                         Increase::CardPayment::Element::CardFinancial::NetworkDetails::Visa::TerminalEntryCapability
                       },
                       nil?: true

              # @!method initialize(electronic_commerce_indicator:, fleet:, point_of_service_entry_mode:, stand_in_processing_reason:, terminal_entry_capability:)
              #   Fields specific to the `visa` network.
              #
              #   @param electronic_commerce_indicator [Symbol, Increase::Models::CardPayment::Element::CardFinancial::NetworkDetails::Visa::ElectronicCommerceIndicator, nil]
              #     For electronic commerce transactions, this identifies the level of security used
              #     in obtaining the customer's payment credential. For mail or telephone order
              #     transactions, identifies the type of mail or telephone order.
              #
              #   @param fleet [Increase::Models::CardPayment::Element::CardFinancial::NetworkDetails::Visa::Fleet, nil]
              #     Fleet details reported by the merchant with the authorization request. The
              #     quantity and type of fuel are not known until fueling completes and are reported
              #     on the Card Fuel Confirmation and Card Settlement.
              #
              #   @param point_of_service_entry_mode [Symbol, Increase::Models::CardPayment::Element::CardFinancial::NetworkDetails::Visa::PointOfServiceEntryMode, nil]
              #     The method used to enter the cardholder's primary account number and card
              #     expiration date.
              #
              #   @param stand_in_processing_reason [Symbol, Increase::Models::CardPayment::Element::CardFinancial::NetworkDetails::Visa::StandInProcessingReason, nil]
              #     Only present when `actioner: network`. Describes why a card authorization was
              #     approved or declined by Visa through stand-in processing.
              #
              #   @param terminal_entry_capability [Symbol, Increase::Models::CardPayment::Element::CardFinancial::NetworkDetails::Visa::TerminalEntryCapability, nil]
              #     The capability of the terminal being used to read the card. Shows whether a
              #     terminal can e.g., accept chip cards or if it only supports magnetic stripe
              #     reads. This reflects the highest capability of the terminal — for example, a
              #     terminal that supports both chip and magnetic stripe will be identified as
              #     chip-capable.

              # For electronic commerce transactions, this identifies the level of security used
              # in obtaining the customer's payment credential. For mail or telephone order
              # transactions, identifies the type of mail or telephone order.
              #
              # @see Increase::Models::CardPayment::Element::CardFinancial::NetworkDetails::Visa#electronic_commerce_indicator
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

              # @see Increase::Models::CardPayment::Element::CardFinancial::NetworkDetails::Visa#fleet
              class Fleet < Increase::Internal::Type::BaseModel
                # @!attribute driver_or_vehicle_identifier
                #   The driver or vehicle identifier entered at the terminal.
                #
                #   @return [String, nil]
                required :driver_or_vehicle_identifier, String, nil?: true

                # @!attribute odometer_reading
                #   The odometer reading entered at the terminal.
                #
                #   @return [Integer, nil]
                required :odometer_reading, Integer, nil?: true

                # @!method initialize(driver_or_vehicle_identifier:, odometer_reading:)
                #   Fleet details reported by the merchant with the authorization request. The
                #   quantity and type of fuel are not known until fueling completes and are reported
                #   on the Card Fuel Confirmation and Card Settlement.
                #
                #   @param driver_or_vehicle_identifier [String, nil]
                #     The driver or vehicle identifier entered at the terminal.
                #
                #   @param odometer_reading [Integer, nil] The odometer reading entered at the terminal.
              end

              # The method used to enter the cardholder's primary account number and card
              # expiration date.
              #
              # @see Increase::Models::CardPayment::Element::CardFinancial::NetworkDetails::Visa#point_of_service_entry_mode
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
              # @see Increase::Models::CardPayment::Element::CardFinancial::NetworkDetails::Visa#stand_in_processing_reason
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
              # @see Increase::Models::CardPayment::Element::CardFinancial::NetworkDetails::Visa#terminal_entry_capability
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

          # @see Increase::Models::CardPayment::Element::CardFinancial#network_identifiers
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

          # The processing category describes the intent behind the financial, such as
          # whether it was used for bill payments or an automatic fuel dispenser.
          #
          # @see Increase::Models::CardPayment::Element::CardFinancial#processing_category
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

          class SchemeFee < Increase::Internal::Type::BaseModel
            # @!attribute amount
            #   The fee amount given as a string containing a decimal number.
            #
            #   @return [String]
            required :amount, String

            # @!attribute created_at
            #   The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) time at which the fee was
            #   created.
            #
            #   @return [Time]
            required :created_at, Time

            # @!attribute currency
            #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the fee
            #   reimbursement.
            #
            #   @return [Symbol, Increase::Models::CardPayment::Element::CardFinancial::SchemeFee::Currency]
            required :currency, enum: -> { Increase::CardPayment::Element::CardFinancial::SchemeFee::Currency }

            # @!attribute fee_type
            #   The type of fee being assessed.
            #
            #   @return [Symbol, Increase::Models::CardPayment::Element::CardFinancial::SchemeFee::FeeType]
            required :fee_type, enum: -> { Increase::CardPayment::Element::CardFinancial::SchemeFee::FeeType }

            # @!attribute fixed_component
            #   The fixed component of the fee, if applicable, given in major units of the fee
            #   amount.
            #
            #   @return [String, nil]
            required :fixed_component, String, nil?: true

            # @!attribute variable_rate
            #   The variable rate component of the fee, if applicable, given as a decimal (e.g.,
            #   0.015 for 1.5%).
            #
            #   @return [String, nil]
            required :variable_rate, String, nil?: true

            # @!method initialize(amount:, created_at:, currency:, fee_type:, fixed_component:, variable_rate:)
            #   @param amount [String] The fee amount given as a string containing a decimal number.
            #
            #   @param created_at [Time]
            #     The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) time at which the fee was
            #     created.
            #
            #   @param currency [Symbol, Increase::Models::CardPayment::Element::CardFinancial::SchemeFee::Currency]
            #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the fee
            #     reimbursement.
            #
            #   @param fee_type [Symbol, Increase::Models::CardPayment::Element::CardFinancial::SchemeFee::FeeType]
            #     The type of fee being assessed.
            #
            #   @param fixed_component [String, nil]
            #     The fixed component of the fee, if applicable, given in major units of the fee
            #     amount.
            #
            #   @param variable_rate [String, nil]
            #     The variable rate component of the fee, if applicable, given as a decimal (e.g.,
            #     0.015 for 1.5%).

            # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the fee
            # reimbursement.
            #
            # @see Increase::Models::CardPayment::Element::CardFinancial::SchemeFee#currency
            module Currency
              extend Increase::Internal::Type::Enum

              # US Dollar (USD)
              USD = :USD

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # The type of fee being assessed.
            #
            # @see Increase::Models::CardPayment::Element::CardFinancial::SchemeFee#fee_type
            module FeeType
              extend Increase::Internal::Type::Enum

              # International Service Assessment (ISA) single-currency is a fee assessed by the card network for cross-border transactions presented and settled in the same currency.
              VISA_INTERNATIONAL_SERVICE_ASSESSMENT_SINGLE_CURRENCY =
                :visa_international_service_assessment_single_currency

              # International Service Assessment (ISA) cross-currency is a fee assessed by the card network for cross-border transactions presented and settled in different currencies.
              VISA_INTERNATIONAL_SERVICE_ASSESSMENT_CROSS_CURRENCY =
                :visa_international_service_assessment_cross_currency

              # Activity and charges for Visa Settlement System processing for POS (Point-Of-Sale) authorization transactions. Authorization is the process of approving or declining the transaction amount specified. The fee is assessed to the Issuer.
              VISA_AUTHORIZATION_DOMESTIC_POINT_OF_SALE = :visa_authorization_domestic_point_of_sale

              # Activity and charges for Visa Settlement System processing for POS (Point-Of-Sale) International authorization transactions. Authorization is the process of approving or declining the transaction amount specified. The fee is assessed to the Issuer.
              VISA_AUTHORIZATION_INTERNATIONAL_POINT_OF_SALE = :visa_authorization_international_point_of_sale

              # Activity and charges for Visa Settlement System processing for Canada Region POS (Point-of-Sale) authorization transactions. Authorization is the process of approving or declining the transaction amount specified.
              VISA_AUTHORIZATION_CANADA_POINT_OF_SALE = :visa_authorization_canada_point_of_sale

              # Activity only for Visa Settlement System authorization processing of POS (Point-Of-Sale) reversal transactions. Authorization reversal represents a VSS message that undoes the complete or partial actions of a previous authorization request.
              VISA_AUTHORIZATION_REVERSAL_POINT_OF_SALE = :visa_authorization_reversal_point_of_sale

              # Activity only for Visa Settlement System authorization processing of POS (Point-Of-Sale) International reversal transactions. Authorization reversal represents a VSS message that undoes the complete or partial actions of a previous authorization request.
              VISA_AUTHORIZATION_REVERSAL_INTERNATIONAL_POINT_OF_SALE =
                :visa_authorization_reversal_international_point_of_sale

              # A per Address Verification Service (AVS) result fee. Applies to all usable AVS result codes.
              VISA_AUTHORIZATION_ADDRESS_VERIFICATION_SERVICE = :visa_authorization_address_verification_service

              # Advanced Authorization is a fraud detection tool that monitors and risk evaluates 100 percent of US VisaNet authorizations in real-time. Activity related to Purchase (includes Signature Authenticated Visa and PIN Authenticated Visa Debit (PAVD) transactions) and ATM transactions.
              VISA_ADVANCED_AUTHORIZATION = :visa_advanced_authorization

              # Issuer Transactions Visa represents a charge based on total actual monthly processing (Visa transactions only) through a VisaNet Access Point (VAP). Charges are assessed to the processor for each VisaNet Access Point.
              VISA_MESSAGE_TRANSMISSION = :visa_message_transmission

              # Activity, per inquiry, related to the domestic Issuer for Account Number Verification.
              VISA_ACCOUNT_VERIFICATION_DOMESTIC = :visa_account_verification_domestic

              # Activity, per inquiry, related to the international Issuer for Account Number Verification.
              VISA_ACCOUNT_VERIFICATION_INTERNATIONAL = :visa_account_verification_international

              # Activity, per inquiry, related to the US-Canada Issuer for Account Number Verification.
              VISA_ACCOUNT_VERIFICATION_CANADA = :visa_account_verification_canada

              # The Corporate Acceptance Fee is charged to issuers and is based on the monthly sales volume on Commercial and Government Debit, Prepaid, Credit, Charge, or Deferred Debit card transactions.
              VISA_CORPORATE_ACCEPTANCE_FEE = :visa_corporate_acceptance_fee

              # The Consumer Debit Acceptance Fee is charged to issuers and is based on the monthly sales volume of Consumer Debit or Prepaid card transactions. The cashback portion of a Debit and Prepaid card transaction is excluded from the sales volume calculation.
              VISA_CONSUMER_DEBIT_ACCEPTANCE_FEE = :visa_consumer_debit_acceptance_fee

              # The Business Acceptance Fee is charged to issuers and is based on the monthly sales volume on Business Debit, Prepaid, Credit, Charge, or Deferred Debit card transactions. The cashback portion is included in the sales volume calculation with the exception of a Debit and Prepaid card transactions.
              VISA_BUSINESS_DEBIT_ACCEPTANCE_FEE = :visa_business_debit_acceptance_fee

              # The Business Credit Acceptance Fee is charged to issuers and is based on the monthly sales volume on Business Credit card transactions.
              VISA_BUSINESS_CREDIT_ACCEPTANCE_FEE = :visa_business_credit_acceptance_fee

              # The Purchasing Card Acceptance Fee is charged to issuers and is based on the monthly sales volume on Commercial and Government Debit, Prepaid, Credit, Charge, or Deferred Debit card transactions.
              VISA_PURCHASING_ACCEPTANCE_FEE = :visa_purchasing_acceptance_fee

              # Activity and fees for the processing of a sales draft original for a purchase transaction.
              VISA_PURCHASE_DOMESTIC = :visa_purchase_domestic

              # Activity and fees for the processing of an international sales draft original for a purchase transaction.
              VISA_PURCHASE_INTERNATIONAL = :visa_purchase_international

              # Apple Pay Credit Product Token Purchase Original Transactions. This fee is billed by Visa on behalf of Apple Inc. for Apple Pay transactions.
              VISA_CREDIT_PURCHASE_TOKEN = :visa_credit_purchase_token

              # Apple Pay Debit Product Token Purchase Original Transactions. This fee is billed by Visa on behalf of Apple Inc. for Apple Pay transactions.
              VISA_DEBIT_PURCHASE_TOKEN = :visa_debit_purchase_token

              # A per transaction fee assessed for Base II financial draft - Issuer.
              VISA_CLEARING_TRANSMISSION = :visa_clearing_transmission

              # Issuer charge for Non-Financial OCT/AFT Authorization 0100 and Declined Financial OCT/AFT 0200 transactions.
              VISA_DIRECT_AUTHORIZATION = :visa_direct_authorization

              # Data processing charge for Visa Direct OCTs for all business application identifiers (BAIs) other than money transfer-bank initiated (BI). BASE II transactions.
              VISA_DIRECT_TRANSACTION_DOMESTIC = :visa_direct_transaction_domestic

              # Issuer card service fee for Commercial Credit cards.
              VISA_SERVICE_COMMERCIAL_CREDIT = :visa_service_commercial_credit

              # Issuer Advertising Service Fee for Commercial Credit cards.
              VISA_ADVERTISING_SERVICE_COMMERCIAL_CREDIT = :visa_advertising_service_commercial_credit

              # Issuer Community Growth Acceleration Program Fee.
              VISA_COMMUNITY_GROWTH_ACCELERATION_PROGRAM = :visa_community_growth_acceleration_program

              # Issuer Processing Guarantee for Commercial Credit cards.
              VISA_PROCESSING_GUARANTEE_COMMERCIAL_CREDIT = :visa_processing_guarantee_commercial_credit

              # Activity and fees for the processing of an original cash withdrawal at a domestic ATM.
              VISA_ATM_CASH_WITHDRAWAL_DOMESTIC = :visa_atm_cash_withdrawal_domestic

              # Activity and fees for the processing of an original cash withdrawal at an international ATM.
              VISA_ATM_CASH_WITHDRAWAL_INTERNATIONAL = :visa_atm_cash_withdrawal_international

              # Activity and fees for the processing of an original deposit at a domestic ATM.
              VISA_ATM_CASH_DEPOSIT_DOMESTIC = :visa_atm_cash_deposit_domestic

              # Pulse Switch Fee is a fee charged by the Pulse network for processing transactions on its network.
              PULSE_SWITCH_FEE = :pulse_switch_fee

              # Pulse Switch Fee Credit is a credit of the Pulse Switch Fee charged for an authorization that was subsequently reversed in full.
              PULSE_SWITCH_FEE_CREDIT = :pulse_switch_fee_credit

              # Pulse Tokenization Fee is a fee charged by the Pulse network for processing tokenized transactions on its network.
              PULSE_TOKENIZATION_FEE = :pulse_tokenization_fee

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # A constant representing the object's type. For this resource it will always be
          # `card_financial`.
          #
          # @see Increase::Models::CardPayment::Element::CardFinancial#type
          module Type
            extend Increase::Internal::Type::Enum

            CARD_FINANCIAL = :card_financial

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see Increase::Models::CardPayment::Element::CardFinancial#verification
          class Verification < Increase::Internal::Type::BaseModel
            # @!attribute card_verification_code
            #   Fields related to verification of the Card Verification Code, a 3-digit code on
            #   the back of the card.
            #
            #   @return [Increase::Models::CardPayment::Element::CardFinancial::Verification::CardVerificationCode]
            required :card_verification_code,
                     -> { Increase::CardPayment::Element::CardFinancial::Verification::CardVerificationCode }

            # @!attribute cardholder_address
            #   Cardholder address provided in the authorization request and the address on file
            #   we verified it against.
            #
            #   @return [Increase::Models::CardPayment::Element::CardFinancial::Verification::CardholderAddress]
            required :cardholder_address,
                     -> { Increase::CardPayment::Element::CardFinancial::Verification::CardholderAddress }

            # @!attribute cardholder_name
            #   Cardholder name provided in the authorization request.
            #
            #   @return [Increase::Models::CardPayment::Element::CardFinancial::Verification::CardholderName, nil]
            required :cardholder_name,
                     -> { Increase::CardPayment::Element::CardFinancial::Verification::CardholderName },
                     nil?: true

            # @!method initialize(card_verification_code:, cardholder_address:, cardholder_name:)
            #   Fields related to verification of cardholder-provided values.
            #
            #   @param card_verification_code [Increase::Models::CardPayment::Element::CardFinancial::Verification::CardVerificationCode]
            #     Fields related to verification of the Card Verification Code, a 3-digit code on
            #     the back of the card.
            #
            #   @param cardholder_address [Increase::Models::CardPayment::Element::CardFinancial::Verification::CardholderAddress]
            #     Cardholder address provided in the authorization request and the address on file
            #     we verified it against.
            #
            #   @param cardholder_name [Increase::Models::CardPayment::Element::CardFinancial::Verification::CardholderName, nil]
            #     Cardholder name provided in the authorization request.

            # @see Increase::Models::CardPayment::Element::CardFinancial::Verification#card_verification_code
            class CardVerificationCode < Increase::Internal::Type::BaseModel
              # @!attribute result
              #   The result of verifying the Card Verification Code.
              #
              #   @return [Symbol, Increase::Models::CardPayment::Element::CardFinancial::Verification::CardVerificationCode::Result]
              required :result,
                       enum: -> { Increase::CardPayment::Element::CardFinancial::Verification::CardVerificationCode::Result }

              # @!method initialize(result:)
              #   Fields related to verification of the Card Verification Code, a 3-digit code on
              #   the back of the card.
              #
              #   @param result [Symbol, Increase::Models::CardPayment::Element::CardFinancial::Verification::CardVerificationCode::Result]
              #     The result of verifying the Card Verification Code.

              # The result of verifying the Card Verification Code.
              #
              # @see Increase::Models::CardPayment::Element::CardFinancial::Verification::CardVerificationCode#result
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

            # @see Increase::Models::CardPayment::Element::CardFinancial::Verification#cardholder_address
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
              #   @return [Symbol, Increase::Models::CardPayment::Element::CardFinancial::Verification::CardholderAddress::Result]
              required :result,
                       enum: -> { Increase::CardPayment::Element::CardFinancial::Verification::CardholderAddress::Result }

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
              #   @param result [Symbol, Increase::Models::CardPayment::Element::CardFinancial::Verification::CardholderAddress::Result]
              #     The address verification result returned to the card network.

              # The address verification result returned to the card network.
              #
              # @see Increase::Models::CardPayment::Element::CardFinancial::Verification::CardholderAddress#result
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

            # @see Increase::Models::CardPayment::Element::CardFinancial::Verification#cardholder_name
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

        # @see Increase::Models::CardPayment::Element#card_fuel_confirmation
        class CardFuelConfirmation < Increase::Internal::Type::BaseModel
          # @!attribute id
          #   The Card Fuel Confirmation identifier.
          #
          #   @return [String]
          required :id, String

          # @!attribute card_authorization_id
          #   The identifier for the Card Authorization this updates.
          #
          #   @return [String]
          required :card_authorization_id, String

          # @!attribute currency
          #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the increment's
          #   currency.
          #
          #   @return [Symbol, Increase::Models::CardPayment::Element::CardFuelConfirmation::Currency]
          required :currency, enum: -> { Increase::CardPayment::Element::CardFuelConfirmation::Currency }

          # @!attribute network
          #   The card network used to process this card authorization.
          #
          #   @return [Symbol, Increase::Models::CardPayment::Element::CardFuelConfirmation::Network]
          required :network, enum: -> { Increase::CardPayment::Element::CardFuelConfirmation::Network }

          # @!attribute network_details
          #   Fields specific to the `network`.
          #
          #   @return [Increase::Models::CardPayment::Element::CardFuelConfirmation::NetworkDetails]
          required :network_details, -> { Increase::CardPayment::Element::CardFuelConfirmation::NetworkDetails }

          # @!attribute network_identifiers
          #   Network-specific identifiers for a specific request or transaction.
          #
          #   @return [Increase::Models::CardPayment::Element::CardFuelConfirmation::NetworkIdentifiers]
          required :network_identifiers,
                   -> { Increase::CardPayment::Element::CardFuelConfirmation::NetworkIdentifiers }

          # @!attribute pending_transaction_id
          #   The identifier of the Pending Transaction associated with this Card Fuel
          #   Confirmation.
          #
          #   @return [String, nil]
          required :pending_transaction_id, String, nil?: true

          # @!attribute scheme_fees
          #   The scheme fees associated with this card fuel confirmation.
          #
          #   @return [Array<Increase::Models::CardPayment::Element::CardFuelConfirmation::SchemeFee>]
          required :scheme_fees,
                   -> { Increase::Internal::Type::ArrayOf[Increase::CardPayment::Element::CardFuelConfirmation::SchemeFee] }

          # @!attribute type
          #   A constant representing the object's type. For this resource it will always be
          #   `card_fuel_confirmation`.
          #
          #   @return [Symbol, Increase::Models::CardPayment::Element::CardFuelConfirmation::Type]
          required :type, enum: -> { Increase::CardPayment::Element::CardFuelConfirmation::Type }

          # @!attribute updated_authorization_amount
          #   The updated authorization amount after this fuel confirmation, in the minor unit
          #   of the transaction's currency. For dollars, for example, this is cents.
          #
          #   @return [Integer]
          required :updated_authorization_amount, Integer

          # @!method initialize(id:, card_authorization_id:, currency:, network:, network_details:, network_identifiers:, pending_transaction_id:, scheme_fees:, type:, updated_authorization_amount:)
          #   A Card Fuel Confirmation object. This field will be present in the JSON response
          #   if and only if `category` is equal to `card_fuel_confirmation`. Card Fuel
          #   Confirmations update the amount of a Card Authorization after a fuel pump
          #   transaction is completed.
          #
          #   @param id [String] The Card Fuel Confirmation identifier.
          #
          #   @param card_authorization_id [String] The identifier for the Card Authorization this updates.
          #
          #   @param currency [Symbol, Increase::Models::CardPayment::Element::CardFuelConfirmation::Currency]
          #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the increment's
          #     currency.
          #
          #   @param network [Symbol, Increase::Models::CardPayment::Element::CardFuelConfirmation::Network]
          #     The card network used to process this card authorization.
          #
          #   @param network_details [Increase::Models::CardPayment::Element::CardFuelConfirmation::NetworkDetails]
          #     Fields specific to the `network`.
          #
          #   @param network_identifiers [Increase::Models::CardPayment::Element::CardFuelConfirmation::NetworkIdentifiers]
          #     Network-specific identifiers for a specific request or transaction.
          #
          #   @param pending_transaction_id [String, nil]
          #     The identifier of the Pending Transaction associated with this Card Fuel
          #     Confirmation.
          #
          #   @param scheme_fees [Array<Increase::Models::CardPayment::Element::CardFuelConfirmation::SchemeFee>]
          #     The scheme fees associated with this card fuel confirmation.
          #
          #   @param type [Symbol, Increase::Models::CardPayment::Element::CardFuelConfirmation::Type]
          #     A constant representing the object's type. For this resource it will always be
          #     `card_fuel_confirmation`.
          #
          #   @param updated_authorization_amount [Integer]
          #     The updated authorization amount after this fuel confirmation, in the minor unit
          #     of the transaction's currency. For dollars, for example, this is cents.

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the increment's
          # currency.
          #
          # @see Increase::Models::CardPayment::Element::CardFuelConfirmation#currency
          module Currency
            extend Increase::Internal::Type::Enum

            # US Dollar (USD)
            USD = :USD

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # The card network used to process this card authorization.
          #
          # @see Increase::Models::CardPayment::Element::CardFuelConfirmation#network
          module Network
            extend Increase::Internal::Type::Enum

            # Visa
            VISA = :visa

            # Pulse
            PULSE = :pulse

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see Increase::Models::CardPayment::Element::CardFuelConfirmation#network_details
          class NetworkDetails < Increase::Internal::Type::BaseModel
            # @!attribute category
            #   The payment network used to process this card fuel confirmation.
            #
            #   @return [Symbol, Increase::Models::CardPayment::Element::CardFuelConfirmation::NetworkDetails::Category]
            required :category,
                     enum: -> { Increase::CardPayment::Element::CardFuelConfirmation::NetworkDetails::Category }

            # @!attribute pulse
            #   Fields specific to the `pulse` network.
            #
            #   @return [Increase::Models::CardPayment::Element::CardFuelConfirmation::NetworkDetails::Pulse, nil]
            required :pulse,
                     -> { Increase::CardPayment::Element::CardFuelConfirmation::NetworkDetails::Pulse },
                     nil?: true

            # @!attribute visa
            #   Fields specific to the `visa` network.
            #
            #   @return [Increase::Models::CardPayment::Element::CardFuelConfirmation::NetworkDetails::Visa, nil]
            required :visa,
                     -> { Increase::CardPayment::Element::CardFuelConfirmation::NetworkDetails::Visa },
                     nil?: true

            # @!method initialize(category:, pulse:, visa:)
            #   Fields specific to the `network`.
            #
            #   @param category [Symbol, Increase::Models::CardPayment::Element::CardFuelConfirmation::NetworkDetails::Category]
            #     The payment network used to process this card fuel confirmation.
            #
            #   @param pulse [Increase::Models::CardPayment::Element::CardFuelConfirmation::NetworkDetails::Pulse, nil]
            #     Fields specific to the `pulse` network.
            #
            #   @param visa [Increase::Models::CardPayment::Element::CardFuelConfirmation::NetworkDetails::Visa, nil]
            #     Fields specific to the `visa` network.

            # The payment network used to process this card fuel confirmation.
            #
            # @see Increase::Models::CardPayment::Element::CardFuelConfirmation::NetworkDetails#category
            module Category
              extend Increase::Internal::Type::Enum

              # Visa
              VISA = :visa

              # Pulse
              PULSE = :pulse

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # @see Increase::Models::CardPayment::Element::CardFuelConfirmation::NetworkDetails#pulse
            class Pulse < Increase::Internal::Type::BaseModel
              # @!method initialize
              #   Fields specific to the `pulse` network.
            end

            # @see Increase::Models::CardPayment::Element::CardFuelConfirmation::NetworkDetails#visa
            class Visa < Increase::Internal::Type::BaseModel
              # @!attribute fleet
              #   Fleet and fuel details reported by the merchant once fueling completed, such as
              #   the quantity and type of fuel dispensed.
              #
              #   @return [Increase::Models::CardPayment::Element::CardFuelConfirmation::NetworkDetails::Visa::Fleet, nil]
              required :fleet,
                       -> {
                         Increase::CardPayment::Element::CardFuelConfirmation::NetworkDetails::Visa::Fleet
                       },
                       nil?: true

              # @!method initialize(fleet:)
              #   Fields specific to the `visa` network.
              #
              #   @param fleet [Increase::Models::CardPayment::Element::CardFuelConfirmation::NetworkDetails::Visa::Fleet, nil]
              #     Fleet and fuel details reported by the merchant once fueling completed, such as
              #     the quantity and type of fuel dispensed.

              # @see Increase::Models::CardPayment::Element::CardFuelConfirmation::NetworkDetails::Visa#fleet
              class Fleet < Increase::Internal::Type::BaseModel
                # @!attribute driver_or_vehicle_identifier
                #   The driver or vehicle identifier entered at the terminal.
                #
                #   @return [String, nil]
                required :driver_or_vehicle_identifier, String, nil?: true

                # @!attribute fuel_quantity
                #   The quantity of fuel purchased, given as a string containing a decimal number in
                #   the indicated unit of measure.
                #
                #   @return [String, nil]
                required :fuel_quantity, String, nil?: true

                # @!attribute fuel_type
                #   The type of fuel purchased.
                #
                #   @return [Symbol, Increase::Models::CardPayment::Element::CardFuelConfirmation::NetworkDetails::Visa::Fleet::FuelType, nil]
                required :fuel_type,
                         enum: -> {
                           Increase::CardPayment::Element::CardFuelConfirmation::NetworkDetails::Visa::Fleet::FuelType
                         },
                         nil?: true

                # @!attribute fuel_unit_cost_amount
                #   The cost per unit of fuel in minor units.
                #
                #   @return [Integer, nil]
                required :fuel_unit_cost_amount, Integer, nil?: true

                # @!attribute fuel_unit_cost_currency
                #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the fuel unit
                #   cost.
                #
                #   @return [String, nil]
                required :fuel_unit_cost_currency, String, nil?: true

                # @!attribute fuel_unit_of_measure
                #   The unit of measure for the fuel quantity.
                #
                #   @return [Symbol, Increase::Models::CardPayment::Element::CardFuelConfirmation::NetworkDetails::Visa::Fleet::FuelUnitOfMeasure, nil]
                required :fuel_unit_of_measure,
                         enum: -> {
                           Increase::CardPayment::Element::CardFuelConfirmation::NetworkDetails::Visa::Fleet::FuelUnitOfMeasure
                         },
                         nil?: true

                # @!attribute gross_fuel_price_amount
                #   The gross fuel price in minor units.
                #
                #   @return [Integer, nil]
                required :gross_fuel_price_amount, Integer, nil?: true

                # @!attribute gross_fuel_price_currency
                #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the gross fuel
                #   price.
                #
                #   @return [String, nil]
                required :gross_fuel_price_currency, String, nil?: true

                # @!attribute gross_non_fuel_price_amount
                #   The gross non-fuel price in minor units.
                #
                #   @return [Integer, nil]
                required :gross_non_fuel_price_amount, Integer, nil?: true

                # @!attribute gross_non_fuel_price_currency
                #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the gross
                #   non-fuel price.
                #
                #   @return [String, nil]
                required :gross_non_fuel_price_currency, String, nil?: true

                # @!attribute net_non_fuel_price_amount
                #   The net non-fuel price in minor units.
                #
                #   @return [Integer, nil]
                required :net_non_fuel_price_amount, Integer, nil?: true

                # @!attribute net_non_fuel_price_currency
                #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the net non-fuel
                #   price.
                #
                #   @return [String, nil]
                required :net_non_fuel_price_currency, String, nil?: true

                # @!attribute odometer_reading
                #   The odometer reading reported by the merchant.
                #
                #   @return [Integer, nil]
                required :odometer_reading, Integer, nil?: true

                # @!attribute purchase_type
                #   The type of fleet purchase.
                #
                #   @return [Symbol, Increase::Models::CardPayment::Element::CardFuelConfirmation::NetworkDetails::Visa::Fleet::PurchaseType, nil]
                required :purchase_type,
                         enum: -> {
                           Increase::CardPayment::Element::CardFuelConfirmation::NetworkDetails::Visa::Fleet::PurchaseType
                         },
                         nil?: true

                # @!attribute service_type
                #   The type of service provided.
                #
                #   @return [Symbol, Increase::Models::CardPayment::Element::CardFuelConfirmation::NetworkDetails::Visa::Fleet::ServiceType, nil]
                required :service_type,
                         enum: -> {
                           Increase::CardPayment::Element::CardFuelConfirmation::NetworkDetails::Visa::Fleet::ServiceType
                         },
                         nil?: true

                # @!method initialize(driver_or_vehicle_identifier:, fuel_quantity:, fuel_type:, fuel_unit_cost_amount:, fuel_unit_cost_currency:, fuel_unit_of_measure:, gross_fuel_price_amount:, gross_fuel_price_currency:, gross_non_fuel_price_amount:, gross_non_fuel_price_currency:, net_non_fuel_price_amount:, net_non_fuel_price_currency:, odometer_reading:, purchase_type:, service_type:)
                #   Fleet and fuel details reported by the merchant once fueling completed, such as
                #   the quantity and type of fuel dispensed.
                #
                #   @param driver_or_vehicle_identifier [String, nil]
                #     The driver or vehicle identifier entered at the terminal.
                #
                #   @param fuel_quantity [String, nil]
                #     The quantity of fuel purchased, given as a string containing a decimal number in
                #     the indicated unit of measure.
                #
                #   @param fuel_type [Symbol, Increase::Models::CardPayment::Element::CardFuelConfirmation::NetworkDetails::Visa::Fleet::FuelType, nil]
                #     The type of fuel purchased.
                #
                #   @param fuel_unit_cost_amount [Integer, nil] The cost per unit of fuel in minor units.
                #
                #   @param fuel_unit_cost_currency [String, nil]
                #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the fuel unit
                #     cost.
                #
                #   @param fuel_unit_of_measure [Symbol, Increase::Models::CardPayment::Element::CardFuelConfirmation::NetworkDetails::Visa::Fleet::FuelUnitOfMeasure, nil]
                #     The unit of measure for the fuel quantity.
                #
                #   @param gross_fuel_price_amount [Integer, nil] The gross fuel price in minor units.
                #
                #   @param gross_fuel_price_currency [String, nil]
                #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the gross fuel
                #     price.
                #
                #   @param gross_non_fuel_price_amount [Integer, nil] The gross non-fuel price in minor units.
                #
                #   @param gross_non_fuel_price_currency [String, nil]
                #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the gross
                #     non-fuel price.
                #
                #   @param net_non_fuel_price_amount [Integer, nil] The net non-fuel price in minor units.
                #
                #   @param net_non_fuel_price_currency [String, nil]
                #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the net non-fuel
                #     price.
                #
                #   @param odometer_reading [Integer, nil] The odometer reading reported by the merchant.
                #
                #   @param purchase_type [Symbol, Increase::Models::CardPayment::Element::CardFuelConfirmation::NetworkDetails::Visa::Fleet::PurchaseType, nil]
                #     The type of fleet purchase.
                #
                #   @param service_type [Symbol, Increase::Models::CardPayment::Element::CardFuelConfirmation::NetworkDetails::Visa::Fleet::ServiceType, nil]
                #     The type of service provided.

                # The type of fuel purchased.
                #
                # @see Increase::Models::CardPayment::Element::CardFuelConfirmation::NetworkDetails::Visa::Fleet#fuel_type
                module FuelType
                  extend Increase::Internal::Type::Enum

                  # Regular
                  REGULAR = :regular

                  # Mid or plus
                  MID_OR_PLUS = :mid_or_plus

                  # Premium or super
                  PREMIUM_OR_SUPER = :premium_or_super

                  # Mid or plus 2
                  MID_OR_PLUS_2 = :mid_or_plus_2

                  # Premium or super 2
                  PREMIUM_OR_SUPER_2 = :premium_or_super_2

                  # Regular ethanol 5% blend outside the United States
                  REGULAR_ETHANOL_5_BLEND_NON_US = :regular_ethanol_5_blend_non_us

                  # Mid or plus ethanol 5% blend outside the United States
                  MID_OR_PLUS_ETHANOL_5_BLEND_NON_US = :mid_or_plus_ethanol_5_blend_non_us

                  # Premium or super ethanol 5% blend outside the United States
                  PREMIUM_OR_SUPER_ETHANOL_5_BLEND_NON_US = :premium_or_super_ethanol_5_blend_non_us

                  # Ethanol 7.7% blend
                  ETHANOL_7_7_BLEND = :ethanol_7_7_blend

                  # Mid or plus 2 ethanol 5% blend outside the United States
                  MID_OR_PLUS_2_ETHANOL_5_BLEND_NON_US = :mid_or_plus_2_ethanol_5_blend_non_us

                  # Green gasoline regular
                  GREEN_GASOLINE_REGULAR = :green_gasoline_regular

                  # Green gasoline mid or plus
                  GREEN_GASOLINE_MID_OR_PLUS = :green_gasoline_mid_or_plus

                  # Green gasoline premium or super
                  GREEN_GASOLINE_PREMIUM_OR_SUPER = :green_gasoline_premium_or_super

                  # Regular diesel 2
                  REGULAR_DIESEL_2 = :regular_diesel_2

                  # Premium diesel 2
                  PREMIUM_DIESEL_2 = :premium_diesel_2

                  # Regular diesel 1
                  REGULAR_DIESEL_1 = :regular_diesel_1

                  # Compressed natural gas
                  COMPRESSED_NATURAL_GAS = :compressed_natural_gas

                  # Liquid propane gas
                  LIQUID_PROPANE_GAS = :liquid_propane_gas

                  # Liquid natural gas
                  LIQUID_NATURAL_GAS = :liquid_natural_gas

                  # E85
                  E85 = :e85

                  # Regular reformulated
                  REGULAR_REFORMULATED = :regular_reformulated

                  # Mid or plus reformulated
                  MID_OR_PLUS_REFORMULATED = :mid_or_plus_reformulated

                  # Premium or super reformulated
                  PREMIUM_OR_SUPER_REFORMULATED = :premium_or_super_reformulated

                  # Mid or plus 2 reformulated
                  MID_OR_PLUS_2_REFORMULATED = :mid_or_plus_2_reformulated

                  # Premium or super 2 reformulated
                  PREMIUM_OR_SUPER_2_REFORMULATED = :premium_or_super_2_reformulated

                  # Diesel off-road 1/2 non-taxable
                  DIESEL_OFF_ROAD_1_2_NON_TAXABLE = :diesel_off_road_1_2_non_taxable

                  # Diesel off-road non-taxable
                  DIESEL_OFF_ROAD_NON_TAXABLE = :diesel_off_road_non_taxable

                  # Biodiesel blend off-road non-taxable
                  BIODIESEL_BLEND_OFF_ROAD_NON_TAXABLE = :biodiesel_blend_off_road_non_taxable

                  # Racing fuel
                  RACING_FUEL = :racing_fuel

                  # Mid or plus 2 ethanol 10% blend
                  MID_OR_PLUS_2_ETHANOL_10_BLEND = :mid_or_plus_2_ethanol_10_blend

                  # Premium or super 2 ethanol 10% blend
                  PREMIUM_OR_SUPER_2_ETHANOL_10_BLEND = :premium_or_super_2_ethanol_10_blend

                  # Mid or plus ethanol 2–15% blend
                  MID_OR_PLUS_ETHANOL_2_15_BLEND = :mid_or_plus_ethanol_2_15_blend

                  # Premium or super ethanol 2–15% blend
                  PREMIUM_OR_SUPER_ETHANOL_2_15_BLEND = :premium_or_super_ethanol_2_15_blend

                  # Premium or super 2 ethanol 5% blend outside the United States
                  PREMIUM_OR_SUPER_2_ETHANOL_5_BLEND_NON_US = :premium_or_super_2_ethanol_5_blend_non_us

                  # Regular ethanol 10% blend
                  REGULAR_ETHANOL_10_BLEND = :regular_ethanol_10_blend

                  # Mid or plus ethanol 10% blend
                  MID_OR_PLUS_ETHANOL_10_BLEND = :mid_or_plus_ethanol_10_blend

                  # Premium or super ethanol 10% blend
                  PREMIUM_OR_SUPER_ETHANOL_10_BLEND = :premium_or_super_ethanol_10_blend

                  # B2 diesel blend 2% biodiesel
                  B2_DIESEL_BLEND_2_BIODIESEL = :b2_diesel_blend_2_biodiesel

                  # B5 diesel blend 5% biodiesel
                  B5_DIESEL_BLEND_5_BIODIESEL = :b5_diesel_blend_5_biodiesel

                  # B10 diesel blend 10% biodiesel
                  B10_DIESEL_BLEND_10_BIODIESEL = :b10_diesel_blend_10_biodiesel

                  # B11 diesel blend 11% biodiesel
                  B11_DIESEL_BLEND_11_BIODIESEL = :b11_diesel_blend_11_biodiesel

                  # B15 diesel blend 15% biodiesel
                  B15_DIESEL_BLEND_15_BIODIESEL = :b15_diesel_blend_15_biodiesel

                  # B20 diesel blend 20% biodiesel
                  B20_DIESEL_BLEND_20_BIODIESEL = :b20_diesel_blend_20_biodiesel

                  # B100 diesel blend 100% biodiesel
                  B100_DIESEL_BLEND_100_BIODIESEL = :b100_diesel_blend_100_biodiesel

                  # B1 diesel blend 1% biodiesel
                  B1_DIESEL_BLEND_1_BIODIESEL = :b1_diesel_blend_1_biodiesel

                  # Additized diesel 2
                  ADDITIZED_DIESEL_2 = :additized_diesel_2

                  # Additized diesel 3
                  ADDITIZED_DIESEL_3 = :additized_diesel_3

                  # B7 diesel blend 7% biodiesel outside the United States
                  B7_DIESEL_BLEND_7_BIODIESEL_NON_US = :b7_diesel_blend_7_biodiesel_non_us

                  # B7 premium diesel blend 7% biodiesel outside the United States
                  B7_PREMIUM_DIESEL_BLEND_7_BIODIESEL_NON_US = :b7_premium_diesel_blend_7_biodiesel_non_us

                  # Renewable diesel R95 or greater
                  RENEWABLE_DIESEL_R95_OR_GREATER = :renewable_diesel_r95_or_greater

                  # Renewable diesel biodiesel 6% to 20%
                  RENEWABLE_DIESEL_BIODIESEL_6_TO_20 = :renewable_diesel_biodiesel_6_to_20

                  # Diesel exhaust fluid pump
                  DIESEL_EXHAUST_FLUID_PUMP = :diesel_exhaust_fluid_pump

                  # Premium diesel 1
                  PREMIUM_DIESEL_1 = :premium_diesel_1

                  # Regular ethanol 15% blend
                  REGULAR_ETHANOL_15_BLEND = :regular_ethanol_15_blend

                  # Mid or plus ethanol 15% blend
                  MID_OR_PLUS_ETHANOL_15_BLEND = :mid_or_plus_ethanol_15_blend

                  # Premium or super ethanol 15% blend
                  PREMIUM_OR_SUPER_ETHANOL_15_BLEND = :premium_or_super_ethanol_15_blend

                  # Premium diesel blend less than 20% biodiesel
                  PREMIUM_DIESEL_BLEND_LESS_THAN_20_BIODIESEL = :premium_diesel_blend_less_than_20_biodiesel

                  # Premium diesel blend 20% or more biodiesel
                  PREMIUM_DIESEL_BLEND_20_OR_MORE_BIODIESEL = :premium_diesel_blend_20_or_more_biodiesel

                  # B75 diesel blend 75% biodiesel
                  B75_DIESEL_BLEND_75_BIODIESEL = :b75_diesel_blend_75_biodiesel

                  # B99 diesel blend 99% biodiesel
                  B99_DIESEL_BLEND_99_BIODIESEL = :b99_diesel_blend_99_biodiesel

                  # Reserved for preauthorization use only
                  RESERVED_FOR_PREAUTHORIZATION_USE_ONLY = :reserved_for_preauthorization_use_only

                  # Undefined fuel reserved for proprietary use
                  UNDEFINED_FUEL_RESERVED_FOR_PROPRIETARY_USE = :undefined_fuel_reserved_for_proprietary_use

                  # Miscellaneous fuel
                  MISCELLANEOUS_FUEL = :miscellaneous_fuel

                  # Jet fuel
                  JET_FUEL = :jet_fuel

                  # Aviation fuel regular
                  AVIATION_FUEL_REGULAR = :aviation_fuel_regular

                  # Aviation fuel premium
                  AVIATION_FUEL_PREMIUM = :aviation_fuel_premium

                  # Aviation fuel JP8
                  AVIATION_FUEL_JP8 = :aviation_fuel_jp8

                  # Aviation fuel 4
                  AVIATION_FUEL_4 = :aviation_fuel_4

                  # Aviation fuel 5
                  AVIATION_FUEL_5 = :aviation_fuel_5

                  # Biojet diesel
                  BIOJET_DIESEL = :biojet_diesel

                  # Aviation biofuel gasoline
                  AVIATION_BIOFUEL_GASOLINE = :aviation_biofuel_gasoline

                  # Undefined aviation fuel reserved for proprietary use
                  UNDEFINED_AVIATION_FUEL_RESERVED_FOR_PROPRIETARY_USE =
                    :undefined_aviation_fuel_reserved_for_proprietary_use

                  # Miscellaneous aviation fuel
                  MISCELLANEOUS_AVIATION_FUEL = :miscellaneous_aviation_fuel

                  # Marine fuel 1
                  MARINE_FUEL_1 = :marine_fuel_1

                  # Marine fuel 2
                  MARINE_FUEL_2 = :marine_fuel_2

                  # Marine fuel 3
                  MARINE_FUEL_3 = :marine_fuel_3

                  # Marine fuel 4
                  MARINE_FUEL_4 = :marine_fuel_4

                  # Marine fuel 5
                  MARINE_FUEL_5 = :marine_fuel_5

                  # Marine other
                  MARINE_OTHER = :marine_other

                  # Marine diesel
                  MARINE_DIESEL = :marine_diesel

                  # Miscellaneous marine fuel
                  MISCELLANEOUS_MARINE_FUEL = :miscellaneous_marine_fuel

                  # Kerosene low sulfur
                  KEROSENE_LOW_SULFUR = :kerosene_low_sulfur

                  # White gas
                  WHITE_GAS = :white_gas

                  # Heating oil
                  HEATING_OIL = :heating_oil

                  # Other fuel non-taxable
                  OTHER_FUEL_NON_TAXABLE = :other_fuel_non_taxable

                  # Kerosene ultra low sulfur
                  KEROSENE_ULTRA_LOW_SULFUR = :kerosene_ultra_low_sulfur

                  # Kerosene low sulfur non-taxable
                  KEROSENE_LOW_SULFUR_NON_TAXABLE = :kerosene_low_sulfur_non_taxable

                  # Kerosene ultra low sulfur non-taxable
                  KEROSENE_ULTRA_LOW_SULFUR_NON_TAXABLE = :kerosene_ultra_low_sulfur_non_taxable

                  # Electric vehicle charging level 1 110 volt
                  ELECTRIC_VEHICLE_CHARGING_LEVEL_1_110_VOLT = :electric_vehicle_charging_level_1_110_volt

                  # Electric vehicle charging level 2 240 volt
                  ELECTRIC_VEHICLE_CHARGING_LEVEL_2_240_VOLT = :electric_vehicle_charging_level_2_240_volt

                  # Electric vehicle charging level 3 480 volt
                  ELECTRIC_VEHICLE_CHARGING_LEVEL_3_480_VOLT = :electric_vehicle_charging_level_3_480_volt

                  # Biodiesel blend 2% off-road non-taxable
                  BIODIESEL_BLEND_2_OFF_ROAD_NON_TAXABLE = :biodiesel_blend_2_off_road_non_taxable

                  # Biodiesel blend 5% off-road non-taxable
                  BIODIESEL_BLEND_5_OFF_ROAD_NON_TAXABLE = :biodiesel_blend_5_off_road_non_taxable

                  # Biodiesel blend 10% off-road non-taxable
                  BIODIESEL_BLEND_10_OFF_ROAD_NON_TAXABLE = :biodiesel_blend_10_off_road_non_taxable

                  # Biodiesel blend 11% off-road non-taxable
                  BIODIESEL_BLEND_11_OFF_ROAD_NON_TAXABLE = :biodiesel_blend_11_off_road_non_taxable

                  # Biodiesel blend 15% off-road non-taxable
                  BIODIESEL_BLEND_15_OFF_ROAD_NON_TAXABLE = :biodiesel_blend_15_off_road_non_taxable

                  # Biodiesel blend 20% off-road non-taxable
                  BIODIESEL_BLEND_20_OFF_ROAD_NON_TAXABLE = :biodiesel_blend_20_off_road_non_taxable

                  # Diesel 1 off-road non-taxable
                  DIESEL_1_OFF_ROAD_NON_TAXABLE = :diesel_1_off_road_non_taxable

                  # Diesel 2 off-road non-taxable
                  DIESEL_2_OFF_ROAD_NON_TAXABLE = :diesel_2_off_road_non_taxable

                  # Diesel 1 premium off-road non-taxable
                  DIESEL_1_PREMIUM_OFF_ROAD_NON_TAXABLE = :diesel_1_premium_off_road_non_taxable

                  # Diesel 2 premium off-road non-taxable
                  DIESEL_2_PREMIUM_OFF_ROAD_NON_TAXABLE = :diesel_2_premium_off_road_non_taxable

                  # Additive dosage
                  ADDITIVE_DOSAGE = :additive_dosage

                  # Ethanol blends E16 to E84
                  ETHANOL_BLENDS_E16_TO_E84 = :ethanol_blends_e16_to_e84

                  # Low octane unleaded
                  LOW_OCTANE_UNLEADED = :low_octane_unleaded

                  # Blended diesel 1 and 2
                  BLENDED_DIESEL_1_AND_2 = :blended_diesel_1_and_2

                  # Off-road regular non-taxable
                  OFF_ROAD_REGULAR_NON_TAXABLE = :off_road_regular_non_taxable

                  # Off-road mid or plus non-taxable
                  OFF_ROAD_MID_OR_PLUS_NON_TAXABLE = :off_road_mid_or_plus_non_taxable

                  # Off-road premium or super non-taxable
                  OFF_ROAD_PREMIUM_OR_SUPER_NON_TAXABLE = :off_road_premium_or_super_non_taxable

                  # Off-road mid or plus 2 non-taxable
                  OFF_ROAD_MID_OR_PLUS_2_NON_TAXABLE = :off_road_mid_or_plus_2_non_taxable

                  # Off-road premium or super 2 non-taxable
                  OFF_ROAD_PREMIUM_OR_SUPER_2_NON_TAXABLE = :off_road_premium_or_super_2_non_taxable

                  # Recreational fuel 90 octane
                  RECREATIONAL_FUEL_90_OCTANE = :recreational_fuel_90_octane

                  # Hydrogen H35
                  HYDROGEN_H35 = :hydrogen_h35

                  # Hydrogen H70
                  HYDROGEN_H70 = :hydrogen_h70

                  # Renewable diesel R95 or greater off-road non-taxable
                  RENEWABLE_DIESEL_R95_OR_GREATER_OFF_ROAD_NON_TAXABLE =
                    :renewable_diesel_r95_or_greater_off_road_non_taxable

                  # Biodiesel blend 1% off-road non-taxable
                  BIODIESEL_BLEND_1_OFF_ROAD_NON_TAXABLE = :biodiesel_blend_1_off_road_non_taxable

                  # Biodiesel blend 75% off-road non-taxable
                  BIODIESEL_BLEND_75_OFF_ROAD_NON_TAXABLE = :biodiesel_blend_75_off_road_non_taxable

                  # Biodiesel blend 99% off-road non-taxable
                  BIODIESEL_BLEND_99_OFF_ROAD_NON_TAXABLE = :biodiesel_blend_99_off_road_non_taxable

                  # Biodiesel blend 100% off-road non-taxable
                  BIODIESEL_BLEND_100_OFF_ROAD_NON_TAXABLE = :biodiesel_blend_100_off_road_non_taxable

                  # Renewable diesel biodiesel 6% to 20% off-road non-taxable
                  RENEWABLE_DIESEL_BIODIESEL_6_TO_20_OFF_ROAD_NON_TAXABLE =
                    :renewable_diesel_biodiesel_6_to_20_off_road_non_taxable

                  # Renewable diesel R25 hydrotreated vegetable oil 25% blend
                  RENEWABLE_DIESEL_R25_HYDROTREATED_VEGETABLE_OIL_25_BLEND =
                    :renewable_diesel_r25_hydrotreated_vegetable_oil_25_blend

                  # Electric vehicle charging level 4 800 volt
                  ELECTRIC_VEHICLE_CHARGING_LEVEL_4_800_VOLT = :electric_vehicle_charging_level_4_800_volt

                  # Electric vehicle charging level 5 megawatt
                  ELECTRIC_VEHICLE_CHARGING_LEVEL_5_MEGAWATT = :electric_vehicle_charging_level_5_megawatt

                  # Hydrotreated vegetable oil 100
                  HYDROTREATED_VEGETABLE_OIL_100 = :hydrotreated_vegetable_oil_100

                  # Bio compressed natural gas
                  BIO_COMPRESSED_NATURAL_GAS = :bio_compressed_natural_gas

                  # Miscellaneous other fuel
                  MISCELLANEOUS_OTHER_FUEL = :miscellaneous_other_fuel

                  # @!method self.values
                  #   @return [Array<Symbol>]
                end

                # The unit of measure for the fuel quantity.
                #
                # @see Increase::Models::CardPayment::Element::CardFuelConfirmation::NetworkDetails::Visa::Fleet#fuel_unit_of_measure
                module FuelUnitOfMeasure
                  extend Increase::Internal::Type::Enum

                  # Liter
                  LITER = :liter

                  # US gallon
                  US_GALLON = :us_gallon

                  # Imperial gallon
                  IMPERIAL_GALLON = :imperial_gallon

                  # Kilogram
                  KILOGRAM = :kilogram

                  # Pound
                  POUND = :pound

                  # Charging minutes
                  CHARGING_MINUTES = :charging_minutes

                  # Kilowatt hour
                  KILOWATT_HOUR = :kilowatt_hour

                  # @!method self.values
                  #   @return [Array<Symbol>]
                end

                # The type of fleet purchase.
                #
                # @see Increase::Models::CardPayment::Element::CardFuelConfirmation::NetworkDetails::Visa::Fleet#purchase_type
                module PurchaseType
                  extend Increase::Internal::Type::Enum

                  # Fuel purchase
                  FUEL_PURCHASE = :fuel_purchase

                  # Non-fuel purchase
                  NON_FUEL_PURCHASE = :non_fuel_purchase

                  # Fuel and non-fuel purchase
                  FUEL_AND_NON_FUEL_PURCHASE = :fuel_and_non_fuel_purchase

                  # Fuel purchase with multiple fuel types
                  FUEL_PURCHASE_WITH_MULTIPLE_FUEL_TYPES = :fuel_purchase_with_multiple_fuel_types

                  # @!method self.values
                  #   @return [Array<Symbol>]
                end

                # The type of service provided.
                #
                # @see Increase::Models::CardPayment::Element::CardFuelConfirmation::NetworkDetails::Visa::Fleet#service_type
                module ServiceType
                  extend Increase::Internal::Type::Enum

                  # Full service
                  FULL_SERVICE = :full_service

                  # Self service
                  SELF_SERVICE = :self_service

                  # High speed dispense
                  HIGH_SPEED_DISPENSE = :high_speed_dispense

                  # @!method self.values
                  #   @return [Array<Symbol>]
                end
              end
            end
          end

          # @see Increase::Models::CardPayment::Element::CardFuelConfirmation#network_identifiers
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

          class SchemeFee < Increase::Internal::Type::BaseModel
            # @!attribute amount
            #   The fee amount given as a string containing a decimal number.
            #
            #   @return [String]
            required :amount, String

            # @!attribute created_at
            #   The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) time at which the fee was
            #   created.
            #
            #   @return [Time]
            required :created_at, Time

            # @!attribute currency
            #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the fee
            #   reimbursement.
            #
            #   @return [Symbol, Increase::Models::CardPayment::Element::CardFuelConfirmation::SchemeFee::Currency]
            required :currency, enum: -> { Increase::CardPayment::Element::CardFuelConfirmation::SchemeFee::Currency }

            # @!attribute fee_type
            #   The type of fee being assessed.
            #
            #   @return [Symbol, Increase::Models::CardPayment::Element::CardFuelConfirmation::SchemeFee::FeeType]
            required :fee_type, enum: -> { Increase::CardPayment::Element::CardFuelConfirmation::SchemeFee::FeeType }

            # @!attribute fixed_component
            #   The fixed component of the fee, if applicable, given in major units of the fee
            #   amount.
            #
            #   @return [String, nil]
            required :fixed_component, String, nil?: true

            # @!attribute variable_rate
            #   The variable rate component of the fee, if applicable, given as a decimal (e.g.,
            #   0.015 for 1.5%).
            #
            #   @return [String, nil]
            required :variable_rate, String, nil?: true

            # @!method initialize(amount:, created_at:, currency:, fee_type:, fixed_component:, variable_rate:)
            #   @param amount [String] The fee amount given as a string containing a decimal number.
            #
            #   @param created_at [Time]
            #     The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) time at which the fee was
            #     created.
            #
            #   @param currency [Symbol, Increase::Models::CardPayment::Element::CardFuelConfirmation::SchemeFee::Currency]
            #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the fee
            #     reimbursement.
            #
            #   @param fee_type [Symbol, Increase::Models::CardPayment::Element::CardFuelConfirmation::SchemeFee::FeeType]
            #     The type of fee being assessed.
            #
            #   @param fixed_component [String, nil]
            #     The fixed component of the fee, if applicable, given in major units of the fee
            #     amount.
            #
            #   @param variable_rate [String, nil]
            #     The variable rate component of the fee, if applicable, given as a decimal (e.g.,
            #     0.015 for 1.5%).

            # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the fee
            # reimbursement.
            #
            # @see Increase::Models::CardPayment::Element::CardFuelConfirmation::SchemeFee#currency
            module Currency
              extend Increase::Internal::Type::Enum

              # US Dollar (USD)
              USD = :USD

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # The type of fee being assessed.
            #
            # @see Increase::Models::CardPayment::Element::CardFuelConfirmation::SchemeFee#fee_type
            module FeeType
              extend Increase::Internal::Type::Enum

              # International Service Assessment (ISA) single-currency is a fee assessed by the card network for cross-border transactions presented and settled in the same currency.
              VISA_INTERNATIONAL_SERVICE_ASSESSMENT_SINGLE_CURRENCY =
                :visa_international_service_assessment_single_currency

              # International Service Assessment (ISA) cross-currency is a fee assessed by the card network for cross-border transactions presented and settled in different currencies.
              VISA_INTERNATIONAL_SERVICE_ASSESSMENT_CROSS_CURRENCY =
                :visa_international_service_assessment_cross_currency

              # Activity and charges for Visa Settlement System processing for POS (Point-Of-Sale) authorization transactions. Authorization is the process of approving or declining the transaction amount specified. The fee is assessed to the Issuer.
              VISA_AUTHORIZATION_DOMESTIC_POINT_OF_SALE = :visa_authorization_domestic_point_of_sale

              # Activity and charges for Visa Settlement System processing for POS (Point-Of-Sale) International authorization transactions. Authorization is the process of approving or declining the transaction amount specified. The fee is assessed to the Issuer.
              VISA_AUTHORIZATION_INTERNATIONAL_POINT_OF_SALE = :visa_authorization_international_point_of_sale

              # Activity and charges for Visa Settlement System processing for Canada Region POS (Point-of-Sale) authorization transactions. Authorization is the process of approving or declining the transaction amount specified.
              VISA_AUTHORIZATION_CANADA_POINT_OF_SALE = :visa_authorization_canada_point_of_sale

              # Activity only for Visa Settlement System authorization processing of POS (Point-Of-Sale) reversal transactions. Authorization reversal represents a VSS message that undoes the complete or partial actions of a previous authorization request.
              VISA_AUTHORIZATION_REVERSAL_POINT_OF_SALE = :visa_authorization_reversal_point_of_sale

              # Activity only for Visa Settlement System authorization processing of POS (Point-Of-Sale) International reversal transactions. Authorization reversal represents a VSS message that undoes the complete or partial actions of a previous authorization request.
              VISA_AUTHORIZATION_REVERSAL_INTERNATIONAL_POINT_OF_SALE =
                :visa_authorization_reversal_international_point_of_sale

              # A per Address Verification Service (AVS) result fee. Applies to all usable AVS result codes.
              VISA_AUTHORIZATION_ADDRESS_VERIFICATION_SERVICE = :visa_authorization_address_verification_service

              # Advanced Authorization is a fraud detection tool that monitors and risk evaluates 100 percent of US VisaNet authorizations in real-time. Activity related to Purchase (includes Signature Authenticated Visa and PIN Authenticated Visa Debit (PAVD) transactions) and ATM transactions.
              VISA_ADVANCED_AUTHORIZATION = :visa_advanced_authorization

              # Issuer Transactions Visa represents a charge based on total actual monthly processing (Visa transactions only) through a VisaNet Access Point (VAP). Charges are assessed to the processor for each VisaNet Access Point.
              VISA_MESSAGE_TRANSMISSION = :visa_message_transmission

              # Activity, per inquiry, related to the domestic Issuer for Account Number Verification.
              VISA_ACCOUNT_VERIFICATION_DOMESTIC = :visa_account_verification_domestic

              # Activity, per inquiry, related to the international Issuer for Account Number Verification.
              VISA_ACCOUNT_VERIFICATION_INTERNATIONAL = :visa_account_verification_international

              # Activity, per inquiry, related to the US-Canada Issuer for Account Number Verification.
              VISA_ACCOUNT_VERIFICATION_CANADA = :visa_account_verification_canada

              # The Corporate Acceptance Fee is charged to issuers and is based on the monthly sales volume on Commercial and Government Debit, Prepaid, Credit, Charge, or Deferred Debit card transactions.
              VISA_CORPORATE_ACCEPTANCE_FEE = :visa_corporate_acceptance_fee

              # The Consumer Debit Acceptance Fee is charged to issuers and is based on the monthly sales volume of Consumer Debit or Prepaid card transactions. The cashback portion of a Debit and Prepaid card transaction is excluded from the sales volume calculation.
              VISA_CONSUMER_DEBIT_ACCEPTANCE_FEE = :visa_consumer_debit_acceptance_fee

              # The Business Acceptance Fee is charged to issuers and is based on the monthly sales volume on Business Debit, Prepaid, Credit, Charge, or Deferred Debit card transactions. The cashback portion is included in the sales volume calculation with the exception of a Debit and Prepaid card transactions.
              VISA_BUSINESS_DEBIT_ACCEPTANCE_FEE = :visa_business_debit_acceptance_fee

              # The Business Credit Acceptance Fee is charged to issuers and is based on the monthly sales volume on Business Credit card transactions.
              VISA_BUSINESS_CREDIT_ACCEPTANCE_FEE = :visa_business_credit_acceptance_fee

              # The Purchasing Card Acceptance Fee is charged to issuers and is based on the monthly sales volume on Commercial and Government Debit, Prepaid, Credit, Charge, or Deferred Debit card transactions.
              VISA_PURCHASING_ACCEPTANCE_FEE = :visa_purchasing_acceptance_fee

              # Activity and fees for the processing of a sales draft original for a purchase transaction.
              VISA_PURCHASE_DOMESTIC = :visa_purchase_domestic

              # Activity and fees for the processing of an international sales draft original for a purchase transaction.
              VISA_PURCHASE_INTERNATIONAL = :visa_purchase_international

              # Apple Pay Credit Product Token Purchase Original Transactions. This fee is billed by Visa on behalf of Apple Inc. for Apple Pay transactions.
              VISA_CREDIT_PURCHASE_TOKEN = :visa_credit_purchase_token

              # Apple Pay Debit Product Token Purchase Original Transactions. This fee is billed by Visa on behalf of Apple Inc. for Apple Pay transactions.
              VISA_DEBIT_PURCHASE_TOKEN = :visa_debit_purchase_token

              # A per transaction fee assessed for Base II financial draft - Issuer.
              VISA_CLEARING_TRANSMISSION = :visa_clearing_transmission

              # Issuer charge for Non-Financial OCT/AFT Authorization 0100 and Declined Financial OCT/AFT 0200 transactions.
              VISA_DIRECT_AUTHORIZATION = :visa_direct_authorization

              # Data processing charge for Visa Direct OCTs for all business application identifiers (BAIs) other than money transfer-bank initiated (BI). BASE II transactions.
              VISA_DIRECT_TRANSACTION_DOMESTIC = :visa_direct_transaction_domestic

              # Issuer card service fee for Commercial Credit cards.
              VISA_SERVICE_COMMERCIAL_CREDIT = :visa_service_commercial_credit

              # Issuer Advertising Service Fee for Commercial Credit cards.
              VISA_ADVERTISING_SERVICE_COMMERCIAL_CREDIT = :visa_advertising_service_commercial_credit

              # Issuer Community Growth Acceleration Program Fee.
              VISA_COMMUNITY_GROWTH_ACCELERATION_PROGRAM = :visa_community_growth_acceleration_program

              # Issuer Processing Guarantee for Commercial Credit cards.
              VISA_PROCESSING_GUARANTEE_COMMERCIAL_CREDIT = :visa_processing_guarantee_commercial_credit

              # Activity and fees for the processing of an original cash withdrawal at a domestic ATM.
              VISA_ATM_CASH_WITHDRAWAL_DOMESTIC = :visa_atm_cash_withdrawal_domestic

              # Activity and fees for the processing of an original cash withdrawal at an international ATM.
              VISA_ATM_CASH_WITHDRAWAL_INTERNATIONAL = :visa_atm_cash_withdrawal_international

              # Activity and fees for the processing of an original deposit at a domestic ATM.
              VISA_ATM_CASH_DEPOSIT_DOMESTIC = :visa_atm_cash_deposit_domestic

              # Pulse Switch Fee is a fee charged by the Pulse network for processing transactions on its network.
              PULSE_SWITCH_FEE = :pulse_switch_fee

              # Pulse Switch Fee Credit is a credit of the Pulse Switch Fee charged for an authorization that was subsequently reversed in full.
              PULSE_SWITCH_FEE_CREDIT = :pulse_switch_fee_credit

              # Pulse Tokenization Fee is a fee charged by the Pulse network for processing tokenized transactions on its network.
              PULSE_TOKENIZATION_FEE = :pulse_tokenization_fee

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # A constant representing the object's type. For this resource it will always be
          # `card_fuel_confirmation`.
          #
          # @see Increase::Models::CardPayment::Element::CardFuelConfirmation#type
          module Type
            extend Increase::Internal::Type::Enum

            CARD_FUEL_CONFIRMATION = :card_fuel_confirmation

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # @see Increase::Models::CardPayment::Element#card_increment
        class CardIncrement < Increase::Internal::Type::BaseModel
          # @!attribute id
          #   The Card Increment identifier.
          #
          #   @return [String]
          required :id, String

          # @!attribute actioner
          #   Whether this authorization was approved by Increase, the card network through
          #   stand-in processing, or the user through a real-time decision.
          #
          #   @return [Symbol, Increase::Models::CardPayment::Element::CardIncrement::Actioner]
          required :actioner, enum: -> { Increase::CardPayment::Element::CardIncrement::Actioner }

          # @!attribute additional_amounts
          #   Additional amounts associated with the card authorization, such as ATM surcharge
          #   fees. These are usually a subset of the `amount` field and are used to provide
          #   more detailed information about the transaction.
          #
          #   @return [Increase::Models::CardPayment::Element::CardIncrement::AdditionalAmounts]
          required :additional_amounts, -> { Increase::CardPayment::Element::CardIncrement::AdditionalAmounts }

          # @!attribute amount
          #   The amount of this increment in the minor unit of the transaction's currency.
          #   For dollars, for example, this is cents.
          #
          #   @return [Integer]
          required :amount, Integer

          # @!attribute card_authorization_id
          #   The identifier for the Card Authorization this increments.
          #
          #   @return [String]
          required :card_authorization_id, String

          # @!attribute currency
          #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the increment's
          #   currency.
          #
          #   @return [Symbol, Increase::Models::CardPayment::Element::CardIncrement::Currency]
          required :currency, enum: -> { Increase::CardPayment::Element::CardIncrement::Currency }

          # @!attribute network
          #   The card network used to process this card authorization.
          #
          #   @return [Symbol, Increase::Models::CardPayment::Element::CardIncrement::Network]
          required :network, enum: -> { Increase::CardPayment::Element::CardIncrement::Network }

          # @!attribute network_identifiers
          #   Network-specific identifiers for a specific request or transaction.
          #
          #   @return [Increase::Models::CardPayment::Element::CardIncrement::NetworkIdentifiers]
          required :network_identifiers, -> { Increase::CardPayment::Element::CardIncrement::NetworkIdentifiers }

          # @!attribute network_risk_score
          #   The risk score generated by the card network. For Visa this is the Visa Advanced
          #   Authorization risk score, from 0 to 99, where 99 is the riskiest.
          #
          #   @return [Integer, nil]
          required :network_risk_score, Integer, nil?: true

          # @!attribute pending_transaction_id
          #   The identifier of the Pending Transaction associated with this Card Increment.
          #
          #   @return [String, nil]
          required :pending_transaction_id, String, nil?: true

          # @!attribute presentment_amount
          #   The amount of this increment in the minor unit of the transaction's presentment
          #   currency.
          #
          #   @return [Integer]
          required :presentment_amount, Integer

          # @!attribute presentment_currency
          #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
          #   transaction's presentment currency.
          #
          #   @return [String]
          required :presentment_currency, String

          # @!attribute real_time_decision_id
          #   The identifier of the Real-Time Decision sent to approve or decline this
          #   incremental authorization.
          #
          #   @return [String, nil]
          required :real_time_decision_id, String, nil?: true

          # @!attribute scheme_fees
          #   The scheme fees associated with this card increment.
          #
          #   @return [Array<Increase::Models::CardPayment::Element::CardIncrement::SchemeFee>]
          required :scheme_fees,
                   -> { Increase::Internal::Type::ArrayOf[Increase::CardPayment::Element::CardIncrement::SchemeFee] }

          # @!attribute type
          #   A constant representing the object's type. For this resource it will always be
          #   `card_increment`.
          #
          #   @return [Symbol, Increase::Models::CardPayment::Element::CardIncrement::Type]
          required :type, enum: -> { Increase::CardPayment::Element::CardIncrement::Type }

          # @!attribute updated_authorization_amount
          #   The updated authorization amount after this increment, in the minor unit of the
          #   transaction's currency. For dollars, for example, this is cents.
          #
          #   @return [Integer]
          required :updated_authorization_amount, Integer

          # @!method initialize(id:, actioner:, additional_amounts:, amount:, card_authorization_id:, currency:, network:, network_identifiers:, network_risk_score:, pending_transaction_id:, presentment_amount:, presentment_currency:, real_time_decision_id:, scheme_fees:, type:, updated_authorization_amount:)
          #   A Card Increment object. This field will be present in the JSON response if and
          #   only if `category` is equal to `card_increment`. Card Increments increase the
          #   pending amount of an authorized transaction.
          #
          #   @param id [String] The Card Increment identifier.
          #
          #   @param actioner [Symbol, Increase::Models::CardPayment::Element::CardIncrement::Actioner]
          #     Whether this authorization was approved by Increase, the card network through
          #     stand-in processing, or the user through a real-time decision.
          #
          #   @param additional_amounts [Increase::Models::CardPayment::Element::CardIncrement::AdditionalAmounts]
          #     Additional amounts associated with the card authorization, such as ATM surcharge
          #     fees. These are usually a subset of the `amount` field and are used to provide
          #     more detailed information about the transaction.
          #
          #   @param amount [Integer]
          #     The amount of this increment in the minor unit of the transaction's currency.
          #     For dollars, for example, this is cents.
          #
          #   @param card_authorization_id [String] The identifier for the Card Authorization this increments.
          #
          #   @param currency [Symbol, Increase::Models::CardPayment::Element::CardIncrement::Currency]
          #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the increment's
          #     currency.
          #
          #   @param network [Symbol, Increase::Models::CardPayment::Element::CardIncrement::Network]
          #     The card network used to process this card authorization.
          #
          #   @param network_identifiers [Increase::Models::CardPayment::Element::CardIncrement::NetworkIdentifiers]
          #     Network-specific identifiers for a specific request or transaction.
          #
          #   @param network_risk_score [Integer, nil]
          #     The risk score generated by the card network. For Visa this is the Visa Advanced
          #     Authorization risk score, from 0 to 99, where 99 is the riskiest.
          #
          #   @param pending_transaction_id [String, nil]
          #     The identifier of the Pending Transaction associated with this Card Increment.
          #
          #   @param presentment_amount [Integer]
          #     The amount of this increment in the minor unit of the transaction's presentment
          #     currency.
          #
          #   @param presentment_currency [String]
          #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
          #     transaction's presentment currency.
          #
          #   @param real_time_decision_id [String, nil]
          #     The identifier of the Real-Time Decision sent to approve or decline this
          #     incremental authorization.
          #
          #   @param scheme_fees [Array<Increase::Models::CardPayment::Element::CardIncrement::SchemeFee>]
          #     The scheme fees associated with this card increment.
          #
          #   @param type [Symbol, Increase::Models::CardPayment::Element::CardIncrement::Type]
          #     A constant representing the object's type. For this resource it will always be
          #     `card_increment`.
          #
          #   @param updated_authorization_amount [Integer]
          #     The updated authorization amount after this increment, in the minor unit of the
          #     transaction's currency. For dollars, for example, this is cents.

          # Whether this authorization was approved by Increase, the card network through
          # stand-in processing, or the user through a real-time decision.
          #
          # @see Increase::Models::CardPayment::Element::CardIncrement#actioner
          module Actioner
            extend Increase::Internal::Type::Enum

            # This object was actioned by the user through a real-time decision.
            USER = :user

            # This object was actioned by Increase without user intervention.
            INCREASE = :increase

            # This object was actioned by the network, through stand-in processing.
            NETWORK = :network

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see Increase::Models::CardPayment::Element::CardIncrement#additional_amounts
          class AdditionalAmounts < Increase::Internal::Type::BaseModel
            # @!attribute clinic
            #   The part of this transaction amount that was for clinic-related services.
            #
            #   @return [Increase::Models::CardPayment::Element::CardIncrement::AdditionalAmounts::Clinic, nil]
            required :clinic,
                     -> { Increase::CardPayment::Element::CardIncrement::AdditionalAmounts::Clinic },
                     nil?: true

            # @!attribute dental
            #   The part of this transaction amount that was for dental-related services.
            #
            #   @return [Increase::Models::CardPayment::Element::CardIncrement::AdditionalAmounts::Dental, nil]
            required :dental,
                     -> { Increase::CardPayment::Element::CardIncrement::AdditionalAmounts::Dental },
                     nil?: true

            # @!attribute original
            #   The original pre-authorized amount.
            #
            #   @return [Increase::Models::CardPayment::Element::CardIncrement::AdditionalAmounts::Original, nil]
            required :original,
                     -> { Increase::CardPayment::Element::CardIncrement::AdditionalAmounts::Original },
                     nil?: true

            # @!attribute prescription
            #   The part of this transaction amount that was for healthcare prescriptions.
            #
            #   @return [Increase::Models::CardPayment::Element::CardIncrement::AdditionalAmounts::Prescription, nil]
            required :prescription,
                     -> { Increase::CardPayment::Element::CardIncrement::AdditionalAmounts::Prescription },
                     nil?: true

            # @!attribute surcharge
            #   The surcharge amount charged for this transaction by the merchant.
            #
            #   @return [Increase::Models::CardPayment::Element::CardIncrement::AdditionalAmounts::Surcharge, nil]
            required :surcharge,
                     -> { Increase::CardPayment::Element::CardIncrement::AdditionalAmounts::Surcharge },
                     nil?: true

            # @!attribute total_cumulative
            #   The total amount of a series of incremental authorizations, optionally provided.
            #
            #   @return [Increase::Models::CardPayment::Element::CardIncrement::AdditionalAmounts::TotalCumulative, nil]
            required :total_cumulative,
                     -> { Increase::CardPayment::Element::CardIncrement::AdditionalAmounts::TotalCumulative },
                     nil?: true

            # @!attribute total_healthcare
            #   The total amount of healthcare-related additional amounts.
            #
            #   @return [Increase::Models::CardPayment::Element::CardIncrement::AdditionalAmounts::TotalHealthcare, nil]
            required :total_healthcare,
                     -> { Increase::CardPayment::Element::CardIncrement::AdditionalAmounts::TotalHealthcare },
                     nil?: true

            # @!attribute transit
            #   The part of this transaction amount that was for transit-related services.
            #
            #   @return [Increase::Models::CardPayment::Element::CardIncrement::AdditionalAmounts::Transit, nil]
            required :transit,
                     -> { Increase::CardPayment::Element::CardIncrement::AdditionalAmounts::Transit },
                     nil?: true

            # @!attribute unknown
            #   An unknown additional amount.
            #
            #   @return [Increase::Models::CardPayment::Element::CardIncrement::AdditionalAmounts::Unknown, nil]
            required :unknown,
                     -> { Increase::CardPayment::Element::CardIncrement::AdditionalAmounts::Unknown },
                     nil?: true

            # @!attribute vision
            #   The part of this transaction amount that was for vision-related services.
            #
            #   @return [Increase::Models::CardPayment::Element::CardIncrement::AdditionalAmounts::Vision, nil]
            required :vision,
                     -> { Increase::CardPayment::Element::CardIncrement::AdditionalAmounts::Vision },
                     nil?: true

            # @!method initialize(clinic:, dental:, original:, prescription:, surcharge:, total_cumulative:, total_healthcare:, transit:, unknown:, vision:)
            #   Additional amounts associated with the card authorization, such as ATM surcharge
            #   fees. These are usually a subset of the `amount` field and are used to provide
            #   more detailed information about the transaction.
            #
            #   @param clinic [Increase::Models::CardPayment::Element::CardIncrement::AdditionalAmounts::Clinic, nil]
            #     The part of this transaction amount that was for clinic-related services.
            #
            #   @param dental [Increase::Models::CardPayment::Element::CardIncrement::AdditionalAmounts::Dental, nil]
            #     The part of this transaction amount that was for dental-related services.
            #
            #   @param original [Increase::Models::CardPayment::Element::CardIncrement::AdditionalAmounts::Original, nil]
            #     The original pre-authorized amount.
            #
            #   @param prescription [Increase::Models::CardPayment::Element::CardIncrement::AdditionalAmounts::Prescription, nil]
            #     The part of this transaction amount that was for healthcare prescriptions.
            #
            #   @param surcharge [Increase::Models::CardPayment::Element::CardIncrement::AdditionalAmounts::Surcharge, nil]
            #     The surcharge amount charged for this transaction by the merchant.
            #
            #   @param total_cumulative [Increase::Models::CardPayment::Element::CardIncrement::AdditionalAmounts::TotalCumulative, nil]
            #     The total amount of a series of incremental authorizations, optionally provided.
            #
            #   @param total_healthcare [Increase::Models::CardPayment::Element::CardIncrement::AdditionalAmounts::TotalHealthcare, nil]
            #     The total amount of healthcare-related additional amounts.
            #
            #   @param transit [Increase::Models::CardPayment::Element::CardIncrement::AdditionalAmounts::Transit, nil]
            #     The part of this transaction amount that was for transit-related services.
            #
            #   @param unknown [Increase::Models::CardPayment::Element::CardIncrement::AdditionalAmounts::Unknown, nil]
            #     An unknown additional amount.
            #
            #   @param vision [Increase::Models::CardPayment::Element::CardIncrement::AdditionalAmounts::Vision, nil]
            #     The part of this transaction amount that was for vision-related services.

            # @see Increase::Models::CardPayment::Element::CardIncrement::AdditionalAmounts#clinic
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

            # @see Increase::Models::CardPayment::Element::CardIncrement::AdditionalAmounts#dental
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

            # @see Increase::Models::CardPayment::Element::CardIncrement::AdditionalAmounts#original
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

            # @see Increase::Models::CardPayment::Element::CardIncrement::AdditionalAmounts#prescription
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

            # @see Increase::Models::CardPayment::Element::CardIncrement::AdditionalAmounts#surcharge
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

            # @see Increase::Models::CardPayment::Element::CardIncrement::AdditionalAmounts#total_cumulative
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

            # @see Increase::Models::CardPayment::Element::CardIncrement::AdditionalAmounts#total_healthcare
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

            # @see Increase::Models::CardPayment::Element::CardIncrement::AdditionalAmounts#transit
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

            # @see Increase::Models::CardPayment::Element::CardIncrement::AdditionalAmounts#unknown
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

            # @see Increase::Models::CardPayment::Element::CardIncrement::AdditionalAmounts#vision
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

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the increment's
          # currency.
          #
          # @see Increase::Models::CardPayment::Element::CardIncrement#currency
          module Currency
            extend Increase::Internal::Type::Enum

            # US Dollar (USD)
            USD = :USD

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # The card network used to process this card authorization.
          #
          # @see Increase::Models::CardPayment::Element::CardIncrement#network
          module Network
            extend Increase::Internal::Type::Enum

            # Visa
            VISA = :visa

            # Pulse
            PULSE = :pulse

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see Increase::Models::CardPayment::Element::CardIncrement#network_identifiers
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

          class SchemeFee < Increase::Internal::Type::BaseModel
            # @!attribute amount
            #   The fee amount given as a string containing a decimal number.
            #
            #   @return [String]
            required :amount, String

            # @!attribute created_at
            #   The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) time at which the fee was
            #   created.
            #
            #   @return [Time]
            required :created_at, Time

            # @!attribute currency
            #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the fee
            #   reimbursement.
            #
            #   @return [Symbol, Increase::Models::CardPayment::Element::CardIncrement::SchemeFee::Currency]
            required :currency, enum: -> { Increase::CardPayment::Element::CardIncrement::SchemeFee::Currency }

            # @!attribute fee_type
            #   The type of fee being assessed.
            #
            #   @return [Symbol, Increase::Models::CardPayment::Element::CardIncrement::SchemeFee::FeeType]
            required :fee_type, enum: -> { Increase::CardPayment::Element::CardIncrement::SchemeFee::FeeType }

            # @!attribute fixed_component
            #   The fixed component of the fee, if applicable, given in major units of the fee
            #   amount.
            #
            #   @return [String, nil]
            required :fixed_component, String, nil?: true

            # @!attribute variable_rate
            #   The variable rate component of the fee, if applicable, given as a decimal (e.g.,
            #   0.015 for 1.5%).
            #
            #   @return [String, nil]
            required :variable_rate, String, nil?: true

            # @!method initialize(amount:, created_at:, currency:, fee_type:, fixed_component:, variable_rate:)
            #   @param amount [String] The fee amount given as a string containing a decimal number.
            #
            #   @param created_at [Time]
            #     The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) time at which the fee was
            #     created.
            #
            #   @param currency [Symbol, Increase::Models::CardPayment::Element::CardIncrement::SchemeFee::Currency]
            #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the fee
            #     reimbursement.
            #
            #   @param fee_type [Symbol, Increase::Models::CardPayment::Element::CardIncrement::SchemeFee::FeeType]
            #     The type of fee being assessed.
            #
            #   @param fixed_component [String, nil]
            #     The fixed component of the fee, if applicable, given in major units of the fee
            #     amount.
            #
            #   @param variable_rate [String, nil]
            #     The variable rate component of the fee, if applicable, given as a decimal (e.g.,
            #     0.015 for 1.5%).

            # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the fee
            # reimbursement.
            #
            # @see Increase::Models::CardPayment::Element::CardIncrement::SchemeFee#currency
            module Currency
              extend Increase::Internal::Type::Enum

              # US Dollar (USD)
              USD = :USD

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # The type of fee being assessed.
            #
            # @see Increase::Models::CardPayment::Element::CardIncrement::SchemeFee#fee_type
            module FeeType
              extend Increase::Internal::Type::Enum

              # International Service Assessment (ISA) single-currency is a fee assessed by the card network for cross-border transactions presented and settled in the same currency.
              VISA_INTERNATIONAL_SERVICE_ASSESSMENT_SINGLE_CURRENCY =
                :visa_international_service_assessment_single_currency

              # International Service Assessment (ISA) cross-currency is a fee assessed by the card network for cross-border transactions presented and settled in different currencies.
              VISA_INTERNATIONAL_SERVICE_ASSESSMENT_CROSS_CURRENCY =
                :visa_international_service_assessment_cross_currency

              # Activity and charges for Visa Settlement System processing for POS (Point-Of-Sale) authorization transactions. Authorization is the process of approving or declining the transaction amount specified. The fee is assessed to the Issuer.
              VISA_AUTHORIZATION_DOMESTIC_POINT_OF_SALE = :visa_authorization_domestic_point_of_sale

              # Activity and charges for Visa Settlement System processing for POS (Point-Of-Sale) International authorization transactions. Authorization is the process of approving or declining the transaction amount specified. The fee is assessed to the Issuer.
              VISA_AUTHORIZATION_INTERNATIONAL_POINT_OF_SALE = :visa_authorization_international_point_of_sale

              # Activity and charges for Visa Settlement System processing for Canada Region POS (Point-of-Sale) authorization transactions. Authorization is the process of approving or declining the transaction amount specified.
              VISA_AUTHORIZATION_CANADA_POINT_OF_SALE = :visa_authorization_canada_point_of_sale

              # Activity only for Visa Settlement System authorization processing of POS (Point-Of-Sale) reversal transactions. Authorization reversal represents a VSS message that undoes the complete or partial actions of a previous authorization request.
              VISA_AUTHORIZATION_REVERSAL_POINT_OF_SALE = :visa_authorization_reversal_point_of_sale

              # Activity only for Visa Settlement System authorization processing of POS (Point-Of-Sale) International reversal transactions. Authorization reversal represents a VSS message that undoes the complete or partial actions of a previous authorization request.
              VISA_AUTHORIZATION_REVERSAL_INTERNATIONAL_POINT_OF_SALE =
                :visa_authorization_reversal_international_point_of_sale

              # A per Address Verification Service (AVS) result fee. Applies to all usable AVS result codes.
              VISA_AUTHORIZATION_ADDRESS_VERIFICATION_SERVICE = :visa_authorization_address_verification_service

              # Advanced Authorization is a fraud detection tool that monitors and risk evaluates 100 percent of US VisaNet authorizations in real-time. Activity related to Purchase (includes Signature Authenticated Visa and PIN Authenticated Visa Debit (PAVD) transactions) and ATM transactions.
              VISA_ADVANCED_AUTHORIZATION = :visa_advanced_authorization

              # Issuer Transactions Visa represents a charge based on total actual monthly processing (Visa transactions only) through a VisaNet Access Point (VAP). Charges are assessed to the processor for each VisaNet Access Point.
              VISA_MESSAGE_TRANSMISSION = :visa_message_transmission

              # Activity, per inquiry, related to the domestic Issuer for Account Number Verification.
              VISA_ACCOUNT_VERIFICATION_DOMESTIC = :visa_account_verification_domestic

              # Activity, per inquiry, related to the international Issuer for Account Number Verification.
              VISA_ACCOUNT_VERIFICATION_INTERNATIONAL = :visa_account_verification_international

              # Activity, per inquiry, related to the US-Canada Issuer for Account Number Verification.
              VISA_ACCOUNT_VERIFICATION_CANADA = :visa_account_verification_canada

              # The Corporate Acceptance Fee is charged to issuers and is based on the monthly sales volume on Commercial and Government Debit, Prepaid, Credit, Charge, or Deferred Debit card transactions.
              VISA_CORPORATE_ACCEPTANCE_FEE = :visa_corporate_acceptance_fee

              # The Consumer Debit Acceptance Fee is charged to issuers and is based on the monthly sales volume of Consumer Debit or Prepaid card transactions. The cashback portion of a Debit and Prepaid card transaction is excluded from the sales volume calculation.
              VISA_CONSUMER_DEBIT_ACCEPTANCE_FEE = :visa_consumer_debit_acceptance_fee

              # The Business Acceptance Fee is charged to issuers and is based on the monthly sales volume on Business Debit, Prepaid, Credit, Charge, or Deferred Debit card transactions. The cashback portion is included in the sales volume calculation with the exception of a Debit and Prepaid card transactions.
              VISA_BUSINESS_DEBIT_ACCEPTANCE_FEE = :visa_business_debit_acceptance_fee

              # The Business Credit Acceptance Fee is charged to issuers and is based on the monthly sales volume on Business Credit card transactions.
              VISA_BUSINESS_CREDIT_ACCEPTANCE_FEE = :visa_business_credit_acceptance_fee

              # The Purchasing Card Acceptance Fee is charged to issuers and is based on the monthly sales volume on Commercial and Government Debit, Prepaid, Credit, Charge, or Deferred Debit card transactions.
              VISA_PURCHASING_ACCEPTANCE_FEE = :visa_purchasing_acceptance_fee

              # Activity and fees for the processing of a sales draft original for a purchase transaction.
              VISA_PURCHASE_DOMESTIC = :visa_purchase_domestic

              # Activity and fees for the processing of an international sales draft original for a purchase transaction.
              VISA_PURCHASE_INTERNATIONAL = :visa_purchase_international

              # Apple Pay Credit Product Token Purchase Original Transactions. This fee is billed by Visa on behalf of Apple Inc. for Apple Pay transactions.
              VISA_CREDIT_PURCHASE_TOKEN = :visa_credit_purchase_token

              # Apple Pay Debit Product Token Purchase Original Transactions. This fee is billed by Visa on behalf of Apple Inc. for Apple Pay transactions.
              VISA_DEBIT_PURCHASE_TOKEN = :visa_debit_purchase_token

              # A per transaction fee assessed for Base II financial draft - Issuer.
              VISA_CLEARING_TRANSMISSION = :visa_clearing_transmission

              # Issuer charge for Non-Financial OCT/AFT Authorization 0100 and Declined Financial OCT/AFT 0200 transactions.
              VISA_DIRECT_AUTHORIZATION = :visa_direct_authorization

              # Data processing charge for Visa Direct OCTs for all business application identifiers (BAIs) other than money transfer-bank initiated (BI). BASE II transactions.
              VISA_DIRECT_TRANSACTION_DOMESTIC = :visa_direct_transaction_domestic

              # Issuer card service fee for Commercial Credit cards.
              VISA_SERVICE_COMMERCIAL_CREDIT = :visa_service_commercial_credit

              # Issuer Advertising Service Fee for Commercial Credit cards.
              VISA_ADVERTISING_SERVICE_COMMERCIAL_CREDIT = :visa_advertising_service_commercial_credit

              # Issuer Community Growth Acceleration Program Fee.
              VISA_COMMUNITY_GROWTH_ACCELERATION_PROGRAM = :visa_community_growth_acceleration_program

              # Issuer Processing Guarantee for Commercial Credit cards.
              VISA_PROCESSING_GUARANTEE_COMMERCIAL_CREDIT = :visa_processing_guarantee_commercial_credit

              # Activity and fees for the processing of an original cash withdrawal at a domestic ATM.
              VISA_ATM_CASH_WITHDRAWAL_DOMESTIC = :visa_atm_cash_withdrawal_domestic

              # Activity and fees for the processing of an original cash withdrawal at an international ATM.
              VISA_ATM_CASH_WITHDRAWAL_INTERNATIONAL = :visa_atm_cash_withdrawal_international

              # Activity and fees for the processing of an original deposit at a domestic ATM.
              VISA_ATM_CASH_DEPOSIT_DOMESTIC = :visa_atm_cash_deposit_domestic

              # Pulse Switch Fee is a fee charged by the Pulse network for processing transactions on its network.
              PULSE_SWITCH_FEE = :pulse_switch_fee

              # Pulse Switch Fee Credit is a credit of the Pulse Switch Fee charged for an authorization that was subsequently reversed in full.
              PULSE_SWITCH_FEE_CREDIT = :pulse_switch_fee_credit

              # Pulse Tokenization Fee is a fee charged by the Pulse network for processing tokenized transactions on its network.
              PULSE_TOKENIZATION_FEE = :pulse_tokenization_fee

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # A constant representing the object's type. For this resource it will always be
          # `card_increment`.
          #
          # @see Increase::Models::CardPayment::Element::CardIncrement#type
          module Type
            extend Increase::Internal::Type::Enum

            CARD_INCREMENT = :card_increment

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # @see Increase::Models::CardPayment::Element#card_refund
        class CardRefund < Increase::Internal::Type::BaseModel
          # @!attribute id
          #   The Card Refund identifier.
          #
          #   @return [String]
          required :id, String

          # @!attribute amount
          #   The amount in the minor unit of the transaction's settlement currency. For
          #   dollars, for example, this is cents.
          #
          #   @return [Integer]
          required :amount, Integer

          # @!attribute card_payment_id
          #   The ID of the Card Payment this transaction belongs to.
          #
          #   @return [String]
          required :card_payment_id, String

          # @!attribute cashback
          #   Cashback debited for this transaction, if eligible. Cashback is paid out in
          #   aggregate, monthly.
          #
          #   @return [Increase::Models::CardPayment::Element::CardRefund::Cashback, nil]
          required :cashback, -> { Increase::CardPayment::Element::CardRefund::Cashback }, nil?: true

          # @!attribute currency
          #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
          #   transaction's settlement currency.
          #
          #   @return [Symbol, Increase::Models::CardPayment::Element::CardRefund::Currency]
          required :currency, enum: -> { Increase::CardPayment::Element::CardRefund::Currency }

          # @!attribute interchange
          #   Interchange assessed as a part of this transaction.
          #
          #   @return [Increase::Models::CardPayment::Element::CardRefund::Interchange, nil]
          required :interchange, -> { Increase::CardPayment::Element::CardRefund::Interchange }, nil?: true

          # @!attribute merchant_acceptor_id
          #   The merchant identifier (commonly abbreviated as MID) of the merchant the card
          #   is transacting with.
          #
          #   @return [String]
          required :merchant_acceptor_id, String

          # @!attribute merchant_category_code
          #   The 4-digit MCC describing the merchant's business.
          #
          #   @return [String]
          required :merchant_category_code, String

          # @!attribute merchant_city
          #   The city the merchant resides in.
          #
          #   @return [String]
          required :merchant_city, String

          # @!attribute merchant_country
          #   The country the merchant resides in.
          #
          #   @return [String]
          required :merchant_country, String

          # @!attribute merchant_name
          #   The name of the merchant.
          #
          #   @return [String]
          required :merchant_name, String

          # @!attribute merchant_postal_code
          #   The merchant's postal code. For US merchants this is always a 5-digit ZIP code.
          #
          #   @return [String, nil]
          required :merchant_postal_code, String, nil?: true

          # @!attribute merchant_state
          #   The state the merchant resides in.
          #
          #   @return [String, nil]
          required :merchant_state, String, nil?: true

          # @!attribute network
          #   The card network on which this transaction was processed.
          #
          #   @return [Symbol, Increase::Models::CardPayment::Element::CardRefund::Network]
          required :network, enum: -> { Increase::CardPayment::Element::CardRefund::Network }

          # @!attribute network_identifiers
          #   Network-specific identifiers for this refund.
          #
          #   @return [Increase::Models::CardPayment::Element::CardRefund::NetworkIdentifiers]
          required :network_identifiers, -> { Increase::CardPayment::Element::CardRefund::NetworkIdentifiers }

          # @!attribute presentment_amount
          #   The amount in the minor unit of the transaction's presentment currency.
          #
          #   @return [Integer]
          required :presentment_amount, Integer

          # @!attribute presentment_currency
          #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
          #   transaction's presentment currency.
          #
          #   @return [String]
          required :presentment_currency, String

          # @!attribute purchase_details
          #   Additional details about the card purchase, such as tax and industry-specific
          #   fields.
          #
          #   @return [Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails, nil]
          required :purchase_details,
                   -> {
                     Increase::CardPayment::Element::CardRefund::PurchaseDetails
                   },
                   nil?: true

          # @!attribute scheme_fees
          #   The scheme fees associated with this card refund.
          #
          #   @return [Array<Increase::Models::CardPayment::Element::CardRefund::SchemeFee>]
          required :scheme_fees,
                   -> { Increase::Internal::Type::ArrayOf[Increase::CardPayment::Element::CardRefund::SchemeFee] }

          # @!attribute transaction_id
          #   The identifier of the Transaction associated with this Transaction.
          #
          #   @return [String]
          required :transaction_id, String

          # @!attribute type
          #   A constant representing the object's type. For this resource it will always be
          #   `card_refund`.
          #
          #   @return [Symbol, Increase::Models::CardPayment::Element::CardRefund::Type]
          required :type, enum: -> { Increase::CardPayment::Element::CardRefund::Type }

          # @!method initialize(id:, amount:, card_payment_id:, cashback:, currency:, interchange:, merchant_acceptor_id:, merchant_category_code:, merchant_city:, merchant_country:, merchant_name:, merchant_postal_code:, merchant_state:, network:, network_identifiers:, presentment_amount:, presentment_currency:, purchase_details:, scheme_fees:, transaction_id:, type:)
          #   A Card Refund object. This field will be present in the JSON response if and
          #   only if `category` is equal to `card_refund`. Card Refunds move money back to
          #   the cardholder. While they are usually connected to a Card Settlement, an
          #   acquirer can also refund money directly to a card without relation to a
          #   transaction.
          #
          #   @param id [String] The Card Refund identifier.
          #
          #   @param amount [Integer]
          #     The amount in the minor unit of the transaction's settlement currency. For
          #     dollars, for example, this is cents.
          #
          #   @param card_payment_id [String] The ID of the Card Payment this transaction belongs to.
          #
          #   @param cashback [Increase::Models::CardPayment::Element::CardRefund::Cashback, nil]
          #     Cashback debited for this transaction, if eligible. Cashback is paid out in
          #     aggregate, monthly.
          #
          #   @param currency [Symbol, Increase::Models::CardPayment::Element::CardRefund::Currency]
          #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
          #     transaction's settlement currency.
          #
          #   @param interchange [Increase::Models::CardPayment::Element::CardRefund::Interchange, nil]
          #     Interchange assessed as a part of this transaction.
          #
          #   @param merchant_acceptor_id [String]
          #     The merchant identifier (commonly abbreviated as MID) of the merchant the card
          #     is transacting with.
          #
          #   @param merchant_category_code [String] The 4-digit MCC describing the merchant's business.
          #
          #   @param merchant_city [String] The city the merchant resides in.
          #
          #   @param merchant_country [String] The country the merchant resides in.
          #
          #   @param merchant_name [String] The name of the merchant.
          #
          #   @param merchant_postal_code [String, nil]
          #     The merchant's postal code. For US merchants this is always a 5-digit ZIP code.
          #
          #   @param merchant_state [String, nil] The state the merchant resides in.
          #
          #   @param network [Symbol, Increase::Models::CardPayment::Element::CardRefund::Network]
          #     The card network on which this transaction was processed.
          #
          #   @param network_identifiers [Increase::Models::CardPayment::Element::CardRefund::NetworkIdentifiers]
          #     Network-specific identifiers for this refund.
          #
          #   @param presentment_amount [Integer]
          #     The amount in the minor unit of the transaction's presentment currency.
          #
          #   @param presentment_currency [String]
          #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
          #     transaction's presentment currency.
          #
          #   @param purchase_details [Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails, nil]
          #     Additional details about the card purchase, such as tax and industry-specific
          #     fields.
          #
          #   @param scheme_fees [Array<Increase::Models::CardPayment::Element::CardRefund::SchemeFee>]
          #     The scheme fees associated with this card refund.
          #
          #   @param transaction_id [String] The identifier of the Transaction associated with this Transaction.
          #
          #   @param type [Symbol, Increase::Models::CardPayment::Element::CardRefund::Type]
          #     A constant representing the object's type. For this resource it will always be
          #     `card_refund`.

          # @see Increase::Models::CardPayment::Element::CardRefund#cashback
          class Cashback < Increase::Internal::Type::BaseModel
            # @!attribute amount
            #   The cashback amount given as a string containing a decimal number. The amount is
            #   a positive number if it will be credited to you (e.g., settlements) and a
            #   negative number if it will be debited (e.g., refunds).
            #
            #   @return [String]
            required :amount, String

            # @!attribute currency
            #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the cashback.
            #
            #   @return [Symbol, Increase::Models::CardPayment::Element::CardRefund::Cashback::Currency]
            required :currency, enum: -> { Increase::CardPayment::Element::CardRefund::Cashback::Currency }

            # @!method initialize(amount:, currency:)
            #   Cashback debited for this transaction, if eligible. Cashback is paid out in
            #   aggregate, monthly.
            #
            #   @param amount [String]
            #     The cashback amount given as a string containing a decimal number. The amount is
            #     a positive number if it will be credited to you (e.g., settlements) and a
            #     negative number if it will be debited (e.g., refunds).
            #
            #   @param currency [Symbol, Increase::Models::CardPayment::Element::CardRefund::Cashback::Currency]
            #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the cashback.

            # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the cashback.
            #
            # @see Increase::Models::CardPayment::Element::CardRefund::Cashback#currency
            module Currency
              extend Increase::Internal::Type::Enum

              # US Dollar (USD)
              USD = :USD

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
          # transaction's settlement currency.
          #
          # @see Increase::Models::CardPayment::Element::CardRefund#currency
          module Currency
            extend Increase::Internal::Type::Enum

            # US Dollar (USD)
            USD = :USD

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see Increase::Models::CardPayment::Element::CardRefund#interchange
          class Interchange < Increase::Internal::Type::BaseModel
            # @!attribute adjustment
            #   An adjustment the card network made to the interchange after this transaction
            #   cleared, if any.
            #
            #   @return [Increase::Models::CardPayment::Element::CardRefund::Interchange::Adjustment, nil]
            required :adjustment,
                     -> { Increase::CardPayment::Element::CardRefund::Interchange::Adjustment },
                     nil?: true

            # @!attribute amount
            #   The interchange amount given as a string containing a decimal number in major
            #   units (so e.g., "3.14" for $3.14). The amount is a positive number if it is
            #   credited to Increase (e.g., settlements) and a negative number if it is debited
            #   (e.g., refunds).
            #
            #   @return [String]
            required :amount, String

            # @!attribute code
            #   The card network specific interchange code.
            #
            #   @return [String, nil]
            required :code, String, nil?: true

            # @!attribute currency
            #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the interchange
            #   reimbursement.
            #
            #   @return [Symbol, Increase::Models::CardPayment::Element::CardRefund::Interchange::Currency]
            required :currency, enum: -> { Increase::CardPayment::Element::CardRefund::Interchange::Currency }

            # @!method initialize(adjustment:, amount:, code:, currency:)
            #   Interchange assessed as a part of this transaction.
            #
            #   @param adjustment [Increase::Models::CardPayment::Element::CardRefund::Interchange::Adjustment, nil]
            #     An adjustment the card network made to the interchange after this transaction
            #     cleared, if any.
            #
            #   @param amount [String]
            #     The interchange amount given as a string containing a decimal number in major
            #     units (so e.g., "3.14" for $3.14). The amount is a positive number if it is
            #     credited to Increase (e.g., settlements) and a negative number if it is debited
            #     (e.g., refunds).
            #
            #   @param code [String, nil] The card network specific interchange code.
            #
            #   @param currency [Symbol, Increase::Models::CardPayment::Element::CardRefund::Interchange::Currency]
            #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the interchange
            #     reimbursement.

            # @see Increase::Models::CardPayment::Element::CardRefund::Interchange#adjustment
            class Adjustment < Increase::Internal::Type::BaseModel
              # @!attribute adjusted_at
              #   The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
              #   the interchange was adjusted.
              #
              #   @return [Time]
              required :adjusted_at, Time

              # @!attribute amount
              #   The adjustment amount given as a string containing a decimal number in major
              #   units (so e.g., "3.14" for $3.14). The amount is a positive number if it is
              #   credited to Increase and a negative number if it is debited.
              #
              #   @return [String]
              required :amount, String

              # @!attribute code
              #   The card network specific interchange code that applies after the adjustment.
              #
              #   @return [String]
              required :code, String

              # @!method initialize(adjusted_at:, amount:, code:)
              #   An adjustment the card network made to the interchange after this transaction
              #   cleared, if any.
              #
              #   @param adjusted_at [Time]
              #     The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
              #     the interchange was adjusted.
              #
              #   @param amount [String]
              #     The adjustment amount given as a string containing a decimal number in major
              #     units (so e.g., "3.14" for $3.14). The amount is a positive number if it is
              #     credited to Increase and a negative number if it is debited.
              #
              #   @param code [String] The card network specific interchange code that applies after the adjustment.
            end

            # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the interchange
            # reimbursement.
            #
            # @see Increase::Models::CardPayment::Element::CardRefund::Interchange#currency
            module Currency
              extend Increase::Internal::Type::Enum

              # US Dollar (USD)
              USD = :USD

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # The card network on which this transaction was processed.
          #
          # @see Increase::Models::CardPayment::Element::CardRefund#network
          module Network
            extend Increase::Internal::Type::Enum

            # Visa
            VISA = :visa

            # Pulse
            PULSE = :pulse

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see Increase::Models::CardPayment::Element::CardRefund#network_identifiers
          class NetworkIdentifiers < Increase::Internal::Type::BaseModel
            # @!attribute acquirer_business_id
            #   A network assigned business ID that identifies the acquirer that processed this
            #   transaction.
            #
            #   @return [String]
            required :acquirer_business_id, String

            # @!attribute acquirer_reference_number
            #   A globally unique identifier for this settlement.
            #
            #   @return [String]
            required :acquirer_reference_number, String

            # @!attribute authorization_identification_response
            #   The randomly generated 6-character Authorization Identification Response code
            #   sent back to the acquirer in an approved response.
            #
            #   @return [String, nil]
            required :authorization_identification_response, String, nil?: true

            # @!attribute transaction_id
            #   A globally unique transaction identifier provided by the card network, used
            #   across multiple life-cycle requests.
            #
            #   @return [String, nil]
            required :transaction_id, String, nil?: true

            # @!method initialize(acquirer_business_id:, acquirer_reference_number:, authorization_identification_response:, transaction_id:)
            #   Network-specific identifiers for this refund.
            #
            #   @param acquirer_business_id [String]
            #     A network assigned business ID that identifies the acquirer that processed this
            #     transaction.
            #
            #   @param acquirer_reference_number [String] A globally unique identifier for this settlement.
            #
            #   @param authorization_identification_response [String, nil]
            #     The randomly generated 6-character Authorization Identification Response code
            #     sent back to the acquirer in an approved response.
            #
            #   @param transaction_id [String, nil]
            #     A globally unique transaction identifier provided by the card network, used
            #     across multiple life-cycle requests.
          end

          # @see Increase::Models::CardPayment::Element::CardRefund#purchase_details
          class PurchaseDetails < Increase::Internal::Type::BaseModel
            # @!attribute car_rental
            #   Fields specific to car rentals.
            #
            #   @return [Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails::CarRental, nil]
            required :car_rental,
                     -> { Increase::CardPayment::Element::CardRefund::PurchaseDetails::CarRental },
                     nil?: true

            # @!attribute customer_reference_identifier
            #   An identifier from the merchant for the customer or consumer.
            #
            #   @return [String, nil]
            required :customer_reference_identifier, String, nil?: true

            # @!attribute fleet
            #   Fields specific to fleet purchases.
            #
            #   @return [Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails::Fleet, nil]
            required :fleet,
                     -> {
                       Increase::CardPayment::Element::CardRefund::PurchaseDetails::Fleet
                     },
                     nil?: true

            # @!attribute local_tax_amount
            #   The state or provincial tax amount in minor units.
            #
            #   @return [Integer, nil]
            required :local_tax_amount, Integer, nil?: true

            # @!attribute local_tax_currency
            #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the local tax
            #   assessed.
            #
            #   @return [String, nil]
            required :local_tax_currency, String, nil?: true

            # @!attribute lodging
            #   Fields specific to lodging.
            #
            #   @return [Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails::Lodging, nil]
            required :lodging,
                     -> {
                       Increase::CardPayment::Element::CardRefund::PurchaseDetails::Lodging
                     },
                     nil?: true

            # @!attribute national_tax_amount
            #   The national tax amount in minor units.
            #
            #   @return [Integer, nil]
            required :national_tax_amount, Integer, nil?: true

            # @!attribute national_tax_currency
            #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the local tax
            #   assessed.
            #
            #   @return [String, nil]
            required :national_tax_currency, String, nil?: true

            # @!attribute purchase_identifier
            #   An identifier from the merchant for the purchase to the issuer and cardholder.
            #
            #   @return [String, nil]
            required :purchase_identifier, String, nil?: true

            # @!attribute purchase_identifier_format
            #   The format of the purchase identifier.
            #
            #   @return [Symbol, Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails::PurchaseIdentifierFormat, nil]
            required :purchase_identifier_format,
                     enum: -> {
                       Increase::CardPayment::Element::CardRefund::PurchaseDetails::PurchaseIdentifierFormat
                     },
                     nil?: true

            # @!attribute travel
            #   Fields specific to travel.
            #
            #   @return [Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails::Travel, nil]
            required :travel,
                     -> {
                       Increase::CardPayment::Element::CardRefund::PurchaseDetails::Travel
                     },
                     nil?: true

            # @!method initialize(car_rental:, customer_reference_identifier:, fleet:, local_tax_amount:, local_tax_currency:, lodging:, national_tax_amount:, national_tax_currency:, purchase_identifier:, purchase_identifier_format:, travel:)
            #   Additional details about the card purchase, such as tax and industry-specific
            #   fields.
            #
            #   @param car_rental [Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails::CarRental, nil]
            #     Fields specific to car rentals.
            #
            #   @param customer_reference_identifier [String, nil]
            #     An identifier from the merchant for the customer or consumer.
            #
            #   @param fleet [Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails::Fleet, nil]
            #     Fields specific to fleet purchases.
            #
            #   @param local_tax_amount [Integer, nil] The state or provincial tax amount in minor units.
            #
            #   @param local_tax_currency [String, nil]
            #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the local tax
            #     assessed.
            #
            #   @param lodging [Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails::Lodging, nil]
            #     Fields specific to lodging.
            #
            #   @param national_tax_amount [Integer, nil] The national tax amount in minor units.
            #
            #   @param national_tax_currency [String, nil]
            #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the local tax
            #     assessed.
            #
            #   @param purchase_identifier [String, nil]
            #     An identifier from the merchant for the purchase to the issuer and cardholder.
            #
            #   @param purchase_identifier_format [Symbol, Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails::PurchaseIdentifierFormat, nil]
            #     The format of the purchase identifier.
            #
            #   @param travel [Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails::Travel, nil]
            #     Fields specific to travel.

            # @see Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails#car_rental
            class CarRental < Increase::Internal::Type::BaseModel
              # @!attribute car_class_code
              #   Code indicating the vehicle's class.
              #
              #   @return [String, nil]
              required :car_class_code, String, nil?: true

              # @!attribute checkout_date
              #   Date the customer picked up the car or, in the case of a no-show or pre-pay
              #   transaction, the scheduled pick up date.
              #
              #   @return [Date, nil]
              required :checkout_date, Date, nil?: true

              # @!attribute daily_rental_rate_amount
              #   Daily rate being charged for the vehicle.
              #
              #   @return [Integer, nil]
              required :daily_rental_rate_amount, Integer, nil?: true

              # @!attribute daily_rental_rate_currency
              #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the daily rental
              #   rate.
              #
              #   @return [String, nil]
              required :daily_rental_rate_currency, String, nil?: true

              # @!attribute days_rented
              #   Number of days the vehicle was rented.
              #
              #   @return [Integer, nil]
              required :days_rented, Integer, nil?: true

              # @!attribute extra_charges
              #   Additional charges (gas, late fee, etc.) being billed.
              #
              #   @return [Symbol, Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails::CarRental::ExtraCharges, nil]
              required :extra_charges,
                       enum: -> {
                         Increase::CardPayment::Element::CardRefund::PurchaseDetails::CarRental::ExtraCharges
                       },
                       nil?: true

              # @!attribute fuel_charges_amount
              #   Fuel charges for the vehicle.
              #
              #   @return [Integer, nil]
              required :fuel_charges_amount, Integer, nil?: true

              # @!attribute fuel_charges_currency
              #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the fuel charges
              #   assessed.
              #
              #   @return [String, nil]
              required :fuel_charges_currency, String, nil?: true

              # @!attribute insurance_charges_amount
              #   Any insurance being charged for the vehicle.
              #
              #   @return [Integer, nil]
              required :insurance_charges_amount, Integer, nil?: true

              # @!attribute insurance_charges_currency
              #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the insurance
              #   charges assessed.
              #
              #   @return [String, nil]
              required :insurance_charges_currency, String, nil?: true

              # @!attribute no_show_indicator
              #   An indicator that the cardholder is being billed for a reserved vehicle that was
              #   not actually rented (that is, a "no-show" charge).
              #
              #   @return [Symbol, Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails::CarRental::NoShowIndicator, nil]
              required :no_show_indicator,
                       enum: -> {
                         Increase::CardPayment::Element::CardRefund::PurchaseDetails::CarRental::NoShowIndicator
                       },
                       nil?: true

              # @!attribute one_way_drop_off_charges_amount
              #   Charges for returning the vehicle at a different location than where it was
              #   picked up.
              #
              #   @return [Integer, nil]
              required :one_way_drop_off_charges_amount, Integer, nil?: true

              # @!attribute one_way_drop_off_charges_currency
              #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the one-way
              #   drop-off charges assessed.
              #
              #   @return [String, nil]
              required :one_way_drop_off_charges_currency, String, nil?: true

              # @!attribute renter_name
              #   Name of the person renting the vehicle.
              #
              #   @return [String, nil]
              required :renter_name, String, nil?: true

              # @!attribute weekly_rental_rate_amount
              #   Weekly rate being charged for the vehicle.
              #
              #   @return [Integer, nil]
              required :weekly_rental_rate_amount, Integer, nil?: true

              # @!attribute weekly_rental_rate_currency
              #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the weekly
              #   rental rate.
              #
              #   @return [String, nil]
              required :weekly_rental_rate_currency, String, nil?: true

              # @!method initialize(car_class_code:, checkout_date:, daily_rental_rate_amount:, daily_rental_rate_currency:, days_rented:, extra_charges:, fuel_charges_amount:, fuel_charges_currency:, insurance_charges_amount:, insurance_charges_currency:, no_show_indicator:, one_way_drop_off_charges_amount:, one_way_drop_off_charges_currency:, renter_name:, weekly_rental_rate_amount:, weekly_rental_rate_currency:)
              #   Fields specific to car rentals.
              #
              #   @param car_class_code [String, nil] Code indicating the vehicle's class.
              #
              #   @param checkout_date [Date, nil]
              #     Date the customer picked up the car or, in the case of a no-show or pre-pay
              #     transaction, the scheduled pick up date.
              #
              #   @param daily_rental_rate_amount [Integer, nil] Daily rate being charged for the vehicle.
              #
              #   @param daily_rental_rate_currency [String, nil]
              #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the daily rental
              #     rate.
              #
              #   @param days_rented [Integer, nil] Number of days the vehicle was rented.
              #
              #   @param extra_charges [Symbol, Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails::CarRental::ExtraCharges, nil]
              #     Additional charges (gas, late fee, etc.) being billed.
              #
              #   @param fuel_charges_amount [Integer, nil] Fuel charges for the vehicle.
              #
              #   @param fuel_charges_currency [String, nil]
              #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the fuel charges
              #     assessed.
              #
              #   @param insurance_charges_amount [Integer, nil] Any insurance being charged for the vehicle.
              #
              #   @param insurance_charges_currency [String, nil]
              #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the insurance
              #     charges assessed.
              #
              #   @param no_show_indicator [Symbol, Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails::CarRental::NoShowIndicator, nil]
              #     An indicator that the cardholder is being billed for a reserved vehicle that was
              #     not actually rented (that is, a "no-show" charge).
              #
              #   @param one_way_drop_off_charges_amount [Integer, nil]
              #     Charges for returning the vehicle at a different location than where it was
              #     picked up.
              #
              #   @param one_way_drop_off_charges_currency [String, nil]
              #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the one-way
              #     drop-off charges assessed.
              #
              #   @param renter_name [String, nil] Name of the person renting the vehicle.
              #
              #   @param weekly_rental_rate_amount [Integer, nil] Weekly rate being charged for the vehicle.
              #
              #   @param weekly_rental_rate_currency [String, nil]
              #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the weekly
              #     rental rate.

              # Additional charges (gas, late fee, etc.) being billed.
              #
              # @see Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails::CarRental#extra_charges
              module ExtraCharges
                extend Increase::Internal::Type::Enum

                # No extra charge
                NO_EXTRA_CHARGE = :no_extra_charge

                # Gas
                GAS = :gas

                # Extra mileage
                EXTRA_MILEAGE = :extra_mileage

                # Late return
                LATE_RETURN = :late_return

                # One way service fee
                ONE_WAY_SERVICE_FEE = :one_way_service_fee

                # Parking violation
                PARKING_VIOLATION = :parking_violation

                # @!method self.values
                #   @return [Array<Symbol>]
              end

              # An indicator that the cardholder is being billed for a reserved vehicle that was
              # not actually rented (that is, a "no-show" charge).
              #
              # @see Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails::CarRental#no_show_indicator
              module NoShowIndicator
                extend Increase::Internal::Type::Enum

                # Not applicable
                NOT_APPLICABLE = :not_applicable

                # No show for specialized vehicle
                NO_SHOW_FOR_SPECIALIZED_VEHICLE = :no_show_for_specialized_vehicle

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end

            # @see Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails#fleet
            class Fleet < Increase::Internal::Type::BaseModel
              # @!attribute employee_number
              #   The fleet employee number.
              #
              #   @return [String, nil]
              required :employee_number, String, nil?: true

              # @!attribute fuel_quantity
              #   The quantity of fuel purchased, given as a string containing a decimal number in
              #   the indicated unit of measure.
              #
              #   @return [String, nil]
              required :fuel_quantity, String, nil?: true

              # @!attribute fuel_type
              #   The type of fuel purchased.
              #
              #   @return [Symbol, Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails::Fleet::FuelType, nil]
              required :fuel_type,
                       enum: -> {
                         Increase::CardPayment::Element::CardRefund::PurchaseDetails::Fleet::FuelType
                       },
                       nil?: true

              # @!attribute fuel_unit_cost_amount
              #   The cost per unit of fuel in minor units.
              #
              #   @return [Integer, nil]
              required :fuel_unit_cost_amount, Integer, nil?: true

              # @!attribute fuel_unit_cost_currency
              #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the fuel unit
              #   cost.
              #
              #   @return [String, nil]
              required :fuel_unit_cost_currency, String, nil?: true

              # @!attribute fuel_unit_of_measure
              #   The unit of measure for the fuel quantity.
              #
              #   @return [Symbol, Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails::Fleet::FuelUnitOfMeasure, nil]
              required :fuel_unit_of_measure,
                       enum: -> {
                         Increase::CardPayment::Element::CardRefund::PurchaseDetails::Fleet::FuelUnitOfMeasure
                       },
                       nil?: true

              # @!attribute gross_fuel_price_amount
              #   The gross fuel price in minor units.
              #
              #   @return [Integer, nil]
              required :gross_fuel_price_amount, Integer, nil?: true

              # @!attribute gross_fuel_price_currency
              #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the gross fuel
              #   price.
              #
              #   @return [String, nil]
              required :gross_fuel_price_currency, String, nil?: true

              # @!attribute gross_non_fuel_price_amount
              #   The gross non-fuel price in minor units.
              #
              #   @return [Integer, nil]
              required :gross_non_fuel_price_amount, Integer, nil?: true

              # @!attribute gross_non_fuel_price_currency
              #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the gross
              #   non-fuel price.
              #
              #   @return [String, nil]
              required :gross_non_fuel_price_currency, String, nil?: true

              # @!attribute net_fuel_price_amount
              #   The net fuel price in minor units.
              #
              #   @return [Integer, nil]
              required :net_fuel_price_amount, Integer, nil?: true

              # @!attribute net_fuel_price_currency
              #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the net fuel
              #   price.
              #
              #   @return [String, nil]
              required :net_fuel_price_currency, String, nil?: true

              # @!attribute net_non_fuel_price_amount
              #   The net non-fuel price in minor units.
              #
              #   @return [Integer, nil]
              required :net_non_fuel_price_amount, Integer, nil?: true

              # @!attribute net_non_fuel_price_currency
              #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the net non-fuel
              #   price.
              #
              #   @return [String, nil]
              required :net_non_fuel_price_currency, String, nil?: true

              # @!attribute non_fuel_product_codes
              #   The non-fuel products and services purchased, as reported by the merchant.
              #
              #   @return [Array<Symbol, Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode>, nil]
              required :non_fuel_product_codes,
                       -> {
                         Increase::Internal::Type::ArrayOf[enum: Increase::CardPayment::Element::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode]
                       },
                       nil?: true

              # @!attribute odometer_reading
              #   The odometer reading reported by the merchant.
              #
              #   @return [Integer, nil]
              required :odometer_reading, Integer, nil?: true

              # @!attribute purchase_type
              #   The type of fleet purchase.
              #
              #   @return [Symbol, Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails::Fleet::PurchaseType, nil]
              required :purchase_type,
                       enum: -> {
                         Increase::CardPayment::Element::CardRefund::PurchaseDetails::Fleet::PurchaseType
                       },
                       nil?: true

              # @!attribute service_type
              #   The type of service provided.
              #
              #   @return [Symbol, Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails::Fleet::ServiceType, nil]
              required :service_type,
                       enum: -> {
                         Increase::CardPayment::Element::CardRefund::PurchaseDetails::Fleet::ServiceType
                       },
                       nil?: true

              # @!attribute trailer_number
              #   The fleet trailer number.
              #
              #   @return [String, nil]
              required :trailer_number, String, nil?: true

              # @!method initialize(employee_number:, fuel_quantity:, fuel_type:, fuel_unit_cost_amount:, fuel_unit_cost_currency:, fuel_unit_of_measure:, gross_fuel_price_amount:, gross_fuel_price_currency:, gross_non_fuel_price_amount:, gross_non_fuel_price_currency:, net_fuel_price_amount:, net_fuel_price_currency:, net_non_fuel_price_amount:, net_non_fuel_price_currency:, non_fuel_product_codes:, odometer_reading:, purchase_type:, service_type:, trailer_number:)
              #   Fields specific to fleet purchases.
              #
              #   @param employee_number [String, nil] The fleet employee number.
              #
              #   @param fuel_quantity [String, nil]
              #     The quantity of fuel purchased, given as a string containing a decimal number in
              #     the indicated unit of measure.
              #
              #   @param fuel_type [Symbol, Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails::Fleet::FuelType, nil]
              #     The type of fuel purchased.
              #
              #   @param fuel_unit_cost_amount [Integer, nil] The cost per unit of fuel in minor units.
              #
              #   @param fuel_unit_cost_currency [String, nil]
              #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the fuel unit
              #     cost.
              #
              #   @param fuel_unit_of_measure [Symbol, Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails::Fleet::FuelUnitOfMeasure, nil]
              #     The unit of measure for the fuel quantity.
              #
              #   @param gross_fuel_price_amount [Integer, nil] The gross fuel price in minor units.
              #
              #   @param gross_fuel_price_currency [String, nil]
              #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the gross fuel
              #     price.
              #
              #   @param gross_non_fuel_price_amount [Integer, nil] The gross non-fuel price in minor units.
              #
              #   @param gross_non_fuel_price_currency [String, nil]
              #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the gross
              #     non-fuel price.
              #
              #   @param net_fuel_price_amount [Integer, nil] The net fuel price in minor units.
              #
              #   @param net_fuel_price_currency [String, nil]
              #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the net fuel
              #     price.
              #
              #   @param net_non_fuel_price_amount [Integer, nil] The net non-fuel price in minor units.
              #
              #   @param net_non_fuel_price_currency [String, nil]
              #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the net non-fuel
              #     price.
              #
              #   @param non_fuel_product_codes [Array<Symbol, Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails::Fleet::NonFuelProductCode>, nil]
              #     The non-fuel products and services purchased, as reported by the merchant.
              #
              #   @param odometer_reading [Integer, nil] The odometer reading reported by the merchant.
              #
              #   @param purchase_type [Symbol, Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails::Fleet::PurchaseType, nil]
              #     The type of fleet purchase.
              #
              #   @param service_type [Symbol, Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails::Fleet::ServiceType, nil]
              #     The type of service provided.
              #
              #   @param trailer_number [String, nil] The fleet trailer number.

              # The type of fuel purchased.
              #
              # @see Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails::Fleet#fuel_type
              module FuelType
                extend Increase::Internal::Type::Enum

                # Regular
                REGULAR = :regular

                # Mid or plus
                MID_OR_PLUS = :mid_or_plus

                # Premium or super
                PREMIUM_OR_SUPER = :premium_or_super

                # Mid or plus 2
                MID_OR_PLUS_2 = :mid_or_plus_2

                # Premium or super 2
                PREMIUM_OR_SUPER_2 = :premium_or_super_2

                # Regular ethanol 5% blend outside the United States
                REGULAR_ETHANOL_5_BLEND_NON_US = :regular_ethanol_5_blend_non_us

                # Mid or plus ethanol 5% blend outside the United States
                MID_OR_PLUS_ETHANOL_5_BLEND_NON_US = :mid_or_plus_ethanol_5_blend_non_us

                # Premium or super ethanol 5% blend outside the United States
                PREMIUM_OR_SUPER_ETHANOL_5_BLEND_NON_US = :premium_or_super_ethanol_5_blend_non_us

                # Ethanol 7.7% blend
                ETHANOL_7_7_BLEND = :ethanol_7_7_blend

                # Mid or plus 2 ethanol 5% blend outside the United States
                MID_OR_PLUS_2_ETHANOL_5_BLEND_NON_US = :mid_or_plus_2_ethanol_5_blend_non_us

                # Green gasoline regular
                GREEN_GASOLINE_REGULAR = :green_gasoline_regular

                # Green gasoline mid or plus
                GREEN_GASOLINE_MID_OR_PLUS = :green_gasoline_mid_or_plus

                # Green gasoline premium or super
                GREEN_GASOLINE_PREMIUM_OR_SUPER = :green_gasoline_premium_or_super

                # Regular diesel 2
                REGULAR_DIESEL_2 = :regular_diesel_2

                # Premium diesel 2
                PREMIUM_DIESEL_2 = :premium_diesel_2

                # Regular diesel 1
                REGULAR_DIESEL_1 = :regular_diesel_1

                # Compressed natural gas
                COMPRESSED_NATURAL_GAS = :compressed_natural_gas

                # Liquid propane gas
                LIQUID_PROPANE_GAS = :liquid_propane_gas

                # Liquid natural gas
                LIQUID_NATURAL_GAS = :liquid_natural_gas

                # E85
                E85 = :e85

                # Regular reformulated
                REGULAR_REFORMULATED = :regular_reformulated

                # Mid or plus reformulated
                MID_OR_PLUS_REFORMULATED = :mid_or_plus_reformulated

                # Premium or super reformulated
                PREMIUM_OR_SUPER_REFORMULATED = :premium_or_super_reformulated

                # Mid or plus 2 reformulated
                MID_OR_PLUS_2_REFORMULATED = :mid_or_plus_2_reformulated

                # Premium or super 2 reformulated
                PREMIUM_OR_SUPER_2_REFORMULATED = :premium_or_super_2_reformulated

                # Diesel off-road 1/2 non-taxable
                DIESEL_OFF_ROAD_1_2_NON_TAXABLE = :diesel_off_road_1_2_non_taxable

                # Diesel off-road non-taxable
                DIESEL_OFF_ROAD_NON_TAXABLE = :diesel_off_road_non_taxable

                # Biodiesel blend off-road non-taxable
                BIODIESEL_BLEND_OFF_ROAD_NON_TAXABLE = :biodiesel_blend_off_road_non_taxable

                # Racing fuel
                RACING_FUEL = :racing_fuel

                # Mid or plus 2 ethanol 10% blend
                MID_OR_PLUS_2_ETHANOL_10_BLEND = :mid_or_plus_2_ethanol_10_blend

                # Premium or super 2 ethanol 10% blend
                PREMIUM_OR_SUPER_2_ETHANOL_10_BLEND = :premium_or_super_2_ethanol_10_blend

                # Mid or plus ethanol 2–15% blend
                MID_OR_PLUS_ETHANOL_2_15_BLEND = :mid_or_plus_ethanol_2_15_blend

                # Premium or super ethanol 2–15% blend
                PREMIUM_OR_SUPER_ETHANOL_2_15_BLEND = :premium_or_super_ethanol_2_15_blend

                # Premium or super 2 ethanol 5% blend outside the United States
                PREMIUM_OR_SUPER_2_ETHANOL_5_BLEND_NON_US = :premium_or_super_2_ethanol_5_blend_non_us

                # Regular ethanol 10% blend
                REGULAR_ETHANOL_10_BLEND = :regular_ethanol_10_blend

                # Mid or plus ethanol 10% blend
                MID_OR_PLUS_ETHANOL_10_BLEND = :mid_or_plus_ethanol_10_blend

                # Premium or super ethanol 10% blend
                PREMIUM_OR_SUPER_ETHANOL_10_BLEND = :premium_or_super_ethanol_10_blend

                # B2 diesel blend 2% biodiesel
                B2_DIESEL_BLEND_2_BIODIESEL = :b2_diesel_blend_2_biodiesel

                # B5 diesel blend 5% biodiesel
                B5_DIESEL_BLEND_5_BIODIESEL = :b5_diesel_blend_5_biodiesel

                # B10 diesel blend 10% biodiesel
                B10_DIESEL_BLEND_10_BIODIESEL = :b10_diesel_blend_10_biodiesel

                # B11 diesel blend 11% biodiesel
                B11_DIESEL_BLEND_11_BIODIESEL = :b11_diesel_blend_11_biodiesel

                # B15 diesel blend 15% biodiesel
                B15_DIESEL_BLEND_15_BIODIESEL = :b15_diesel_blend_15_biodiesel

                # B20 diesel blend 20% biodiesel
                B20_DIESEL_BLEND_20_BIODIESEL = :b20_diesel_blend_20_biodiesel

                # B100 diesel blend 100% biodiesel
                B100_DIESEL_BLEND_100_BIODIESEL = :b100_diesel_blend_100_biodiesel

                # B1 diesel blend 1% biodiesel
                B1_DIESEL_BLEND_1_BIODIESEL = :b1_diesel_blend_1_biodiesel

                # Additized diesel 2
                ADDITIZED_DIESEL_2 = :additized_diesel_2

                # Additized diesel 3
                ADDITIZED_DIESEL_3 = :additized_diesel_3

                # B7 diesel blend 7% biodiesel outside the United States
                B7_DIESEL_BLEND_7_BIODIESEL_NON_US = :b7_diesel_blend_7_biodiesel_non_us

                # B7 premium diesel blend 7% biodiesel outside the United States
                B7_PREMIUM_DIESEL_BLEND_7_BIODIESEL_NON_US = :b7_premium_diesel_blend_7_biodiesel_non_us

                # Renewable diesel R95 or greater
                RENEWABLE_DIESEL_R95_OR_GREATER = :renewable_diesel_r95_or_greater

                # Renewable diesel biodiesel 6% to 20%
                RENEWABLE_DIESEL_BIODIESEL_6_TO_20 = :renewable_diesel_biodiesel_6_to_20

                # Diesel exhaust fluid pump
                DIESEL_EXHAUST_FLUID_PUMP = :diesel_exhaust_fluid_pump

                # Premium diesel 1
                PREMIUM_DIESEL_1 = :premium_diesel_1

                # Regular ethanol 15% blend
                REGULAR_ETHANOL_15_BLEND = :regular_ethanol_15_blend

                # Mid or plus ethanol 15% blend
                MID_OR_PLUS_ETHANOL_15_BLEND = :mid_or_plus_ethanol_15_blend

                # Premium or super ethanol 15% blend
                PREMIUM_OR_SUPER_ETHANOL_15_BLEND = :premium_or_super_ethanol_15_blend

                # Premium diesel blend less than 20% biodiesel
                PREMIUM_DIESEL_BLEND_LESS_THAN_20_BIODIESEL = :premium_diesel_blend_less_than_20_biodiesel

                # Premium diesel blend 20% or more biodiesel
                PREMIUM_DIESEL_BLEND_20_OR_MORE_BIODIESEL = :premium_diesel_blend_20_or_more_biodiesel

                # B75 diesel blend 75% biodiesel
                B75_DIESEL_BLEND_75_BIODIESEL = :b75_diesel_blend_75_biodiesel

                # B99 diesel blend 99% biodiesel
                B99_DIESEL_BLEND_99_BIODIESEL = :b99_diesel_blend_99_biodiesel

                # Reserved for preauthorization use only
                RESERVED_FOR_PREAUTHORIZATION_USE_ONLY = :reserved_for_preauthorization_use_only

                # Undefined fuel reserved for proprietary use
                UNDEFINED_FUEL_RESERVED_FOR_PROPRIETARY_USE = :undefined_fuel_reserved_for_proprietary_use

                # Miscellaneous fuel
                MISCELLANEOUS_FUEL = :miscellaneous_fuel

                # Jet fuel
                JET_FUEL = :jet_fuel

                # Aviation fuel regular
                AVIATION_FUEL_REGULAR = :aviation_fuel_regular

                # Aviation fuel premium
                AVIATION_FUEL_PREMIUM = :aviation_fuel_premium

                # Aviation fuel JP8
                AVIATION_FUEL_JP8 = :aviation_fuel_jp8

                # Aviation fuel 4
                AVIATION_FUEL_4 = :aviation_fuel_4

                # Aviation fuel 5
                AVIATION_FUEL_5 = :aviation_fuel_5

                # Biojet diesel
                BIOJET_DIESEL = :biojet_diesel

                # Aviation biofuel gasoline
                AVIATION_BIOFUEL_GASOLINE = :aviation_biofuel_gasoline

                # Undefined aviation fuel reserved for proprietary use
                UNDEFINED_AVIATION_FUEL_RESERVED_FOR_PROPRIETARY_USE =
                  :undefined_aviation_fuel_reserved_for_proprietary_use

                # Miscellaneous aviation fuel
                MISCELLANEOUS_AVIATION_FUEL = :miscellaneous_aviation_fuel

                # Marine fuel 1
                MARINE_FUEL_1 = :marine_fuel_1

                # Marine fuel 2
                MARINE_FUEL_2 = :marine_fuel_2

                # Marine fuel 3
                MARINE_FUEL_3 = :marine_fuel_3

                # Marine fuel 4
                MARINE_FUEL_4 = :marine_fuel_4

                # Marine fuel 5
                MARINE_FUEL_5 = :marine_fuel_5

                # Marine other
                MARINE_OTHER = :marine_other

                # Marine diesel
                MARINE_DIESEL = :marine_diesel

                # Miscellaneous marine fuel
                MISCELLANEOUS_MARINE_FUEL = :miscellaneous_marine_fuel

                # Kerosene low sulfur
                KEROSENE_LOW_SULFUR = :kerosene_low_sulfur

                # White gas
                WHITE_GAS = :white_gas

                # Heating oil
                HEATING_OIL = :heating_oil

                # Other fuel non-taxable
                OTHER_FUEL_NON_TAXABLE = :other_fuel_non_taxable

                # Kerosene ultra low sulfur
                KEROSENE_ULTRA_LOW_SULFUR = :kerosene_ultra_low_sulfur

                # Kerosene low sulfur non-taxable
                KEROSENE_LOW_SULFUR_NON_TAXABLE = :kerosene_low_sulfur_non_taxable

                # Kerosene ultra low sulfur non-taxable
                KEROSENE_ULTRA_LOW_SULFUR_NON_TAXABLE = :kerosene_ultra_low_sulfur_non_taxable

                # Electric vehicle charging level 1 110 volt
                ELECTRIC_VEHICLE_CHARGING_LEVEL_1_110_VOLT = :electric_vehicle_charging_level_1_110_volt

                # Electric vehicle charging level 2 240 volt
                ELECTRIC_VEHICLE_CHARGING_LEVEL_2_240_VOLT = :electric_vehicle_charging_level_2_240_volt

                # Electric vehicle charging level 3 480 volt
                ELECTRIC_VEHICLE_CHARGING_LEVEL_3_480_VOLT = :electric_vehicle_charging_level_3_480_volt

                # Biodiesel blend 2% off-road non-taxable
                BIODIESEL_BLEND_2_OFF_ROAD_NON_TAXABLE = :biodiesel_blend_2_off_road_non_taxable

                # Biodiesel blend 5% off-road non-taxable
                BIODIESEL_BLEND_5_OFF_ROAD_NON_TAXABLE = :biodiesel_blend_5_off_road_non_taxable

                # Biodiesel blend 10% off-road non-taxable
                BIODIESEL_BLEND_10_OFF_ROAD_NON_TAXABLE = :biodiesel_blend_10_off_road_non_taxable

                # Biodiesel blend 11% off-road non-taxable
                BIODIESEL_BLEND_11_OFF_ROAD_NON_TAXABLE = :biodiesel_blend_11_off_road_non_taxable

                # Biodiesel blend 15% off-road non-taxable
                BIODIESEL_BLEND_15_OFF_ROAD_NON_TAXABLE = :biodiesel_blend_15_off_road_non_taxable

                # Biodiesel blend 20% off-road non-taxable
                BIODIESEL_BLEND_20_OFF_ROAD_NON_TAXABLE = :biodiesel_blend_20_off_road_non_taxable

                # Diesel 1 off-road non-taxable
                DIESEL_1_OFF_ROAD_NON_TAXABLE = :diesel_1_off_road_non_taxable

                # Diesel 2 off-road non-taxable
                DIESEL_2_OFF_ROAD_NON_TAXABLE = :diesel_2_off_road_non_taxable

                # Diesel 1 premium off-road non-taxable
                DIESEL_1_PREMIUM_OFF_ROAD_NON_TAXABLE = :diesel_1_premium_off_road_non_taxable

                # Diesel 2 premium off-road non-taxable
                DIESEL_2_PREMIUM_OFF_ROAD_NON_TAXABLE = :diesel_2_premium_off_road_non_taxable

                # Additive dosage
                ADDITIVE_DOSAGE = :additive_dosage

                # Ethanol blends E16 to E84
                ETHANOL_BLENDS_E16_TO_E84 = :ethanol_blends_e16_to_e84

                # Low octane unleaded
                LOW_OCTANE_UNLEADED = :low_octane_unleaded

                # Blended diesel 1 and 2
                BLENDED_DIESEL_1_AND_2 = :blended_diesel_1_and_2

                # Off-road regular non-taxable
                OFF_ROAD_REGULAR_NON_TAXABLE = :off_road_regular_non_taxable

                # Off-road mid or plus non-taxable
                OFF_ROAD_MID_OR_PLUS_NON_TAXABLE = :off_road_mid_or_plus_non_taxable

                # Off-road premium or super non-taxable
                OFF_ROAD_PREMIUM_OR_SUPER_NON_TAXABLE = :off_road_premium_or_super_non_taxable

                # Off-road mid or plus 2 non-taxable
                OFF_ROAD_MID_OR_PLUS_2_NON_TAXABLE = :off_road_mid_or_plus_2_non_taxable

                # Off-road premium or super 2 non-taxable
                OFF_ROAD_PREMIUM_OR_SUPER_2_NON_TAXABLE = :off_road_premium_or_super_2_non_taxable

                # Recreational fuel 90 octane
                RECREATIONAL_FUEL_90_OCTANE = :recreational_fuel_90_octane

                # Hydrogen H35
                HYDROGEN_H35 = :hydrogen_h35

                # Hydrogen H70
                HYDROGEN_H70 = :hydrogen_h70

                # Renewable diesel R95 or greater off-road non-taxable
                RENEWABLE_DIESEL_R95_OR_GREATER_OFF_ROAD_NON_TAXABLE =
                  :renewable_diesel_r95_or_greater_off_road_non_taxable

                # Biodiesel blend 1% off-road non-taxable
                BIODIESEL_BLEND_1_OFF_ROAD_NON_TAXABLE = :biodiesel_blend_1_off_road_non_taxable

                # Biodiesel blend 75% off-road non-taxable
                BIODIESEL_BLEND_75_OFF_ROAD_NON_TAXABLE = :biodiesel_blend_75_off_road_non_taxable

                # Biodiesel blend 99% off-road non-taxable
                BIODIESEL_BLEND_99_OFF_ROAD_NON_TAXABLE = :biodiesel_blend_99_off_road_non_taxable

                # Biodiesel blend 100% off-road non-taxable
                BIODIESEL_BLEND_100_OFF_ROAD_NON_TAXABLE = :biodiesel_blend_100_off_road_non_taxable

                # Renewable diesel biodiesel 6% to 20% off-road non-taxable
                RENEWABLE_DIESEL_BIODIESEL_6_TO_20_OFF_ROAD_NON_TAXABLE =
                  :renewable_diesel_biodiesel_6_to_20_off_road_non_taxable

                # Renewable diesel R25 hydrotreated vegetable oil 25% blend
                RENEWABLE_DIESEL_R25_HYDROTREATED_VEGETABLE_OIL_25_BLEND =
                  :renewable_diesel_r25_hydrotreated_vegetable_oil_25_blend

                # Electric vehicle charging level 4 800 volt
                ELECTRIC_VEHICLE_CHARGING_LEVEL_4_800_VOLT = :electric_vehicle_charging_level_4_800_volt

                # Electric vehicle charging level 5 megawatt
                ELECTRIC_VEHICLE_CHARGING_LEVEL_5_MEGAWATT = :electric_vehicle_charging_level_5_megawatt

                # Hydrotreated vegetable oil 100
                HYDROTREATED_VEGETABLE_OIL_100 = :hydrotreated_vegetable_oil_100

                # Bio compressed natural gas
                BIO_COMPRESSED_NATURAL_GAS = :bio_compressed_natural_gas

                # Miscellaneous other fuel
                MISCELLANEOUS_OTHER_FUEL = :miscellaneous_other_fuel

                # @!method self.values
                #   @return [Array<Symbol>]
              end

              # The unit of measure for the fuel quantity.
              #
              # @see Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails::Fleet#fuel_unit_of_measure
              module FuelUnitOfMeasure
                extend Increase::Internal::Type::Enum

                # Liter
                LITER = :liter

                # US gallon
                US_GALLON = :us_gallon

                # Imperial gallon
                IMPERIAL_GALLON = :imperial_gallon

                # Kilogram
                KILOGRAM = :kilogram

                # Pound
                POUND = :pound

                # Charging minutes
                CHARGING_MINUTES = :charging_minutes

                # Kilowatt hour
                KILOWATT_HOUR = :kilowatt_hour

                # @!method self.values
                #   @return [Array<Symbol>]
              end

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

              # The type of fleet purchase.
              #
              # @see Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails::Fleet#purchase_type
              module PurchaseType
                extend Increase::Internal::Type::Enum

                # Fuel purchase
                FUEL_PURCHASE = :fuel_purchase

                # Non-fuel purchase
                NON_FUEL_PURCHASE = :non_fuel_purchase

                # Fuel and non-fuel purchase
                FUEL_AND_NON_FUEL_PURCHASE = :fuel_and_non_fuel_purchase

                # Fuel purchase with multiple fuel types
                FUEL_PURCHASE_WITH_MULTIPLE_FUEL_TYPES = :fuel_purchase_with_multiple_fuel_types

                # @!method self.values
                #   @return [Array<Symbol>]
              end

              # The type of service provided.
              #
              # @see Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails::Fleet#service_type
              module ServiceType
                extend Increase::Internal::Type::Enum

                # Full service
                FULL_SERVICE = :full_service

                # Self service
                SELF_SERVICE = :self_service

                # High speed dispense
                HIGH_SPEED_DISPENSE = :high_speed_dispense

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end

            # @see Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails#lodging
            class Lodging < Increase::Internal::Type::BaseModel
              # @!attribute check_in_date
              #   Date the customer checked in.
              #
              #   @return [Date, nil]
              required :check_in_date, Date, nil?: true

              # @!attribute daily_room_rate_amount
              #   Daily rate being charged for the room.
              #
              #   @return [Integer, nil]
              required :daily_room_rate_amount, Integer, nil?: true

              # @!attribute daily_room_rate_currency
              #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the daily room
              #   rate.
              #
              #   @return [String, nil]
              required :daily_room_rate_currency, String, nil?: true

              # @!attribute extra_charges
              #   Additional charges (phone, late check-out, etc.) being billed.
              #
              #   @return [Symbol, Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails::Lodging::ExtraCharges, nil]
              required :extra_charges,
                       enum: -> {
                         Increase::CardPayment::Element::CardRefund::PurchaseDetails::Lodging::ExtraCharges
                       },
                       nil?: true

              # @!attribute folio_cash_advances_amount
              #   Folio cash advances for the room.
              #
              #   @return [Integer, nil]
              required :folio_cash_advances_amount, Integer, nil?: true

              # @!attribute folio_cash_advances_currency
              #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the folio cash
              #   advances.
              #
              #   @return [String, nil]
              required :folio_cash_advances_currency, String, nil?: true

              # @!attribute food_beverage_charges_amount
              #   Food and beverage charges for the room.
              #
              #   @return [Integer, nil]
              required :food_beverage_charges_amount, Integer, nil?: true

              # @!attribute food_beverage_charges_currency
              #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the food and
              #   beverage charges.
              #
              #   @return [String, nil]
              required :food_beverage_charges_currency, String, nil?: true

              # @!attribute no_show_indicator
              #   Indicator that the cardholder is being billed for a reserved room that was not
              #   actually used.
              #
              #   @return [Symbol, Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails::Lodging::NoShowIndicator, nil]
              required :no_show_indicator,
                       enum: -> {
                         Increase::CardPayment::Element::CardRefund::PurchaseDetails::Lodging::NoShowIndicator
                       },
                       nil?: true

              # @!attribute prepaid_expenses_amount
              #   Prepaid expenses being charged for the room.
              #
              #   @return [Integer, nil]
              required :prepaid_expenses_amount, Integer, nil?: true

              # @!attribute prepaid_expenses_currency
              #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the prepaid
              #   expenses.
              #
              #   @return [String, nil]
              required :prepaid_expenses_currency, String, nil?: true

              # @!attribute room_nights
              #   Number of nights the room was rented.
              #
              #   @return [Integer, nil]
              required :room_nights, Integer, nil?: true

              # @!attribute total_room_tax_amount
              #   Total room tax being charged.
              #
              #   @return [Integer, nil]
              required :total_room_tax_amount, Integer, nil?: true

              # @!attribute total_room_tax_currency
              #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the total room
              #   tax.
              #
              #   @return [String, nil]
              required :total_room_tax_currency, String, nil?: true

              # @!attribute total_tax_amount
              #   Total tax being charged for the room.
              #
              #   @return [Integer, nil]
              required :total_tax_amount, Integer, nil?: true

              # @!attribute total_tax_currency
              #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the total tax
              #   assessed.
              #
              #   @return [String, nil]
              required :total_tax_currency, String, nil?: true

              # @!method initialize(check_in_date:, daily_room_rate_amount:, daily_room_rate_currency:, extra_charges:, folio_cash_advances_amount:, folio_cash_advances_currency:, food_beverage_charges_amount:, food_beverage_charges_currency:, no_show_indicator:, prepaid_expenses_amount:, prepaid_expenses_currency:, room_nights:, total_room_tax_amount:, total_room_tax_currency:, total_tax_amount:, total_tax_currency:)
              #   Fields specific to lodging.
              #
              #   @param check_in_date [Date, nil] Date the customer checked in.
              #
              #   @param daily_room_rate_amount [Integer, nil] Daily rate being charged for the room.
              #
              #   @param daily_room_rate_currency [String, nil]
              #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the daily room
              #     rate.
              #
              #   @param extra_charges [Symbol, Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails::Lodging::ExtraCharges, nil]
              #     Additional charges (phone, late check-out, etc.) being billed.
              #
              #   @param folio_cash_advances_amount [Integer, nil] Folio cash advances for the room.
              #
              #   @param folio_cash_advances_currency [String, nil]
              #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the folio cash
              #     advances.
              #
              #   @param food_beverage_charges_amount [Integer, nil] Food and beverage charges for the room.
              #
              #   @param food_beverage_charges_currency [String, nil]
              #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the food and
              #     beverage charges.
              #
              #   @param no_show_indicator [Symbol, Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails::Lodging::NoShowIndicator, nil]
              #     Indicator that the cardholder is being billed for a reserved room that was not
              #     actually used.
              #
              #   @param prepaid_expenses_amount [Integer, nil] Prepaid expenses being charged for the room.
              #
              #   @param prepaid_expenses_currency [String, nil]
              #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the prepaid
              #     expenses.
              #
              #   @param room_nights [Integer, nil] Number of nights the room was rented.
              #
              #   @param total_room_tax_amount [Integer, nil] Total room tax being charged.
              #
              #   @param total_room_tax_currency [String, nil]
              #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the total room
              #     tax.
              #
              #   @param total_tax_amount [Integer, nil] Total tax being charged for the room.
              #
              #   @param total_tax_currency [String, nil]
              #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the total tax
              #     assessed.

              # Additional charges (phone, late check-out, etc.) being billed.
              #
              # @see Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails::Lodging#extra_charges
              module ExtraCharges
                extend Increase::Internal::Type::Enum

                # No extra charge
                NO_EXTRA_CHARGE = :no_extra_charge

                # Restaurant
                RESTAURANT = :restaurant

                # Gift shop
                GIFT_SHOP = :gift_shop

                # Mini bar
                MINI_BAR = :mini_bar

                # Telephone
                TELEPHONE = :telephone

                # Other
                OTHER = :other

                # Laundry
                LAUNDRY = :laundry

                # @!method self.values
                #   @return [Array<Symbol>]
              end

              # Indicator that the cardholder is being billed for a reserved room that was not
              # actually used.
              #
              # @see Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails::Lodging#no_show_indicator
              module NoShowIndicator
                extend Increase::Internal::Type::Enum

                # Not applicable
                NOT_APPLICABLE = :not_applicable

                # No show
                NO_SHOW = :no_show

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end

            # The format of the purchase identifier.
            #
            # @see Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails#purchase_identifier_format
            module PurchaseIdentifierFormat
              extend Increase::Internal::Type::Enum

              # Free text
              FREE_TEXT = :free_text

              # Order number
              ORDER_NUMBER = :order_number

              # Rental agreement number
              RENTAL_AGREEMENT_NUMBER = :rental_agreement_number

              # Hotel folio number
              HOTEL_FOLIO_NUMBER = :hotel_folio_number

              # Invoice number
              INVOICE_NUMBER = :invoice_number

              # Visa Recurrent reference identifier
              VISA_RECURRENT_REFERENCE_IDENTIFIER = :visa_recurrent_reference_identifier

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # @see Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails#travel
            class Travel < Increase::Internal::Type::BaseModel
              # @!attribute ancillary
              #   Ancillary purchases in addition to the airfare.
              #
              #   @return [Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails::Travel::Ancillary, nil]
              required :ancillary,
                       -> { Increase::CardPayment::Element::CardRefund::PurchaseDetails::Travel::Ancillary },
                       nil?: true

              # @!attribute computerized_reservation_system
              #   Indicates the computerized reservation system used to book the ticket.
              #
              #   @return [String, nil]
              required :computerized_reservation_system, String, nil?: true

              # @!attribute credit_reason_indicator
              #   Indicates the reason for a credit to the cardholder.
              #
              #   @return [Symbol, Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails::Travel::CreditReasonIndicator, nil]
              required :credit_reason_indicator,
                       enum: -> {
                         Increase::CardPayment::Element::CardRefund::PurchaseDetails::Travel::CreditReasonIndicator
                       },
                       nil?: true

              # @!attribute departure_date
              #   Date of departure.
              #
              #   @return [Date, nil]
              required :departure_date, Date, nil?: true

              # @!attribute origination_city_airport_code
              #   Code for the originating city or airport.
              #
              #   @return [String, nil]
              required :origination_city_airport_code, String, nil?: true

              # @!attribute passenger_name
              #   Name of the passenger.
              #
              #   @return [String, nil]
              required :passenger_name, String, nil?: true

              # @!attribute restricted_ticket_indicator
              #   Indicates whether this ticket is non-refundable.
              #
              #   @return [Symbol, Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails::Travel::RestrictedTicketIndicator, nil]
              required :restricted_ticket_indicator,
                       enum: -> {
                         Increase::CardPayment::Element::CardRefund::PurchaseDetails::Travel::RestrictedTicketIndicator
                       },
                       nil?: true

              # @!attribute ticket_change_indicator
              #   Indicates why a ticket was changed.
              #
              #   @return [Symbol, Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails::Travel::TicketChangeIndicator, nil]
              required :ticket_change_indicator,
                       enum: -> {
                         Increase::CardPayment::Element::CardRefund::PurchaseDetails::Travel::TicketChangeIndicator
                       },
                       nil?: true

              # @!attribute ticket_number
              #   Ticket number.
              #
              #   @return [String, nil]
              required :ticket_number, String, nil?: true

              # @!attribute travel_agency_code
              #   Code for the travel agency if the ticket was issued by a travel agency.
              #
              #   @return [String, nil]
              required :travel_agency_code, String, nil?: true

              # @!attribute travel_agency_name
              #   Name of the travel agency if the ticket was issued by a travel agency.
              #
              #   @return [String, nil]
              required :travel_agency_name, String, nil?: true

              # @!attribute trip_legs
              #   Fields specific to each leg of the journey.
              #
              #   @return [Array<Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails::Travel::TripLeg>, nil]
              required :trip_legs,
                       -> {
                         Increase::Internal::Type::ArrayOf[Increase::CardPayment::Element::CardRefund::PurchaseDetails::Travel::TripLeg]
                       },
                       nil?: true

              # @!method initialize(ancillary:, computerized_reservation_system:, credit_reason_indicator:, departure_date:, origination_city_airport_code:, passenger_name:, restricted_ticket_indicator:, ticket_change_indicator:, ticket_number:, travel_agency_code:, travel_agency_name:, trip_legs:)
              #   Fields specific to travel.
              #
              #   @param ancillary [Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails::Travel::Ancillary, nil]
              #     Ancillary purchases in addition to the airfare.
              #
              #   @param computerized_reservation_system [String, nil]
              #     Indicates the computerized reservation system used to book the ticket.
              #
              #   @param credit_reason_indicator [Symbol, Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails::Travel::CreditReasonIndicator, nil]
              #     Indicates the reason for a credit to the cardholder.
              #
              #   @param departure_date [Date, nil] Date of departure.
              #
              #   @param origination_city_airport_code [String, nil] Code for the originating city or airport.
              #
              #   @param passenger_name [String, nil] Name of the passenger.
              #
              #   @param restricted_ticket_indicator [Symbol, Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails::Travel::RestrictedTicketIndicator, nil]
              #     Indicates whether this ticket is non-refundable.
              #
              #   @param ticket_change_indicator [Symbol, Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails::Travel::TicketChangeIndicator, nil]
              #     Indicates why a ticket was changed.
              #
              #   @param ticket_number [String, nil] Ticket number.
              #
              #   @param travel_agency_code [String, nil]
              #     Code for the travel agency if the ticket was issued by a travel agency.
              #
              #   @param travel_agency_name [String, nil]
              #     Name of the travel agency if the ticket was issued by a travel agency.
              #
              #   @param trip_legs [Array<Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails::Travel::TripLeg>, nil]
              #     Fields specific to each leg of the journey.

              # @see Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails::Travel#ancillary
              class Ancillary < Increase::Internal::Type::BaseModel
                # @!attribute connected_ticket_document_number
                #   If this purchase has a connection or relationship to another purchase, such as a
                #   baggage fee for a passenger transport ticket, this field should contain the
                #   ticket document number for the other purchase.
                #
                #   @return [String, nil]
                required :connected_ticket_document_number, String, nil?: true

                # @!attribute credit_reason_indicator
                #   Indicates the reason for a credit to the cardholder.
                #
                #   @return [Symbol, Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails::Travel::Ancillary::CreditReasonIndicator, nil]
                required :credit_reason_indicator,
                         enum: -> {
                           Increase::CardPayment::Element::CardRefund::PurchaseDetails::Travel::Ancillary::CreditReasonIndicator
                         },
                         nil?: true

                # @!attribute passenger_name_or_description
                #   Name of the passenger or description of the ancillary purchase.
                #
                #   @return [String, nil]
                required :passenger_name_or_description, String, nil?: true

                # @!attribute services
                #   Additional travel charges, such as baggage fees.
                #
                #   @return [Array<Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails::Travel::Ancillary::Service>]
                required :services,
                         -> { Increase::Internal::Type::ArrayOf[Increase::CardPayment::Element::CardRefund::PurchaseDetails::Travel::Ancillary::Service] }

                # @!attribute ticket_document_number
                #   Ticket document number.
                #
                #   @return [String, nil]
                required :ticket_document_number, String, nil?: true

                # @!method initialize(connected_ticket_document_number:, credit_reason_indicator:, passenger_name_or_description:, services:, ticket_document_number:)
                #   Ancillary purchases in addition to the airfare.
                #
                #   @param connected_ticket_document_number [String, nil]
                #     If this purchase has a connection or relationship to another purchase, such as a
                #     baggage fee for a passenger transport ticket, this field should contain the
                #     ticket document number for the other purchase.
                #
                #   @param credit_reason_indicator [Symbol, Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails::Travel::Ancillary::CreditReasonIndicator, nil]
                #     Indicates the reason for a credit to the cardholder.
                #
                #   @param passenger_name_or_description [String, nil]
                #     Name of the passenger or description of the ancillary purchase.
                #
                #   @param services [Array<Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails::Travel::Ancillary::Service>]
                #     Additional travel charges, such as baggage fees.
                #
                #   @param ticket_document_number [String, nil] Ticket document number.

                # Indicates the reason for a credit to the cardholder.
                #
                # @see Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails::Travel::Ancillary#credit_reason_indicator
                module CreditReasonIndicator
                  extend Increase::Internal::Type::Enum

                  # No credit
                  NO_CREDIT = :no_credit

                  # Passenger transport ancillary purchase cancellation
                  PASSENGER_TRANSPORT_ANCILLARY_PURCHASE_CANCELLATION =
                    :passenger_transport_ancillary_purchase_cancellation

                  # Airline ticket and passenger transport ancillary purchase cancellation
                  AIRLINE_TICKET_AND_PASSENGER_TRANSPORT_ANCILLARY_PURCHASE_CANCELLATION =
                    :airline_ticket_and_passenger_transport_ancillary_purchase_cancellation

                  # Other
                  OTHER = :other

                  # @!method self.values
                  #   @return [Array<Symbol>]
                end

                class Service < Increase::Internal::Type::BaseModel
                  # @!attribute category
                  #   Category of the ancillary service.
                  #
                  #   @return [Symbol, Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails::Travel::Ancillary::Service::Category, nil]
                  required :category,
                           enum: -> {
                             Increase::CardPayment::Element::CardRefund::PurchaseDetails::Travel::Ancillary::Service::Category
                           },
                           nil?: true

                  # @!attribute sub_category
                  #   Sub-category of the ancillary service, free-form.
                  #
                  #   @return [String, nil]
                  required :sub_category, String, nil?: true

                  # @!method initialize(category:, sub_category:)
                  #   @param category [Symbol, Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails::Travel::Ancillary::Service::Category, nil]
                  #     Category of the ancillary service.
                  #
                  #   @param sub_category [String, nil] Sub-category of the ancillary service, free-form.

                  # Category of the ancillary service.
                  #
                  # @see Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails::Travel::Ancillary::Service#category
                  module Category
                    extend Increase::Internal::Type::Enum

                    # None
                    NONE = :none

                    # Bundled service
                    BUNDLED_SERVICE = :bundled_service

                    # Baggage fee
                    BAGGAGE_FEE = :baggage_fee

                    # Change fee
                    CHANGE_FEE = :change_fee

                    # Cargo
                    CARGO = :cargo

                    # Carbon offset
                    CARBON_OFFSET = :carbon_offset

                    # Frequent flyer
                    FREQUENT_FLYER = :frequent_flyer

                    # Gift card
                    GIFT_CARD = :gift_card

                    # Ground transport
                    GROUND_TRANSPORT = :ground_transport

                    # In-flight entertainment
                    IN_FLIGHT_ENTERTAINMENT = :in_flight_entertainment

                    # Lounge
                    LOUNGE = :lounge

                    # Medical
                    MEDICAL = :medical

                    # Meal beverage
                    MEAL_BEVERAGE = :meal_beverage

                    # Other
                    OTHER = :other

                    # Passenger assist fee
                    PASSENGER_ASSIST_FEE = :passenger_assist_fee

                    # Pets
                    PETS = :pets

                    # Seat fees
                    SEAT_FEES = :seat_fees

                    # Standby
                    STANDBY = :standby

                    # Service fee
                    SERVICE_FEE = :service_fee

                    # Store
                    STORE = :store

                    # Travel service
                    TRAVEL_SERVICE = :travel_service

                    # Unaccompanied travel
                    UNACCOMPANIED_TRAVEL = :unaccompanied_travel

                    # Upgrades
                    UPGRADES = :upgrades

                    # Wi-fi
                    WIFI = :wifi

                    # @!method self.values
                    #   @return [Array<Symbol>]
                  end
                end
              end

              # Indicates the reason for a credit to the cardholder.
              #
              # @see Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails::Travel#credit_reason_indicator
              module CreditReasonIndicator
                extend Increase::Internal::Type::Enum

                # No credit
                NO_CREDIT = :no_credit

                # Passenger transport ancillary purchase cancellation
                PASSENGER_TRANSPORT_ANCILLARY_PURCHASE_CANCELLATION =
                  :passenger_transport_ancillary_purchase_cancellation

                # Airline ticket and passenger transport ancillary purchase cancellation
                AIRLINE_TICKET_AND_PASSENGER_TRANSPORT_ANCILLARY_PURCHASE_CANCELLATION =
                  :airline_ticket_and_passenger_transport_ancillary_purchase_cancellation

                # Airline ticket cancellation
                AIRLINE_TICKET_CANCELLATION = :airline_ticket_cancellation

                # Other
                OTHER = :other

                # Partial refund of airline ticket
                PARTIAL_REFUND_OF_AIRLINE_TICKET = :partial_refund_of_airline_ticket

                # @!method self.values
                #   @return [Array<Symbol>]
              end

              # Indicates whether this ticket is non-refundable.
              #
              # @see Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails::Travel#restricted_ticket_indicator
              module RestrictedTicketIndicator
                extend Increase::Internal::Type::Enum

                # No restrictions
                NO_RESTRICTIONS = :no_restrictions

                # Restricted non-refundable ticket
                RESTRICTED_NON_REFUNDABLE_TICKET = :restricted_non_refundable_ticket

                # @!method self.values
                #   @return [Array<Symbol>]
              end

              # Indicates why a ticket was changed.
              #
              # @see Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails::Travel#ticket_change_indicator
              module TicketChangeIndicator
                extend Increase::Internal::Type::Enum

                # None
                NONE = :none

                # Change to existing ticket
                CHANGE_TO_EXISTING_TICKET = :change_to_existing_ticket

                # New ticket
                NEW_TICKET = :new_ticket

                # @!method self.values
                #   @return [Array<Symbol>]
              end

              class TripLeg < Increase::Internal::Type::BaseModel
                # @!attribute carrier_code
                #   Carrier code (e.g., United Airlines, Jet Blue, etc.).
                #
                #   @return [String, nil]
                required :carrier_code, String, nil?: true

                # @!attribute destination_city_airport_code
                #   Code for the destination city or airport.
                #
                #   @return [String, nil]
                required :destination_city_airport_code, String, nil?: true

                # @!attribute fare_basis_code
                #   Fare basis code.
                #
                #   @return [String, nil]
                required :fare_basis_code, String, nil?: true

                # @!attribute flight_number
                #   Flight number.
                #
                #   @return [String, nil]
                required :flight_number, String, nil?: true

                # @!attribute service_class
                #   Service class (e.g., first class, business class, etc.).
                #
                #   @return [String, nil]
                required :service_class, String, nil?: true

                # @!attribute stop_over_code
                #   Indicates whether a stopover is allowed on this ticket.
                #
                #   @return [Symbol, Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails::Travel::TripLeg::StopOverCode, nil]
                required :stop_over_code,
                         enum: -> {
                           Increase::CardPayment::Element::CardRefund::PurchaseDetails::Travel::TripLeg::StopOverCode
                         },
                         nil?: true

                # @!method initialize(carrier_code:, destination_city_airport_code:, fare_basis_code:, flight_number:, service_class:, stop_over_code:)
                #   @param carrier_code [String, nil] Carrier code (e.g., United Airlines, Jet Blue, etc.).
                #
                #   @param destination_city_airport_code [String, nil] Code for the destination city or airport.
                #
                #   @param fare_basis_code [String, nil] Fare basis code.
                #
                #   @param flight_number [String, nil] Flight number.
                #
                #   @param service_class [String, nil] Service class (e.g., first class, business class, etc.).
                #
                #   @param stop_over_code [Symbol, Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails::Travel::TripLeg::StopOverCode, nil]
                #     Indicates whether a stopover is allowed on this ticket.

                # Indicates whether a stopover is allowed on this ticket.
                #
                # @see Increase::Models::CardPayment::Element::CardRefund::PurchaseDetails::Travel::TripLeg#stop_over_code
                module StopOverCode
                  extend Increase::Internal::Type::Enum

                  # None
                  NONE = :none

                  # Stop over allowed
                  STOP_OVER_ALLOWED = :stop_over_allowed

                  # Stop over not allowed
                  STOP_OVER_NOT_ALLOWED = :stop_over_not_allowed

                  # @!method self.values
                  #   @return [Array<Symbol>]
                end
              end
            end
          end

          class SchemeFee < Increase::Internal::Type::BaseModel
            # @!attribute amount
            #   The fee amount given as a string containing a decimal number.
            #
            #   @return [String]
            required :amount, String

            # @!attribute created_at
            #   The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) time at which the fee was
            #   created.
            #
            #   @return [Time]
            required :created_at, Time

            # @!attribute currency
            #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the fee
            #   reimbursement.
            #
            #   @return [Symbol, Increase::Models::CardPayment::Element::CardRefund::SchemeFee::Currency]
            required :currency, enum: -> { Increase::CardPayment::Element::CardRefund::SchemeFee::Currency }

            # @!attribute fee_type
            #   The type of fee being assessed.
            #
            #   @return [Symbol, Increase::Models::CardPayment::Element::CardRefund::SchemeFee::FeeType]
            required :fee_type, enum: -> { Increase::CardPayment::Element::CardRefund::SchemeFee::FeeType }

            # @!attribute fixed_component
            #   The fixed component of the fee, if applicable, given in major units of the fee
            #   amount.
            #
            #   @return [String, nil]
            required :fixed_component, String, nil?: true

            # @!attribute variable_rate
            #   The variable rate component of the fee, if applicable, given as a decimal (e.g.,
            #   0.015 for 1.5%).
            #
            #   @return [String, nil]
            required :variable_rate, String, nil?: true

            # @!method initialize(amount:, created_at:, currency:, fee_type:, fixed_component:, variable_rate:)
            #   @param amount [String] The fee amount given as a string containing a decimal number.
            #
            #   @param created_at [Time]
            #     The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) time at which the fee was
            #     created.
            #
            #   @param currency [Symbol, Increase::Models::CardPayment::Element::CardRefund::SchemeFee::Currency]
            #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the fee
            #     reimbursement.
            #
            #   @param fee_type [Symbol, Increase::Models::CardPayment::Element::CardRefund::SchemeFee::FeeType]
            #     The type of fee being assessed.
            #
            #   @param fixed_component [String, nil]
            #     The fixed component of the fee, if applicable, given in major units of the fee
            #     amount.
            #
            #   @param variable_rate [String, nil]
            #     The variable rate component of the fee, if applicable, given as a decimal (e.g.,
            #     0.015 for 1.5%).

            # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the fee
            # reimbursement.
            #
            # @see Increase::Models::CardPayment::Element::CardRefund::SchemeFee#currency
            module Currency
              extend Increase::Internal::Type::Enum

              # US Dollar (USD)
              USD = :USD

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # The type of fee being assessed.
            #
            # @see Increase::Models::CardPayment::Element::CardRefund::SchemeFee#fee_type
            module FeeType
              extend Increase::Internal::Type::Enum

              # International Service Assessment (ISA) single-currency is a fee assessed by the card network for cross-border transactions presented and settled in the same currency.
              VISA_INTERNATIONAL_SERVICE_ASSESSMENT_SINGLE_CURRENCY =
                :visa_international_service_assessment_single_currency

              # International Service Assessment (ISA) cross-currency is a fee assessed by the card network for cross-border transactions presented and settled in different currencies.
              VISA_INTERNATIONAL_SERVICE_ASSESSMENT_CROSS_CURRENCY =
                :visa_international_service_assessment_cross_currency

              # Activity and charges for Visa Settlement System processing for POS (Point-Of-Sale) authorization transactions. Authorization is the process of approving or declining the transaction amount specified. The fee is assessed to the Issuer.
              VISA_AUTHORIZATION_DOMESTIC_POINT_OF_SALE = :visa_authorization_domestic_point_of_sale

              # Activity and charges for Visa Settlement System processing for POS (Point-Of-Sale) International authorization transactions. Authorization is the process of approving or declining the transaction amount specified. The fee is assessed to the Issuer.
              VISA_AUTHORIZATION_INTERNATIONAL_POINT_OF_SALE = :visa_authorization_international_point_of_sale

              # Activity and charges for Visa Settlement System processing for Canada Region POS (Point-of-Sale) authorization transactions. Authorization is the process of approving or declining the transaction amount specified.
              VISA_AUTHORIZATION_CANADA_POINT_OF_SALE = :visa_authorization_canada_point_of_sale

              # Activity only for Visa Settlement System authorization processing of POS (Point-Of-Sale) reversal transactions. Authorization reversal represents a VSS message that undoes the complete or partial actions of a previous authorization request.
              VISA_AUTHORIZATION_REVERSAL_POINT_OF_SALE = :visa_authorization_reversal_point_of_sale

              # Activity only for Visa Settlement System authorization processing of POS (Point-Of-Sale) International reversal transactions. Authorization reversal represents a VSS message that undoes the complete or partial actions of a previous authorization request.
              VISA_AUTHORIZATION_REVERSAL_INTERNATIONAL_POINT_OF_SALE =
                :visa_authorization_reversal_international_point_of_sale

              # A per Address Verification Service (AVS) result fee. Applies to all usable AVS result codes.
              VISA_AUTHORIZATION_ADDRESS_VERIFICATION_SERVICE = :visa_authorization_address_verification_service

              # Advanced Authorization is a fraud detection tool that monitors and risk evaluates 100 percent of US VisaNet authorizations in real-time. Activity related to Purchase (includes Signature Authenticated Visa and PIN Authenticated Visa Debit (PAVD) transactions) and ATM transactions.
              VISA_ADVANCED_AUTHORIZATION = :visa_advanced_authorization

              # Issuer Transactions Visa represents a charge based on total actual monthly processing (Visa transactions only) through a VisaNet Access Point (VAP). Charges are assessed to the processor for each VisaNet Access Point.
              VISA_MESSAGE_TRANSMISSION = :visa_message_transmission

              # Activity, per inquiry, related to the domestic Issuer for Account Number Verification.
              VISA_ACCOUNT_VERIFICATION_DOMESTIC = :visa_account_verification_domestic

              # Activity, per inquiry, related to the international Issuer for Account Number Verification.
              VISA_ACCOUNT_VERIFICATION_INTERNATIONAL = :visa_account_verification_international

              # Activity, per inquiry, related to the US-Canada Issuer for Account Number Verification.
              VISA_ACCOUNT_VERIFICATION_CANADA = :visa_account_verification_canada

              # The Corporate Acceptance Fee is charged to issuers and is based on the monthly sales volume on Commercial and Government Debit, Prepaid, Credit, Charge, or Deferred Debit card transactions.
              VISA_CORPORATE_ACCEPTANCE_FEE = :visa_corporate_acceptance_fee

              # The Consumer Debit Acceptance Fee is charged to issuers and is based on the monthly sales volume of Consumer Debit or Prepaid card transactions. The cashback portion of a Debit and Prepaid card transaction is excluded from the sales volume calculation.
              VISA_CONSUMER_DEBIT_ACCEPTANCE_FEE = :visa_consumer_debit_acceptance_fee

              # The Business Acceptance Fee is charged to issuers and is based on the monthly sales volume on Business Debit, Prepaid, Credit, Charge, or Deferred Debit card transactions. The cashback portion is included in the sales volume calculation with the exception of a Debit and Prepaid card transactions.
              VISA_BUSINESS_DEBIT_ACCEPTANCE_FEE = :visa_business_debit_acceptance_fee

              # The Business Credit Acceptance Fee is charged to issuers and is based on the monthly sales volume on Business Credit card transactions.
              VISA_BUSINESS_CREDIT_ACCEPTANCE_FEE = :visa_business_credit_acceptance_fee

              # The Purchasing Card Acceptance Fee is charged to issuers and is based on the monthly sales volume on Commercial and Government Debit, Prepaid, Credit, Charge, or Deferred Debit card transactions.
              VISA_PURCHASING_ACCEPTANCE_FEE = :visa_purchasing_acceptance_fee

              # Activity and fees for the processing of a sales draft original for a purchase transaction.
              VISA_PURCHASE_DOMESTIC = :visa_purchase_domestic

              # Activity and fees for the processing of an international sales draft original for a purchase transaction.
              VISA_PURCHASE_INTERNATIONAL = :visa_purchase_international

              # Apple Pay Credit Product Token Purchase Original Transactions. This fee is billed by Visa on behalf of Apple Inc. for Apple Pay transactions.
              VISA_CREDIT_PURCHASE_TOKEN = :visa_credit_purchase_token

              # Apple Pay Debit Product Token Purchase Original Transactions. This fee is billed by Visa on behalf of Apple Inc. for Apple Pay transactions.
              VISA_DEBIT_PURCHASE_TOKEN = :visa_debit_purchase_token

              # A per transaction fee assessed for Base II financial draft - Issuer.
              VISA_CLEARING_TRANSMISSION = :visa_clearing_transmission

              # Issuer charge for Non-Financial OCT/AFT Authorization 0100 and Declined Financial OCT/AFT 0200 transactions.
              VISA_DIRECT_AUTHORIZATION = :visa_direct_authorization

              # Data processing charge for Visa Direct OCTs for all business application identifiers (BAIs) other than money transfer-bank initiated (BI). BASE II transactions.
              VISA_DIRECT_TRANSACTION_DOMESTIC = :visa_direct_transaction_domestic

              # Issuer card service fee for Commercial Credit cards.
              VISA_SERVICE_COMMERCIAL_CREDIT = :visa_service_commercial_credit

              # Issuer Advertising Service Fee for Commercial Credit cards.
              VISA_ADVERTISING_SERVICE_COMMERCIAL_CREDIT = :visa_advertising_service_commercial_credit

              # Issuer Community Growth Acceleration Program Fee.
              VISA_COMMUNITY_GROWTH_ACCELERATION_PROGRAM = :visa_community_growth_acceleration_program

              # Issuer Processing Guarantee for Commercial Credit cards.
              VISA_PROCESSING_GUARANTEE_COMMERCIAL_CREDIT = :visa_processing_guarantee_commercial_credit

              # Activity and fees for the processing of an original cash withdrawal at a domestic ATM.
              VISA_ATM_CASH_WITHDRAWAL_DOMESTIC = :visa_atm_cash_withdrawal_domestic

              # Activity and fees for the processing of an original cash withdrawal at an international ATM.
              VISA_ATM_CASH_WITHDRAWAL_INTERNATIONAL = :visa_atm_cash_withdrawal_international

              # Activity and fees for the processing of an original deposit at a domestic ATM.
              VISA_ATM_CASH_DEPOSIT_DOMESTIC = :visa_atm_cash_deposit_domestic

              # Pulse Switch Fee is a fee charged by the Pulse network for processing transactions on its network.
              PULSE_SWITCH_FEE = :pulse_switch_fee

              # Pulse Switch Fee Credit is a credit of the Pulse Switch Fee charged for an authorization that was subsequently reversed in full.
              PULSE_SWITCH_FEE_CREDIT = :pulse_switch_fee_credit

              # Pulse Tokenization Fee is a fee charged by the Pulse network for processing tokenized transactions on its network.
              PULSE_TOKENIZATION_FEE = :pulse_tokenization_fee

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # A constant representing the object's type. For this resource it will always be
          # `card_refund`.
          #
          # @see Increase::Models::CardPayment::Element::CardRefund#type
          module Type
            extend Increase::Internal::Type::Enum

            CARD_REFUND = :card_refund

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # @see Increase::Models::CardPayment::Element#card_reversal
        class CardReversal < Increase::Internal::Type::BaseModel
          # @!attribute id
          #   The Card Reversal identifier.
          #
          #   @return [String]
          required :id, String

          # @!attribute card_authorization_id
          #   The identifier for the Card Authorization this reverses.
          #
          #   @return [String]
          required :card_authorization_id, String

          # @!attribute currency
          #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the reversal's
          #   currency.
          #
          #   @return [Symbol, Increase::Models::CardPayment::Element::CardReversal::Currency]
          required :currency, enum: -> { Increase::CardPayment::Element::CardReversal::Currency }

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
          #   @return [String, nil]
          required :merchant_country, String, nil?: true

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

          # @!attribute network
          #   The card network used to process this card authorization.
          #
          #   @return [Symbol, Increase::Models::CardPayment::Element::CardReversal::Network]
          required :network, enum: -> { Increase::CardPayment::Element::CardReversal::Network }

          # @!attribute network_identifiers
          #   Network-specific identifiers for a specific request or transaction.
          #
          #   @return [Increase::Models::CardPayment::Element::CardReversal::NetworkIdentifiers]
          required :network_identifiers, -> { Increase::CardPayment::Element::CardReversal::NetworkIdentifiers }

          # @!attribute pending_transaction_id
          #   The identifier of the Pending Transaction associated with this Card Reversal.
          #
          #   @return [String, nil]
          required :pending_transaction_id, String, nil?: true

          # @!attribute presentment_currency
          #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the reversal's
          #   presentment currency.
          #
          #   @return [String]
          required :presentment_currency, String

          # @!attribute reversal_amount
          #   The amount of this reversal in the minor unit of the transaction's currency. For
          #   dollars, for example, this is cents.
          #
          #   @return [Integer]
          required :reversal_amount, Integer

          # @!attribute reversal_presentment_amount
          #   The amount of this reversal in the minor unit of the transaction's presentment
          #   currency. For dollars, for example, this is cents.
          #
          #   @return [Integer]
          required :reversal_presentment_amount, Integer

          # @!attribute reversal_reason
          #   Why this reversal was initiated.
          #
          #   @return [Symbol, Increase::Models::CardPayment::Element::CardReversal::ReversalReason, nil]
          required :reversal_reason,
                   enum: -> { Increase::CardPayment::Element::CardReversal::ReversalReason },
                   nil?: true

          # @!attribute scheme_fees
          #   The scheme fees associated with this card reversal.
          #
          #   @return [Array<Increase::Models::CardPayment::Element::CardReversal::SchemeFee>]
          required :scheme_fees,
                   -> { Increase::Internal::Type::ArrayOf[Increase::CardPayment::Element::CardReversal::SchemeFee] }

          # @!attribute terminal_id
          #   The terminal identifier (commonly abbreviated as TID) of the terminal the card
          #   is transacting with.
          #
          #   @return [String, nil]
          required :terminal_id, String, nil?: true

          # @!attribute type
          #   A constant representing the object's type. For this resource it will always be
          #   `card_reversal`.
          #
          #   @return [Symbol, Increase::Models::CardPayment::Element::CardReversal::Type]
          required :type, enum: -> { Increase::CardPayment::Element::CardReversal::Type }

          # @!attribute updated_authorization_amount
          #   The amount left pending on the Card Authorization in the minor unit of the
          #   transaction's currency. For dollars, for example, this is cents.
          #
          #   @return [Integer]
          required :updated_authorization_amount, Integer

          # @!attribute updated_authorization_presentment_amount
          #   The amount left pending on the Card Authorization in the minor unit of the
          #   transaction's presentment currency. For dollars, for example, this is cents.
          #
          #   @return [Integer]
          required :updated_authorization_presentment_amount, Integer

          # @!method initialize(id:, card_authorization_id:, currency:, merchant_acceptor_id:, merchant_category_code:, merchant_city:, merchant_country:, merchant_descriptor:, merchant_postal_code:, merchant_state:, network:, network_identifiers:, pending_transaction_id:, presentment_currency:, reversal_amount:, reversal_presentment_amount:, reversal_reason:, scheme_fees:, terminal_id:, type:, updated_authorization_amount:, updated_authorization_presentment_amount:)
          #   A Card Reversal object. This field will be present in the JSON response if and
          #   only if `category` is equal to `card_reversal`. Card Reversals cancel parts of
          #   or the entirety of an existing Card Authorization.
          #
          #   @param id [String] The Card Reversal identifier.
          #
          #   @param card_authorization_id [String] The identifier for the Card Authorization this reverses.
          #
          #   @param currency [Symbol, Increase::Models::CardPayment::Element::CardReversal::Currency]
          #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the reversal's
          #     currency.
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
          #   @param merchant_country [String, nil] The country the merchant resides in.
          #
          #   @param merchant_descriptor [String] The merchant descriptor of the merchant the card is transacting with.
          #
          #   @param merchant_postal_code [String, nil]
          #     The merchant's postal code. For US merchants this is either a 5-digit or 9-digit
          #     ZIP code, where the first 5 and last 4 are separated by a dash.
          #
          #   @param merchant_state [String, nil] The state the merchant resides in.
          #
          #   @param network [Symbol, Increase::Models::CardPayment::Element::CardReversal::Network]
          #     The card network used to process this card authorization.
          #
          #   @param network_identifiers [Increase::Models::CardPayment::Element::CardReversal::NetworkIdentifiers]
          #     Network-specific identifiers for a specific request or transaction.
          #
          #   @param pending_transaction_id [String, nil]
          #     The identifier of the Pending Transaction associated with this Card Reversal.
          #
          #   @param presentment_currency [String]
          #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the reversal's
          #     presentment currency.
          #
          #   @param reversal_amount [Integer]
          #     The amount of this reversal in the minor unit of the transaction's currency. For
          #     dollars, for example, this is cents.
          #
          #   @param reversal_presentment_amount [Integer]
          #     The amount of this reversal in the minor unit of the transaction's presentment
          #     currency. For dollars, for example, this is cents.
          #
          #   @param reversal_reason [Symbol, Increase::Models::CardPayment::Element::CardReversal::ReversalReason, nil]
          #     Why this reversal was initiated.
          #
          #   @param scheme_fees [Array<Increase::Models::CardPayment::Element::CardReversal::SchemeFee>]
          #     The scheme fees associated with this card reversal.
          #
          #   @param terminal_id [String, nil]
          #     The terminal identifier (commonly abbreviated as TID) of the terminal the card
          #     is transacting with.
          #
          #   @param type [Symbol, Increase::Models::CardPayment::Element::CardReversal::Type]
          #     A constant representing the object's type. For this resource it will always be
          #     `card_reversal`.
          #
          #   @param updated_authorization_amount [Integer]
          #     The amount left pending on the Card Authorization in the minor unit of the
          #     transaction's currency. For dollars, for example, this is cents.
          #
          #   @param updated_authorization_presentment_amount [Integer]
          #     The amount left pending on the Card Authorization in the minor unit of the
          #     transaction's presentment currency. For dollars, for example, this is cents.

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the reversal's
          # currency.
          #
          # @see Increase::Models::CardPayment::Element::CardReversal#currency
          module Currency
            extend Increase::Internal::Type::Enum

            # US Dollar (USD)
            USD = :USD

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # The card network used to process this card authorization.
          #
          # @see Increase::Models::CardPayment::Element::CardReversal#network
          module Network
            extend Increase::Internal::Type::Enum

            # Visa
            VISA = :visa

            # Pulse
            PULSE = :pulse

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see Increase::Models::CardPayment::Element::CardReversal#network_identifiers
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

          # Why this reversal was initiated.
          #
          # @see Increase::Models::CardPayment::Element::CardReversal#reversal_reason
          module ReversalReason
            extend Increase::Internal::Type::Enum

            # The Card Reversal was initiated at the customer's request.
            REVERSED_BY_CUSTOMER = :reversed_by_customer

            # The Card Reversal was initiated by the network or acquirer.
            REVERSED_BY_NETWORK_OR_ACQUIRER = :reversed_by_network_or_acquirer

            # The Card Reversal was initiated by the point of sale device.
            REVERSED_BY_POINT_OF_SALE = :reversed_by_point_of_sale

            # The Card Reversal was a partial reversal, for any reason.
            PARTIAL_REVERSAL = :partial_reversal

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          class SchemeFee < Increase::Internal::Type::BaseModel
            # @!attribute amount
            #   The fee amount given as a string containing a decimal number.
            #
            #   @return [String]
            required :amount, String

            # @!attribute created_at
            #   The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) time at which the fee was
            #   created.
            #
            #   @return [Time]
            required :created_at, Time

            # @!attribute currency
            #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the fee
            #   reimbursement.
            #
            #   @return [Symbol, Increase::Models::CardPayment::Element::CardReversal::SchemeFee::Currency]
            required :currency, enum: -> { Increase::CardPayment::Element::CardReversal::SchemeFee::Currency }

            # @!attribute fee_type
            #   The type of fee being assessed.
            #
            #   @return [Symbol, Increase::Models::CardPayment::Element::CardReversal::SchemeFee::FeeType]
            required :fee_type, enum: -> { Increase::CardPayment::Element::CardReversal::SchemeFee::FeeType }

            # @!attribute fixed_component
            #   The fixed component of the fee, if applicable, given in major units of the fee
            #   amount.
            #
            #   @return [String, nil]
            required :fixed_component, String, nil?: true

            # @!attribute variable_rate
            #   The variable rate component of the fee, if applicable, given as a decimal (e.g.,
            #   0.015 for 1.5%).
            #
            #   @return [String, nil]
            required :variable_rate, String, nil?: true

            # @!method initialize(amount:, created_at:, currency:, fee_type:, fixed_component:, variable_rate:)
            #   @param amount [String] The fee amount given as a string containing a decimal number.
            #
            #   @param created_at [Time]
            #     The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) time at which the fee was
            #     created.
            #
            #   @param currency [Symbol, Increase::Models::CardPayment::Element::CardReversal::SchemeFee::Currency]
            #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the fee
            #     reimbursement.
            #
            #   @param fee_type [Symbol, Increase::Models::CardPayment::Element::CardReversal::SchemeFee::FeeType]
            #     The type of fee being assessed.
            #
            #   @param fixed_component [String, nil]
            #     The fixed component of the fee, if applicable, given in major units of the fee
            #     amount.
            #
            #   @param variable_rate [String, nil]
            #     The variable rate component of the fee, if applicable, given as a decimal (e.g.,
            #     0.015 for 1.5%).

            # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the fee
            # reimbursement.
            #
            # @see Increase::Models::CardPayment::Element::CardReversal::SchemeFee#currency
            module Currency
              extend Increase::Internal::Type::Enum

              # US Dollar (USD)
              USD = :USD

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # The type of fee being assessed.
            #
            # @see Increase::Models::CardPayment::Element::CardReversal::SchemeFee#fee_type
            module FeeType
              extend Increase::Internal::Type::Enum

              # International Service Assessment (ISA) single-currency is a fee assessed by the card network for cross-border transactions presented and settled in the same currency.
              VISA_INTERNATIONAL_SERVICE_ASSESSMENT_SINGLE_CURRENCY =
                :visa_international_service_assessment_single_currency

              # International Service Assessment (ISA) cross-currency is a fee assessed by the card network for cross-border transactions presented and settled in different currencies.
              VISA_INTERNATIONAL_SERVICE_ASSESSMENT_CROSS_CURRENCY =
                :visa_international_service_assessment_cross_currency

              # Activity and charges for Visa Settlement System processing for POS (Point-Of-Sale) authorization transactions. Authorization is the process of approving or declining the transaction amount specified. The fee is assessed to the Issuer.
              VISA_AUTHORIZATION_DOMESTIC_POINT_OF_SALE = :visa_authorization_domestic_point_of_sale

              # Activity and charges for Visa Settlement System processing for POS (Point-Of-Sale) International authorization transactions. Authorization is the process of approving or declining the transaction amount specified. The fee is assessed to the Issuer.
              VISA_AUTHORIZATION_INTERNATIONAL_POINT_OF_SALE = :visa_authorization_international_point_of_sale

              # Activity and charges for Visa Settlement System processing for Canada Region POS (Point-of-Sale) authorization transactions. Authorization is the process of approving or declining the transaction amount specified.
              VISA_AUTHORIZATION_CANADA_POINT_OF_SALE = :visa_authorization_canada_point_of_sale

              # Activity only for Visa Settlement System authorization processing of POS (Point-Of-Sale) reversal transactions. Authorization reversal represents a VSS message that undoes the complete or partial actions of a previous authorization request.
              VISA_AUTHORIZATION_REVERSAL_POINT_OF_SALE = :visa_authorization_reversal_point_of_sale

              # Activity only for Visa Settlement System authorization processing of POS (Point-Of-Sale) International reversal transactions. Authorization reversal represents a VSS message that undoes the complete or partial actions of a previous authorization request.
              VISA_AUTHORIZATION_REVERSAL_INTERNATIONAL_POINT_OF_SALE =
                :visa_authorization_reversal_international_point_of_sale

              # A per Address Verification Service (AVS) result fee. Applies to all usable AVS result codes.
              VISA_AUTHORIZATION_ADDRESS_VERIFICATION_SERVICE = :visa_authorization_address_verification_service

              # Advanced Authorization is a fraud detection tool that monitors and risk evaluates 100 percent of US VisaNet authorizations in real-time. Activity related to Purchase (includes Signature Authenticated Visa and PIN Authenticated Visa Debit (PAVD) transactions) and ATM transactions.
              VISA_ADVANCED_AUTHORIZATION = :visa_advanced_authorization

              # Issuer Transactions Visa represents a charge based on total actual monthly processing (Visa transactions only) through a VisaNet Access Point (VAP). Charges are assessed to the processor for each VisaNet Access Point.
              VISA_MESSAGE_TRANSMISSION = :visa_message_transmission

              # Activity, per inquiry, related to the domestic Issuer for Account Number Verification.
              VISA_ACCOUNT_VERIFICATION_DOMESTIC = :visa_account_verification_domestic

              # Activity, per inquiry, related to the international Issuer for Account Number Verification.
              VISA_ACCOUNT_VERIFICATION_INTERNATIONAL = :visa_account_verification_international

              # Activity, per inquiry, related to the US-Canada Issuer for Account Number Verification.
              VISA_ACCOUNT_VERIFICATION_CANADA = :visa_account_verification_canada

              # The Corporate Acceptance Fee is charged to issuers and is based on the monthly sales volume on Commercial and Government Debit, Prepaid, Credit, Charge, or Deferred Debit card transactions.
              VISA_CORPORATE_ACCEPTANCE_FEE = :visa_corporate_acceptance_fee

              # The Consumer Debit Acceptance Fee is charged to issuers and is based on the monthly sales volume of Consumer Debit or Prepaid card transactions. The cashback portion of a Debit and Prepaid card transaction is excluded from the sales volume calculation.
              VISA_CONSUMER_DEBIT_ACCEPTANCE_FEE = :visa_consumer_debit_acceptance_fee

              # The Business Acceptance Fee is charged to issuers and is based on the monthly sales volume on Business Debit, Prepaid, Credit, Charge, or Deferred Debit card transactions. The cashback portion is included in the sales volume calculation with the exception of a Debit and Prepaid card transactions.
              VISA_BUSINESS_DEBIT_ACCEPTANCE_FEE = :visa_business_debit_acceptance_fee

              # The Business Credit Acceptance Fee is charged to issuers and is based on the monthly sales volume on Business Credit card transactions.
              VISA_BUSINESS_CREDIT_ACCEPTANCE_FEE = :visa_business_credit_acceptance_fee

              # The Purchasing Card Acceptance Fee is charged to issuers and is based on the monthly sales volume on Commercial and Government Debit, Prepaid, Credit, Charge, or Deferred Debit card transactions.
              VISA_PURCHASING_ACCEPTANCE_FEE = :visa_purchasing_acceptance_fee

              # Activity and fees for the processing of a sales draft original for a purchase transaction.
              VISA_PURCHASE_DOMESTIC = :visa_purchase_domestic

              # Activity and fees for the processing of an international sales draft original for a purchase transaction.
              VISA_PURCHASE_INTERNATIONAL = :visa_purchase_international

              # Apple Pay Credit Product Token Purchase Original Transactions. This fee is billed by Visa on behalf of Apple Inc. for Apple Pay transactions.
              VISA_CREDIT_PURCHASE_TOKEN = :visa_credit_purchase_token

              # Apple Pay Debit Product Token Purchase Original Transactions. This fee is billed by Visa on behalf of Apple Inc. for Apple Pay transactions.
              VISA_DEBIT_PURCHASE_TOKEN = :visa_debit_purchase_token

              # A per transaction fee assessed for Base II financial draft - Issuer.
              VISA_CLEARING_TRANSMISSION = :visa_clearing_transmission

              # Issuer charge for Non-Financial OCT/AFT Authorization 0100 and Declined Financial OCT/AFT 0200 transactions.
              VISA_DIRECT_AUTHORIZATION = :visa_direct_authorization

              # Data processing charge for Visa Direct OCTs for all business application identifiers (BAIs) other than money transfer-bank initiated (BI). BASE II transactions.
              VISA_DIRECT_TRANSACTION_DOMESTIC = :visa_direct_transaction_domestic

              # Issuer card service fee for Commercial Credit cards.
              VISA_SERVICE_COMMERCIAL_CREDIT = :visa_service_commercial_credit

              # Issuer Advertising Service Fee for Commercial Credit cards.
              VISA_ADVERTISING_SERVICE_COMMERCIAL_CREDIT = :visa_advertising_service_commercial_credit

              # Issuer Community Growth Acceleration Program Fee.
              VISA_COMMUNITY_GROWTH_ACCELERATION_PROGRAM = :visa_community_growth_acceleration_program

              # Issuer Processing Guarantee for Commercial Credit cards.
              VISA_PROCESSING_GUARANTEE_COMMERCIAL_CREDIT = :visa_processing_guarantee_commercial_credit

              # Activity and fees for the processing of an original cash withdrawal at a domestic ATM.
              VISA_ATM_CASH_WITHDRAWAL_DOMESTIC = :visa_atm_cash_withdrawal_domestic

              # Activity and fees for the processing of an original cash withdrawal at an international ATM.
              VISA_ATM_CASH_WITHDRAWAL_INTERNATIONAL = :visa_atm_cash_withdrawal_international

              # Activity and fees for the processing of an original deposit at a domestic ATM.
              VISA_ATM_CASH_DEPOSIT_DOMESTIC = :visa_atm_cash_deposit_domestic

              # Pulse Switch Fee is a fee charged by the Pulse network for processing transactions on its network.
              PULSE_SWITCH_FEE = :pulse_switch_fee

              # Pulse Switch Fee Credit is a credit of the Pulse Switch Fee charged for an authorization that was subsequently reversed in full.
              PULSE_SWITCH_FEE_CREDIT = :pulse_switch_fee_credit

              # Pulse Tokenization Fee is a fee charged by the Pulse network for processing tokenized transactions on its network.
              PULSE_TOKENIZATION_FEE = :pulse_tokenization_fee

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # A constant representing the object's type. For this resource it will always be
          # `card_reversal`.
          #
          # @see Increase::Models::CardPayment::Element::CardReversal#type
          module Type
            extend Increase::Internal::Type::Enum

            CARD_REVERSAL = :card_reversal

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # @see Increase::Models::CardPayment::Element#card_settlement
        class CardSettlement < Increase::Internal::Type::BaseModel
          # @!attribute id
          #   The Card Settlement identifier.
          #
          #   @return [String]
          required :id, String

          # @!attribute amount
          #   The amount in the minor unit of the transaction's settlement currency. For
          #   dollars, for example, this is cents.
          #
          #   @return [Integer]
          required :amount, Integer

          # @!attribute card_authorization
          #   The Card Authorization that was created prior to this Card Settlement, if one
          #   exists.
          #
          #   @return [String, nil]
          required :card_authorization, String, nil?: true

          # @!attribute card_payment_id
          #   The ID of the Card Payment this transaction belongs to.
          #
          #   @return [String]
          required :card_payment_id, String

          # @!attribute cashback
          #   Cashback earned on this transaction, if eligible. Cashback is paid out in
          #   aggregate, monthly.
          #
          #   @return [Increase::Models::CardPayment::Element::CardSettlement::Cashback, nil]
          required :cashback, -> { Increase::CardPayment::Element::CardSettlement::Cashback }, nil?: true

          # @!attribute currency
          #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
          #   transaction's settlement currency.
          #
          #   @return [Symbol, Increase::Models::CardPayment::Element::CardSettlement::Currency]
          required :currency, enum: -> { Increase::CardPayment::Element::CardSettlement::Currency }

          # @!attribute interchange
          #   Interchange assessed as a part of this transaction.
          #
          #   @return [Increase::Models::CardPayment::Element::CardSettlement::Interchange, nil]
          required :interchange,
                   -> {
                     Increase::CardPayment::Element::CardSettlement::Interchange
                   },
                   nil?: true

          # @!attribute merchant_acceptor_id
          #   The merchant identifier (commonly abbreviated as MID) of the merchant the card
          #   is transacting with.
          #
          #   @return [String]
          required :merchant_acceptor_id, String

          # @!attribute merchant_category_code
          #   The 4-digit MCC describing the merchant's business.
          #
          #   @return [String]
          required :merchant_category_code, String

          # @!attribute merchant_city
          #   The city the merchant resides in.
          #
          #   @return [String]
          required :merchant_city, String

          # @!attribute merchant_country
          #   The country the merchant resides in.
          #
          #   @return [String]
          required :merchant_country, String

          # @!attribute merchant_name
          #   The name of the merchant.
          #
          #   @return [String]
          required :merchant_name, String

          # @!attribute merchant_postal_code
          #   The merchant's postal code. For US merchants this is always a 5-digit ZIP code.
          #
          #   @return [String, nil]
          required :merchant_postal_code, String, nil?: true

          # @!attribute merchant_state
          #   The state the merchant resides in.
          #
          #   @return [String, nil]
          required :merchant_state, String, nil?: true

          # @!attribute network
          #   The card network on which this transaction was processed.
          #
          #   @return [Symbol, Increase::Models::CardPayment::Element::CardSettlement::Network]
          required :network, enum: -> { Increase::CardPayment::Element::CardSettlement::Network }

          # @!attribute network_identifiers
          #   Network-specific identifiers for this refund.
          #
          #   @return [Increase::Models::CardPayment::Element::CardSettlement::NetworkIdentifiers]
          required :network_identifiers, -> { Increase::CardPayment::Element::CardSettlement::NetworkIdentifiers }

          # @!attribute pending_transaction_id
          #   The identifier of the Pending Transaction associated with this Transaction.
          #
          #   @return [String, nil]
          required :pending_transaction_id, String, nil?: true

          # @!attribute presentment_amount
          #   The amount in the minor unit of the transaction's presentment currency.
          #
          #   @return [Integer]
          required :presentment_amount, Integer

          # @!attribute presentment_currency
          #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
          #   transaction's presentment currency.
          #
          #   @return [String]
          required :presentment_currency, String

          # @!attribute purchase_details
          #   Additional details about the card purchase, such as tax and industry-specific
          #   fields.
          #
          #   @return [Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails, nil]
          required :purchase_details,
                   -> { Increase::CardPayment::Element::CardSettlement::PurchaseDetails },
                   nil?: true

          # @!attribute scheme_fees
          #   The scheme fees associated with this card settlement.
          #
          #   @return [Array<Increase::Models::CardPayment::Element::CardSettlement::SchemeFee>]
          required :scheme_fees,
                   -> { Increase::Internal::Type::ArrayOf[Increase::CardPayment::Element::CardSettlement::SchemeFee] }

          # @!attribute surcharge
          #   Surcharge amount details, if applicable. The amount is positive if the surcharge
          #   is added to the overall transaction amount (surcharge), and negative if the
          #   surcharge is deducted from the overall transaction amount (discount).
          #
          #   @return [Increase::Models::CardPayment::Element::CardSettlement::Surcharge, nil]
          required :surcharge, -> { Increase::CardPayment::Element::CardSettlement::Surcharge }, nil?: true

          # @!attribute transaction_id
          #   The identifier of the Transaction associated with this Transaction.
          #
          #   @return [String]
          required :transaction_id, String

          # @!attribute type
          #   A constant representing the object's type. For this resource it will always be
          #   `card_settlement`.
          #
          #   @return [Symbol, Increase::Models::CardPayment::Element::CardSettlement::Type]
          required :type, enum: -> { Increase::CardPayment::Element::CardSettlement::Type }

          # @!method initialize(id:, amount:, card_authorization:, card_payment_id:, cashback:, currency:, interchange:, merchant_acceptor_id:, merchant_category_code:, merchant_city:, merchant_country:, merchant_name:, merchant_postal_code:, merchant_state:, network:, network_identifiers:, pending_transaction_id:, presentment_amount:, presentment_currency:, purchase_details:, scheme_fees:, surcharge:, transaction_id:, type:)
          #   A Card Settlement object. This field will be present in the JSON response if and
          #   only if `category` is equal to `card_settlement`. Card Settlements are card
          #   transactions that have cleared and settled. While a settlement is usually
          #   preceded by an authorization, an acquirer can also directly clear a transaction
          #   without first authorizing it.
          #
          #   @param id [String] The Card Settlement identifier.
          #
          #   @param amount [Integer]
          #     The amount in the minor unit of the transaction's settlement currency. For
          #     dollars, for example, this is cents.
          #
          #   @param card_authorization [String, nil]
          #     The Card Authorization that was created prior to this Card Settlement, if one
          #     exists.
          #
          #   @param card_payment_id [String] The ID of the Card Payment this transaction belongs to.
          #
          #   @param cashback [Increase::Models::CardPayment::Element::CardSettlement::Cashback, nil]
          #     Cashback earned on this transaction, if eligible. Cashback is paid out in
          #     aggregate, monthly.
          #
          #   @param currency [Symbol, Increase::Models::CardPayment::Element::CardSettlement::Currency]
          #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
          #     transaction's settlement currency.
          #
          #   @param interchange [Increase::Models::CardPayment::Element::CardSettlement::Interchange, nil]
          #     Interchange assessed as a part of this transaction.
          #
          #   @param merchant_acceptor_id [String]
          #     The merchant identifier (commonly abbreviated as MID) of the merchant the card
          #     is transacting with.
          #
          #   @param merchant_category_code [String] The 4-digit MCC describing the merchant's business.
          #
          #   @param merchant_city [String] The city the merchant resides in.
          #
          #   @param merchant_country [String] The country the merchant resides in.
          #
          #   @param merchant_name [String] The name of the merchant.
          #
          #   @param merchant_postal_code [String, nil]
          #     The merchant's postal code. For US merchants this is always a 5-digit ZIP code.
          #
          #   @param merchant_state [String, nil] The state the merchant resides in.
          #
          #   @param network [Symbol, Increase::Models::CardPayment::Element::CardSettlement::Network]
          #     The card network on which this transaction was processed.
          #
          #   @param network_identifiers [Increase::Models::CardPayment::Element::CardSettlement::NetworkIdentifiers]
          #     Network-specific identifiers for this refund.
          #
          #   @param pending_transaction_id [String, nil]
          #     The identifier of the Pending Transaction associated with this Transaction.
          #
          #   @param presentment_amount [Integer]
          #     The amount in the minor unit of the transaction's presentment currency.
          #
          #   @param presentment_currency [String]
          #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
          #     transaction's presentment currency.
          #
          #   @param purchase_details [Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails, nil]
          #     Additional details about the card purchase, such as tax and industry-specific
          #     fields.
          #
          #   @param scheme_fees [Array<Increase::Models::CardPayment::Element::CardSettlement::SchemeFee>]
          #     The scheme fees associated with this card settlement.
          #
          #   @param surcharge [Increase::Models::CardPayment::Element::CardSettlement::Surcharge, nil]
          #     Surcharge amount details, if applicable. The amount is positive if the surcharge
          #     is added to the overall transaction amount (surcharge), and negative if the
          #     surcharge is deducted from the overall transaction amount (discount).
          #
          #   @param transaction_id [String] The identifier of the Transaction associated with this Transaction.
          #
          #   @param type [Symbol, Increase::Models::CardPayment::Element::CardSettlement::Type]
          #     A constant representing the object's type. For this resource it will always be
          #     `card_settlement`.

          # @see Increase::Models::CardPayment::Element::CardSettlement#cashback
          class Cashback < Increase::Internal::Type::BaseModel
            # @!attribute amount
            #   The cashback amount given as a string containing a decimal number. The amount is
            #   a positive number if it will be credited to you (e.g., settlements) and a
            #   negative number if it will be debited (e.g., refunds).
            #
            #   @return [String]
            required :amount, String

            # @!attribute currency
            #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the cashback.
            #
            #   @return [Symbol, Increase::Models::CardPayment::Element::CardSettlement::Cashback::Currency]
            required :currency, enum: -> { Increase::CardPayment::Element::CardSettlement::Cashback::Currency }

            # @!method initialize(amount:, currency:)
            #   Cashback earned on this transaction, if eligible. Cashback is paid out in
            #   aggregate, monthly.
            #
            #   @param amount [String]
            #     The cashback amount given as a string containing a decimal number. The amount is
            #     a positive number if it will be credited to you (e.g., settlements) and a
            #     negative number if it will be debited (e.g., refunds).
            #
            #   @param currency [Symbol, Increase::Models::CardPayment::Element::CardSettlement::Cashback::Currency]
            #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the cashback.

            # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the cashback.
            #
            # @see Increase::Models::CardPayment::Element::CardSettlement::Cashback#currency
            module Currency
              extend Increase::Internal::Type::Enum

              # US Dollar (USD)
              USD = :USD

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
          # transaction's settlement currency.
          #
          # @see Increase::Models::CardPayment::Element::CardSettlement#currency
          module Currency
            extend Increase::Internal::Type::Enum

            # US Dollar (USD)
            USD = :USD

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see Increase::Models::CardPayment::Element::CardSettlement#interchange
          class Interchange < Increase::Internal::Type::BaseModel
            # @!attribute adjustment
            #   An adjustment the card network made to the interchange after this transaction
            #   cleared, if any.
            #
            #   @return [Increase::Models::CardPayment::Element::CardSettlement::Interchange::Adjustment, nil]
            required :adjustment,
                     -> { Increase::CardPayment::Element::CardSettlement::Interchange::Adjustment },
                     nil?: true

            # @!attribute amount
            #   The interchange amount given as a string containing a decimal number in major
            #   units (so e.g., "3.14" for $3.14). The amount is a positive number if it is
            #   credited to Increase (e.g., settlements) and a negative number if it is debited
            #   (e.g., refunds).
            #
            #   @return [String]
            required :amount, String

            # @!attribute code
            #   The card network specific interchange code.
            #
            #   @return [String, nil]
            required :code, String, nil?: true

            # @!attribute currency
            #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the interchange
            #   reimbursement.
            #
            #   @return [Symbol, Increase::Models::CardPayment::Element::CardSettlement::Interchange::Currency]
            required :currency, enum: -> { Increase::CardPayment::Element::CardSettlement::Interchange::Currency }

            # @!method initialize(adjustment:, amount:, code:, currency:)
            #   Interchange assessed as a part of this transaction.
            #
            #   @param adjustment [Increase::Models::CardPayment::Element::CardSettlement::Interchange::Adjustment, nil]
            #     An adjustment the card network made to the interchange after this transaction
            #     cleared, if any.
            #
            #   @param amount [String]
            #     The interchange amount given as a string containing a decimal number in major
            #     units (so e.g., "3.14" for $3.14). The amount is a positive number if it is
            #     credited to Increase (e.g., settlements) and a negative number if it is debited
            #     (e.g., refunds).
            #
            #   @param code [String, nil] The card network specific interchange code.
            #
            #   @param currency [Symbol, Increase::Models::CardPayment::Element::CardSettlement::Interchange::Currency]
            #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the interchange
            #     reimbursement.

            # @see Increase::Models::CardPayment::Element::CardSettlement::Interchange#adjustment
            class Adjustment < Increase::Internal::Type::BaseModel
              # @!attribute adjusted_at
              #   The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
              #   the interchange was adjusted.
              #
              #   @return [Time]
              required :adjusted_at, Time

              # @!attribute amount
              #   The adjustment amount given as a string containing a decimal number in major
              #   units (so e.g., "3.14" for $3.14). The amount is a positive number if it is
              #   credited to Increase and a negative number if it is debited.
              #
              #   @return [String]
              required :amount, String

              # @!attribute code
              #   The card network specific interchange code that applies after the adjustment.
              #
              #   @return [String]
              required :code, String

              # @!method initialize(adjusted_at:, amount:, code:)
              #   An adjustment the card network made to the interchange after this transaction
              #   cleared, if any.
              #
              #   @param adjusted_at [Time]
              #     The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) date and time at which
              #     the interchange was adjusted.
              #
              #   @param amount [String]
              #     The adjustment amount given as a string containing a decimal number in major
              #     units (so e.g., "3.14" for $3.14). The amount is a positive number if it is
              #     credited to Increase and a negative number if it is debited.
              #
              #   @param code [String] The card network specific interchange code that applies after the adjustment.
            end

            # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the interchange
            # reimbursement.
            #
            # @see Increase::Models::CardPayment::Element::CardSettlement::Interchange#currency
            module Currency
              extend Increase::Internal::Type::Enum

              # US Dollar (USD)
              USD = :USD

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # The card network on which this transaction was processed.
          #
          # @see Increase::Models::CardPayment::Element::CardSettlement#network
          module Network
            extend Increase::Internal::Type::Enum

            # Visa
            VISA = :visa

            # Pulse
            PULSE = :pulse

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see Increase::Models::CardPayment::Element::CardSettlement#network_identifiers
          class NetworkIdentifiers < Increase::Internal::Type::BaseModel
            # @!attribute acquirer_business_id
            #   A network assigned business ID that identifies the acquirer that processed this
            #   transaction.
            #
            #   @return [String]
            required :acquirer_business_id, String

            # @!attribute acquirer_reference_number
            #   A globally unique identifier for this settlement.
            #
            #   @return [String]
            required :acquirer_reference_number, String

            # @!attribute authorization_identification_response
            #   The randomly generated 6-character Authorization Identification Response code
            #   sent back to the acquirer in an approved response.
            #
            #   @return [String, nil]
            required :authorization_identification_response, String, nil?: true

            # @!attribute transaction_id
            #   A globally unique transaction identifier provided by the card network, used
            #   across multiple life-cycle requests.
            #
            #   @return [String, nil]
            required :transaction_id, String, nil?: true

            # @!method initialize(acquirer_business_id:, acquirer_reference_number:, authorization_identification_response:, transaction_id:)
            #   Network-specific identifiers for this refund.
            #
            #   @param acquirer_business_id [String]
            #     A network assigned business ID that identifies the acquirer that processed this
            #     transaction.
            #
            #   @param acquirer_reference_number [String] A globally unique identifier for this settlement.
            #
            #   @param authorization_identification_response [String, nil]
            #     The randomly generated 6-character Authorization Identification Response code
            #     sent back to the acquirer in an approved response.
            #
            #   @param transaction_id [String, nil]
            #     A globally unique transaction identifier provided by the card network, used
            #     across multiple life-cycle requests.
          end

          # @see Increase::Models::CardPayment::Element::CardSettlement#purchase_details
          class PurchaseDetails < Increase::Internal::Type::BaseModel
            # @!attribute car_rental
            #   Fields specific to car rentals.
            #
            #   @return [Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails::CarRental, nil]
            required :car_rental,
                     -> { Increase::CardPayment::Element::CardSettlement::PurchaseDetails::CarRental },
                     nil?: true

            # @!attribute customer_reference_identifier
            #   An identifier from the merchant for the customer or consumer.
            #
            #   @return [String, nil]
            required :customer_reference_identifier, String, nil?: true

            # @!attribute fleet
            #   Fields specific to fleet purchases.
            #
            #   @return [Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails::Fleet, nil]
            required :fleet,
                     -> {
                       Increase::CardPayment::Element::CardSettlement::PurchaseDetails::Fleet
                     },
                     nil?: true

            # @!attribute local_tax_amount
            #   The state or provincial tax amount in minor units.
            #
            #   @return [Integer, nil]
            required :local_tax_amount, Integer, nil?: true

            # @!attribute local_tax_currency
            #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the local tax
            #   assessed.
            #
            #   @return [String, nil]
            required :local_tax_currency, String, nil?: true

            # @!attribute lodging
            #   Fields specific to lodging.
            #
            #   @return [Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails::Lodging, nil]
            required :lodging,
                     -> { Increase::CardPayment::Element::CardSettlement::PurchaseDetails::Lodging },
                     nil?: true

            # @!attribute national_tax_amount
            #   The national tax amount in minor units.
            #
            #   @return [Integer, nil]
            required :national_tax_amount, Integer, nil?: true

            # @!attribute national_tax_currency
            #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the local tax
            #   assessed.
            #
            #   @return [String, nil]
            required :national_tax_currency, String, nil?: true

            # @!attribute purchase_identifier
            #   An identifier from the merchant for the purchase to the issuer and cardholder.
            #
            #   @return [String, nil]
            required :purchase_identifier, String, nil?: true

            # @!attribute purchase_identifier_format
            #   The format of the purchase identifier.
            #
            #   @return [Symbol, Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails::PurchaseIdentifierFormat, nil]
            required :purchase_identifier_format,
                     enum: -> {
                       Increase::CardPayment::Element::CardSettlement::PurchaseDetails::PurchaseIdentifierFormat
                     },
                     nil?: true

            # @!attribute travel
            #   Fields specific to travel.
            #
            #   @return [Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails::Travel, nil]
            required :travel,
                     -> { Increase::CardPayment::Element::CardSettlement::PurchaseDetails::Travel },
                     nil?: true

            # @!method initialize(car_rental:, customer_reference_identifier:, fleet:, local_tax_amount:, local_tax_currency:, lodging:, national_tax_amount:, national_tax_currency:, purchase_identifier:, purchase_identifier_format:, travel:)
            #   Additional details about the card purchase, such as tax and industry-specific
            #   fields.
            #
            #   @param car_rental [Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails::CarRental, nil]
            #     Fields specific to car rentals.
            #
            #   @param customer_reference_identifier [String, nil]
            #     An identifier from the merchant for the customer or consumer.
            #
            #   @param fleet [Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails::Fleet, nil]
            #     Fields specific to fleet purchases.
            #
            #   @param local_tax_amount [Integer, nil] The state or provincial tax amount in minor units.
            #
            #   @param local_tax_currency [String, nil]
            #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the local tax
            #     assessed.
            #
            #   @param lodging [Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails::Lodging, nil]
            #     Fields specific to lodging.
            #
            #   @param national_tax_amount [Integer, nil] The national tax amount in minor units.
            #
            #   @param national_tax_currency [String, nil]
            #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the local tax
            #     assessed.
            #
            #   @param purchase_identifier [String, nil]
            #     An identifier from the merchant for the purchase to the issuer and cardholder.
            #
            #   @param purchase_identifier_format [Symbol, Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails::PurchaseIdentifierFormat, nil]
            #     The format of the purchase identifier.
            #
            #   @param travel [Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails::Travel, nil]
            #     Fields specific to travel.

            # @see Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails#car_rental
            class CarRental < Increase::Internal::Type::BaseModel
              # @!attribute car_class_code
              #   Code indicating the vehicle's class.
              #
              #   @return [String, nil]
              required :car_class_code, String, nil?: true

              # @!attribute checkout_date
              #   Date the customer picked up the car or, in the case of a no-show or pre-pay
              #   transaction, the scheduled pick up date.
              #
              #   @return [Date, nil]
              required :checkout_date, Date, nil?: true

              # @!attribute daily_rental_rate_amount
              #   Daily rate being charged for the vehicle.
              #
              #   @return [Integer, nil]
              required :daily_rental_rate_amount, Integer, nil?: true

              # @!attribute daily_rental_rate_currency
              #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the daily rental
              #   rate.
              #
              #   @return [String, nil]
              required :daily_rental_rate_currency, String, nil?: true

              # @!attribute days_rented
              #   Number of days the vehicle was rented.
              #
              #   @return [Integer, nil]
              required :days_rented, Integer, nil?: true

              # @!attribute extra_charges
              #   Additional charges (gas, late fee, etc.) being billed.
              #
              #   @return [Symbol, Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails::CarRental::ExtraCharges, nil]
              required :extra_charges,
                       enum: -> {
                         Increase::CardPayment::Element::CardSettlement::PurchaseDetails::CarRental::ExtraCharges
                       },
                       nil?: true

              # @!attribute fuel_charges_amount
              #   Fuel charges for the vehicle.
              #
              #   @return [Integer, nil]
              required :fuel_charges_amount, Integer, nil?: true

              # @!attribute fuel_charges_currency
              #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the fuel charges
              #   assessed.
              #
              #   @return [String, nil]
              required :fuel_charges_currency, String, nil?: true

              # @!attribute insurance_charges_amount
              #   Any insurance being charged for the vehicle.
              #
              #   @return [Integer, nil]
              required :insurance_charges_amount, Integer, nil?: true

              # @!attribute insurance_charges_currency
              #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the insurance
              #   charges assessed.
              #
              #   @return [String, nil]
              required :insurance_charges_currency, String, nil?: true

              # @!attribute no_show_indicator
              #   An indicator that the cardholder is being billed for a reserved vehicle that was
              #   not actually rented (that is, a "no-show" charge).
              #
              #   @return [Symbol, Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails::CarRental::NoShowIndicator, nil]
              required :no_show_indicator,
                       enum: -> {
                         Increase::CardPayment::Element::CardSettlement::PurchaseDetails::CarRental::NoShowIndicator
                       },
                       nil?: true

              # @!attribute one_way_drop_off_charges_amount
              #   Charges for returning the vehicle at a different location than where it was
              #   picked up.
              #
              #   @return [Integer, nil]
              required :one_way_drop_off_charges_amount, Integer, nil?: true

              # @!attribute one_way_drop_off_charges_currency
              #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the one-way
              #   drop-off charges assessed.
              #
              #   @return [String, nil]
              required :one_way_drop_off_charges_currency, String, nil?: true

              # @!attribute renter_name
              #   Name of the person renting the vehicle.
              #
              #   @return [String, nil]
              required :renter_name, String, nil?: true

              # @!attribute weekly_rental_rate_amount
              #   Weekly rate being charged for the vehicle.
              #
              #   @return [Integer, nil]
              required :weekly_rental_rate_amount, Integer, nil?: true

              # @!attribute weekly_rental_rate_currency
              #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the weekly
              #   rental rate.
              #
              #   @return [String, nil]
              required :weekly_rental_rate_currency, String, nil?: true

              # @!method initialize(car_class_code:, checkout_date:, daily_rental_rate_amount:, daily_rental_rate_currency:, days_rented:, extra_charges:, fuel_charges_amount:, fuel_charges_currency:, insurance_charges_amount:, insurance_charges_currency:, no_show_indicator:, one_way_drop_off_charges_amount:, one_way_drop_off_charges_currency:, renter_name:, weekly_rental_rate_amount:, weekly_rental_rate_currency:)
              #   Fields specific to car rentals.
              #
              #   @param car_class_code [String, nil] Code indicating the vehicle's class.
              #
              #   @param checkout_date [Date, nil]
              #     Date the customer picked up the car or, in the case of a no-show or pre-pay
              #     transaction, the scheduled pick up date.
              #
              #   @param daily_rental_rate_amount [Integer, nil] Daily rate being charged for the vehicle.
              #
              #   @param daily_rental_rate_currency [String, nil]
              #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the daily rental
              #     rate.
              #
              #   @param days_rented [Integer, nil] Number of days the vehicle was rented.
              #
              #   @param extra_charges [Symbol, Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails::CarRental::ExtraCharges, nil]
              #     Additional charges (gas, late fee, etc.) being billed.
              #
              #   @param fuel_charges_amount [Integer, nil] Fuel charges for the vehicle.
              #
              #   @param fuel_charges_currency [String, nil]
              #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the fuel charges
              #     assessed.
              #
              #   @param insurance_charges_amount [Integer, nil] Any insurance being charged for the vehicle.
              #
              #   @param insurance_charges_currency [String, nil]
              #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the insurance
              #     charges assessed.
              #
              #   @param no_show_indicator [Symbol, Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails::CarRental::NoShowIndicator, nil]
              #     An indicator that the cardholder is being billed for a reserved vehicle that was
              #     not actually rented (that is, a "no-show" charge).
              #
              #   @param one_way_drop_off_charges_amount [Integer, nil]
              #     Charges for returning the vehicle at a different location than where it was
              #     picked up.
              #
              #   @param one_way_drop_off_charges_currency [String, nil]
              #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the one-way
              #     drop-off charges assessed.
              #
              #   @param renter_name [String, nil] Name of the person renting the vehicle.
              #
              #   @param weekly_rental_rate_amount [Integer, nil] Weekly rate being charged for the vehicle.
              #
              #   @param weekly_rental_rate_currency [String, nil]
              #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the weekly
              #     rental rate.

              # Additional charges (gas, late fee, etc.) being billed.
              #
              # @see Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails::CarRental#extra_charges
              module ExtraCharges
                extend Increase::Internal::Type::Enum

                # No extra charge
                NO_EXTRA_CHARGE = :no_extra_charge

                # Gas
                GAS = :gas

                # Extra mileage
                EXTRA_MILEAGE = :extra_mileage

                # Late return
                LATE_RETURN = :late_return

                # One way service fee
                ONE_WAY_SERVICE_FEE = :one_way_service_fee

                # Parking violation
                PARKING_VIOLATION = :parking_violation

                # @!method self.values
                #   @return [Array<Symbol>]
              end

              # An indicator that the cardholder is being billed for a reserved vehicle that was
              # not actually rented (that is, a "no-show" charge).
              #
              # @see Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails::CarRental#no_show_indicator
              module NoShowIndicator
                extend Increase::Internal::Type::Enum

                # Not applicable
                NOT_APPLICABLE = :not_applicable

                # No show for specialized vehicle
                NO_SHOW_FOR_SPECIALIZED_VEHICLE = :no_show_for_specialized_vehicle

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end

            # @see Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails#fleet
            class Fleet < Increase::Internal::Type::BaseModel
              # @!attribute employee_number
              #   The fleet employee number.
              #
              #   @return [String, nil]
              required :employee_number, String, nil?: true

              # @!attribute fuel_quantity
              #   The quantity of fuel purchased, given as a string containing a decimal number in
              #   the indicated unit of measure.
              #
              #   @return [String, nil]
              required :fuel_quantity, String, nil?: true

              # @!attribute fuel_type
              #   The type of fuel purchased.
              #
              #   @return [Symbol, Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails::Fleet::FuelType, nil]
              required :fuel_type,
                       enum: -> {
                         Increase::CardPayment::Element::CardSettlement::PurchaseDetails::Fleet::FuelType
                       },
                       nil?: true

              # @!attribute fuel_unit_cost_amount
              #   The cost per unit of fuel in minor units.
              #
              #   @return [Integer, nil]
              required :fuel_unit_cost_amount, Integer, nil?: true

              # @!attribute fuel_unit_cost_currency
              #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the fuel unit
              #   cost.
              #
              #   @return [String, nil]
              required :fuel_unit_cost_currency, String, nil?: true

              # @!attribute fuel_unit_of_measure
              #   The unit of measure for the fuel quantity.
              #
              #   @return [Symbol, Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails::Fleet::FuelUnitOfMeasure, nil]
              required :fuel_unit_of_measure,
                       enum: -> {
                         Increase::CardPayment::Element::CardSettlement::PurchaseDetails::Fleet::FuelUnitOfMeasure
                       },
                       nil?: true

              # @!attribute gross_fuel_price_amount
              #   The gross fuel price in minor units.
              #
              #   @return [Integer, nil]
              required :gross_fuel_price_amount, Integer, nil?: true

              # @!attribute gross_fuel_price_currency
              #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the gross fuel
              #   price.
              #
              #   @return [String, nil]
              required :gross_fuel_price_currency, String, nil?: true

              # @!attribute gross_non_fuel_price_amount
              #   The gross non-fuel price in minor units.
              #
              #   @return [Integer, nil]
              required :gross_non_fuel_price_amount, Integer, nil?: true

              # @!attribute gross_non_fuel_price_currency
              #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the gross
              #   non-fuel price.
              #
              #   @return [String, nil]
              required :gross_non_fuel_price_currency, String, nil?: true

              # @!attribute net_fuel_price_amount
              #   The net fuel price in minor units.
              #
              #   @return [Integer, nil]
              required :net_fuel_price_amount, Integer, nil?: true

              # @!attribute net_fuel_price_currency
              #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the net fuel
              #   price.
              #
              #   @return [String, nil]
              required :net_fuel_price_currency, String, nil?: true

              # @!attribute net_non_fuel_price_amount
              #   The net non-fuel price in minor units.
              #
              #   @return [Integer, nil]
              required :net_non_fuel_price_amount, Integer, nil?: true

              # @!attribute net_non_fuel_price_currency
              #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the net non-fuel
              #   price.
              #
              #   @return [String, nil]
              required :net_non_fuel_price_currency, String, nil?: true

              # @!attribute non_fuel_product_codes
              #   The non-fuel products and services purchased, as reported by the merchant.
              #
              #   @return [Array<Symbol, Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode>, nil]
              required :non_fuel_product_codes,
                       -> {
                         Increase::Internal::Type::ArrayOf[enum: Increase::CardPayment::Element::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode]
                       },
                       nil?: true

              # @!attribute odometer_reading
              #   The odometer reading reported by the merchant.
              #
              #   @return [Integer, nil]
              required :odometer_reading, Integer, nil?: true

              # @!attribute purchase_type
              #   The type of fleet purchase.
              #
              #   @return [Symbol, Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails::Fleet::PurchaseType, nil]
              required :purchase_type,
                       enum: -> {
                         Increase::CardPayment::Element::CardSettlement::PurchaseDetails::Fleet::PurchaseType
                       },
                       nil?: true

              # @!attribute service_type
              #   The type of service provided.
              #
              #   @return [Symbol, Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails::Fleet::ServiceType, nil]
              required :service_type,
                       enum: -> {
                         Increase::CardPayment::Element::CardSettlement::PurchaseDetails::Fleet::ServiceType
                       },
                       nil?: true

              # @!attribute trailer_number
              #   The fleet trailer number.
              #
              #   @return [String, nil]
              required :trailer_number, String, nil?: true

              # @!method initialize(employee_number:, fuel_quantity:, fuel_type:, fuel_unit_cost_amount:, fuel_unit_cost_currency:, fuel_unit_of_measure:, gross_fuel_price_amount:, gross_fuel_price_currency:, gross_non_fuel_price_amount:, gross_non_fuel_price_currency:, net_fuel_price_amount:, net_fuel_price_currency:, net_non_fuel_price_amount:, net_non_fuel_price_currency:, non_fuel_product_codes:, odometer_reading:, purchase_type:, service_type:, trailer_number:)
              #   Fields specific to fleet purchases.
              #
              #   @param employee_number [String, nil] The fleet employee number.
              #
              #   @param fuel_quantity [String, nil]
              #     The quantity of fuel purchased, given as a string containing a decimal number in
              #     the indicated unit of measure.
              #
              #   @param fuel_type [Symbol, Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails::Fleet::FuelType, nil]
              #     The type of fuel purchased.
              #
              #   @param fuel_unit_cost_amount [Integer, nil] The cost per unit of fuel in minor units.
              #
              #   @param fuel_unit_cost_currency [String, nil]
              #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the fuel unit
              #     cost.
              #
              #   @param fuel_unit_of_measure [Symbol, Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails::Fleet::FuelUnitOfMeasure, nil]
              #     The unit of measure for the fuel quantity.
              #
              #   @param gross_fuel_price_amount [Integer, nil] The gross fuel price in minor units.
              #
              #   @param gross_fuel_price_currency [String, nil]
              #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the gross fuel
              #     price.
              #
              #   @param gross_non_fuel_price_amount [Integer, nil] The gross non-fuel price in minor units.
              #
              #   @param gross_non_fuel_price_currency [String, nil]
              #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the gross
              #     non-fuel price.
              #
              #   @param net_fuel_price_amount [Integer, nil] The net fuel price in minor units.
              #
              #   @param net_fuel_price_currency [String, nil]
              #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the net fuel
              #     price.
              #
              #   @param net_non_fuel_price_amount [Integer, nil] The net non-fuel price in minor units.
              #
              #   @param net_non_fuel_price_currency [String, nil]
              #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the net non-fuel
              #     price.
              #
              #   @param non_fuel_product_codes [Array<Symbol, Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails::Fleet::NonFuelProductCode>, nil]
              #     The non-fuel products and services purchased, as reported by the merchant.
              #
              #   @param odometer_reading [Integer, nil] The odometer reading reported by the merchant.
              #
              #   @param purchase_type [Symbol, Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails::Fleet::PurchaseType, nil]
              #     The type of fleet purchase.
              #
              #   @param service_type [Symbol, Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails::Fleet::ServiceType, nil]
              #     The type of service provided.
              #
              #   @param trailer_number [String, nil] The fleet trailer number.

              # The type of fuel purchased.
              #
              # @see Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails::Fleet#fuel_type
              module FuelType
                extend Increase::Internal::Type::Enum

                # Regular
                REGULAR = :regular

                # Mid or plus
                MID_OR_PLUS = :mid_or_plus

                # Premium or super
                PREMIUM_OR_SUPER = :premium_or_super

                # Mid or plus 2
                MID_OR_PLUS_2 = :mid_or_plus_2

                # Premium or super 2
                PREMIUM_OR_SUPER_2 = :premium_or_super_2

                # Regular ethanol 5% blend outside the United States
                REGULAR_ETHANOL_5_BLEND_NON_US = :regular_ethanol_5_blend_non_us

                # Mid or plus ethanol 5% blend outside the United States
                MID_OR_PLUS_ETHANOL_5_BLEND_NON_US = :mid_or_plus_ethanol_5_blend_non_us

                # Premium or super ethanol 5% blend outside the United States
                PREMIUM_OR_SUPER_ETHANOL_5_BLEND_NON_US = :premium_or_super_ethanol_5_blend_non_us

                # Ethanol 7.7% blend
                ETHANOL_7_7_BLEND = :ethanol_7_7_blend

                # Mid or plus 2 ethanol 5% blend outside the United States
                MID_OR_PLUS_2_ETHANOL_5_BLEND_NON_US = :mid_or_plus_2_ethanol_5_blend_non_us

                # Green gasoline regular
                GREEN_GASOLINE_REGULAR = :green_gasoline_regular

                # Green gasoline mid or plus
                GREEN_GASOLINE_MID_OR_PLUS = :green_gasoline_mid_or_plus

                # Green gasoline premium or super
                GREEN_GASOLINE_PREMIUM_OR_SUPER = :green_gasoline_premium_or_super

                # Regular diesel 2
                REGULAR_DIESEL_2 = :regular_diesel_2

                # Premium diesel 2
                PREMIUM_DIESEL_2 = :premium_diesel_2

                # Regular diesel 1
                REGULAR_DIESEL_1 = :regular_diesel_1

                # Compressed natural gas
                COMPRESSED_NATURAL_GAS = :compressed_natural_gas

                # Liquid propane gas
                LIQUID_PROPANE_GAS = :liquid_propane_gas

                # Liquid natural gas
                LIQUID_NATURAL_GAS = :liquid_natural_gas

                # E85
                E85 = :e85

                # Regular reformulated
                REGULAR_REFORMULATED = :regular_reformulated

                # Mid or plus reformulated
                MID_OR_PLUS_REFORMULATED = :mid_or_plus_reformulated

                # Premium or super reformulated
                PREMIUM_OR_SUPER_REFORMULATED = :premium_or_super_reformulated

                # Mid or plus 2 reformulated
                MID_OR_PLUS_2_REFORMULATED = :mid_or_plus_2_reformulated

                # Premium or super 2 reformulated
                PREMIUM_OR_SUPER_2_REFORMULATED = :premium_or_super_2_reformulated

                # Diesel off-road 1/2 non-taxable
                DIESEL_OFF_ROAD_1_2_NON_TAXABLE = :diesel_off_road_1_2_non_taxable

                # Diesel off-road non-taxable
                DIESEL_OFF_ROAD_NON_TAXABLE = :diesel_off_road_non_taxable

                # Biodiesel blend off-road non-taxable
                BIODIESEL_BLEND_OFF_ROAD_NON_TAXABLE = :biodiesel_blend_off_road_non_taxable

                # Racing fuel
                RACING_FUEL = :racing_fuel

                # Mid or plus 2 ethanol 10% blend
                MID_OR_PLUS_2_ETHANOL_10_BLEND = :mid_or_plus_2_ethanol_10_blend

                # Premium or super 2 ethanol 10% blend
                PREMIUM_OR_SUPER_2_ETHANOL_10_BLEND = :premium_or_super_2_ethanol_10_blend

                # Mid or plus ethanol 2–15% blend
                MID_OR_PLUS_ETHANOL_2_15_BLEND = :mid_or_plus_ethanol_2_15_blend

                # Premium or super ethanol 2–15% blend
                PREMIUM_OR_SUPER_ETHANOL_2_15_BLEND = :premium_or_super_ethanol_2_15_blend

                # Premium or super 2 ethanol 5% blend outside the United States
                PREMIUM_OR_SUPER_2_ETHANOL_5_BLEND_NON_US = :premium_or_super_2_ethanol_5_blend_non_us

                # Regular ethanol 10% blend
                REGULAR_ETHANOL_10_BLEND = :regular_ethanol_10_blend

                # Mid or plus ethanol 10% blend
                MID_OR_PLUS_ETHANOL_10_BLEND = :mid_or_plus_ethanol_10_blend

                # Premium or super ethanol 10% blend
                PREMIUM_OR_SUPER_ETHANOL_10_BLEND = :premium_or_super_ethanol_10_blend

                # B2 diesel blend 2% biodiesel
                B2_DIESEL_BLEND_2_BIODIESEL = :b2_diesel_blend_2_biodiesel

                # B5 diesel blend 5% biodiesel
                B5_DIESEL_BLEND_5_BIODIESEL = :b5_diesel_blend_5_biodiesel

                # B10 diesel blend 10% biodiesel
                B10_DIESEL_BLEND_10_BIODIESEL = :b10_diesel_blend_10_biodiesel

                # B11 diesel blend 11% biodiesel
                B11_DIESEL_BLEND_11_BIODIESEL = :b11_diesel_blend_11_biodiesel

                # B15 diesel blend 15% biodiesel
                B15_DIESEL_BLEND_15_BIODIESEL = :b15_diesel_blend_15_biodiesel

                # B20 diesel blend 20% biodiesel
                B20_DIESEL_BLEND_20_BIODIESEL = :b20_diesel_blend_20_biodiesel

                # B100 diesel blend 100% biodiesel
                B100_DIESEL_BLEND_100_BIODIESEL = :b100_diesel_blend_100_biodiesel

                # B1 diesel blend 1% biodiesel
                B1_DIESEL_BLEND_1_BIODIESEL = :b1_diesel_blend_1_biodiesel

                # Additized diesel 2
                ADDITIZED_DIESEL_2 = :additized_diesel_2

                # Additized diesel 3
                ADDITIZED_DIESEL_3 = :additized_diesel_3

                # B7 diesel blend 7% biodiesel outside the United States
                B7_DIESEL_BLEND_7_BIODIESEL_NON_US = :b7_diesel_blend_7_biodiesel_non_us

                # B7 premium diesel blend 7% biodiesel outside the United States
                B7_PREMIUM_DIESEL_BLEND_7_BIODIESEL_NON_US = :b7_premium_diesel_blend_7_biodiesel_non_us

                # Renewable diesel R95 or greater
                RENEWABLE_DIESEL_R95_OR_GREATER = :renewable_diesel_r95_or_greater

                # Renewable diesel biodiesel 6% to 20%
                RENEWABLE_DIESEL_BIODIESEL_6_TO_20 = :renewable_diesel_biodiesel_6_to_20

                # Diesel exhaust fluid pump
                DIESEL_EXHAUST_FLUID_PUMP = :diesel_exhaust_fluid_pump

                # Premium diesel 1
                PREMIUM_DIESEL_1 = :premium_diesel_1

                # Regular ethanol 15% blend
                REGULAR_ETHANOL_15_BLEND = :regular_ethanol_15_blend

                # Mid or plus ethanol 15% blend
                MID_OR_PLUS_ETHANOL_15_BLEND = :mid_or_plus_ethanol_15_blend

                # Premium or super ethanol 15% blend
                PREMIUM_OR_SUPER_ETHANOL_15_BLEND = :premium_or_super_ethanol_15_blend

                # Premium diesel blend less than 20% biodiesel
                PREMIUM_DIESEL_BLEND_LESS_THAN_20_BIODIESEL = :premium_diesel_blend_less_than_20_biodiesel

                # Premium diesel blend 20% or more biodiesel
                PREMIUM_DIESEL_BLEND_20_OR_MORE_BIODIESEL = :premium_diesel_blend_20_or_more_biodiesel

                # B75 diesel blend 75% biodiesel
                B75_DIESEL_BLEND_75_BIODIESEL = :b75_diesel_blend_75_biodiesel

                # B99 diesel blend 99% biodiesel
                B99_DIESEL_BLEND_99_BIODIESEL = :b99_diesel_blend_99_biodiesel

                # Reserved for preauthorization use only
                RESERVED_FOR_PREAUTHORIZATION_USE_ONLY = :reserved_for_preauthorization_use_only

                # Undefined fuel reserved for proprietary use
                UNDEFINED_FUEL_RESERVED_FOR_PROPRIETARY_USE = :undefined_fuel_reserved_for_proprietary_use

                # Miscellaneous fuel
                MISCELLANEOUS_FUEL = :miscellaneous_fuel

                # Jet fuel
                JET_FUEL = :jet_fuel

                # Aviation fuel regular
                AVIATION_FUEL_REGULAR = :aviation_fuel_regular

                # Aviation fuel premium
                AVIATION_FUEL_PREMIUM = :aviation_fuel_premium

                # Aviation fuel JP8
                AVIATION_FUEL_JP8 = :aviation_fuel_jp8

                # Aviation fuel 4
                AVIATION_FUEL_4 = :aviation_fuel_4

                # Aviation fuel 5
                AVIATION_FUEL_5 = :aviation_fuel_5

                # Biojet diesel
                BIOJET_DIESEL = :biojet_diesel

                # Aviation biofuel gasoline
                AVIATION_BIOFUEL_GASOLINE = :aviation_biofuel_gasoline

                # Undefined aviation fuel reserved for proprietary use
                UNDEFINED_AVIATION_FUEL_RESERVED_FOR_PROPRIETARY_USE =
                  :undefined_aviation_fuel_reserved_for_proprietary_use

                # Miscellaneous aviation fuel
                MISCELLANEOUS_AVIATION_FUEL = :miscellaneous_aviation_fuel

                # Marine fuel 1
                MARINE_FUEL_1 = :marine_fuel_1

                # Marine fuel 2
                MARINE_FUEL_2 = :marine_fuel_2

                # Marine fuel 3
                MARINE_FUEL_3 = :marine_fuel_3

                # Marine fuel 4
                MARINE_FUEL_4 = :marine_fuel_4

                # Marine fuel 5
                MARINE_FUEL_5 = :marine_fuel_5

                # Marine other
                MARINE_OTHER = :marine_other

                # Marine diesel
                MARINE_DIESEL = :marine_diesel

                # Miscellaneous marine fuel
                MISCELLANEOUS_MARINE_FUEL = :miscellaneous_marine_fuel

                # Kerosene low sulfur
                KEROSENE_LOW_SULFUR = :kerosene_low_sulfur

                # White gas
                WHITE_GAS = :white_gas

                # Heating oil
                HEATING_OIL = :heating_oil

                # Other fuel non-taxable
                OTHER_FUEL_NON_TAXABLE = :other_fuel_non_taxable

                # Kerosene ultra low sulfur
                KEROSENE_ULTRA_LOW_SULFUR = :kerosene_ultra_low_sulfur

                # Kerosene low sulfur non-taxable
                KEROSENE_LOW_SULFUR_NON_TAXABLE = :kerosene_low_sulfur_non_taxable

                # Kerosene ultra low sulfur non-taxable
                KEROSENE_ULTRA_LOW_SULFUR_NON_TAXABLE = :kerosene_ultra_low_sulfur_non_taxable

                # Electric vehicle charging level 1 110 volt
                ELECTRIC_VEHICLE_CHARGING_LEVEL_1_110_VOLT = :electric_vehicle_charging_level_1_110_volt

                # Electric vehicle charging level 2 240 volt
                ELECTRIC_VEHICLE_CHARGING_LEVEL_2_240_VOLT = :electric_vehicle_charging_level_2_240_volt

                # Electric vehicle charging level 3 480 volt
                ELECTRIC_VEHICLE_CHARGING_LEVEL_3_480_VOLT = :electric_vehicle_charging_level_3_480_volt

                # Biodiesel blend 2% off-road non-taxable
                BIODIESEL_BLEND_2_OFF_ROAD_NON_TAXABLE = :biodiesel_blend_2_off_road_non_taxable

                # Biodiesel blend 5% off-road non-taxable
                BIODIESEL_BLEND_5_OFF_ROAD_NON_TAXABLE = :biodiesel_blend_5_off_road_non_taxable

                # Biodiesel blend 10% off-road non-taxable
                BIODIESEL_BLEND_10_OFF_ROAD_NON_TAXABLE = :biodiesel_blend_10_off_road_non_taxable

                # Biodiesel blend 11% off-road non-taxable
                BIODIESEL_BLEND_11_OFF_ROAD_NON_TAXABLE = :biodiesel_blend_11_off_road_non_taxable

                # Biodiesel blend 15% off-road non-taxable
                BIODIESEL_BLEND_15_OFF_ROAD_NON_TAXABLE = :biodiesel_blend_15_off_road_non_taxable

                # Biodiesel blend 20% off-road non-taxable
                BIODIESEL_BLEND_20_OFF_ROAD_NON_TAXABLE = :biodiesel_blend_20_off_road_non_taxable

                # Diesel 1 off-road non-taxable
                DIESEL_1_OFF_ROAD_NON_TAXABLE = :diesel_1_off_road_non_taxable

                # Diesel 2 off-road non-taxable
                DIESEL_2_OFF_ROAD_NON_TAXABLE = :diesel_2_off_road_non_taxable

                # Diesel 1 premium off-road non-taxable
                DIESEL_1_PREMIUM_OFF_ROAD_NON_TAXABLE = :diesel_1_premium_off_road_non_taxable

                # Diesel 2 premium off-road non-taxable
                DIESEL_2_PREMIUM_OFF_ROAD_NON_TAXABLE = :diesel_2_premium_off_road_non_taxable

                # Additive dosage
                ADDITIVE_DOSAGE = :additive_dosage

                # Ethanol blends E16 to E84
                ETHANOL_BLENDS_E16_TO_E84 = :ethanol_blends_e16_to_e84

                # Low octane unleaded
                LOW_OCTANE_UNLEADED = :low_octane_unleaded

                # Blended diesel 1 and 2
                BLENDED_DIESEL_1_AND_2 = :blended_diesel_1_and_2

                # Off-road regular non-taxable
                OFF_ROAD_REGULAR_NON_TAXABLE = :off_road_regular_non_taxable

                # Off-road mid or plus non-taxable
                OFF_ROAD_MID_OR_PLUS_NON_TAXABLE = :off_road_mid_or_plus_non_taxable

                # Off-road premium or super non-taxable
                OFF_ROAD_PREMIUM_OR_SUPER_NON_TAXABLE = :off_road_premium_or_super_non_taxable

                # Off-road mid or plus 2 non-taxable
                OFF_ROAD_MID_OR_PLUS_2_NON_TAXABLE = :off_road_mid_or_plus_2_non_taxable

                # Off-road premium or super 2 non-taxable
                OFF_ROAD_PREMIUM_OR_SUPER_2_NON_TAXABLE = :off_road_premium_or_super_2_non_taxable

                # Recreational fuel 90 octane
                RECREATIONAL_FUEL_90_OCTANE = :recreational_fuel_90_octane

                # Hydrogen H35
                HYDROGEN_H35 = :hydrogen_h35

                # Hydrogen H70
                HYDROGEN_H70 = :hydrogen_h70

                # Renewable diesel R95 or greater off-road non-taxable
                RENEWABLE_DIESEL_R95_OR_GREATER_OFF_ROAD_NON_TAXABLE =
                  :renewable_diesel_r95_or_greater_off_road_non_taxable

                # Biodiesel blend 1% off-road non-taxable
                BIODIESEL_BLEND_1_OFF_ROAD_NON_TAXABLE = :biodiesel_blend_1_off_road_non_taxable

                # Biodiesel blend 75% off-road non-taxable
                BIODIESEL_BLEND_75_OFF_ROAD_NON_TAXABLE = :biodiesel_blend_75_off_road_non_taxable

                # Biodiesel blend 99% off-road non-taxable
                BIODIESEL_BLEND_99_OFF_ROAD_NON_TAXABLE = :biodiesel_blend_99_off_road_non_taxable

                # Biodiesel blend 100% off-road non-taxable
                BIODIESEL_BLEND_100_OFF_ROAD_NON_TAXABLE = :biodiesel_blend_100_off_road_non_taxable

                # Renewable diesel biodiesel 6% to 20% off-road non-taxable
                RENEWABLE_DIESEL_BIODIESEL_6_TO_20_OFF_ROAD_NON_TAXABLE =
                  :renewable_diesel_biodiesel_6_to_20_off_road_non_taxable

                # Renewable diesel R25 hydrotreated vegetable oil 25% blend
                RENEWABLE_DIESEL_R25_HYDROTREATED_VEGETABLE_OIL_25_BLEND =
                  :renewable_diesel_r25_hydrotreated_vegetable_oil_25_blend

                # Electric vehicle charging level 4 800 volt
                ELECTRIC_VEHICLE_CHARGING_LEVEL_4_800_VOLT = :electric_vehicle_charging_level_4_800_volt

                # Electric vehicle charging level 5 megawatt
                ELECTRIC_VEHICLE_CHARGING_LEVEL_5_MEGAWATT = :electric_vehicle_charging_level_5_megawatt

                # Hydrotreated vegetable oil 100
                HYDROTREATED_VEGETABLE_OIL_100 = :hydrotreated_vegetable_oil_100

                # Bio compressed natural gas
                BIO_COMPRESSED_NATURAL_GAS = :bio_compressed_natural_gas

                # Miscellaneous other fuel
                MISCELLANEOUS_OTHER_FUEL = :miscellaneous_other_fuel

                # @!method self.values
                #   @return [Array<Symbol>]
              end

              # The unit of measure for the fuel quantity.
              #
              # @see Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails::Fleet#fuel_unit_of_measure
              module FuelUnitOfMeasure
                extend Increase::Internal::Type::Enum

                # Liter
                LITER = :liter

                # US gallon
                US_GALLON = :us_gallon

                # Imperial gallon
                IMPERIAL_GALLON = :imperial_gallon

                # Kilogram
                KILOGRAM = :kilogram

                # Pound
                POUND = :pound

                # Charging minutes
                CHARGING_MINUTES = :charging_minutes

                # Kilowatt hour
                KILOWATT_HOUR = :kilowatt_hour

                # @!method self.values
                #   @return [Array<Symbol>]
              end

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

              # The type of fleet purchase.
              #
              # @see Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails::Fleet#purchase_type
              module PurchaseType
                extend Increase::Internal::Type::Enum

                # Fuel purchase
                FUEL_PURCHASE = :fuel_purchase

                # Non-fuel purchase
                NON_FUEL_PURCHASE = :non_fuel_purchase

                # Fuel and non-fuel purchase
                FUEL_AND_NON_FUEL_PURCHASE = :fuel_and_non_fuel_purchase

                # Fuel purchase with multiple fuel types
                FUEL_PURCHASE_WITH_MULTIPLE_FUEL_TYPES = :fuel_purchase_with_multiple_fuel_types

                # @!method self.values
                #   @return [Array<Symbol>]
              end

              # The type of service provided.
              #
              # @see Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails::Fleet#service_type
              module ServiceType
                extend Increase::Internal::Type::Enum

                # Full service
                FULL_SERVICE = :full_service

                # Self service
                SELF_SERVICE = :self_service

                # High speed dispense
                HIGH_SPEED_DISPENSE = :high_speed_dispense

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end

            # @see Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails#lodging
            class Lodging < Increase::Internal::Type::BaseModel
              # @!attribute check_in_date
              #   Date the customer checked in.
              #
              #   @return [Date, nil]
              required :check_in_date, Date, nil?: true

              # @!attribute daily_room_rate_amount
              #   Daily rate being charged for the room.
              #
              #   @return [Integer, nil]
              required :daily_room_rate_amount, Integer, nil?: true

              # @!attribute daily_room_rate_currency
              #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the daily room
              #   rate.
              #
              #   @return [String, nil]
              required :daily_room_rate_currency, String, nil?: true

              # @!attribute extra_charges
              #   Additional charges (phone, late check-out, etc.) being billed.
              #
              #   @return [Symbol, Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails::Lodging::ExtraCharges, nil]
              required :extra_charges,
                       enum: -> {
                         Increase::CardPayment::Element::CardSettlement::PurchaseDetails::Lodging::ExtraCharges
                       },
                       nil?: true

              # @!attribute folio_cash_advances_amount
              #   Folio cash advances for the room.
              #
              #   @return [Integer, nil]
              required :folio_cash_advances_amount, Integer, nil?: true

              # @!attribute folio_cash_advances_currency
              #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the folio cash
              #   advances.
              #
              #   @return [String, nil]
              required :folio_cash_advances_currency, String, nil?: true

              # @!attribute food_beverage_charges_amount
              #   Food and beverage charges for the room.
              #
              #   @return [Integer, nil]
              required :food_beverage_charges_amount, Integer, nil?: true

              # @!attribute food_beverage_charges_currency
              #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the food and
              #   beverage charges.
              #
              #   @return [String, nil]
              required :food_beverage_charges_currency, String, nil?: true

              # @!attribute no_show_indicator
              #   Indicator that the cardholder is being billed for a reserved room that was not
              #   actually used.
              #
              #   @return [Symbol, Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails::Lodging::NoShowIndicator, nil]
              required :no_show_indicator,
                       enum: -> {
                         Increase::CardPayment::Element::CardSettlement::PurchaseDetails::Lodging::NoShowIndicator
                       },
                       nil?: true

              # @!attribute prepaid_expenses_amount
              #   Prepaid expenses being charged for the room.
              #
              #   @return [Integer, nil]
              required :prepaid_expenses_amount, Integer, nil?: true

              # @!attribute prepaid_expenses_currency
              #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the prepaid
              #   expenses.
              #
              #   @return [String, nil]
              required :prepaid_expenses_currency, String, nil?: true

              # @!attribute room_nights
              #   Number of nights the room was rented.
              #
              #   @return [Integer, nil]
              required :room_nights, Integer, nil?: true

              # @!attribute total_room_tax_amount
              #   Total room tax being charged.
              #
              #   @return [Integer, nil]
              required :total_room_tax_amount, Integer, nil?: true

              # @!attribute total_room_tax_currency
              #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the total room
              #   tax.
              #
              #   @return [String, nil]
              required :total_room_tax_currency, String, nil?: true

              # @!attribute total_tax_amount
              #   Total tax being charged for the room.
              #
              #   @return [Integer, nil]
              required :total_tax_amount, Integer, nil?: true

              # @!attribute total_tax_currency
              #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the total tax
              #   assessed.
              #
              #   @return [String, nil]
              required :total_tax_currency, String, nil?: true

              # @!method initialize(check_in_date:, daily_room_rate_amount:, daily_room_rate_currency:, extra_charges:, folio_cash_advances_amount:, folio_cash_advances_currency:, food_beverage_charges_amount:, food_beverage_charges_currency:, no_show_indicator:, prepaid_expenses_amount:, prepaid_expenses_currency:, room_nights:, total_room_tax_amount:, total_room_tax_currency:, total_tax_amount:, total_tax_currency:)
              #   Fields specific to lodging.
              #
              #   @param check_in_date [Date, nil] Date the customer checked in.
              #
              #   @param daily_room_rate_amount [Integer, nil] Daily rate being charged for the room.
              #
              #   @param daily_room_rate_currency [String, nil]
              #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the daily room
              #     rate.
              #
              #   @param extra_charges [Symbol, Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails::Lodging::ExtraCharges, nil]
              #     Additional charges (phone, late check-out, etc.) being billed.
              #
              #   @param folio_cash_advances_amount [Integer, nil] Folio cash advances for the room.
              #
              #   @param folio_cash_advances_currency [String, nil]
              #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the folio cash
              #     advances.
              #
              #   @param food_beverage_charges_amount [Integer, nil] Food and beverage charges for the room.
              #
              #   @param food_beverage_charges_currency [String, nil]
              #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the food and
              #     beverage charges.
              #
              #   @param no_show_indicator [Symbol, Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails::Lodging::NoShowIndicator, nil]
              #     Indicator that the cardholder is being billed for a reserved room that was not
              #     actually used.
              #
              #   @param prepaid_expenses_amount [Integer, nil] Prepaid expenses being charged for the room.
              #
              #   @param prepaid_expenses_currency [String, nil]
              #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the prepaid
              #     expenses.
              #
              #   @param room_nights [Integer, nil] Number of nights the room was rented.
              #
              #   @param total_room_tax_amount [Integer, nil] Total room tax being charged.
              #
              #   @param total_room_tax_currency [String, nil]
              #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the total room
              #     tax.
              #
              #   @param total_tax_amount [Integer, nil] Total tax being charged for the room.
              #
              #   @param total_tax_currency [String, nil]
              #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the total tax
              #     assessed.

              # Additional charges (phone, late check-out, etc.) being billed.
              #
              # @see Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails::Lodging#extra_charges
              module ExtraCharges
                extend Increase::Internal::Type::Enum

                # No extra charge
                NO_EXTRA_CHARGE = :no_extra_charge

                # Restaurant
                RESTAURANT = :restaurant

                # Gift shop
                GIFT_SHOP = :gift_shop

                # Mini bar
                MINI_BAR = :mini_bar

                # Telephone
                TELEPHONE = :telephone

                # Other
                OTHER = :other

                # Laundry
                LAUNDRY = :laundry

                # @!method self.values
                #   @return [Array<Symbol>]
              end

              # Indicator that the cardholder is being billed for a reserved room that was not
              # actually used.
              #
              # @see Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails::Lodging#no_show_indicator
              module NoShowIndicator
                extend Increase::Internal::Type::Enum

                # Not applicable
                NOT_APPLICABLE = :not_applicable

                # No show
                NO_SHOW = :no_show

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end

            # The format of the purchase identifier.
            #
            # @see Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails#purchase_identifier_format
            module PurchaseIdentifierFormat
              extend Increase::Internal::Type::Enum

              # Free text
              FREE_TEXT = :free_text

              # Order number
              ORDER_NUMBER = :order_number

              # Rental agreement number
              RENTAL_AGREEMENT_NUMBER = :rental_agreement_number

              # Hotel folio number
              HOTEL_FOLIO_NUMBER = :hotel_folio_number

              # Invoice number
              INVOICE_NUMBER = :invoice_number

              # Visa Recurrent reference identifier
              VISA_RECURRENT_REFERENCE_IDENTIFIER = :visa_recurrent_reference_identifier

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # @see Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails#travel
            class Travel < Increase::Internal::Type::BaseModel
              # @!attribute ancillary
              #   Ancillary purchases in addition to the airfare.
              #
              #   @return [Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails::Travel::Ancillary, nil]
              required :ancillary,
                       -> {
                         Increase::CardPayment::Element::CardSettlement::PurchaseDetails::Travel::Ancillary
                       },
                       nil?: true

              # @!attribute computerized_reservation_system
              #   Indicates the computerized reservation system used to book the ticket.
              #
              #   @return [String, nil]
              required :computerized_reservation_system, String, nil?: true

              # @!attribute credit_reason_indicator
              #   Indicates the reason for a credit to the cardholder.
              #
              #   @return [Symbol, Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails::Travel::CreditReasonIndicator, nil]
              required :credit_reason_indicator,
                       enum: -> {
                         Increase::CardPayment::Element::CardSettlement::PurchaseDetails::Travel::CreditReasonIndicator
                       },
                       nil?: true

              # @!attribute departure_date
              #   Date of departure.
              #
              #   @return [Date, nil]
              required :departure_date, Date, nil?: true

              # @!attribute origination_city_airport_code
              #   Code for the originating city or airport.
              #
              #   @return [String, nil]
              required :origination_city_airport_code, String, nil?: true

              # @!attribute passenger_name
              #   Name of the passenger.
              #
              #   @return [String, nil]
              required :passenger_name, String, nil?: true

              # @!attribute restricted_ticket_indicator
              #   Indicates whether this ticket is non-refundable.
              #
              #   @return [Symbol, Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails::Travel::RestrictedTicketIndicator, nil]
              required :restricted_ticket_indicator,
                       enum: -> {
                         Increase::CardPayment::Element::CardSettlement::PurchaseDetails::Travel::RestrictedTicketIndicator
                       },
                       nil?: true

              # @!attribute ticket_change_indicator
              #   Indicates why a ticket was changed.
              #
              #   @return [Symbol, Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails::Travel::TicketChangeIndicator, nil]
              required :ticket_change_indicator,
                       enum: -> {
                         Increase::CardPayment::Element::CardSettlement::PurchaseDetails::Travel::TicketChangeIndicator
                       },
                       nil?: true

              # @!attribute ticket_number
              #   Ticket number.
              #
              #   @return [String, nil]
              required :ticket_number, String, nil?: true

              # @!attribute travel_agency_code
              #   Code for the travel agency if the ticket was issued by a travel agency.
              #
              #   @return [String, nil]
              required :travel_agency_code, String, nil?: true

              # @!attribute travel_agency_name
              #   Name of the travel agency if the ticket was issued by a travel agency.
              #
              #   @return [String, nil]
              required :travel_agency_name, String, nil?: true

              # @!attribute trip_legs
              #   Fields specific to each leg of the journey.
              #
              #   @return [Array<Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails::Travel::TripLeg>, nil]
              required :trip_legs,
                       -> {
                         Increase::Internal::Type::ArrayOf[Increase::CardPayment::Element::CardSettlement::PurchaseDetails::Travel::TripLeg]
                       },
                       nil?: true

              # @!method initialize(ancillary:, computerized_reservation_system:, credit_reason_indicator:, departure_date:, origination_city_airport_code:, passenger_name:, restricted_ticket_indicator:, ticket_change_indicator:, ticket_number:, travel_agency_code:, travel_agency_name:, trip_legs:)
              #   Fields specific to travel.
              #
              #   @param ancillary [Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails::Travel::Ancillary, nil]
              #     Ancillary purchases in addition to the airfare.
              #
              #   @param computerized_reservation_system [String, nil]
              #     Indicates the computerized reservation system used to book the ticket.
              #
              #   @param credit_reason_indicator [Symbol, Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails::Travel::CreditReasonIndicator, nil]
              #     Indicates the reason for a credit to the cardholder.
              #
              #   @param departure_date [Date, nil] Date of departure.
              #
              #   @param origination_city_airport_code [String, nil] Code for the originating city or airport.
              #
              #   @param passenger_name [String, nil] Name of the passenger.
              #
              #   @param restricted_ticket_indicator [Symbol, Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails::Travel::RestrictedTicketIndicator, nil]
              #     Indicates whether this ticket is non-refundable.
              #
              #   @param ticket_change_indicator [Symbol, Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails::Travel::TicketChangeIndicator, nil]
              #     Indicates why a ticket was changed.
              #
              #   @param ticket_number [String, nil] Ticket number.
              #
              #   @param travel_agency_code [String, nil]
              #     Code for the travel agency if the ticket was issued by a travel agency.
              #
              #   @param travel_agency_name [String, nil]
              #     Name of the travel agency if the ticket was issued by a travel agency.
              #
              #   @param trip_legs [Array<Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails::Travel::TripLeg>, nil]
              #     Fields specific to each leg of the journey.

              # @see Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails::Travel#ancillary
              class Ancillary < Increase::Internal::Type::BaseModel
                # @!attribute connected_ticket_document_number
                #   If this purchase has a connection or relationship to another purchase, such as a
                #   baggage fee for a passenger transport ticket, this field should contain the
                #   ticket document number for the other purchase.
                #
                #   @return [String, nil]
                required :connected_ticket_document_number, String, nil?: true

                # @!attribute credit_reason_indicator
                #   Indicates the reason for a credit to the cardholder.
                #
                #   @return [Symbol, Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails::Travel::Ancillary::CreditReasonIndicator, nil]
                required :credit_reason_indicator,
                         enum: -> {
                           Increase::CardPayment::Element::CardSettlement::PurchaseDetails::Travel::Ancillary::CreditReasonIndicator
                         },
                         nil?: true

                # @!attribute passenger_name_or_description
                #   Name of the passenger or description of the ancillary purchase.
                #
                #   @return [String, nil]
                required :passenger_name_or_description, String, nil?: true

                # @!attribute services
                #   Additional travel charges, such as baggage fees.
                #
                #   @return [Array<Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails::Travel::Ancillary::Service>]
                required :services,
                         -> { Increase::Internal::Type::ArrayOf[Increase::CardPayment::Element::CardSettlement::PurchaseDetails::Travel::Ancillary::Service] }

                # @!attribute ticket_document_number
                #   Ticket document number.
                #
                #   @return [String, nil]
                required :ticket_document_number, String, nil?: true

                # @!method initialize(connected_ticket_document_number:, credit_reason_indicator:, passenger_name_or_description:, services:, ticket_document_number:)
                #   Ancillary purchases in addition to the airfare.
                #
                #   @param connected_ticket_document_number [String, nil]
                #     If this purchase has a connection or relationship to another purchase, such as a
                #     baggage fee for a passenger transport ticket, this field should contain the
                #     ticket document number for the other purchase.
                #
                #   @param credit_reason_indicator [Symbol, Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails::Travel::Ancillary::CreditReasonIndicator, nil]
                #     Indicates the reason for a credit to the cardholder.
                #
                #   @param passenger_name_or_description [String, nil]
                #     Name of the passenger or description of the ancillary purchase.
                #
                #   @param services [Array<Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails::Travel::Ancillary::Service>]
                #     Additional travel charges, such as baggage fees.
                #
                #   @param ticket_document_number [String, nil] Ticket document number.

                # Indicates the reason for a credit to the cardholder.
                #
                # @see Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails::Travel::Ancillary#credit_reason_indicator
                module CreditReasonIndicator
                  extend Increase::Internal::Type::Enum

                  # No credit
                  NO_CREDIT = :no_credit

                  # Passenger transport ancillary purchase cancellation
                  PASSENGER_TRANSPORT_ANCILLARY_PURCHASE_CANCELLATION =
                    :passenger_transport_ancillary_purchase_cancellation

                  # Airline ticket and passenger transport ancillary purchase cancellation
                  AIRLINE_TICKET_AND_PASSENGER_TRANSPORT_ANCILLARY_PURCHASE_CANCELLATION =
                    :airline_ticket_and_passenger_transport_ancillary_purchase_cancellation

                  # Other
                  OTHER = :other

                  # @!method self.values
                  #   @return [Array<Symbol>]
                end

                class Service < Increase::Internal::Type::BaseModel
                  # @!attribute category
                  #   Category of the ancillary service.
                  #
                  #   @return [Symbol, Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails::Travel::Ancillary::Service::Category, nil]
                  required :category,
                           enum: -> {
                             Increase::CardPayment::Element::CardSettlement::PurchaseDetails::Travel::Ancillary::Service::Category
                           },
                           nil?: true

                  # @!attribute sub_category
                  #   Sub-category of the ancillary service, free-form.
                  #
                  #   @return [String, nil]
                  required :sub_category, String, nil?: true

                  # @!method initialize(category:, sub_category:)
                  #   @param category [Symbol, Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails::Travel::Ancillary::Service::Category, nil]
                  #     Category of the ancillary service.
                  #
                  #   @param sub_category [String, nil] Sub-category of the ancillary service, free-form.

                  # Category of the ancillary service.
                  #
                  # @see Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails::Travel::Ancillary::Service#category
                  module Category
                    extend Increase::Internal::Type::Enum

                    # None
                    NONE = :none

                    # Bundled service
                    BUNDLED_SERVICE = :bundled_service

                    # Baggage fee
                    BAGGAGE_FEE = :baggage_fee

                    # Change fee
                    CHANGE_FEE = :change_fee

                    # Cargo
                    CARGO = :cargo

                    # Carbon offset
                    CARBON_OFFSET = :carbon_offset

                    # Frequent flyer
                    FREQUENT_FLYER = :frequent_flyer

                    # Gift card
                    GIFT_CARD = :gift_card

                    # Ground transport
                    GROUND_TRANSPORT = :ground_transport

                    # In-flight entertainment
                    IN_FLIGHT_ENTERTAINMENT = :in_flight_entertainment

                    # Lounge
                    LOUNGE = :lounge

                    # Medical
                    MEDICAL = :medical

                    # Meal beverage
                    MEAL_BEVERAGE = :meal_beverage

                    # Other
                    OTHER = :other

                    # Passenger assist fee
                    PASSENGER_ASSIST_FEE = :passenger_assist_fee

                    # Pets
                    PETS = :pets

                    # Seat fees
                    SEAT_FEES = :seat_fees

                    # Standby
                    STANDBY = :standby

                    # Service fee
                    SERVICE_FEE = :service_fee

                    # Store
                    STORE = :store

                    # Travel service
                    TRAVEL_SERVICE = :travel_service

                    # Unaccompanied travel
                    UNACCOMPANIED_TRAVEL = :unaccompanied_travel

                    # Upgrades
                    UPGRADES = :upgrades

                    # Wi-fi
                    WIFI = :wifi

                    # @!method self.values
                    #   @return [Array<Symbol>]
                  end
                end
              end

              # Indicates the reason for a credit to the cardholder.
              #
              # @see Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails::Travel#credit_reason_indicator
              module CreditReasonIndicator
                extend Increase::Internal::Type::Enum

                # No credit
                NO_CREDIT = :no_credit

                # Passenger transport ancillary purchase cancellation
                PASSENGER_TRANSPORT_ANCILLARY_PURCHASE_CANCELLATION =
                  :passenger_transport_ancillary_purchase_cancellation

                # Airline ticket and passenger transport ancillary purchase cancellation
                AIRLINE_TICKET_AND_PASSENGER_TRANSPORT_ANCILLARY_PURCHASE_CANCELLATION =
                  :airline_ticket_and_passenger_transport_ancillary_purchase_cancellation

                # Airline ticket cancellation
                AIRLINE_TICKET_CANCELLATION = :airline_ticket_cancellation

                # Other
                OTHER = :other

                # Partial refund of airline ticket
                PARTIAL_REFUND_OF_AIRLINE_TICKET = :partial_refund_of_airline_ticket

                # @!method self.values
                #   @return [Array<Symbol>]
              end

              # Indicates whether this ticket is non-refundable.
              #
              # @see Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails::Travel#restricted_ticket_indicator
              module RestrictedTicketIndicator
                extend Increase::Internal::Type::Enum

                # No restrictions
                NO_RESTRICTIONS = :no_restrictions

                # Restricted non-refundable ticket
                RESTRICTED_NON_REFUNDABLE_TICKET = :restricted_non_refundable_ticket

                # @!method self.values
                #   @return [Array<Symbol>]
              end

              # Indicates why a ticket was changed.
              #
              # @see Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails::Travel#ticket_change_indicator
              module TicketChangeIndicator
                extend Increase::Internal::Type::Enum

                # None
                NONE = :none

                # Change to existing ticket
                CHANGE_TO_EXISTING_TICKET = :change_to_existing_ticket

                # New ticket
                NEW_TICKET = :new_ticket

                # @!method self.values
                #   @return [Array<Symbol>]
              end

              class TripLeg < Increase::Internal::Type::BaseModel
                # @!attribute carrier_code
                #   Carrier code (e.g., United Airlines, Jet Blue, etc.).
                #
                #   @return [String, nil]
                required :carrier_code, String, nil?: true

                # @!attribute destination_city_airport_code
                #   Code for the destination city or airport.
                #
                #   @return [String, nil]
                required :destination_city_airport_code, String, nil?: true

                # @!attribute fare_basis_code
                #   Fare basis code.
                #
                #   @return [String, nil]
                required :fare_basis_code, String, nil?: true

                # @!attribute flight_number
                #   Flight number.
                #
                #   @return [String, nil]
                required :flight_number, String, nil?: true

                # @!attribute service_class
                #   Service class (e.g., first class, business class, etc.).
                #
                #   @return [String, nil]
                required :service_class, String, nil?: true

                # @!attribute stop_over_code
                #   Indicates whether a stopover is allowed on this ticket.
                #
                #   @return [Symbol, Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails::Travel::TripLeg::StopOverCode, nil]
                required :stop_over_code,
                         enum: -> {
                           Increase::CardPayment::Element::CardSettlement::PurchaseDetails::Travel::TripLeg::StopOverCode
                         },
                         nil?: true

                # @!method initialize(carrier_code:, destination_city_airport_code:, fare_basis_code:, flight_number:, service_class:, stop_over_code:)
                #   @param carrier_code [String, nil] Carrier code (e.g., United Airlines, Jet Blue, etc.).
                #
                #   @param destination_city_airport_code [String, nil] Code for the destination city or airport.
                #
                #   @param fare_basis_code [String, nil] Fare basis code.
                #
                #   @param flight_number [String, nil] Flight number.
                #
                #   @param service_class [String, nil] Service class (e.g., first class, business class, etc.).
                #
                #   @param stop_over_code [Symbol, Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails::Travel::TripLeg::StopOverCode, nil]
                #     Indicates whether a stopover is allowed on this ticket.

                # Indicates whether a stopover is allowed on this ticket.
                #
                # @see Increase::Models::CardPayment::Element::CardSettlement::PurchaseDetails::Travel::TripLeg#stop_over_code
                module StopOverCode
                  extend Increase::Internal::Type::Enum

                  # None
                  NONE = :none

                  # Stop over allowed
                  STOP_OVER_ALLOWED = :stop_over_allowed

                  # Stop over not allowed
                  STOP_OVER_NOT_ALLOWED = :stop_over_not_allowed

                  # @!method self.values
                  #   @return [Array<Symbol>]
                end
              end
            end
          end

          class SchemeFee < Increase::Internal::Type::BaseModel
            # @!attribute amount
            #   The fee amount given as a string containing a decimal number.
            #
            #   @return [String]
            required :amount, String

            # @!attribute created_at
            #   The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) time at which the fee was
            #   created.
            #
            #   @return [Time]
            required :created_at, Time

            # @!attribute currency
            #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the fee
            #   reimbursement.
            #
            #   @return [Symbol, Increase::Models::CardPayment::Element::CardSettlement::SchemeFee::Currency]
            required :currency, enum: -> { Increase::CardPayment::Element::CardSettlement::SchemeFee::Currency }

            # @!attribute fee_type
            #   The type of fee being assessed.
            #
            #   @return [Symbol, Increase::Models::CardPayment::Element::CardSettlement::SchemeFee::FeeType]
            required :fee_type, enum: -> { Increase::CardPayment::Element::CardSettlement::SchemeFee::FeeType }

            # @!attribute fixed_component
            #   The fixed component of the fee, if applicable, given in major units of the fee
            #   amount.
            #
            #   @return [String, nil]
            required :fixed_component, String, nil?: true

            # @!attribute variable_rate
            #   The variable rate component of the fee, if applicable, given as a decimal (e.g.,
            #   0.015 for 1.5%).
            #
            #   @return [String, nil]
            required :variable_rate, String, nil?: true

            # @!method initialize(amount:, created_at:, currency:, fee_type:, fixed_component:, variable_rate:)
            #   @param amount [String] The fee amount given as a string containing a decimal number.
            #
            #   @param created_at [Time]
            #     The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) time at which the fee was
            #     created.
            #
            #   @param currency [Symbol, Increase::Models::CardPayment::Element::CardSettlement::SchemeFee::Currency]
            #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the fee
            #     reimbursement.
            #
            #   @param fee_type [Symbol, Increase::Models::CardPayment::Element::CardSettlement::SchemeFee::FeeType]
            #     The type of fee being assessed.
            #
            #   @param fixed_component [String, nil]
            #     The fixed component of the fee, if applicable, given in major units of the fee
            #     amount.
            #
            #   @param variable_rate [String, nil]
            #     The variable rate component of the fee, if applicable, given as a decimal (e.g.,
            #     0.015 for 1.5%).

            # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the fee
            # reimbursement.
            #
            # @see Increase::Models::CardPayment::Element::CardSettlement::SchemeFee#currency
            module Currency
              extend Increase::Internal::Type::Enum

              # US Dollar (USD)
              USD = :USD

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # The type of fee being assessed.
            #
            # @see Increase::Models::CardPayment::Element::CardSettlement::SchemeFee#fee_type
            module FeeType
              extend Increase::Internal::Type::Enum

              # International Service Assessment (ISA) single-currency is a fee assessed by the card network for cross-border transactions presented and settled in the same currency.
              VISA_INTERNATIONAL_SERVICE_ASSESSMENT_SINGLE_CURRENCY =
                :visa_international_service_assessment_single_currency

              # International Service Assessment (ISA) cross-currency is a fee assessed by the card network for cross-border transactions presented and settled in different currencies.
              VISA_INTERNATIONAL_SERVICE_ASSESSMENT_CROSS_CURRENCY =
                :visa_international_service_assessment_cross_currency

              # Activity and charges for Visa Settlement System processing for POS (Point-Of-Sale) authorization transactions. Authorization is the process of approving or declining the transaction amount specified. The fee is assessed to the Issuer.
              VISA_AUTHORIZATION_DOMESTIC_POINT_OF_SALE = :visa_authorization_domestic_point_of_sale

              # Activity and charges for Visa Settlement System processing for POS (Point-Of-Sale) International authorization transactions. Authorization is the process of approving or declining the transaction amount specified. The fee is assessed to the Issuer.
              VISA_AUTHORIZATION_INTERNATIONAL_POINT_OF_SALE = :visa_authorization_international_point_of_sale

              # Activity and charges for Visa Settlement System processing for Canada Region POS (Point-of-Sale) authorization transactions. Authorization is the process of approving or declining the transaction amount specified.
              VISA_AUTHORIZATION_CANADA_POINT_OF_SALE = :visa_authorization_canada_point_of_sale

              # Activity only for Visa Settlement System authorization processing of POS (Point-Of-Sale) reversal transactions. Authorization reversal represents a VSS message that undoes the complete or partial actions of a previous authorization request.
              VISA_AUTHORIZATION_REVERSAL_POINT_OF_SALE = :visa_authorization_reversal_point_of_sale

              # Activity only for Visa Settlement System authorization processing of POS (Point-Of-Sale) International reversal transactions. Authorization reversal represents a VSS message that undoes the complete or partial actions of a previous authorization request.
              VISA_AUTHORIZATION_REVERSAL_INTERNATIONAL_POINT_OF_SALE =
                :visa_authorization_reversal_international_point_of_sale

              # A per Address Verification Service (AVS) result fee. Applies to all usable AVS result codes.
              VISA_AUTHORIZATION_ADDRESS_VERIFICATION_SERVICE = :visa_authorization_address_verification_service

              # Advanced Authorization is a fraud detection tool that monitors and risk evaluates 100 percent of US VisaNet authorizations in real-time. Activity related to Purchase (includes Signature Authenticated Visa and PIN Authenticated Visa Debit (PAVD) transactions) and ATM transactions.
              VISA_ADVANCED_AUTHORIZATION = :visa_advanced_authorization

              # Issuer Transactions Visa represents a charge based on total actual monthly processing (Visa transactions only) through a VisaNet Access Point (VAP). Charges are assessed to the processor for each VisaNet Access Point.
              VISA_MESSAGE_TRANSMISSION = :visa_message_transmission

              # Activity, per inquiry, related to the domestic Issuer for Account Number Verification.
              VISA_ACCOUNT_VERIFICATION_DOMESTIC = :visa_account_verification_domestic

              # Activity, per inquiry, related to the international Issuer for Account Number Verification.
              VISA_ACCOUNT_VERIFICATION_INTERNATIONAL = :visa_account_verification_international

              # Activity, per inquiry, related to the US-Canada Issuer for Account Number Verification.
              VISA_ACCOUNT_VERIFICATION_CANADA = :visa_account_verification_canada

              # The Corporate Acceptance Fee is charged to issuers and is based on the monthly sales volume on Commercial and Government Debit, Prepaid, Credit, Charge, or Deferred Debit card transactions.
              VISA_CORPORATE_ACCEPTANCE_FEE = :visa_corporate_acceptance_fee

              # The Consumer Debit Acceptance Fee is charged to issuers and is based on the monthly sales volume of Consumer Debit or Prepaid card transactions. The cashback portion of a Debit and Prepaid card transaction is excluded from the sales volume calculation.
              VISA_CONSUMER_DEBIT_ACCEPTANCE_FEE = :visa_consumer_debit_acceptance_fee

              # The Business Acceptance Fee is charged to issuers and is based on the monthly sales volume on Business Debit, Prepaid, Credit, Charge, or Deferred Debit card transactions. The cashback portion is included in the sales volume calculation with the exception of a Debit and Prepaid card transactions.
              VISA_BUSINESS_DEBIT_ACCEPTANCE_FEE = :visa_business_debit_acceptance_fee

              # The Business Credit Acceptance Fee is charged to issuers and is based on the monthly sales volume on Business Credit card transactions.
              VISA_BUSINESS_CREDIT_ACCEPTANCE_FEE = :visa_business_credit_acceptance_fee

              # The Purchasing Card Acceptance Fee is charged to issuers and is based on the monthly sales volume on Commercial and Government Debit, Prepaid, Credit, Charge, or Deferred Debit card transactions.
              VISA_PURCHASING_ACCEPTANCE_FEE = :visa_purchasing_acceptance_fee

              # Activity and fees for the processing of a sales draft original for a purchase transaction.
              VISA_PURCHASE_DOMESTIC = :visa_purchase_domestic

              # Activity and fees for the processing of an international sales draft original for a purchase transaction.
              VISA_PURCHASE_INTERNATIONAL = :visa_purchase_international

              # Apple Pay Credit Product Token Purchase Original Transactions. This fee is billed by Visa on behalf of Apple Inc. for Apple Pay transactions.
              VISA_CREDIT_PURCHASE_TOKEN = :visa_credit_purchase_token

              # Apple Pay Debit Product Token Purchase Original Transactions. This fee is billed by Visa on behalf of Apple Inc. for Apple Pay transactions.
              VISA_DEBIT_PURCHASE_TOKEN = :visa_debit_purchase_token

              # A per transaction fee assessed for Base II financial draft - Issuer.
              VISA_CLEARING_TRANSMISSION = :visa_clearing_transmission

              # Issuer charge for Non-Financial OCT/AFT Authorization 0100 and Declined Financial OCT/AFT 0200 transactions.
              VISA_DIRECT_AUTHORIZATION = :visa_direct_authorization

              # Data processing charge for Visa Direct OCTs for all business application identifiers (BAIs) other than money transfer-bank initiated (BI). BASE II transactions.
              VISA_DIRECT_TRANSACTION_DOMESTIC = :visa_direct_transaction_domestic

              # Issuer card service fee for Commercial Credit cards.
              VISA_SERVICE_COMMERCIAL_CREDIT = :visa_service_commercial_credit

              # Issuer Advertising Service Fee for Commercial Credit cards.
              VISA_ADVERTISING_SERVICE_COMMERCIAL_CREDIT = :visa_advertising_service_commercial_credit

              # Issuer Community Growth Acceleration Program Fee.
              VISA_COMMUNITY_GROWTH_ACCELERATION_PROGRAM = :visa_community_growth_acceleration_program

              # Issuer Processing Guarantee for Commercial Credit cards.
              VISA_PROCESSING_GUARANTEE_COMMERCIAL_CREDIT = :visa_processing_guarantee_commercial_credit

              # Activity and fees for the processing of an original cash withdrawal at a domestic ATM.
              VISA_ATM_CASH_WITHDRAWAL_DOMESTIC = :visa_atm_cash_withdrawal_domestic

              # Activity and fees for the processing of an original cash withdrawal at an international ATM.
              VISA_ATM_CASH_WITHDRAWAL_INTERNATIONAL = :visa_atm_cash_withdrawal_international

              # Activity and fees for the processing of an original deposit at a domestic ATM.
              VISA_ATM_CASH_DEPOSIT_DOMESTIC = :visa_atm_cash_deposit_domestic

              # Pulse Switch Fee is a fee charged by the Pulse network for processing transactions on its network.
              PULSE_SWITCH_FEE = :pulse_switch_fee

              # Pulse Switch Fee Credit is a credit of the Pulse Switch Fee charged for an authorization that was subsequently reversed in full.
              PULSE_SWITCH_FEE_CREDIT = :pulse_switch_fee_credit

              # Pulse Tokenization Fee is a fee charged by the Pulse network for processing tokenized transactions on its network.
              PULSE_TOKENIZATION_FEE = :pulse_tokenization_fee

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # @see Increase::Models::CardPayment::Element::CardSettlement#surcharge
          class Surcharge < Increase::Internal::Type::BaseModel
            # @!attribute amount
            #   The surcharge amount in the minor unit of the transaction's settlement currency.
            #
            #   @return [Integer]
            required :amount, Integer

            # @!attribute presentment_amount
            #   The surcharge amount in the minor unit of the transaction's presentment
            #   currency.
            #
            #   @return [Integer]
            required :presentment_amount, Integer

            # @!method initialize(amount:, presentment_amount:)
            #   Surcharge amount details, if applicable. The amount is positive if the surcharge
            #   is added to the overall transaction amount (surcharge), and negative if the
            #   surcharge is deducted from the overall transaction amount (discount).
            #
            #   @param amount [Integer] The surcharge amount in the minor unit of the transaction's settlement currency.
            #
            #   @param presentment_amount [Integer]
            #     The surcharge amount in the minor unit of the transaction's presentment
            #     currency.
          end

          # A constant representing the object's type. For this resource it will always be
          # `card_settlement`.
          #
          # @see Increase::Models::CardPayment::Element::CardSettlement#type
          module Type
            extend Increase::Internal::Type::Enum

            CARD_SETTLEMENT = :card_settlement

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # @see Increase::Models::CardPayment::Element#card_validation
        class CardValidation < Increase::Internal::Type::BaseModel
          # @!attribute id
          #   The Card Validation identifier.
          #
          #   @return [String]
          required :id, String

          # @!attribute actioner
          #   Whether this authorization was approved by Increase, the card network through
          #   stand-in processing, or the user through a real-time decision.
          #
          #   @return [Symbol, Increase::Models::CardPayment::Element::CardValidation::Actioner]
          required :actioner, enum: -> { Increase::CardPayment::Element::CardValidation::Actioner }

          # @!attribute additional_amounts
          #   Additional amounts associated with the card authorization, such as ATM surcharge
          #   fees. These are usually a subset of the `amount` field and are used to provide
          #   more detailed information about the transaction.
          #
          #   @return [Increase::Models::CardPayment::Element::CardValidation::AdditionalAmounts]
          required :additional_amounts, -> { Increase::CardPayment::Element::CardValidation::AdditionalAmounts }

          # @!attribute card_payment_id
          #   The ID of the Card Payment this transaction belongs to.
          #
          #   @return [String]
          required :card_payment_id, String

          # @!attribute currency
          #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
          #   transaction's currency.
          #
          #   @return [Symbol, Increase::Models::CardPayment::Element::CardValidation::Currency]
          required :currency, enum: -> { Increase::CardPayment::Element::CardValidation::Currency }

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
          #   @return [Increase::Models::CardPayment::Element::CardValidation::NetworkDetails]
          required :network_details, -> { Increase::CardPayment::Element::CardValidation::NetworkDetails }

          # @!attribute network_identifiers
          #   Network-specific identifiers for a specific request or transaction.
          #
          #   @return [Increase::Models::CardPayment::Element::CardValidation::NetworkIdentifiers]
          required :network_identifiers, -> { Increase::CardPayment::Element::CardValidation::NetworkIdentifiers }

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

          # @!attribute real_time_decision_id
          #   The identifier of the Real-Time Decision sent to approve or decline this
          #   transaction.
          #
          #   @return [String, nil]
          required :real_time_decision_id, String, nil?: true

          # @!attribute scheme_fees
          #   The scheme fees associated with this card validation.
          #
          #   @return [Array<Increase::Models::CardPayment::Element::CardValidation::SchemeFee>]
          required :scheme_fees,
                   -> { Increase::Internal::Type::ArrayOf[Increase::CardPayment::Element::CardValidation::SchemeFee] }

          # @!attribute terminal_id
          #   The terminal identifier (commonly abbreviated as TID) of the terminal the card
          #   is transacting with.
          #
          #   @return [String, nil]
          required :terminal_id, String, nil?: true

          # @!attribute type
          #   A constant representing the object's type. For this resource it will always be
          #   `inbound_card_validation`.
          #
          #   @return [Symbol, Increase::Models::CardPayment::Element::CardValidation::Type]
          required :type, enum: -> { Increase::CardPayment::Element::CardValidation::Type }

          # @!attribute verification
          #   Fields related to verification of cardholder-provided values.
          #
          #   @return [Increase::Models::CardPayment::Element::CardValidation::Verification]
          required :verification, -> { Increase::CardPayment::Element::CardValidation::Verification }

          # @!method initialize(id:, actioner:, additional_amounts:, card_payment_id:, currency:, digital_wallet_token_id:, merchant_acceptor_id:, merchant_category_code:, merchant_city:, merchant_country:, merchant_descriptor:, merchant_postal_code:, merchant_state:, network_details:, network_identifiers:, network_risk_score:, physical_card_id:, real_time_decision_id:, scheme_fees:, terminal_id:, type:, verification:)
          #   An Inbound Card Validation object. This field will be present in the JSON
          #   response if and only if `category` is equal to `card_validation`. Inbound Card
          #   Validations are requests from a merchant to verify that a card number and
          #   optionally its address and/or Card Verification Value are valid.
          #
          #   @param id [String] The Card Validation identifier.
          #
          #   @param actioner [Symbol, Increase::Models::CardPayment::Element::CardValidation::Actioner]
          #     Whether this authorization was approved by Increase, the card network through
          #     stand-in processing, or the user through a real-time decision.
          #
          #   @param additional_amounts [Increase::Models::CardPayment::Element::CardValidation::AdditionalAmounts]
          #     Additional amounts associated with the card authorization, such as ATM surcharge
          #     fees. These are usually a subset of the `amount` field and are used to provide
          #     more detailed information about the transaction.
          #
          #   @param card_payment_id [String] The ID of the Card Payment this transaction belongs to.
          #
          #   @param currency [Symbol, Increase::Models::CardPayment::Element::CardValidation::Currency]
          #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
          #     transaction's currency.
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
          #   @param network_details [Increase::Models::CardPayment::Element::CardValidation::NetworkDetails]
          #     Fields specific to the `network`.
          #
          #   @param network_identifiers [Increase::Models::CardPayment::Element::CardValidation::NetworkIdentifiers]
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
          #   @param real_time_decision_id [String, nil]
          #     The identifier of the Real-Time Decision sent to approve or decline this
          #     transaction.
          #
          #   @param scheme_fees [Array<Increase::Models::CardPayment::Element::CardValidation::SchemeFee>]
          #     The scheme fees associated with this card validation.
          #
          #   @param terminal_id [String, nil]
          #     The terminal identifier (commonly abbreviated as TID) of the terminal the card
          #     is transacting with.
          #
          #   @param type [Symbol, Increase::Models::CardPayment::Element::CardValidation::Type]
          #     A constant representing the object's type. For this resource it will always be
          #     `inbound_card_validation`.
          #
          #   @param verification [Increase::Models::CardPayment::Element::CardValidation::Verification]
          #     Fields related to verification of cardholder-provided values.

          # Whether this authorization was approved by Increase, the card network through
          # stand-in processing, or the user through a real-time decision.
          #
          # @see Increase::Models::CardPayment::Element::CardValidation#actioner
          module Actioner
            extend Increase::Internal::Type::Enum

            # This object was actioned by the user through a real-time decision.
            USER = :user

            # This object was actioned by Increase without user intervention.
            INCREASE = :increase

            # This object was actioned by the network, through stand-in processing.
            NETWORK = :network

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see Increase::Models::CardPayment::Element::CardValidation#additional_amounts
          class AdditionalAmounts < Increase::Internal::Type::BaseModel
            # @!attribute clinic
            #   The part of this transaction amount that was for clinic-related services.
            #
            #   @return [Increase::Models::CardPayment::Element::CardValidation::AdditionalAmounts::Clinic, nil]
            required :clinic,
                     -> { Increase::CardPayment::Element::CardValidation::AdditionalAmounts::Clinic },
                     nil?: true

            # @!attribute dental
            #   The part of this transaction amount that was for dental-related services.
            #
            #   @return [Increase::Models::CardPayment::Element::CardValidation::AdditionalAmounts::Dental, nil]
            required :dental,
                     -> { Increase::CardPayment::Element::CardValidation::AdditionalAmounts::Dental },
                     nil?: true

            # @!attribute original
            #   The original pre-authorized amount.
            #
            #   @return [Increase::Models::CardPayment::Element::CardValidation::AdditionalAmounts::Original, nil]
            required :original,
                     -> { Increase::CardPayment::Element::CardValidation::AdditionalAmounts::Original },
                     nil?: true

            # @!attribute prescription
            #   The part of this transaction amount that was for healthcare prescriptions.
            #
            #   @return [Increase::Models::CardPayment::Element::CardValidation::AdditionalAmounts::Prescription, nil]
            required :prescription,
                     -> { Increase::CardPayment::Element::CardValidation::AdditionalAmounts::Prescription },
                     nil?: true

            # @!attribute surcharge
            #   The surcharge amount charged for this transaction by the merchant.
            #
            #   @return [Increase::Models::CardPayment::Element::CardValidation::AdditionalAmounts::Surcharge, nil]
            required :surcharge,
                     -> { Increase::CardPayment::Element::CardValidation::AdditionalAmounts::Surcharge },
                     nil?: true

            # @!attribute total_cumulative
            #   The total amount of a series of incremental authorizations, optionally provided.
            #
            #   @return [Increase::Models::CardPayment::Element::CardValidation::AdditionalAmounts::TotalCumulative, nil]
            required :total_cumulative,
                     -> {
                       Increase::CardPayment::Element::CardValidation::AdditionalAmounts::TotalCumulative
                     },
                     nil?: true

            # @!attribute total_healthcare
            #   The total amount of healthcare-related additional amounts.
            #
            #   @return [Increase::Models::CardPayment::Element::CardValidation::AdditionalAmounts::TotalHealthcare, nil]
            required :total_healthcare,
                     -> {
                       Increase::CardPayment::Element::CardValidation::AdditionalAmounts::TotalHealthcare
                     },
                     nil?: true

            # @!attribute transit
            #   The part of this transaction amount that was for transit-related services.
            #
            #   @return [Increase::Models::CardPayment::Element::CardValidation::AdditionalAmounts::Transit, nil]
            required :transit,
                     -> { Increase::CardPayment::Element::CardValidation::AdditionalAmounts::Transit },
                     nil?: true

            # @!attribute unknown
            #   An unknown additional amount.
            #
            #   @return [Increase::Models::CardPayment::Element::CardValidation::AdditionalAmounts::Unknown, nil]
            required :unknown,
                     -> { Increase::CardPayment::Element::CardValidation::AdditionalAmounts::Unknown },
                     nil?: true

            # @!attribute vision
            #   The part of this transaction amount that was for vision-related services.
            #
            #   @return [Increase::Models::CardPayment::Element::CardValidation::AdditionalAmounts::Vision, nil]
            required :vision,
                     -> { Increase::CardPayment::Element::CardValidation::AdditionalAmounts::Vision },
                     nil?: true

            # @!method initialize(clinic:, dental:, original:, prescription:, surcharge:, total_cumulative:, total_healthcare:, transit:, unknown:, vision:)
            #   Additional amounts associated with the card authorization, such as ATM surcharge
            #   fees. These are usually a subset of the `amount` field and are used to provide
            #   more detailed information about the transaction.
            #
            #   @param clinic [Increase::Models::CardPayment::Element::CardValidation::AdditionalAmounts::Clinic, nil]
            #     The part of this transaction amount that was for clinic-related services.
            #
            #   @param dental [Increase::Models::CardPayment::Element::CardValidation::AdditionalAmounts::Dental, nil]
            #     The part of this transaction amount that was for dental-related services.
            #
            #   @param original [Increase::Models::CardPayment::Element::CardValidation::AdditionalAmounts::Original, nil]
            #     The original pre-authorized amount.
            #
            #   @param prescription [Increase::Models::CardPayment::Element::CardValidation::AdditionalAmounts::Prescription, nil]
            #     The part of this transaction amount that was for healthcare prescriptions.
            #
            #   @param surcharge [Increase::Models::CardPayment::Element::CardValidation::AdditionalAmounts::Surcharge, nil]
            #     The surcharge amount charged for this transaction by the merchant.
            #
            #   @param total_cumulative [Increase::Models::CardPayment::Element::CardValidation::AdditionalAmounts::TotalCumulative, nil]
            #     The total amount of a series of incremental authorizations, optionally provided.
            #
            #   @param total_healthcare [Increase::Models::CardPayment::Element::CardValidation::AdditionalAmounts::TotalHealthcare, nil]
            #     The total amount of healthcare-related additional amounts.
            #
            #   @param transit [Increase::Models::CardPayment::Element::CardValidation::AdditionalAmounts::Transit, nil]
            #     The part of this transaction amount that was for transit-related services.
            #
            #   @param unknown [Increase::Models::CardPayment::Element::CardValidation::AdditionalAmounts::Unknown, nil]
            #     An unknown additional amount.
            #
            #   @param vision [Increase::Models::CardPayment::Element::CardValidation::AdditionalAmounts::Vision, nil]
            #     The part of this transaction amount that was for vision-related services.

            # @see Increase::Models::CardPayment::Element::CardValidation::AdditionalAmounts#clinic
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

            # @see Increase::Models::CardPayment::Element::CardValidation::AdditionalAmounts#dental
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

            # @see Increase::Models::CardPayment::Element::CardValidation::AdditionalAmounts#original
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

            # @see Increase::Models::CardPayment::Element::CardValidation::AdditionalAmounts#prescription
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

            # @see Increase::Models::CardPayment::Element::CardValidation::AdditionalAmounts#surcharge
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

            # @see Increase::Models::CardPayment::Element::CardValidation::AdditionalAmounts#total_cumulative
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

            # @see Increase::Models::CardPayment::Element::CardValidation::AdditionalAmounts#total_healthcare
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

            # @see Increase::Models::CardPayment::Element::CardValidation::AdditionalAmounts#transit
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

            # @see Increase::Models::CardPayment::Element::CardValidation::AdditionalAmounts#unknown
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

            # @see Increase::Models::CardPayment::Element::CardValidation::AdditionalAmounts#vision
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

          # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the
          # transaction's currency.
          #
          # @see Increase::Models::CardPayment::Element::CardValidation#currency
          module Currency
            extend Increase::Internal::Type::Enum

            # US Dollar (USD)
            USD = :USD

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see Increase::Models::CardPayment::Element::CardValidation#network_details
          class NetworkDetails < Increase::Internal::Type::BaseModel
            # @!attribute category
            #   The payment network used to process this card authorization.
            #
            #   @return [Symbol, Increase::Models::CardPayment::Element::CardValidation::NetworkDetails::Category]
            required :category, enum: -> { Increase::CardPayment::Element::CardValidation::NetworkDetails::Category }

            # @!attribute pulse
            #   Fields specific to the `pulse` network.
            #
            #   @return [Increase::Models::CardPayment::Element::CardValidation::NetworkDetails::Pulse, nil]
            required :pulse,
                     -> {
                       Increase::CardPayment::Element::CardValidation::NetworkDetails::Pulse
                     },
                     nil?: true

            # @!attribute visa
            #   Fields specific to the `visa` network.
            #
            #   @return [Increase::Models::CardPayment::Element::CardValidation::NetworkDetails::Visa, nil]
            required :visa,
                     -> {
                       Increase::CardPayment::Element::CardValidation::NetworkDetails::Visa
                     },
                     nil?: true

            # @!method initialize(category:, pulse:, visa:)
            #   Fields specific to the `network`.
            #
            #   @param category [Symbol, Increase::Models::CardPayment::Element::CardValidation::NetworkDetails::Category]
            #     The payment network used to process this card authorization.
            #
            #   @param pulse [Increase::Models::CardPayment::Element::CardValidation::NetworkDetails::Pulse, nil]
            #     Fields specific to the `pulse` network.
            #
            #   @param visa [Increase::Models::CardPayment::Element::CardValidation::NetworkDetails::Visa, nil]
            #     Fields specific to the `visa` network.

            # The payment network used to process this card authorization.
            #
            # @see Increase::Models::CardPayment::Element::CardValidation::NetworkDetails#category
            module Category
              extend Increase::Internal::Type::Enum

              # Visa
              VISA = :visa

              # Pulse
              PULSE = :pulse

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # @see Increase::Models::CardPayment::Element::CardValidation::NetworkDetails#pulse
            class Pulse < Increase::Internal::Type::BaseModel
              # @!method initialize
              #   Fields specific to the `pulse` network.
            end

            # @see Increase::Models::CardPayment::Element::CardValidation::NetworkDetails#visa
            class Visa < Increase::Internal::Type::BaseModel
              # @!attribute electronic_commerce_indicator
              #   For electronic commerce transactions, this identifies the level of security used
              #   in obtaining the customer's payment credential. For mail or telephone order
              #   transactions, identifies the type of mail or telephone order.
              #
              #   @return [Symbol, Increase::Models::CardPayment::Element::CardValidation::NetworkDetails::Visa::ElectronicCommerceIndicator, nil]
              required :electronic_commerce_indicator,
                       enum: -> {
                         Increase::CardPayment::Element::CardValidation::NetworkDetails::Visa::ElectronicCommerceIndicator
                       },
                       nil?: true

              # @!attribute fleet
              #   Fleet details reported by the merchant with the authorization request. The
              #   quantity and type of fuel are not known until fueling completes and are reported
              #   on the Card Fuel Confirmation and Card Settlement.
              #
              #   @return [Increase::Models::CardPayment::Element::CardValidation::NetworkDetails::Visa::Fleet, nil]
              required :fleet,
                       -> { Increase::CardPayment::Element::CardValidation::NetworkDetails::Visa::Fleet },
                       nil?: true

              # @!attribute point_of_service_entry_mode
              #   The method used to enter the cardholder's primary account number and card
              #   expiration date.
              #
              #   @return [Symbol, Increase::Models::CardPayment::Element::CardValidation::NetworkDetails::Visa::PointOfServiceEntryMode, nil]
              required :point_of_service_entry_mode,
                       enum: -> {
                         Increase::CardPayment::Element::CardValidation::NetworkDetails::Visa::PointOfServiceEntryMode
                       },
                       nil?: true

              # @!attribute stand_in_processing_reason
              #   Only present when `actioner: network`. Describes why a card authorization was
              #   approved or declined by Visa through stand-in processing.
              #
              #   @return [Symbol, Increase::Models::CardPayment::Element::CardValidation::NetworkDetails::Visa::StandInProcessingReason, nil]
              required :stand_in_processing_reason,
                       enum: -> {
                         Increase::CardPayment::Element::CardValidation::NetworkDetails::Visa::StandInProcessingReason
                       },
                       nil?: true

              # @!attribute terminal_entry_capability
              #   The capability of the terminal being used to read the card. Shows whether a
              #   terminal can e.g., accept chip cards or if it only supports magnetic stripe
              #   reads. This reflects the highest capability of the terminal — for example, a
              #   terminal that supports both chip and magnetic stripe will be identified as
              #   chip-capable.
              #
              #   @return [Symbol, Increase::Models::CardPayment::Element::CardValidation::NetworkDetails::Visa::TerminalEntryCapability, nil]
              required :terminal_entry_capability,
                       enum: -> {
                         Increase::CardPayment::Element::CardValidation::NetworkDetails::Visa::TerminalEntryCapability
                       },
                       nil?: true

              # @!method initialize(electronic_commerce_indicator:, fleet:, point_of_service_entry_mode:, stand_in_processing_reason:, terminal_entry_capability:)
              #   Fields specific to the `visa` network.
              #
              #   @param electronic_commerce_indicator [Symbol, Increase::Models::CardPayment::Element::CardValidation::NetworkDetails::Visa::ElectronicCommerceIndicator, nil]
              #     For electronic commerce transactions, this identifies the level of security used
              #     in obtaining the customer's payment credential. For mail or telephone order
              #     transactions, identifies the type of mail or telephone order.
              #
              #   @param fleet [Increase::Models::CardPayment::Element::CardValidation::NetworkDetails::Visa::Fleet, nil]
              #     Fleet details reported by the merchant with the authorization request. The
              #     quantity and type of fuel are not known until fueling completes and are reported
              #     on the Card Fuel Confirmation and Card Settlement.
              #
              #   @param point_of_service_entry_mode [Symbol, Increase::Models::CardPayment::Element::CardValidation::NetworkDetails::Visa::PointOfServiceEntryMode, nil]
              #     The method used to enter the cardholder's primary account number and card
              #     expiration date.
              #
              #   @param stand_in_processing_reason [Symbol, Increase::Models::CardPayment::Element::CardValidation::NetworkDetails::Visa::StandInProcessingReason, nil]
              #     Only present when `actioner: network`. Describes why a card authorization was
              #     approved or declined by Visa through stand-in processing.
              #
              #   @param terminal_entry_capability [Symbol, Increase::Models::CardPayment::Element::CardValidation::NetworkDetails::Visa::TerminalEntryCapability, nil]
              #     The capability of the terminal being used to read the card. Shows whether a
              #     terminal can e.g., accept chip cards or if it only supports magnetic stripe
              #     reads. This reflects the highest capability of the terminal — for example, a
              #     terminal that supports both chip and magnetic stripe will be identified as
              #     chip-capable.

              # For electronic commerce transactions, this identifies the level of security used
              # in obtaining the customer's payment credential. For mail or telephone order
              # transactions, identifies the type of mail or telephone order.
              #
              # @see Increase::Models::CardPayment::Element::CardValidation::NetworkDetails::Visa#electronic_commerce_indicator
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

              # @see Increase::Models::CardPayment::Element::CardValidation::NetworkDetails::Visa#fleet
              class Fleet < Increase::Internal::Type::BaseModel
                # @!attribute driver_or_vehicle_identifier
                #   The driver or vehicle identifier entered at the terminal.
                #
                #   @return [String, nil]
                required :driver_or_vehicle_identifier, String, nil?: true

                # @!attribute odometer_reading
                #   The odometer reading entered at the terminal.
                #
                #   @return [Integer, nil]
                required :odometer_reading, Integer, nil?: true

                # @!method initialize(driver_or_vehicle_identifier:, odometer_reading:)
                #   Fleet details reported by the merchant with the authorization request. The
                #   quantity and type of fuel are not known until fueling completes and are reported
                #   on the Card Fuel Confirmation and Card Settlement.
                #
                #   @param driver_or_vehicle_identifier [String, nil]
                #     The driver or vehicle identifier entered at the terminal.
                #
                #   @param odometer_reading [Integer, nil] The odometer reading entered at the terminal.
              end

              # The method used to enter the cardholder's primary account number and card
              # expiration date.
              #
              # @see Increase::Models::CardPayment::Element::CardValidation::NetworkDetails::Visa#point_of_service_entry_mode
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
              # @see Increase::Models::CardPayment::Element::CardValidation::NetworkDetails::Visa#stand_in_processing_reason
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
              # @see Increase::Models::CardPayment::Element::CardValidation::NetworkDetails::Visa#terminal_entry_capability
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

          # @see Increase::Models::CardPayment::Element::CardValidation#network_identifiers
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

          class SchemeFee < Increase::Internal::Type::BaseModel
            # @!attribute amount
            #   The fee amount given as a string containing a decimal number.
            #
            #   @return [String]
            required :amount, String

            # @!attribute created_at
            #   The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) time at which the fee was
            #   created.
            #
            #   @return [Time]
            required :created_at, Time

            # @!attribute currency
            #   The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the fee
            #   reimbursement.
            #
            #   @return [Symbol, Increase::Models::CardPayment::Element::CardValidation::SchemeFee::Currency]
            required :currency, enum: -> { Increase::CardPayment::Element::CardValidation::SchemeFee::Currency }

            # @!attribute fee_type
            #   The type of fee being assessed.
            #
            #   @return [Symbol, Increase::Models::CardPayment::Element::CardValidation::SchemeFee::FeeType]
            required :fee_type, enum: -> { Increase::CardPayment::Element::CardValidation::SchemeFee::FeeType }

            # @!attribute fixed_component
            #   The fixed component of the fee, if applicable, given in major units of the fee
            #   amount.
            #
            #   @return [String, nil]
            required :fixed_component, String, nil?: true

            # @!attribute variable_rate
            #   The variable rate component of the fee, if applicable, given as a decimal (e.g.,
            #   0.015 for 1.5%).
            #
            #   @return [String, nil]
            required :variable_rate, String, nil?: true

            # @!method initialize(amount:, created_at:, currency:, fee_type:, fixed_component:, variable_rate:)
            #   @param amount [String] The fee amount given as a string containing a decimal number.
            #
            #   @param created_at [Time]
            #     The [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) time at which the fee was
            #     created.
            #
            #   @param currency [Symbol, Increase::Models::CardPayment::Element::CardValidation::SchemeFee::Currency]
            #     The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the fee
            #     reimbursement.
            #
            #   @param fee_type [Symbol, Increase::Models::CardPayment::Element::CardValidation::SchemeFee::FeeType]
            #     The type of fee being assessed.
            #
            #   @param fixed_component [String, nil]
            #     The fixed component of the fee, if applicable, given in major units of the fee
            #     amount.
            #
            #   @param variable_rate [String, nil]
            #     The variable rate component of the fee, if applicable, given as a decimal (e.g.,
            #     0.015 for 1.5%).

            # The [ISO 4217](https://en.wikipedia.org/wiki/ISO_4217) code for the fee
            # reimbursement.
            #
            # @see Increase::Models::CardPayment::Element::CardValidation::SchemeFee#currency
            module Currency
              extend Increase::Internal::Type::Enum

              # US Dollar (USD)
              USD = :USD

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # The type of fee being assessed.
            #
            # @see Increase::Models::CardPayment::Element::CardValidation::SchemeFee#fee_type
            module FeeType
              extend Increase::Internal::Type::Enum

              # International Service Assessment (ISA) single-currency is a fee assessed by the card network for cross-border transactions presented and settled in the same currency.
              VISA_INTERNATIONAL_SERVICE_ASSESSMENT_SINGLE_CURRENCY =
                :visa_international_service_assessment_single_currency

              # International Service Assessment (ISA) cross-currency is a fee assessed by the card network for cross-border transactions presented and settled in different currencies.
              VISA_INTERNATIONAL_SERVICE_ASSESSMENT_CROSS_CURRENCY =
                :visa_international_service_assessment_cross_currency

              # Activity and charges for Visa Settlement System processing for POS (Point-Of-Sale) authorization transactions. Authorization is the process of approving or declining the transaction amount specified. The fee is assessed to the Issuer.
              VISA_AUTHORIZATION_DOMESTIC_POINT_OF_SALE = :visa_authorization_domestic_point_of_sale

              # Activity and charges for Visa Settlement System processing for POS (Point-Of-Sale) International authorization transactions. Authorization is the process of approving or declining the transaction amount specified. The fee is assessed to the Issuer.
              VISA_AUTHORIZATION_INTERNATIONAL_POINT_OF_SALE = :visa_authorization_international_point_of_sale

              # Activity and charges for Visa Settlement System processing for Canada Region POS (Point-of-Sale) authorization transactions. Authorization is the process of approving or declining the transaction amount specified.
              VISA_AUTHORIZATION_CANADA_POINT_OF_SALE = :visa_authorization_canada_point_of_sale

              # Activity only for Visa Settlement System authorization processing of POS (Point-Of-Sale) reversal transactions. Authorization reversal represents a VSS message that undoes the complete or partial actions of a previous authorization request.
              VISA_AUTHORIZATION_REVERSAL_POINT_OF_SALE = :visa_authorization_reversal_point_of_sale

              # Activity only for Visa Settlement System authorization processing of POS (Point-Of-Sale) International reversal transactions. Authorization reversal represents a VSS message that undoes the complete or partial actions of a previous authorization request.
              VISA_AUTHORIZATION_REVERSAL_INTERNATIONAL_POINT_OF_SALE =
                :visa_authorization_reversal_international_point_of_sale

              # A per Address Verification Service (AVS) result fee. Applies to all usable AVS result codes.
              VISA_AUTHORIZATION_ADDRESS_VERIFICATION_SERVICE = :visa_authorization_address_verification_service

              # Advanced Authorization is a fraud detection tool that monitors and risk evaluates 100 percent of US VisaNet authorizations in real-time. Activity related to Purchase (includes Signature Authenticated Visa and PIN Authenticated Visa Debit (PAVD) transactions) and ATM transactions.
              VISA_ADVANCED_AUTHORIZATION = :visa_advanced_authorization

              # Issuer Transactions Visa represents a charge based on total actual monthly processing (Visa transactions only) through a VisaNet Access Point (VAP). Charges are assessed to the processor for each VisaNet Access Point.
              VISA_MESSAGE_TRANSMISSION = :visa_message_transmission

              # Activity, per inquiry, related to the domestic Issuer for Account Number Verification.
              VISA_ACCOUNT_VERIFICATION_DOMESTIC = :visa_account_verification_domestic

              # Activity, per inquiry, related to the international Issuer for Account Number Verification.
              VISA_ACCOUNT_VERIFICATION_INTERNATIONAL = :visa_account_verification_international

              # Activity, per inquiry, related to the US-Canada Issuer for Account Number Verification.
              VISA_ACCOUNT_VERIFICATION_CANADA = :visa_account_verification_canada

              # The Corporate Acceptance Fee is charged to issuers and is based on the monthly sales volume on Commercial and Government Debit, Prepaid, Credit, Charge, or Deferred Debit card transactions.
              VISA_CORPORATE_ACCEPTANCE_FEE = :visa_corporate_acceptance_fee

              # The Consumer Debit Acceptance Fee is charged to issuers and is based on the monthly sales volume of Consumer Debit or Prepaid card transactions. The cashback portion of a Debit and Prepaid card transaction is excluded from the sales volume calculation.
              VISA_CONSUMER_DEBIT_ACCEPTANCE_FEE = :visa_consumer_debit_acceptance_fee

              # The Business Acceptance Fee is charged to issuers and is based on the monthly sales volume on Business Debit, Prepaid, Credit, Charge, or Deferred Debit card transactions. The cashback portion is included in the sales volume calculation with the exception of a Debit and Prepaid card transactions.
              VISA_BUSINESS_DEBIT_ACCEPTANCE_FEE = :visa_business_debit_acceptance_fee

              # The Business Credit Acceptance Fee is charged to issuers and is based on the monthly sales volume on Business Credit card transactions.
              VISA_BUSINESS_CREDIT_ACCEPTANCE_FEE = :visa_business_credit_acceptance_fee

              # The Purchasing Card Acceptance Fee is charged to issuers and is based on the monthly sales volume on Commercial and Government Debit, Prepaid, Credit, Charge, or Deferred Debit card transactions.
              VISA_PURCHASING_ACCEPTANCE_FEE = :visa_purchasing_acceptance_fee

              # Activity and fees for the processing of a sales draft original for a purchase transaction.
              VISA_PURCHASE_DOMESTIC = :visa_purchase_domestic

              # Activity and fees for the processing of an international sales draft original for a purchase transaction.
              VISA_PURCHASE_INTERNATIONAL = :visa_purchase_international

              # Apple Pay Credit Product Token Purchase Original Transactions. This fee is billed by Visa on behalf of Apple Inc. for Apple Pay transactions.
              VISA_CREDIT_PURCHASE_TOKEN = :visa_credit_purchase_token

              # Apple Pay Debit Product Token Purchase Original Transactions. This fee is billed by Visa on behalf of Apple Inc. for Apple Pay transactions.
              VISA_DEBIT_PURCHASE_TOKEN = :visa_debit_purchase_token

              # A per transaction fee assessed for Base II financial draft - Issuer.
              VISA_CLEARING_TRANSMISSION = :visa_clearing_transmission

              # Issuer charge for Non-Financial OCT/AFT Authorization 0100 and Declined Financial OCT/AFT 0200 transactions.
              VISA_DIRECT_AUTHORIZATION = :visa_direct_authorization

              # Data processing charge for Visa Direct OCTs for all business application identifiers (BAIs) other than money transfer-bank initiated (BI). BASE II transactions.
              VISA_DIRECT_TRANSACTION_DOMESTIC = :visa_direct_transaction_domestic

              # Issuer card service fee for Commercial Credit cards.
              VISA_SERVICE_COMMERCIAL_CREDIT = :visa_service_commercial_credit

              # Issuer Advertising Service Fee for Commercial Credit cards.
              VISA_ADVERTISING_SERVICE_COMMERCIAL_CREDIT = :visa_advertising_service_commercial_credit

              # Issuer Community Growth Acceleration Program Fee.
              VISA_COMMUNITY_GROWTH_ACCELERATION_PROGRAM = :visa_community_growth_acceleration_program

              # Issuer Processing Guarantee for Commercial Credit cards.
              VISA_PROCESSING_GUARANTEE_COMMERCIAL_CREDIT = :visa_processing_guarantee_commercial_credit

              # Activity and fees for the processing of an original cash withdrawal at a domestic ATM.
              VISA_ATM_CASH_WITHDRAWAL_DOMESTIC = :visa_atm_cash_withdrawal_domestic

              # Activity and fees for the processing of an original cash withdrawal at an international ATM.
              VISA_ATM_CASH_WITHDRAWAL_INTERNATIONAL = :visa_atm_cash_withdrawal_international

              # Activity and fees for the processing of an original deposit at a domestic ATM.
              VISA_ATM_CASH_DEPOSIT_DOMESTIC = :visa_atm_cash_deposit_domestic

              # Pulse Switch Fee is a fee charged by the Pulse network for processing transactions on its network.
              PULSE_SWITCH_FEE = :pulse_switch_fee

              # Pulse Switch Fee Credit is a credit of the Pulse Switch Fee charged for an authorization that was subsequently reversed in full.
              PULSE_SWITCH_FEE_CREDIT = :pulse_switch_fee_credit

              # Pulse Tokenization Fee is a fee charged by the Pulse network for processing tokenized transactions on its network.
              PULSE_TOKENIZATION_FEE = :pulse_tokenization_fee

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # A constant representing the object's type. For this resource it will always be
          # `inbound_card_validation`.
          #
          # @see Increase::Models::CardPayment::Element::CardValidation#type
          module Type
            extend Increase::Internal::Type::Enum

            INBOUND_CARD_VALIDATION = :inbound_card_validation

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see Increase::Models::CardPayment::Element::CardValidation#verification
          class Verification < Increase::Internal::Type::BaseModel
            # @!attribute card_verification_code
            #   Fields related to verification of the Card Verification Code, a 3-digit code on
            #   the back of the card.
            #
            #   @return [Increase::Models::CardPayment::Element::CardValidation::Verification::CardVerificationCode]
            required :card_verification_code,
                     -> { Increase::CardPayment::Element::CardValidation::Verification::CardVerificationCode }

            # @!attribute cardholder_address
            #   Cardholder address provided in the authorization request and the address on file
            #   we verified it against.
            #
            #   @return [Increase::Models::CardPayment::Element::CardValidation::Verification::CardholderAddress]
            required :cardholder_address,
                     -> { Increase::CardPayment::Element::CardValidation::Verification::CardholderAddress }

            # @!attribute cardholder_name
            #   Cardholder name provided in the authorization request.
            #
            #   @return [Increase::Models::CardPayment::Element::CardValidation::Verification::CardholderName, nil]
            required :cardholder_name,
                     -> { Increase::CardPayment::Element::CardValidation::Verification::CardholderName },
                     nil?: true

            # @!method initialize(card_verification_code:, cardholder_address:, cardholder_name:)
            #   Fields related to verification of cardholder-provided values.
            #
            #   @param card_verification_code [Increase::Models::CardPayment::Element::CardValidation::Verification::CardVerificationCode]
            #     Fields related to verification of the Card Verification Code, a 3-digit code on
            #     the back of the card.
            #
            #   @param cardholder_address [Increase::Models::CardPayment::Element::CardValidation::Verification::CardholderAddress]
            #     Cardholder address provided in the authorization request and the address on file
            #     we verified it against.
            #
            #   @param cardholder_name [Increase::Models::CardPayment::Element::CardValidation::Verification::CardholderName, nil]
            #     Cardholder name provided in the authorization request.

            # @see Increase::Models::CardPayment::Element::CardValidation::Verification#card_verification_code
            class CardVerificationCode < Increase::Internal::Type::BaseModel
              # @!attribute result
              #   The result of verifying the Card Verification Code.
              #
              #   @return [Symbol, Increase::Models::CardPayment::Element::CardValidation::Verification::CardVerificationCode::Result]
              required :result,
                       enum: -> { Increase::CardPayment::Element::CardValidation::Verification::CardVerificationCode::Result }

              # @!method initialize(result:)
              #   Fields related to verification of the Card Verification Code, a 3-digit code on
              #   the back of the card.
              #
              #   @param result [Symbol, Increase::Models::CardPayment::Element::CardValidation::Verification::CardVerificationCode::Result]
              #     The result of verifying the Card Verification Code.

              # The result of verifying the Card Verification Code.
              #
              # @see Increase::Models::CardPayment::Element::CardValidation::Verification::CardVerificationCode#result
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

            # @see Increase::Models::CardPayment::Element::CardValidation::Verification#cardholder_address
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
              #   @return [Symbol, Increase::Models::CardPayment::Element::CardValidation::Verification::CardholderAddress::Result]
              required :result,
                       enum: -> { Increase::CardPayment::Element::CardValidation::Verification::CardholderAddress::Result }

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
              #   @param result [Symbol, Increase::Models::CardPayment::Element::CardValidation::Verification::CardholderAddress::Result]
              #     The address verification result returned to the card network.

              # The address verification result returned to the card network.
              #
              # @see Increase::Models::CardPayment::Element::CardValidation::Verification::CardholderAddress#result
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

            # @see Increase::Models::CardPayment::Element::CardValidation::Verification#cardholder_name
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

        # @see Increase::Models::CardPayment::Element#other
        class Other < Increase::Internal::Type::BaseModel
          # @!method initialize
          #   If the category of this Transaction source is equal to `other`, this field will
          #   contain an empty object, otherwise it will contain null.
        end
      end

      # @see Increase::Models::CardPayment#state
      class State < Increase::Internal::Type::BaseModel
        # @!attribute authorized_amount
        #   The total authorized amount in the minor unit of the transaction's currency. For
        #   dollars, for example, this is cents.
        #
        #   @return [Integer]
        required :authorized_amount, Integer

        # @!attribute fuel_confirmed_amount
        #   The total amount from fuel confirmations in the minor unit of the transaction's
        #   currency. For dollars, for example, this is cents.
        #
        #   @return [Integer]
        required :fuel_confirmed_amount, Integer

        # @!attribute incremented_amount
        #   The total incrementally updated authorized amount in the minor unit of the
        #   transaction's currency. For dollars, for example, this is cents.
        #
        #   @return [Integer]
        required :incremented_amount, Integer

        # @!attribute refund_authorized_amount
        #   The total refund authorized amount in the minor unit of the transaction's
        #   currency. For dollars, for example, this is cents.
        #
        #   @return [Integer]
        required :refund_authorized_amount, Integer

        # @!attribute refunded_amount
        #   The total refunded amount in the minor unit of the transaction's currency. For
        #   dollars, for example, this is cents.
        #
        #   @return [Integer]
        required :refunded_amount, Integer

        # @!attribute reversed_amount
        #   The total reversed amount in the minor unit of the transaction's currency. For
        #   dollars, for example, this is cents.
        #
        #   @return [Integer]
        required :reversed_amount, Integer

        # @!attribute settled_amount
        #   The total settled amount in the minor unit of the transaction's currency. For
        #   dollars, for example, this is cents.
        #
        #   @return [Integer]
        required :settled_amount, Integer

        # @!method initialize(authorized_amount:, fuel_confirmed_amount:, incremented_amount:, refund_authorized_amount:, refunded_amount:, reversed_amount:, settled_amount:)
        #   The summarized state of this card payment.
        #
        #   @param authorized_amount [Integer]
        #     The total authorized amount in the minor unit of the transaction's currency. For
        #     dollars, for example, this is cents.
        #
        #   @param fuel_confirmed_amount [Integer]
        #     The total amount from fuel confirmations in the minor unit of the transaction's
        #     currency. For dollars, for example, this is cents.
        #
        #   @param incremented_amount [Integer]
        #     The total incrementally updated authorized amount in the minor unit of the
        #     transaction's currency. For dollars, for example, this is cents.
        #
        #   @param refund_authorized_amount [Integer]
        #     The total refund authorized amount in the minor unit of the transaction's
        #     currency. For dollars, for example, this is cents.
        #
        #   @param refunded_amount [Integer]
        #     The total refunded amount in the minor unit of the transaction's currency. For
        #     dollars, for example, this is cents.
        #
        #   @param reversed_amount [Integer]
        #     The total reversed amount in the minor unit of the transaction's currency. For
        #     dollars, for example, this is cents.
        #
        #   @param settled_amount [Integer]
        #     The total settled amount in the minor unit of the transaction's currency. For
        #     dollars, for example, this is cents.
      end

      # A constant representing the object's type. For this resource it will always be
      # `card_payment`.
      #
      # @see Increase::Models::CardPayment#type
      module Type
        extend Increase::Internal::Type::Enum

        CARD_PAYMENT = :card_payment

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
