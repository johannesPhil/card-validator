require "test_helper"

class CardsControllerTest < ActionDispatch::IntegrationTest
  test "should get validate" do
    get cards_validate_url
    assert_response :success
  end
end
