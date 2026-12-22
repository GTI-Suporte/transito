require "test_helper"

class ConsultasControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get consulta_url
    assert_response :success
  end
end
