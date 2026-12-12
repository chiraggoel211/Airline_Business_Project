
Use Airline_Analytics

--------------------------------- Queries ---------------------------------
 ------------------------------            ------------------------------

---- First we see the data in tables 

select * from pro.Airlines

select * from pro.Airports

select * from pro.Passenger

select * from pro.Flights

select * from pro.Booking

select * from pro.Flight_operations

--------------------------------- Business Analysis ---------------------------------
 ------------------------------                      ------------------------------

-- 1) What is the total number of flights, bookings, passengers, and ticket revenue?

select count(flight_id) as Total_Flights
from pro.Flights
select count(booking_id) as Total_Bookings
from pro.Booking
select count(passenger_id) as Total_Passenger 
from pro.Passenger
select sum(ticket_price) as Ticket_Revenue
from pro.Booking


-- 2) Which airlines generate the highest ticket revenue?

select airline_name,sum(ticket_price) as Ticket_revenue
from pro.Airlines a
left join pro.Flights f
on a.Airline_id = f.Airline_id
left join pro.Booking b
on f.Flight_id = b.Flight_id
group by Airline_name
order by Ticket_revenue desc


-- 3) Which travel class contributes the most to total ticket revenue?

select Travel_class,sum(Ticket_price) as Total_revenue
from pro.Booking
group by Travel_class
order by Total_revenue desc


-- 4) Which airlines operate the highest number of flights?

select airline_name,sum(flight_id) as Total_flights
from pro.Airlines a
left join pro.Flights f
on a.Airline_id = f.Airline_id
group by Airline_name
order by Total_flights desc


-- 5) Which routes generate the highest ticket revenue?

select ap.Airport_id,ap.Airport_name,Source_airport_id,
Destination_airport_id,ticket_price
from pro.Flights f
inner join pro.Booking b
on f.Flight_id = b.Flight_id
inner join pro.Airports ap
on f.Source_airport_id = ap.Airport_id
inner join pro.Airports app
on f.Destination_airport_id = app.Airport_id
order by Ticket_price desc


-- 7) Which routes have the highest passenger demand?


select ap.Airport_id,ap.Airport_name,Source_airport_id,
Destination_airport_id,p.Passenger_id
from pro.Flights f
inner join pro.Airports ap
on f.Source_airport_id = ap.Airport_id
inner join pro.Airports app
on f.Destination_airport_id = app.Airport_id
inner join pro.Booking b
on f.Flight_id = b.Flight_id
inner join pro.Passenger p
on b.Passenger_id = p.Passenger_id


-- 8) Which passengers make repeated bookings?

select passenger_name,count(booking_id) as Total_bookings
from pro.Passenger p
inner join pro.Booking b
on p.Passenger_id = b.Passenger_id
group by Passenger_name


-- 9) What is the booking cancellation rate for each airline?

select airline_name,count(booking_id) as Total_bookings,
sum(case
when booking_status = 'cancelled' then 1 else 0 end)
      *100 /count(booking_id) as cancellation_rate
from pro.Airlines a
inner join pro.Flights f
on a.Airline_id = f.Airline_id
inner join pro.Booking b
on f.Flight_id = b.Flight_id
group by Airline_name


--- 10) How does ticket revenue change month by month?

select month(booking_date) as Monthly_booking,
sum(ticket_price) as Total_revenue
from pro.Booking b
inner join pro.Flights f
on b.Flight_id = f.Flight_id
group by month(booking_date)
order by Total_revenue desc


-- 11) Which airlines have the best on-time departure performance?

select airline_name,
sum(case
   when delay_minutes = 0 then 1 else 0 end) as on_time_flights
   from pro.Flights f
inner join pro.Airlines a
on f.Airline_id = a.Airline_id
group by Airline_name
order by on_time_flights desc


-- 12) What are the most common reasons for flight delays?

select delay_reason,count(*) as common_delay_reason
from pro.Flight_operations
where Delay_reason is not null
group by Delay_reason
order by common_delay_reason desc


-- 13) Which airlines have the highest flight cancellation rates?

select airline_name,count(*) as total_flights,
sum(case
     when flight_status = 'cancelled' then 1 else 0 end)
        as cancelled_flights,
cast(
   sum(case
      when flight_status = 'cancelled' then 1 else 0 end)* 100/count(*)
         as decimal(5,2)) as cancellation_rates
from pro.flights f
inner join pro.airlines a 
on f.airline_id = a.airline_id
group by airline_name


--14) Which routes show increasing or decreasing monthly ticket revenue?

select source_airport_id,Destination_airport_id,
month(flight_date) as Monthly_flight,
sum(ticket_price) as Yicket_revenue
from pro.Flights f
inner join pro.Booking b
on f.Flight_id = b.Flight_id
where Payment_status = 'paid'
group by month(flight_date),
Source_airport_id,Destination_airport_id


--15) Which routes have high passenger demand but relatively low ticket revenue?

select source_airport_id,destination_airport_id,count(passenger_id) as total_passengers,
sum(ticket_price) as total_revenue
from pro.Flights f
inner join pro.Booking b
on f.Flight_id = b.Flight_id
where Booking_status = 'confirmed'
group by Source_airport_id,Destination_airport_id
order by total_passengers asc


--16) Which airlines generate high revenue but experience poor on-time departure performance?

select airline_name,sum(ticket_price) as high_revenue,
count(distinct f.flight_id) as Total_flights,
sum(case
    when delay_minutes > 0 then 1 else 0 end)
        as Delay_flights,
cast(sum
   (case
   when delay_minutes >0 then 1 else 0 end)*100/count(distinct f.Flight_id)
   as decimal(5,2))
   as dealy_percent
from pro.flights f
inner join pro.booking b
on f.flight_id = b.flight_id
inner join pro.Airlines a
on f.Airline_id = a.Airline_id
where payment_status = 'paid'
group by airline_name
order by high_revenue desc


/* 
 Now my project has finishd here with all informative analysis of this Airport dataset,
  We'll use this data into PowerBi for making an interactive dashboard with enormous analysis
*/

 ---------------------------- THANK-YOU ------------------------------------
----------------- For Paying attention at this project -------------------------