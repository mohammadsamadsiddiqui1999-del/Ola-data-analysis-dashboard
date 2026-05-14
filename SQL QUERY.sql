create database OLA;
use OLA;
CREATE VIEW Successful_Bookings AS
SELECT *
FROM booking
WHERE booking_status = 'Success';

#1. Retrieve all successful bookings:
select * from Successful_Bookings;





#2. Find the average ride distance for each vehicle type:
create view ride_distance_for_each_vehicle As
SELECT `Vehicle Type`, AVG(`Ride Distance`) AS avg_distance
FROM booking
GROUP BY `Vehicle Type`;
select * from ride_distance_for_each_vehicle;


#3. Get the total number of canceled rides by customers:
create view canceled_rides_by_customers as
select count(*) from booking 
where booking_status='Canceled by customer';
select * from canceled_rides_by_customers;

#4. List the top 5 customer who booked the highest number of rides:
create view Top_5_Customers as 
SELECT `Customer ID`, COUNT(`Booking ID`) AS total_rides
FROM booking
GROUP BY `Customer ID`
ORDER BY total_rides DESC
LIMIT 5;
select * from Top_5_Customers;

#5.Get the number of rides canceled by drivers due to personal and car-related issues:

SELECT `Driver Cancel Reason`, COUNT(*) AS total
FROM booking
GROUP BY `Driver Cancel Reason`
ORDER BY total DESC;



#6. Find the maximum and minimum driver ratings for prime seden bookings:

create view Max_Min_driver_rating as
SELECT 
MAX(`Driver Ratings`) AS max_driver_rating,
MIN(`Driver Ratings`) AS min_driver_rating
FROM booking
WHERE `Vehicle Type` = 'Prime Sedan';
select * from Max_Min_driver_rating;
#7. Retrieve all rides where payment was made using UPI:

select * from booking
where payment_method ='UPI';

#8. Find the average customer rating per vehicle type:
create view average_customer_rating_per_vehicle_type as
SELECT `Vehicle Type`,
ROUND(AVG(`Customer Rating`),2) AS avg_customer_rating
FROM booking
GROUP BY `Vehicle Type`
ORDER BY avg_customer_rating DESC;
select * from average_customer_rating_per_vehicle_type;


#9.calculate the total booking value of rides completed successfully:


SELECT SUM(`Booking Value`) AS total_successful_rides_value
FROM booking
WHERE booking_status = 'Success';

#10.List all incomplete rides along with the reason:

SELECT `Booking ID`, `Incomplete Rides Reason`
FROM booking
WHERE `Incomplete Rides` = 'Yes';