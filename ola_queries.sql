create database ola;
use ola;
select count(Date) from bookings;
select * from bookings;

-- 1. Retrieve all successful bookings:
create view successful_bookings as
select * from bookings
where Booking_Status = "Success";

select * from successful_bookings;

-- 2. Find the average ride distance for each vehicle type:
create view average_ride_distance as
select avg(Ride_Distance) as AVG_DIST , Vehicle_Type
from bookings
group by (Vehicle_type);

select * from average_ride_distance;


-- 3. Get the total number of cancelled rides by customers:
create view  Canceled_Rides_by_Customer as
select count(Canceled_Rides_by_Customer) from bookings;

select * from Canceled_Rides_by_Customer;

-- 4. List the top 5 customers who booked the highest number of rides:
create view  Top_5_Customers as
select Customer_ID,Count(Booking_ID) as total_rides
from bookings
Group by Customer_ID
order by total_rides desc
limit 5;

select * from Top_5_Customers;


-- 5. Get the number of rides cancelled by drivers due to personal and car-related issues:
create view cancelled_dueto_personal_car_Related_issue as
select * from bookings
where Canceled_Rides_by_Driver = 'Personal & Car related issue';

select * from cancelled_dueto_personal_car_Related_issue;

-- 6. Find the maximum and minimum driver ratings for Prime Sedan bookings:
create view min_max_rating as
select max(Driver_Ratings),min(Driver_Ratings),Vehicle_Type
from bookings
where Vehicle_Type = 'Prime Sedan';

select*from min_max_rating;




-- 7. Retrieve all rides where payment was made using UPI:

select * from bookings
where Payment_method = 'UPI';




-- 8. Find the average customer rating per vehicle type:
select avg(Customer_Rating) , Vehicle_Type
from bookings
group by (Vehicle_Type);


-- 9. Calculate the total booking value of rides completed successfully:
select sum(Booking_Value)
from bookings
where Booking_Status = 'Success';



-- 10. List all incomplete rides along with the reason:

select Incomplete_Rides_Reason,Incomplete_Rides,Booking_ID
from bookings
where Incomplete_Rides = 'Yes';
