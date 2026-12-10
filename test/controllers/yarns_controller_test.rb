require "test_helper"

class YarnsControllerTest < ActionDispatch::IntegrationTest
  setup do
    # y = yarns(:two)
    # @deleteable = Yarn.new({
    #   color_family: y.color_family,
    #   color_type: y.color_type,
    #   dye_lot: y.dye_lot,
    #   fiber_content_id: y.fiber_content_id,
    #   grams_per_meter: y.grams_per_meter,
    #   length: y.length,
    #   name: y.name,
    #   yarn_weight_id: y.yarn_weight_id
    # })
    @yarn = yarns(:one)
  end

  test "should get index" do
    get yarns_url
    assert_response :success
  end

  test "should get new" do
    get new_yarn_url
    assert_response :success
  end

  test "should create yarn" do
    assert_difference("Yarn.count") do
      post yarns_url, params: { yarn: { color_family: @yarn.color_family, color_type: @yarn.color_type, dye_lot: @yarn.dye_lot, fiber_content_id: @yarn.fiber_content_id, grams_per_meter: @yarn.grams_per_meter, length: @yarn.length, name: @yarn.name, yarn_weight_id: @yarn.yarn_weight_id } }
    end

    assert_redirected_to yarn_url(Yarn.last)
  end

  test "should show yarn" do
    get yarn_url(@yarn)
    assert_response :success
  end

  test "should get edit" do
    get edit_yarn_url(@yarn)
    assert_response :success
  end

  test "should update yarn" do
    patch yarn_url(@yarn), params: { yarn: { color_family: @yarn.color_family, color_type: @yarn.color_type, dye_lot: @yarn.dye_lot, fiber_content_id: @yarn.fiber_content_id, grams_per_meter: @yarn.grams_per_meter, length: @yarn.length, name: @yarn.name, yarn_weight_id: @yarn.yarn_weight_id } }
    assert_redirected_to yarn_url(@yarn)
  end

  test "should destroy yarn" do
    assert_difference("Yarn.count", -1) do
      delete yarn_url(@yarn)
    end

    assert_redirected_to yarns_url
  end
end
