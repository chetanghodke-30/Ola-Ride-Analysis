CREATE DATABASE Ola;
use Ola;
SELECT * FROM Bookings;
#1. Retrieve all successful bookings:
CREATE View Successful_Bookings as SELECT * From Bookings WHERE Booking_Status = 'Success';
SELECT * FROM Successful_Bookings;
#2. Find the average ride distance for each vehicle types:
CREATE View ride_distance_for_each_vehicle As SELECT Vehicle_Type , AVG (Ride_Distance) From Bookings group by Vehicle_Type;
SELECT * FROM ride_distance_for_each_vehicle;
#3. Get the total number of canceled rides by customers:
SELECT Booking_Status, Customer_ID, sum(Booking_Status) FROM Bookings WHERE Booking_Status != 'Success' group by Customer_ID;
CREATE view canceled_ride_by_customer as SELECT count(Booking_Status) FROM Bookings WHERE Booking_Status = 'Canceled by Customer' ;
#4. List the top 5 customers who booked the highest number of rides: 
CREATE view TOP_5_CUSTOMER as SELECT Customer_ID, count(Booking_ID) as TOTAL_RIDES FROM Bookings group by Customer_ID order by TOTAL_RIDES DESC limit 5;
#5. Get the number of rides canceled by drivers due to personal and car-related issues:
CREATE View DRIVER_CANCEL_RIDE_Personal_and_Car_related_issue as SELECT Customer_ID,Booking_Status,Canceled_Rides_by_Driver FROM Bookings WHERE Canceled_Rides_by_Driver = 'Personal & Car related issue' group by Customer_ID;
CREATE View COUNT_OF_DRIVER_CANCEL_RIDE_PERSONAL_AND_CAR_RELATED_ISSUE as SELECT count(Customer_ID) FROM Bookings WHERE Canceled_Rides_by_Driver = 'Personal & Car related issue';
#6. Find the maximum and minimum driver ratings for prime sedan bookings:
CREATE View ALL_RATING_OF_PRIME_SEDAN_CAR_DRIVERS as SELECT Driver_Ratings,Vehicle_Type from Bookings where Vehicle_Type = 'Prime Sedan' order by Driver_Ratings DESC;
CREATE View MAX_AND_MIN_RATING_OF_PRIME_SEDAN_CAR_DRIVERS as SELECT MAX(Driver_Ratings) as max_rating, MIN(Driver_Ratings) as min_rating FROM Bookings WHERE Vehicle_Type = 'Prime Sedan';
#7. Retrive all rides where payment was made using UPI:
CREATE View DATA_RELATED_TO_UPI_PAYMENT as SELECT * From Bookings WHERE Payment_Method = 'UPI' ;
#8. Find the average customer rating per vehicle type:
CREATE View AVERAGE_CUSTOMER_RATING_AS_PER_VEHICLE as SELECT AVG(Customer_Rating),Vehicle_Type From Bookings Group by Vehicle_Type;
#9. Calculate the total booking value of rides completed successfully:
CREATE View TOTAL_BOOKING_VALUE as SELECT sum(Booking_Value) FROM Bookings WHERE Booking_Status = 'Success';
#10. List all imcomplete rides along with the reason:
CREATE View INCOMPLETE_RIDES_REASON as SELECT Booking_ID,Customer_ID,Incomplete_Rides,Incomplete_Rides_Reason FROM Bookings where Incomplete_Rides = 'Yes' Group by Booking_ID;


#1. Retrieve all successful bookings:
SELECT * FROM Successful_Bookings;
#2. Find the average ride distance for each vehicle types:
SELECT * FROM ride_distance_for_each_vehicle;
#3. Get the total number of canceled rides by customers:
SELECT * FROM canceled_ride_by_customer;
#4. List the top 5 customers who booked the highest number of rides: 
SELECT * FROM TOP_5_CUSTOMER;
#5. Get the number of rides canceled by drivers due to personal and car-related issues:
SELECT * FROM DRIVER_CANCEL_RIDE_Personal_and_Car_related_issue;
SELECT * FROM COUNT_OF_DRIVER_CANCEL_RIDE_PERSONAL_AND_CAR_RELATED_ISSUE;
#6. Find the maximum and minimum driver ratings for prime sedan bookings:
SELECT * FROM ALL_RATING_OF_PRIME_SEDAN_CAR_DRIVERS;
SELECT * FROM MAX_AND_MIN_RATING_OF_PRIME_SEDAN_CAR_DRIVERS;
#7. Retrive all rides where payment was made using UPI:
SELECT * FROM DATA_RELATED_TO_UPI_PAYMENT;
#8. Find the average customer rating per vehicle type:
SELECT * FROM AVERAGE_CUSTOMER_RATING_AS_PER_VEHICLE;
#9. Calculate the total booking value of rides completed successfully:
SELECT * FROM TOTAL_BOOKING_VALUE ;
#10. List all imcomplete rides along with the reason:
SELECT * FROM INCOMPLETE_RIDES_REASON;