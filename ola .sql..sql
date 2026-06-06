USE ola;

# 1. Retrieve all successful bookings:
CREATE VIEW Successful_Bookings as 
SELECT * FROM bookings
WHERE Bookings_status ="Success";

SELECT * FROM Successful_Bookings;




# 2. Find the average ride distance for each vehicle type:
CReate view ride_distance_for_each_vehicle as 
SELECT Vehicle_Type,AVG (Ride_Distance)  
as avg_distance FROM bookings
group by Vehicle_Type;

select * from ride_distance_for_each_vehicle;



#3. Get the total number of canceled rides by customers:
create view canceled_rides_by_customers AS
select count(*) from bookings
WHERE  Bookings_status = "canceled by customer";

select * from canceled_rides_by_customers ;



# 4. List the top 5 customers who booked the highest number of rides:
create View top_5_customers as
select customer_ID, count(booking_ID) as total_rides
from bookings
group by Customer_ID
order by total_rides DESC LIMIT 5;

select * from top_5_customers;



# 5. Get the number of rides cancelled by drivers due to personal and car-related issues:
create view Canceled_Rides_by_Driver_p_c_issue as 
select count(*) from bookings 
where Canceled_Rides_by_Driver ='personal & car related issue';

select * from Canceled_Rides_by_Driver_p_c_issue;




# 6. Find the maximum and minimum driver ratings for Prime Sedan bookings:
Create View Max_Min_Driver_Rating As
SELECT MAX(Driver_Ratings) as max_rating,
MIN(Driver_Ratings) as min_rating
FROM bookings WHERE Vehicle_Type ='Prime Sedan';




# 7. Retrieve all rides where payment was made using UPI:
Create View UPI_Payment As
SELECT * FROM bookings
WHERE Payment_Method = 'UPI';

Select * from UPI_Payment;


# 8. Find the average customer rating per vehicle type:
Create View AVG_Customer_Rating As
SELECT Vehicle_Type, AVG(Customer_Rating) as avg_customer_rating
FROM bookings
GROUP BY Vehicle_Type;
select * from AVG_Customer_Rating;



# 9. Calculate the total booking value of rides completed successfully:
Create View total_successful_ride_value As
SELECT SUM(Booking_Value) as total_successful_ride_value
FROM bookings
WHERE Bookings_status ='Success';

select * from total_successful_ride_value;



# 10. List all incomplete rides along with the reason:
Create View Incomplete_Rides_ As
SELECT Booking_ID, Incomplete_Rides_Reason
FROM bookings
WHERE Incomplete_Rides ='Yes';

select * from Incomplete_Rides_ ;


Retrieve All Answers
#1. Retrieve all successful bookings:
Select * From Successful_Bookings;
#2. Find the average ride distance for each vehicle type:
Select * from ride_distance_for_each_vehicle;
#3. Get the total number of cancelled rides by customers:
select * from canceled_rides_by_customers ;
#4. List the top 5 customers who booked the highest number of rides:
Select * from Top_5_Customers;
#5. Get the number of rides cancelled by drivers due to personal and car-related issues:
select * from Canceled_Rides_by_Driver_p_c_issue;
#6. Find the maximum and minimum driver ratings for Prime Sedan bookings:
Select * from Max_Min_Driver_Rating;
#7. Retrieve all rides where payment was made using UPI:
Select * from UPI_Payment;
#8. Find the average customer rating per vehicle type:
Select * from AVG_Cust_Rating;
#9. Calculate the total booking value of rides completed successfully:
Select * from total_successful_ride_value;
#10. List all incomplete rides along with the reason:
Select * from Incomplete_Rides_Reason;



