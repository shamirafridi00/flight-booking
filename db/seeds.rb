# Pehle sab kuch clear karo
Airport.destroy_all
Flight.destroy_all

# Airports banao
airports = [
  { code: 'LHE', name: 'Lahore - Allama Iqbal International' },
  { code: 'KHI', name: 'Karachi - Jinnah International' },
  { code: 'ISB', name: 'Islamabad International' },
  { code: 'PEW', name: 'Peshawar - Bacha Khan International' },
  { code: 'DXB', name: 'Dubai International' }
]

airports.each { |a| Airport.create!(a) }

# Route-wise fixed durations (realistic Pakistani routes)
ROUTE_DURATIONS = {
  'LHE-KHI' => 120,  # 2 hours (Lahore to Karachi)
  'LHE-ISB' => 50,   # 50 minutes
  'LHE-PEW' => 60,   # 1 hour
  'LHE-DXB' => 180,  # 3 hours
  'KHI-ISB' => 135,  # 2 hours 15 minutes
  'KHI-PEW' => 150,  # 2 hours 30 minutes
  'KHI-DXB' => 150,  # 2 hours 30 minutes
  'ISB-PEW' => 45,   # 45 minutes
  'ISB-DXB' => 210,  # 3 hours 30 minutes
  'PEW-DXB' => 240   # 4 hours
}

# Helper function to get duration
def get_duration(dep_code, arr_code)
  key = "#{dep_code}-#{arr_code}"
  reverse_key = "#{arr_code}-#{dep_code}"

  ROUTE_DURATIONS[key] || ROUTE_DURATIONS[reverse_key] || 120
end

# Flights banao (agle 7 din ke liye)
airports_list = Airport.all
7.times do |day|
  date = Date.today + day.days

  airports_list.each do |dep|
    airports_list.each do |arr|
      next if dep == arr

      # Get consistent duration for this route
      duration = get_duration(dep.code, arr.code)

      # Har route pe 3 flights (morning, afternoon, evening)
      flight_times = [
        8 + rand(0..2),   # Morning: 8-10 AM
        14 + rand(0..2),  # Afternoon: 2-4 PM
        19 + rand(0..2)   # Evening: 7-9 PM
      ]

      flight_times.each do |hour|
        Flight.create!(
          departure_airport: dep,
          arrival_airport: arr,
          start_datetime: date.to_time + hour.hours + [ 0, 15, 30, 45 ].sample.minutes,
          duration: duration
        )
      end
    end
  end
end

puts "#{Airport.count} airports created!"
puts "#{Flight.count} flights created!"
puts "\nSample flights:"
Flight.limit(5).each do |f|
  puts "#{f.departure_airport.code} → #{f.arrival_airport.code}: #{f.duration} minutes"
end
