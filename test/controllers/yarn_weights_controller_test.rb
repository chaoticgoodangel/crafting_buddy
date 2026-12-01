require "test_helper"

class YarnWeightsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @yarn_weight = yarn_weights(:one)
  end

  test "should get index" do
    get yarn_weights_url
    assert_response :success
  end

  test "should get new" do
    get new_yarn_weight_url
    assert_response :success
  end

  test "should create yarn_weight" do
    assert_difference("YarnWeight.count") do
      post yarn_weights_url, params: { yarn_weight: { category: @yarn_weight.category, number: @yarn_weight.number } }
    end

    assert_redirected_to yarn_weight_url(YarnWeight.last)
  end

  test "should show yarn_weight" do
    get yarn_weight_url(@yarn_weight)
    assert_response :success
  end

  test "should get edit" do
    get edit_yarn_weight_url(@yarn_weight)
    assert_response :success
  end

  test "should update yarn_weight" do
    patch yarn_weight_url(@yarn_weight), params: { yarn_weight: { category: @yarn_weight.category, number: @yarn_weight.number } }
    assert_redirected_to yarn_weight_url(@yarn_weight)
  end

  test "should destroy yarn_weight" do
    assert_difference("YarnWeight.count", -1) do
      delete yarn_weight_url(@yarn_weight)
    end

    assert_redirected_to yarn_weights_url
  end
end
