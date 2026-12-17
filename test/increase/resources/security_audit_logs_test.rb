# frozen_string_literal: true

require_relative "../test_helper"

class Increase::Test::Resources::SecurityAuditLogsTest < Increase::Test::ResourceTest
  def test_retrieve
    response = @increase.security_audit_logs.retrieve("security_audit_log_j8yr0rnv3ohe4mn1jaef")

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

  def test_list
    response = @increase.security_audit_logs.list

    assert_pattern do
      response => Increase::Internal::Page
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Increase::SecurityAuditLog
    end

    assert_pattern do
      row => {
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
