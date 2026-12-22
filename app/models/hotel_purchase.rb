# app/models/hotel_purchase.rb
class HotelPurchase < Purchase
  attribute :provider_name, :string, default: "onarrival"
end
