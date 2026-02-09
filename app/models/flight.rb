class Flight < ApplicationRecord
  belongs_to :departure_airport, class_name: "Airport"
  belongs_to :arrival_airport, class_name: "Airport"
  has_many :bookings, dependent: :destroy

  # Search method
  def self.search(departure_id, arrival_id, date)
    where(departure_airport_id: departure_id,
          arrival_airport_id: arrival_id)
      .where("DATE(start_datetime) = ?", date)
      .order(:start_datetime)
  end

  # Helper method - duration ko hours/minutes mein
  def formatted_duration
    hours = duration / 60
    minutes = duration % 60
    "#{hours}h #{minutes}m"
  end

  # Helper method - time formatting
  def departure_time
    start_datetime.strftime("%I:%M %p")
  end

  def arrival_time
    (start_datetime + duration.minutes).strftime("%I:%M %p")
  end
end
