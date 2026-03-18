class FlightsController < ApplicationController

    def index
        @airports = Airport.all.order(:code)
        @available_dates = Flight.pluck(:departure_datetime).map(&:to_date).uniq.sort

        if params[:departure_code].present?
          @flights = Flight
          .departing_from(params[:departure_code])
          .arriving_at(params[:arrival_code])
          .on_date(params[:date])
          .includes(:departure_airport, :arrival_airport)
         .order(:departure_datetime)
         @num_passengers = params[:num_passengers].to_i
         end
     end


end