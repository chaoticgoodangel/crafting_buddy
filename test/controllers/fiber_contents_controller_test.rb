require "test_helper"

class FiberContentsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @fiber_content = fiber_contents(:one)
  end

  test "should get index" do
    get fiber_contents_url
    assert_response :success
  end

  test "should get new" do
    get new_fiber_content_url
    assert_response :success
  end

  test "should create fiber_content" do
    assert_difference("FiberContent.count") do
      post fiber_contents_url, params: { fiber_content: { name: @fiber_content.name, natural: @fiber_content.natural, washable: @fiber_content.washable } }
    end

    assert_redirected_to fiber_content_url(FiberContent.last)
  end

  test "should show fiber_content" do
    get fiber_content_url(@fiber_content)
    assert_response :success
  end

  test "should get edit" do
    get edit_fiber_content_url(@fiber_content)
    assert_response :success
  end

  test "should update fiber_content" do
    patch fiber_content_url(@fiber_content), params: { fiber_content: { name: @fiber_content.name, natural: @fiber_content.natural, washable: @fiber_content.washable } }
    assert_redirected_to fiber_content_url(@fiber_content)
  end

  test "should destroy fiber_content" do
    assert_difference("FiberContent.count", -1) do
      delete fiber_content_url(@fiber_content)
    end

    assert_redirected_to fiber_contents_url
  end
end
