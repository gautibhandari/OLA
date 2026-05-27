 
 create database OLADATA
 use oladata
 select * from Ola

-- SQL Questions:
--OLA Data Analyst Project

--1. Retrieve all successful bookings:
create view successfull_bookings as
select * from ola
where booking_status ='Success'

select * from successfull_bookings


--2. Find the average ride distance for each vehicle type:
create view avg_distance_by_each_vechile as
select vehicle_type, avg(ride_distance) as AVG_RIDE from ola
group by vehicle_type 

select * from avg_distance_by_each_vechile


--3. Get the total number of cancelled rides by customers:
create view cancled_by_customer as
select count(*) as total_no_of_cancled_ride from ola 
where booking_status = 'Canceled by Customer'

select *  from cancled_by_customer

--4. List the top 5 customers who booked the highest number of rides:
create view Top_5_customers as
select top 5 customer_id, count(booking_id) as total_rides   from ola
group by customer_id
order by total_rides desc

select *  from Top_5_customers


--5. Get the number of rides cancelled by drivers due to personal and car-related issues:
create view cancledDriver as
select count(*) as total_cancled_ride_by_driver from ola 
where canceled_rides_by_driver ='Personal & Car related issue'

select * from cancledDriver

--6. Find the maximum and minimum driver ratings for Prime Sedan bookings:
create view Rating_by_prime_sedan as
select vehicle_type, min(customer_rating) as min_rating, max(customer_rating) as max_rating
from ola
where vehicle_type = 'Prime Sedan'
group by vehicle_type

select * from Rating_by_prime_sedan


--7. Retrieve all rides where payment was made using UPI:
select * from ola
where Payment_method = 'UPI'


--8. Find the average customer rating per vehicle type:
select vehicle_type, avg(Customer_rating) as CUstomee_rating
from ola
group by vehicle_type


--9. Calculate the total booking value of rides completed successfully:
select sum(booking_value) as total from ola
where booking_status = 'Success'



--10. List all incomplete rides along with the reason
select booking_id, incomplete_rides_reason from ola
where incomplete_rides = 1


select * from ola