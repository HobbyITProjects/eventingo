require "test_helper"

class UserTest < ActiveSupport::TestCase
  test "is built user valid" do
    user = build(:user)
    assert user.valid?
  end

  test "is invalid without email" do
    user = build(:user, email: nil)
    assert_not user.valid?
  end

  test "is invalid with duplicate email" do
    create(:user, email: "test@example.com")
    user = build(:user, email: "test@example.com")
    assert_not user.valid?
  end

  test "is invalid without password" do
    user = build(:user, password: nil, password_confirmation: nil)
    assert_not user.valid?
  end

  test "is invalid with short password" do
    user = build(:user, password: "123", password_confirmation: "123")
    assert_not user.valid?
  end

  test "authenticate with correct password" do
    user = create(:user, password: "password123")
    assert user.valid_password?("password123")
  end

  test "fails authentication with wrong password" do
    user = create(:user, password: "password123")
    assert_not user.valid_password?("wrongpass")
  end
end
