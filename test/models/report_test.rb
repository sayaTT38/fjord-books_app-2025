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

  test '他の日報のURLを含む日報を保存すると、言及先の日報と関連付けられる' do
    report = reports(:alice_report)
    mentioned_report = reports(:bob_report)
    report.update!(content: "テストの書き方をこの日報で学んだよ http://localhost:3000/reports/#{mentioned_report.id}")
    assert_includes(report.mentioning_reports, mentioned_report)
  end

  test '日報のURLを含まない場合、メンションは登録されない' do
    report = reports(:alice_report)
    report.update!(content: 'テストの書き方を独学で学んだよ')
    assert_empty(report.mentioning_reports)
  end

  test '日報以外のURLを含む場合、メンションは登録されない' do
    report = reports(:alice_report)
    report.update!(content: 'テストの書き方をこの人から学んだよ http://localhost:3000/users/1')
    assert_empty(report.mentioning_reports)
  end
end
