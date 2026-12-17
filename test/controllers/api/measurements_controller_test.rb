require "test_helper"

class Api::MeasurementsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @device = devices(:one)
  end

  test "should create measurement with valid api key" do
    assert_difference("@device.measurements.count") do
      post api_measurements_url(format: :json),
        params: { measurement: { temperature: 20, humidity: 50 } },
        headers: { "Authorization" => "Bearer #{@device.api_key}" }
    end
    assert_response :created
  end

  test "should reject request without api key" do
    assert_no_difference("Measurement.count") do
      post api_measurements_url(format: :json), params: { measurement: { temperature: 20, humidity: 50 } }
    end
    assert_response :unauthorized
  end

  test "should reject request with invalid api key" do
    assert_no_difference("Measurement.count") do
      post api_measurements_url(format: :json),
        params: { measurement: { temperature: 20, humidity: 50 } },
        headers: { "Authorization" => "Bearer wrong" }
    end
    assert_response :unauthorized
  end
end
