# frozen_string_literal: true

module Increase
  module Resources
    class SecurityAuditLogs
      # Retrieve a Security Audit Log
      #
      # @overload retrieve(security_audit_log_id, request_options: {})
      #
      # @param security_audit_log_id [String] The identifier of the Security Audit Log.
      #
      # @param request_options [Increase::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Increase::Models::SecurityAuditLog]
      #
      # @see Increase::Models::SecurityAuditLogRetrieveParams
      def retrieve(security_audit_log_id, params = {})
        @client.request(
          method: :get,
          path: ["security_audit_logs/%1$s", security_audit_log_id],
          model: Increase::SecurityAuditLog,
          options: params[:request_options]
        )
      end

      # List Security Audit Logs
      #
      # @overload list(cursor: nil, limit: nil, request_options: {})
      #
      # @param cursor [String] Return the page of entries after this one.
      #
      # @param limit [Integer]
      #   Limit the size of the list that is returned. The default (and maximum) is 100
      #   objects.
      #
      #   Defaults to `100`.
      #
      # @param request_options [Increase::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Increase::Internal::Page<Increase::Models::SecurityAuditLog>]
      #
      # @see Increase::Models::SecurityAuditLogListParams
      def list(params = {})
        parsed, options = Increase::SecurityAuditLogListParams.dump_request(params)
        query = Increase::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: "security_audit_logs",
          query: query,
          page: Increase::Internal::Page,
          model: Increase::SecurityAuditLog,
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
