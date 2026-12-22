class AirfarePurchase < Purchase
  attribute :provider_name, :string, default: "onarrival"
  validates :origin_iata, presence: true, length: { is: 3 }
  validates :destination_iata, presence: true, length: { is: 3 }
  validates :departure_at, presence: true
  validates :arrival_at, presence: true
end
