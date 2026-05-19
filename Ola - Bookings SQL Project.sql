create database ola;
use ola;

#1 Retrieve all successful bookings:
create view Succesful_bookings as 
select * from bookings 
where Booking_Status = "Success";

select * from Succesful_bookings;

#2 Find the average ride distance for each vehicle type:
select Vehicle_Type, avg(Ride_Distance) as Average_distance
from bookings 
group by Vehicle_Type;

#3 Get the total number of cancelled rides by customers:
select count(*) Total_no_of_canceled_rides_by_customer from bookings 
where Booking_Status = 'Canceled by Customer';

#4 List the top 5 customers who booked the highest number of rides:
select Customer_ID, count(Booking_ID) as customer_booked_vehicle from bookings
group by Customer_ID
order by customer_booked_vehicle desc
limit 5;

#5 Get the number of rides cancelled by drivers due to personal and 
#car-related issues:
select count(*) from bookings
where Canceled_Rides_by_Driver = 'Personal & Car related issue';

#6 Find the maximum and minimum driver ratings for Prime Sedan bookings:
select max(Driver_Ratings) as Maximum_Driver_Rating, 
min(Driver_Ratings) as Minimum_Driver_Rating from bookings
where Vehicle_Type = 'Prime Sedan';

#7 Retrieve all rides where payment was made using UPI:
select * from bookings 
where Payment_Method = 'UPI';

#8 Find the average customer rating per vehicle type:
select Vehicle_Type, round(avg(Customer_Rating),3) as 'Average Customer Rating' 
from bookings
group by Vehicle_Type;

#9 Calculate the total booking value of rides completed successfully:
select sum(Booking_Value) as Total_Booking_value from Succesful_bookings;

#10 List all incomplete rides along with the reason:
select Booking_ID, Incomplete_Rides_Reason from bookings 
where Incomplete_Rides = "Yes";
