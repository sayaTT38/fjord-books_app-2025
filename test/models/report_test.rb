# frozen_string_literal: true

require 'test_helper'

class ReportTest < ActiveSupport::TestCase
  test '#editable? returns true' do
    report = reports(:alice_report)
    assert_equal(true, report.editable?(report.user))
  end

  test '#editable? returns false' do
    report = reports(:alice_report)
    other_user = users(:bob)
    assert_equal(false, report.editable?(other_user))
  end

  test '#created_on' do
    report = reports(:alice_report)
    assert_equal(Date.new(2026, 12, 4), report.created_on)
  end
end
