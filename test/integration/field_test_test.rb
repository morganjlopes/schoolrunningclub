require "test_helper"

class FieldTestTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  test "the dashboard is for organizers" do
    get "/organizers/field_test"
    assert_redirected_to "/users/sign_in"

    sign_in User.create!(email: "parent@example.com", password: "made up password")
    assert_raises(ActionController::RoutingError) { get "/organizers/field_test" }

    sign_in User.create!(email: "organizer@example.com", password: "made up password", is_admin: true)
    get "/organizers/field_test"
    assert_response :success
  end
end
