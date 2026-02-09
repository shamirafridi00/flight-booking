class BookingsController < ApplicationController
  def new
    @flight = Flight.find(params[:flight_id])
    @num_passengers = params[:num_passengers].to_i

    if @num_passengers < 1 || @num_passengers > 4
      redirect_to root_path, alert: "Invalid number of passengers"
      return
    end

    @booking = Booking.new(flight: @flight)
    @num_passengers.times { @booking.passengers.build }
  end


  def create
    @flight = Flight.find(params[:booking][:flight_id])
    @booking = Booking.new(booking_params)
    @booking.flight = @flight
    @booking.status = Booking::STATUSES[:pending]

    # Total amount automatically calculate hoga model callback se

    if @booking.save
      redirect_to booking_path(@booking), notice: "Booking created successfully!"
    else
      # Agar error hai to form dobara dikhao
      @num_passengers = @booking.passengers.size
      @num_passengers = 1 if @num_passengers.zero? # Fallback

      # Agar passengers delete ho gaye to dobara build karo
      if @booking.passengers.empty?
        @num_passengers.times { @booking.passengers.build }
      end

      render :new, status: :unprocessable_entity
    end
  end


  def show
    @booking = Booking.find(params[:id])
  end


  private

  def booking_params
    params.require(:booking).permit(
      :flight_id,
      passengers_attributes: [ :name, :email ]
    )
  end
end
