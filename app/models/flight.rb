class Flight < ApplicationRecord
  belongs_to :departure_airport, class_name: "Airport"
  belongs_to :arrival_airport,   class_name: "Airport"

  has_many :bookings, dependent: :destroy

  validates :departure_datetime, presence: true
  validates :duration_minutes,   presence: true, numericality: { greater_than: 0 }

  scope :departing_from, ->(code) {
    joins(:departure_airport).where(airports: { code: code })
  }

  scope :arriving_at, ->(code) {
    joins("INNER JOIN airports arrival_airports ON arrival_airports.id = flights.arrival_airport_id")
    .where(arrival_airports: { code: code })
  }

  scope :on_date, ->(date) {
    parsed = date.to_date
    where(departure_datetime: parsed.beginning_of_day..parsed.end_of_day)
  }

  def departure_time
    departure_datetime.strftime("%H:%M")
  end

  def duration_formatted
    hours, minutes = duration_minutes.divmod(60)
    "#{hours}h #{minutes.to_s.rjust(2, '0')}m"
  end

  def display_name
    "#{departure_airport.code} -> #{arrival_airport.code} | #{departure_time} | #{duration_formatted}"
  end
end