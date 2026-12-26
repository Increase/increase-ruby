# frozen_string_literal: true

module Increase
  module Resources
    class Cards
      # Create a Card
      #
      # @overload create(account_id:, authorization_controls: nil, billing_address: nil, card_program: nil, cardholder_name: nil, description: nil, digital_wallet: nil, entity_id: nil, replacement_for: nil, request_options: {})
      #
      # @param account_id [String] The Account the card should belong to.
      #
      # @param authorization_controls [Increase::Models::CardCreateParams::AuthorizationControls]
      #   Controls that restrict how this card can be used.
      #
      # @param billing_address [Increase::Models::CardCreateParams::BillingAddress]
      #   The card's billing address. This is used in card authorizations to
      #   [validate the address provided by the acquirer](/documentation/address-verification-system-codes-and-overrides).
      #   If not provided, the address associated with the account's entity will be used.
      #
      # @param card_program [Increase::Models::CardCreateParams::CardProgram]
      #   Details about the specific type of card program being created.
      #
      # @param cardholder_name [Increase::Models::CardCreateParams::CardholderName]
      #   The name of the cardholder. Used to respond to Account Name Inquiry requests
      #   from acquirers in Card Validations.
      #
      # @param description [String] The description you choose to give the card.
      #
      # @param digital_wallet [Increase::Models::CardCreateParams::DigitalWallet]
      #   The contact information used in the two-factor steps for digital wallet card
      #   creation. To add the card to a digital wallet, you may supply an email or phone
      #   number with this request. Otherwise, subscribe and then action a Real Time
      #   Decision with the category `digital_wallet_token_requested` or
      #   `digital_wallet_authentication_requested`.
      #
      # @param entity_id [String]
      #   The Entity the card belongs to. You only need to supply this in rare situations
      #   when the card is not for the Account holder.
      #
      # @param replacement_for [Increase::Models::CardCreateParams::ReplacementFor]
      #   Details about the Card this Card replaces. Supply this when issuing a new Card
      #   to take over from an existing one. The replaced Card is not canceled.
      #
      # @param request_options [Increase::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Increase::Models::Card]
      #
      # @see Increase::Models::CardCreateParams
      def create(params)
        parsed, options = Increase::CardCreateParams.dump_request(params)
        @client.request(method: :post, path: "cards", body: parsed, model: Increase::Card, options: options)
      end

      # Retrieve a Card
      #
      # @overload retrieve(card_id, request_options: {})
      #
      # @param card_id [String] The identifier of the Card.
      #
      # @param request_options [Increase::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Increase::Models::Card]
      #
      # @see Increase::Models::CardRetrieveParams
      def retrieve(card_id, params = {})
        @client.request(
          method: :get,
          path: ["cards/%1$s", card_id],
          model: Increase::Card,
          options: params[:request_options]
        )
      end

      # Update a Card
      #
      # @overload update(card_id, authorization_controls: nil, billing_address: nil, description: nil, digital_wallet: nil, entity_id: nil, status: nil, request_options: {})
      #
      # @param card_id [String] The card identifier.
      #
      # @param authorization_controls [Increase::Models::CardUpdateParams::AuthorizationControls]
      #   Controls that restrict how this card can be used.
      #
      # @param billing_address [Increase::Models::CardUpdateParams::BillingAddress]
      #   The card's billing address. This is used in card authorizations to
      #   [validate the address provided by the acquirer](/documentation/address-verification-system-codes-and-overrides).
      #   If not provided, the address associated with the account's entity will be used.
      #
      # @param description [String] The description you choose to give the card.
      #
      # @param digital_wallet [Increase::Models::CardUpdateParams::DigitalWallet]
      #   The contact information used in the two-factor steps for digital wallet card
      #   creation. At least one field must be present to complete the digital wallet
      #   steps.
      #
      # @param entity_id [String]
      #   The Entity the card belongs to. You only need to supply this in rare situations
      #   when the card is not for the Account holder.
      #
      # @param status [Symbol, Increase::Models::CardUpdateParams::Status] The status to update the Card with.
      #
      # @param request_options [Increase::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Increase::Models::Card]
      #
      # @see Increase::Models::CardUpdateParams
      def update(card_id, params = {})
        parsed, options = Increase::CardUpdateParams.dump_request(params)
        @client.request(
          method: :patch,
          path: ["cards/%1$s", card_id],
          body: parsed,
          model: Increase::Card,
          options: options
        )
      end

      # List Cards
      #
      # @overload list(account_id: nil, created_at: nil, cursor: nil, idempotency_key: nil, limit: nil, status: nil, request_options: {})
      #
      # @param account_id [String] Filter Cards to ones belonging to the specified Account.
      #
      # @param created_at [Increase::Models::CardListParams::CreatedAt]
      #
      # @param cursor [String] Return the page of entries after this one.
      #
      # @param idempotency_key [String]
      #   Filter records to the one with the specified `idempotency_key` you chose for
      #   that object. This value is unique across Increase and is used to ensure that a
      #   request is only processed once. Learn more about
      #   [idempotency](https://increase.com/documentation/idempotency-keys).
      #
      # @param limit [Integer]
      #   Limit the size of the list that is returned. The default (and maximum) is 100
      #   objects.
      #
      #   Defaults to `100`.
      #
      # @param status [Increase::Models::CardListParams::Status]
      #
      # @param request_options [Increase::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Increase::Internal::Page<Increase::Models::Card>]
      #
      # @see Increase::Models::CardListParams
      def list(params = {})
        parsed, options = Increase::CardListParams.dump_request(params)
        query = Increase::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: "cards",
          query: query,
          page: Increase::Internal::Page,
          model: Increase::Card,
          options: options
        )
      end

      # Create an iframe URL for a Card to display the card details. More details about
      # styling and usage can be found in the
      # [documentation](/documentation/embedded-card-component).
      #
      # @overload create_details_iframe(card_id, physical_card_id: nil, request_options: {})
      #
      # @param card_id [String] The identifier of the Card to create an iframe for.
      #
      # @param physical_card_id [String]
      #   The identifier of the Physical Card to create an iframe for. This will inform
      #   the appearance of the card rendered in the iframe.
      #
      # @param request_options [Increase::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Increase::Models::CardIframeURL]
      #
      # @see Increase::Models::CardCreateDetailsIframeParams
      def create_details_iframe(card_id, params = {})
        parsed, options = Increase::CardCreateDetailsIframeParams.dump_request(params)
        @client.request(
          method: :post,
          path: ["cards/%1$s/create_details_iframe", card_id],
          body: parsed,
          model: Increase::CardIframeURL,
          options: options
        )
      end

      # Create a short-lived token that authorizes
      # [Card Elements](/documentation/card-elements) to render the details of a Card in
      # your frontend. Mint the token on your server and pass it to the browser; the
      # token is valid for one hour and is scoped to a single Card.
      #
      # @overload create_details_token(card_id, request_options: {})
      #
      # @param card_id [String] The identifier of the Card to mint a details token for.
      #
      # @param request_options [Increase::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Increase::Models::CardDetailsToken]
      #
      # @see Increase::Models::CardCreateDetailsTokenParams
      def create_details_token(card_id, params = {})
        @client.request(
          method: :post,
          path: ["cards/%1$s/create_details_token", card_id],
          model: Increase::CardDetailsToken,
          options: params[:request_options]
        )
      end

      # Sensitive details for a Card include the primary account number, expiration,
      # card verification code, and PIN.
      #
      # @overload details(card_id, request_options: {})
      #
      # @param card_id [String] The identifier of the Card to retrieve details for.
      #
      # @param request_options [Increase::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Increase::Models::CardDetails]
      #
      # @see Increase::Models::CardDetailsParams
      def details(card_id, params = {})
        @client.request(
          method: :get,
          path: ["cards/%1$s/details", card_id],
          model: Increase::CardDetails,
          options: params[:request_options]
        )
      end

      # Renew a Card in place. The Card keeps its identifier, card number, PIN, and
      # Physical Cards, and receives a new expiration date in the current month four
      # years from now along with a new verification code, which the Card's details will
      # return afterwards. Physical Cards that have already shipped keep working until
      # they are canceled.
      #
      # @overload renew(card_id, request_options: {})
      #
      # @param card_id [String] The identifier of the Card to renew.
      #
      # @param request_options [Increase::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Increase::Models::Card]
      #
      # @see Increase::Models::CardRenewParams
      def renew(card_id, params = {})
        @client.request(
          method: :post,
          path: ["cards/%1$s/renew", card_id],
          model: Increase::Card,
          options: params[:request_options]
        )
      end

      # Set a Card's PIN from a PIN that was encrypted in your end user's browser, so
      # that the plaintext PIN never passes through your systems. Use the
      # [Card PIN encryption library](/documentation/card-pin-encryption) to produce the
      # `encrypted_pin`, passing it the identifier of this Card. Each `encrypted_pin`
      # can only be submitted once, can only be used with the Card it was encrypted for,
      # and expires 15 minutes after it is created. This returns the Card rather than
      # its details, so that the PIN is not sent back to you.
      #
      # @overload update_encrypted_pin(card_id, encrypted_pin:, request_options: {})
      #
      # @param card_id [String] The identifier of the Card to update the PIN for.
      #
      # @param encrypted_pin [String]
      #   The PIN, encrypted in your end user's browser with the Card PIN encryption
      #   library for this Card. Treat this as an opaque string.
      #
      # @param request_options [Increase::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Increase::Models::Card]
      #
      # @see Increase::Models::CardUpdateEncryptedPinParams
      def update_encrypted_pin(card_id, params)
        parsed, options = Increase::CardUpdateEncryptedPinParams.dump_request(params)
        @client.request(
          method: :post,
          path: ["cards/%1$s/update_encrypted_pin", card_id],
          body: parsed,
          model: Increase::Card,
          options: options
        )
      end

      # This endpoint is deprecated. Use
      # [Update a Card's PIN from an encrypted PIN](/documentation/api/cards#update-a-card-s-pin-from-an-encrypted-pin)
      # instead, which accepts a PIN encrypted in your end user's browser with the
      # [Card PIN encryption library](/documentation/card-pin-encryption), so the
      # plaintext PIN never passes through your systems.
      #
      # @overload update_pin(card_id, pin:, request_options: {})
      #
      # @param card_id [String] The identifier of the Card to update the PIN for.
      #
      # @param pin [String] The 4-digit PIN for the card, for use with ATMs.
      #
      # @param request_options [Increase::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Increase::Models::CardDetails]
      #
      # @see Increase::Models::CardUpdatePinParams
      def update_pin(card_id, params)
        parsed, options = Increase::CardUpdatePinParams.dump_request(params)
        @client.request(
          method: :post,
          path: ["cards/%1$s/update_pin", card_id],
          body: parsed,
          model: Increase::CardDetails,
          options: options
        )
      end

      # @api private
      #
      # @param client [Increase::Client]
      def initialize(client:)
        @client = client
      end
    end
  end
end
