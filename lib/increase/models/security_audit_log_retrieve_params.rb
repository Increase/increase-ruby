# frozen_string_literal: true

module Increase
  module Models
    # @see Increase::Resources::SecurityAuditLogs#retrieve
    class SecurityAuditLogRetrieveParams < Increase::Internal::Type::BaseModel
      extend Increase::Internal::Type::RequestParameters::Converter
      include Increase::Internal::Type::RequestParameters

      # @!attribute security_audit_log_id
      #   The identifier of the Security Audit Log.
      #
      #   @return [String]
      required :security_audit_log_id, String

      # @!method initialize(security_audit_log_id:, request_options: {})
      #   @param security_audit_log_id [String] The identifier of the Security Audit Log.
      #
      #   @param request_options [Increase::RequestOptions, Hash{Symbol=>Object}]
    end
  end
end
