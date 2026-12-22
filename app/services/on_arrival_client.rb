# app/services/on_arrival_client.rb
class OnArrivalClient
  class ApiError < StandardError; end

  def initialize(
    base_url: Rails.application.credentials.dig(:on_arrival, :base_url),
    api_token: Rails.application.credentials.dig(:on_arrival, :api_key)
  )
    @base_url = base_url
    @api_token = api_token
    @connection = build_connection
  end

  # Search available flights
  def search_flights(payload)
    post("/v1/flights/search", payload)
  end

  # Re-price / verify an offer before booking
  def price_offer(payload)
    post("/v1/flights/price", payload)
  end

  # Create a booking (OnArrival acts as Merchant of Record)
  def create_booking(payload)
    post("/v1/bookings", payload)
  end

  # Retrieve an existing booking
  def get_booking(booking_id)
    get("/v1/bookings/#{booking_id}")
  end

  private

  def build_connection
    Faraday.new(url: @base_url) do |faraday|
      faraday.request :json
      faraday.response :json
      faraday.headers["Authorization"] = "Bearer #{@api_token}"
      faraday.headers["Accept"] = "application/json"
    end
  end

  def get(path, params = {})
    response = @connection.get(path, params)
    handle_response(response)
  end

  def post(path, body = {})
    response = @connection.post(path, body)
    handle_response(response)
  end

  def handle_response(response)
    return response.body if response.success?

    raise ApiError, "OnArrival API Error (#{response.status}): #{response.body}"
  end
end
