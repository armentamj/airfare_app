class Purchase < ApplicationRecord
  belongs_to :booking
  has_one :user, through: :booking

  STATUSES = %w[pending confirmed ticketed schedule_changed cancelled failed].freeze

  attribute :status, :string, default: "pending"
  attribute :currency, :string, default: "EUR"

  validates :type, presence: true
  validates :status, presence: true, inclusion: { in: STATUSES }
  validates :currency, presence: true
  validates :price, numericality: { greater_than_or_equal_to: 0 }, allow_nil: true

  # Prevent instantiating the abstract base Purchase class directly without a subclass
  validate :must_be_a_subclass

  private

  def must_be_a_subclass
    errors.add(:type, "must be a valid purchase subclass (e.g., AirfarePurchase)") if instance_of?(Purchase)
  end
end
