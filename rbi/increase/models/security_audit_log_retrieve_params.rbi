# typed: strong

module Increase
  module Models
    class SecurityAuditLogRetrieveParams < Increase::Internal::Type::BaseModel
      extend Increase::Internal::Type::RequestParameters::Converter
      include Increase::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(
            Increase::SecurityAuditLogRetrieveParams,
            Increase::Internal::AnyHash
          )
        end

      # The identifier of the Security Audit Log.
      sig { returns(String) }
      attr_accessor :security_audit_log_id

      sig do
        params(
          security_audit_log_id: String,
          request_options: Increase::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # The identifier of the Security Audit Log.
        security_audit_log_id:,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            security_audit_log_id: String,
            request_options: Increase::RequestOptions
          }
        )
      end
      def to_hash
      end
    end
  end
end
