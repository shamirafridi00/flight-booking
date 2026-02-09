class FlightsController < ApplicationController
  def index
    # Sab airports dropdown ke liye
    @airports = Airport.all

    # Available dates
    @available_dates = Flight.select(:start_datetime)
                             .distinct
                             .order(:start_datetime)
                             .map { |f| f.start_datetime.to_date }
                             .uniq

    # Agar search params hain
    if params[:departure_airport_id].present?

      # Validation: Check if arrival airport is selected
      if params[:arrival_airport_id].blank?
        @no_flights = false
        # Error message JavaScript mein handle ho raha hai
        return
      end

      # Search flights
      @flights = Flight.search(
        params[:departure_airport_id],
        params[:arrival_airport_id],
        params[:date]
      )
      @num_passengers = params[:num_passengers].to_i

      # Set flag for "no flights" message
      @no_flights = @flights.empty?
    end
  end
end
