# frozen_string_literal: true

require 'test_helper'

class UserTest < ActiveSupport::TestCase
  test '#name_or_email name_presence' do
    user = users(:alice)
    assert_equal('Alice', user.name_or_email)
  end

  test '#name_or_email name_blank' do
    user = users(:bob)
    assert_equal('bob@example.com', user.name_or_email)
  end
end
