# frozen_string_literal: true

require 'application_system_test_case'

class BooksTest < ApplicationSystemTestCase
  setup do
    visit root_url
    fill_in 'Eメール', with: 'alice@example.com'
    fill_in 'パスワード', with: 'Password!'
    click_button 'ログイン'
    assert_text 'ログインしました'
  end

  test 'visiting the index' do
    visit books_url
    assert_selector 'h1', text: '本の一覧'

    assert_text 'チェリー本'
    assert_text 'とてもいい本です。'
  end

  test 'should create book' do
    visit books_url
    click_on '本の新規作成'

    fill_in 'タイトル', with: 'タイトルなんて自分で考えなさいな'
    fill_in 'メモ', with: '荒川アンダーザブリッジ懐かしいね'
    click_on '登録する'

    assert_text '本が作成されました。'
    click_on '本の一覧に戻る'

    assert_text 'タイトルなんて自分で考えなさいな'
    assert_text '荒川アンダーザブリッジ懐かしいね'
  end

  test 'should update Book' do
    book = books(:cherry_book)
    visit book_url(book)
    click_on 'この本を編集', match: :first

    fill_in 'メモ', with: 'Ruby入門'
    fill_in 'タイトル', with: 'Rubyの入門におすすめです'
    click_on '更新する'

    assert_text '本が更新されました。'
    click_on '本の一覧に戻る'

    assert_text 'Ruby入門'
    assert_text 'Rubyの入門におすすめです'
  end

  test 'should destroy Book' do
    book = books(:zero_book)
    visit book_url(book)
    click_on 'この本を削除', match: :first

    assert_text '本が削除されました。'
    assert_current_path books_url
    assert_selector 'h1', text: '本の一覧'
    refute_text 'ゼロからわかるRuby超入門'
    refute_text '一番最初に読む本。'
  end
end
