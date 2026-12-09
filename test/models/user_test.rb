# frozen_string_literal: true

require 'test_helper'

class UserTest < ActiveSupport::TestCase
  # test '#greet' do
  # user =  users(:alice)
  # assert_equal("Hi! I'm Alice.", user.greet)
  # end

  test '#name_or_email name_presence' do
    user = users(:alice)
    assert_equal('Alice', user.name)
  end
  test '#name_or_email email' do
    user = users(:bob)
    assert_equal('bob@example.com', user.email)
  end
end
