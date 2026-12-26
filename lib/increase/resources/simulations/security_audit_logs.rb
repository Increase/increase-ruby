# frozen_string_literal: true

module Increase
  module Resources
    class Simulations
      class SecurityAuditLogs
        # Simulate a [Security Audit Log](#security-audit-logs) in Sandbox, which are
        # otherwise not created in that environment. This creates a `changed_password`
        # audit log. It does not actually change any user's password.
        #
        # @overload create(request_options: {})
        #
        # @param request_options [Increase::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Increase::Models::SecurityAuditLog]
        #
        # @see Increase::Models::Simulations::SecurityAuditLogCreateParams
        def create(params = {})
          @client.request(
            method: :post,
            path: "simulations/security_audit_logs",
            model: Increase::SecurityAuditLog,
            options: params[:request_options]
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
end
