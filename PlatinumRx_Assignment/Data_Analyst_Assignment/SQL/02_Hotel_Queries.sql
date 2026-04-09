-- 02_Hotel_Queries.sql

-- Q1: Last booked date
-- 02_Hotel_Queries.sql


-- Q1: Get the last booked room details
SELECT *
FROM bookings
ORDER BY booking_date DESC
LIMIT 1;



-- Q2: Total billing for bookings in November 2021
SELECT 
    b.booking_id,
    SUM(bc.quantity * i.rate) AS total_amount
FROM bookings b
JOIN booking_commercials bc 
    ON b.booking_id = bc.booking_id
JOIN items i 
    ON bc.item_id = i.item_id
WHERE b.booking_date BETWEEN '2021-11-01' AND '2021-11-30'
GROUP BY b.booking_id;



-- Q3: Bookings where total bill is greater than 1000
SELECT 
    b.booking_id,
    SUM(bc.quantity * i.rate) AS total_amount
FROM bookings b
JOIN booking_commercials bc 
    ON b.booking_id = bc.booking_id
JOIN items i 
    ON bc.item_id = i.item_id
GROUP BY b.booking_id
HAVING SUM(bc.quantity * i.rate) > 1000;



-- Q4: Most ordered item (based on total quantity)
SELECT 
    i.item_name,
    SUM(bc.quantity) AS total_quantity
FROM booking_commercials bc
JOIN items i 
    ON bc.item_id = i.item_id
GROUP BY i.item_name
ORDER BY total_quantity DESC
LIMIT 1;



-- Q5: Second highest bill (without window function)
SELECT 
    b.booking_id,
    SUM(bc.quantity * i.rate) AS total_amount
FROM bookings b
JOIN booking_commercials bc 
    ON b.booking_id = bc.booking_id
JOIN items i 
    ON bc.item_id = i.item_id
GROUP BY b.booking_id
ORDER BY total_amount DESC
LIMIT 1 OFFSET 1;