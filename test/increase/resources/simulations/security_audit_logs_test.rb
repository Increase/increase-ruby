# frozen_string_literal: true

require_relative "../../test_helper"

class Increase::Test::Resources::Simulations::SecurityAuditLogsTest < Increase::Test::ResourceTest
  def test_create
    response = @increase.simulations.security_audit_logs.create

    assert_pattern do
      response => Increase::SecurityAuditLog
    end

    assert_pattern do
      response => {
        id: String,
        action: Increase::SecurityAuditLog::Action,
        actor: Increase::SecurityAuditLog::Actor,
        created_at: Time,
        ip_address: String | nil,
        type: Increase::SecurityAuditLog::Type,
        user_agent: String | nil
      }
    end
  end
end
