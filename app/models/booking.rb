class Booking < ApplicationRecord
  belongs_to :flight
  has_many :passengers, dependent: :destroy

  # Nested attributes
  accepts_nested_attributes_for :passengers, reject_if: :all_blank

  # Callback
  before_validation :set_total_amount

  # Validations
  validates :status, presence: true
  validates :total_amount, presence: true, numericality: { greater_than: 0 }
  validate :must_have_passengers

  # Status constants
  STATUSES = {
    pending: "pending",
    confirmed: "confirmed",
    failed: "failed",
    cancelled: "cancelled"
  }

  # Price per ticket
  PRICE_PER_TICKET = 5000.00

  private

  def set_total_amount
    # Passengers count karo (saved + unsaved dono)
    count = passengers.size
    self.total_amount = count * PRICE_PER_TICKET if count > 0
  end

  def must_have_passengers
    if passengers.empty? || passengers.all?(&:marked_for_destruction?)
      errors.add(:base, "Must have at least one passenger")
    end
  end
end
