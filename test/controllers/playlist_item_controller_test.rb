require "test_helper"

class PlaylistItemControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get playlist_item_index_url
    assert_response :success
  end

  test "should get show" do
    get playlist_item_show_url
    assert_response :success
  end

  test "should get new" do
    get playlist_item_new_url
    assert_response :success
  end
end
