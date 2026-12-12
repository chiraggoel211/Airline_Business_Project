
---------- Creating a database -----------------

create database Airline_Analytics

-------------- Use the database --------------

use Airline_analytics;

--------------- creating a schema --------------

create schema pro

--------------- creating a Airline Table --------------

create table pro.Airlines
(
Airline_id int primary key identity(1,1),
Airline_name varchar(30),
Country varchar(50)
);

--------------- creating a Airports Table --------------

create table pro.Airports
(
Airport_id int primary key identity(1,1),
Airport_name varchar(50),
City varchar(40),
Country varchar(50)
);

--------------- creating a Flights Table --------------

create table pro.Flights
(
Flight_id int primary key identity(1,1),
Airline_id int,
Source_airport_id int,
Destination_airport_id int,
Flight_date date,
scheduled_departure time not null,
actual_departure time,
Flight_status varchar(20),
Delay_minutes int,

foreign key(Source_airport_id)
references pro.Airports(Airport_id),

foreign key(Destination_airport_id)
references pro.Airports(Airport_id),

foreign key(Airline_id)
references pro.Airlines(Airline_id))

drop table pro.Flights

--------------- creating a Passengers Table --------------

create table pro.Passenger
(
 Passenger_id int primary key identity(1,1),
 Passenger_name varchar(50),
 Gender varchar(19),
 Country varchar(39)
 )

--------------- creating a Bookings Table --------------

create table pro.Booking
(
Booking_id int primary key identity(1,1),
Passenger_id int,
Flight_id int,
Booking_date date,
Travel_class varchar(30),
Ticket_price int,
Booking_status varchar(30),
Payment_status varchar(20),

foreign key(Passenger_id)
references pro.Passenger(Passenger_id),

foreign key (Flight_id)
references pro.Flights(Flight_id))

drop table pro.Booking
--------------- creating a Flight Operations Table --------------

create table pro.Flight_operations
(
Operation_id int primary key identity(1,1),
Flight_id int,
Delay_reason varchar(30),
Weather_condition varchar(50),
Cancellation_reason varchar(66),

foreign key(flight_id)
references pro.Flights(Flight_id))

drop table pro.Flight_operations
																																																																				