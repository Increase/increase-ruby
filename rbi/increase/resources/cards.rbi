# typed: strong

module Increase
  module Resources
    class Cards
      # Create a Card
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
        ).returns(Increase::Card)
      end
      def create(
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

      # Retrieve a Card
      sig do
        params(
          card_id: String,
          request_options: Increase::RequestOptions::OrHash
        ).returns(Increase::Card)
      end
      def retrieve(
        # The identifier of the Card.
        card_id,
        request_options: {}
      )
      end

      # Update a Card
      sig do
        params(
          card_id: String,
          authorization_controls:
            Increase::CardUpdateParams::AuthorizationControls::OrHash,
          billing_address: Increase::CardUpdateParams::BillingAddress::OrHash,
          description: String,
          digital_wallet: Increase::CardUpdateParams::DigitalWallet::OrHash,
          entity_id: String,
          status: Increase::CardUpdateParams::Status::OrSymbol,
          request_options: Increase::RequestOptions::OrHash
        ).returns(Increase::Card)
      end
      def update(
        # The card identifier.
        card_id,
        # Controls that restrict how this card can be used.
        authorization_controls: nil,
        # The card's billing address. This is used in card authorizations to
        # [validate the address provided by the acquirer](/documentation/address-verification-system-codes-and-overrides).
        # If not provided, the address associated with the account's entity will be used.
        billing_address: nil,
        # The description you choose to give the card.
        description: nil,
        # The contact information used in the two-factor steps for digital wallet card
        # creation. At least one field must be present to complete the digital wallet
        # steps.
        digital_wallet: nil,
        # The Entity the card belongs to. You only need to supply this in rare situations
        # when the card is not for the Account holder.
        entity_id: nil,
        # The status to update the Card with.
        status: nil,
        request_options: {}
      )
      end

      # List Cards
      sig do
        params(
          account_id: String,
          created_at: Increase::CardListParams::CreatedAt::OrHash,
          cursor: String,
          idempotency_key: String,
          limit: Integer,
          status: Increase::CardListParams::Status::OrHash,
          request_options: Increase::RequestOptions::OrHash
        ).returns(Increase::Internal::Page[Increase::Card])
      end
      def list(
        # Filter Cards to ones belonging to the specified Account.
        account_id: nil,
        created_at: nil,
        # Return the page of entries after this one.
        cursor: nil,
        # Filter records to the one with the specified `idempotency_key` you chose for
        # that object. This value is unique across Increase and is used to ensure that a
        # request is only processed once. Learn more about
        # [idempotency](https://increase.com/documentation/idempotency-keys).
        idempotency_key: nil,
        # Limit the size of the list that is returned. The default (and maximum) is 100
        # objects.
        #
        # Defaults to `100`.
        limit: nil,
        status: nil,
        request_options: {}
      )
      end

      # Create an iframe URL for a Card to display the card details. More details about
      # styling and usage can be found in the
      # [documentation](/documentation/embedded-card-component).
      sig do
        params(
          card_id: String,
          physical_card_id: String,
          request_options: Increase::RequestOptions::OrHash
        ).returns(Increase::CardIframeURL)
      end
      def create_details_iframe(
        # The identifier of the Card to create an iframe for.
        card_id,
        # The identifier of the Physical Card to create an iframe for. This will inform
        # the appearance of the card rendered in the iframe.
        physical_card_id: nil,
        request_options: {}
      )
      end

      # Create a short-lived token that authorizes
      # [Card Elements](/documentation/card-elements) to render the details of a Card in
      # your frontend. Mint the token on your server and pass it to the browser; the
      # token is valid for one hour and is scoped to a single Card.
      sig do
        params(
          card_id: String,
          request_options: Increase::RequestOptions::OrHash
        ).returns(Increase::CardDetailsToken)
      end
      def create_details_token(
        # The identifier of the Card to mint a details token for.
        card_id,
        request_options: {}
      )
      end

      # Sensitive details for a Card include the primary account number, expiration,
      # card verification code, and PIN.
      sig do
        params(
          card_id: String,
          request_options: Increase::RequestOptions::OrHash
        ).returns(Increase::CardDetails)
      end
      def details(
        # The identifier of the Card to retrieve details for.
        card_id,
        request_options: {}
      )
      end

      # Renew a Card in place. The Card keeps its identifier, card number, PIN, and
      # Physical Cards, and receives a new expiration date in the current month four
      # years from now along with a new verification code, which the Card's details will
      # return afterwards. Physical Cards that have already shipped keep working until
      # they are canceled.
      sig do
        params(
          card_id: String,
          request_options: Increase::RequestOptions::OrHash
        ).returns(Increase::Card)
      end
      def renew(
        # The identifier of the Card to renew.
        card_id,
        request_options: {}
      )
      end

      # Set a Card's PIN from a PIN that was encrypted in your end user's browser, so
      # that the plaintext PIN never passes through your systems. Use the
      # [Card PIN encryption library](/documentation/card-pin-encryption) to produce the
      # `encrypted_pin`, passing it the identifier of this Card. Each `encrypted_pin`
      # can only be submitted once, can only be used with the Card it was encrypted for,
      # and expires 15 minutes after it is created. This returns the Card rather than
      # its details, so that the PIN is not sent back to you.
      sig do
        params(
          card_id: String,
          encrypted_pin: String,
          request_options: Increase::RequestOptions::OrHash
        ).returns(Increase::Card)
      end
      def update_encrypted_pin(
        # The identifier of the Card to update the PIN for.
        card_id,
        # The PIN, encrypted in your end user's browser with the Card PIN encryption
        # library for this Card. Treat this as an opaque string.
        encrypted_pin:,
        request_options: {}
      )
      end

      # This endpoint is deprecated. Use
      # [Update a Card's PIN from an encrypted PIN](/documentation/api/cards#update-a-card-s-pin-from-an-encrypted-pin)
      # instead, which accepts a PIN encrypted in your end user's browser with the
      # [Card PIN encryption library](/documentation/card-pin-encryption), so the
      # plaintext PIN never passes through your systems.
      sig do
        params(
          card_id: String,
          pin: String,
          request_options: Increase::RequestOptions::OrHash
        ).returns(Increase::CardDetails)
      end
      def update_pin(
        # The identifier of the Card to update the PIN for.
        card_id,
        # The 4-digit PIN for the card, for use with ATMs.
        pin:,
        request_options: {}
      )
      end

      # @api private
      sig { params(client: Increase::Client).returns(T.attached_class) }
      def self.new(client:)
      end
    end
  end
end
