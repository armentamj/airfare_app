# app/models/car_rental_purchase.rb
class CarRentalPurchase < Purchase
  attribute :provider_name, :string, default: "booking_com"
end
