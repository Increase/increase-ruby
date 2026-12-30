# typed: strong

module Increase
  module Resources
    class Simulations
      class SecurityAuditLogs
        # Simulate a [Security Audit Log](#security-audit-logs) in Sandbox, which are
        # otherwise not created in that environment. This creates a `changed_password`
        # audit log. It does not actually change any user's password.
        sig do
          params(request_options: Increase::RequestOptions::OrHash).returns(
            Increase::SecurityAuditLog
          )
        end
        def create(request_options: {})
        end

        # @api private
        sig { params(client: Increase::Client).returns(T.attached_class) }
        def self.new(client:)
        end
      end
    end
  end
end
