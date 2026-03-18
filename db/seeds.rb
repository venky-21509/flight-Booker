puts "Clearing existing data..."
Passenger.destroy_all
Booking.destroy_all
Flight.destroy_all
Airport.destroy_all

puts "Creating airports..."

airports = Airport.create!([
  { code: "Che" },
  { code: "Hyd" },
  { code: "Blr" },
  { code: "Ker" },
  { code: "Kol" },
  { code: "Del" }
])

puts "Created #{Airport.count} airports"

puts "Creating flights..."

routes = airports.permutation(2).to_a

routes.each do |dep_airport, arr_airport|
  duration = rand(90..180)

  14.times do |day_offset|
    [9, 15].each do |hour|
      Flight.create!(
        departure_airport: dep_airport,
        arrival_airport:   arr_airport,
        departure_datetime: Time.current.beginning_of_day + day_offset.days + hour.hours,
        duration_minutes:   duration
      )
    end
  end
end

puts "Created #{Flight.count} flights"
puts "Seeding complete!"
