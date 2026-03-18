   class BookingsController < ApplicationController
  def new
    @flight = Flight.find(params[:flight_id])

    @num_passengers = params[:num_passengers].to_i

    @booking = Booking.new(flight: @flight, total_passengers: @num_passengers)

    @num_passengers.times { @booking.passengers.build }
  end

  def create
    @booking = Booking.new(booking_params)

    if @booking.save
      
      @booking.passengers.each do |passenger|
        PassengerMailer.confirmation_email(passenger).deliver_now
      end
      
      redirect_to booking_path(@booking),
                  notice: "Booking confirmed! Your booking ID is ##{@booking.id}"
    else
      @flight = @booking.flight
      @num_passengers = @booking.total_passengers
      render :new, status: :unprocessable_entity
    end
  end

  def show
    @booking = Booking.includes(flight: [:departure_airport, :arrival_airport], passengers: [])
                      .find(params[:id])
    @flight = @booking.flight
  end

  def search_form
  end

  def search
    @email = params[:email].strip.downcase

    @bookings = Booking.joins(:passengers)
                       .where("LOWER(passengers.email) = ?", @email)
                       .distinct
                       .includes(flight: [:departure_airport, :arrival_airport])

    if @bookings.any?
      render :search_results
    else
      @error = "No bookings found for that email address."
      render :search_form
    end
  end
  private

  def booking_params
    params.require(:booking).permit(
      :flight_id,
      :total_passengers,
      passengers_attributes: [:name, :email]
    )
  end
end 