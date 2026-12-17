# typed: strong

module Increase
  module Resources
    class SecurityAuditLogs
      # Retrieve a Security Audit Log
      sig do
        params(
          security_audit_log_id: String,
          request_options: Increase::RequestOptions::OrHash
        ).returns(Increase::SecurityAuditLog)
      end
      def retrieve(
        # The identifier of the Security Audit Log.
        security_audit_log_id,
        request_options: {}
      )
      end

      # List Security Audit Logs
      sig do
        params(
          cursor: String,
          limit: Integer,
          request_options: Increase::RequestOptions::OrHash
        ).returns(Increase::Internal::Page[Increase::SecurityAuditLog])
      end
      def list(
        # Return the page of entries after this one.
        cursor: nil,
        # Limit the size of the list that is returned. The default (and maximum) is 100
        # objects.
        #
        # Defaults to `100`.
        limit: nil,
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
