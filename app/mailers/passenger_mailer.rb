class PassengerMailer < ApplicationMailer
  def confirmation_email(passenger)
    @passenger = passenger
    @booking = passenger.booking
    @flight = @booking.flight
    
    mail(
      to: passenger.email,
      subject: "Flight Booking Confirmation - ##{@booking.id}"
    )
  end
end
