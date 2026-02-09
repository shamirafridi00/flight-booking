# Clear Previous Data
Airport.destroy_all
Flight.destroy_all

# Airports
airports = [
  { code: 'LHE', name: 'Lahore - Allama Iqbal International' },
  { code: 'KHI', name: 'Karachi - Jinnah International' },
  { code: 'ISB', name: 'Islamabad International' },
  { code: 'PEW', name: 'Peshawar - Bacha Khan International' },
  { code: 'DXB', name: 'Dubai International' }
]

airports.each { |a| Airport.create!(a) }

# Flights - Randomly generate flights for the next 7 days between all airport pairs)
airports_list = Airport.all
7.times do |day|
  date = Date.today + day.days

  airports_list.each do |dep|
    airports_list.each do |arr|
      next if dep == arr

      # for each route 2-3 flights
      rand(2..3).times do
        Flight.create!(
          departure_airport: dep,
          arrival_airport: arr,
          start_datetime: date + rand(6..20).hours,
          duration: rand(60..240) # minutes
        )
      end
    end
  end
end

puts "#{Airport.count} created and for them #{Flight.count} flights created!"
