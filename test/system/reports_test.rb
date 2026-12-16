# frozen_string_literal: true

require 'application_system_test_case'

class ReportsTest < ApplicationSystemTestCase
  setup do
    visit root_url
    fill_in 'Eメール', with: 'alice@example.com'
    fill_in 'パスワード', with: 'Password!'
    click_button 'ログイン'
    assert_text 'ログインしました'
  end

  test 'visiting the index' do
    visit reports_url
    assert_selector 'h1', text: '日報の一覧'

    assert_text 'Railsの勉強'
    assert_text 'テストの書き方を学んだよ'
  end

  test 'should create report' do
    visit reports_url
    click_on '日報の新規作成'

    fill_in 'タイトル', with: '今日はいい天気'
    fill_in '内容', with: '勉強がはかどりました。'
    click_on '登録する'

    assert_text '日報が作成されました。'
    click_on '日報の一覧に戻る'
  
    assert_text '今日はいい天気'
    assert_text '勉強がはかどりました。'
  end

  test 'should update Report' do
    report = reports(:alice_report)
    visit report_url(report)
    click_on 'この日報を編集', match: :first

    fill_in 'タイトル', with: 'Rubyの勉強'
    fill_in '内容', with: 'Rubyのメソッドをいくつか覚えたよ'
    click_on '更新する'

    assert_text '日報が更新されました。'
    click_on '日報の一覧に戻る'

    assert_text 'Rubyの勉強'
    assert_text 'Rubyのメソッドをいくつか覚えたよ'
  end

  test 'should destroy Report' do
    report = reports(:alice_report)
    visit report_url(report)
    click_on 'この日報を削除', match: :first

    assert_text '日報が削除されました。'
    assert_current_path reports_url
    assert_selector 'h1', text: '日報の一覧'
    refute_text 'Railsの勉強'
    refute_text 'テストの書き方を学んだよ'
  end
end
