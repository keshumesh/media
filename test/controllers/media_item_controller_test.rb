require "test_helper"

class MediaItemControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get media_item_index_url
    assert_response :success
  end

  test "should get show" do
    get media_item_show_url
    assert_response :success
  end

  test "should get new" do
    get media_item_new_url
    assert_response :success
  end
end
