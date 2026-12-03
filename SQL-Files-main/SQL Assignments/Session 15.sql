-- 1. Write an SQL query using the NOW() function to display the current date and time as 'CurrentDateTime' in your result set.

select NOW();

-- 2.Suppose you have a table called Orders with a column order_date (DATE type). 
-- Write a query to display each order's order_date, the year, month, and day as separate columns using 
-- YEAR(), MONTH(), and DAY().

use assignments;

CREATE TABLE OrdersDate (
    order_id INT PRIMARY KEY,
    order_date DATE
);

INSERT INTO OrdersDate (order_id, order_date)
VALUES
(1, '2023-01-15'),
(2, '2023-02-20'),
(3, '2023-05-10'),
(4, '2024-08-25'),
(5, '2024-12-31');

select
	Order_Date,
	year(order_date)as Order_Year,
    month(order_date)as Order_Month,
    day(order_date)as Order_Day
from OrdersDate;

-- 3.Imagine you are building a feature like Zomato's order delivery estimate. 
-- Given a table Deliveries with a column delivery_date, write a query to show delivery_date 
-- and a new column expected_pickup_date which is 2 days before delivery_date using DATE_SUB()

CREATE TABLE Deliveries (
    delivery_id INT PRIMARY KEY,
    delivery_date DATE
);

INSERT INTO Deliveries (delivery_id, delivery_date)
VALUES
(1, '2026-08-10'),
(2, '2026-08-15'),
(3, '2026-08-20'),
(4, '2026-08-25'),
(5, '2026-08-30');

select * from deliveries;

select 
	delivery_date,
    DATE_SUB(delivery_date,interval 2 day) as expected_date
from deliveries;

-- 4.You have a table called Subscriptions with columns user_id, start_date, 
-- and end_date. Write a query to display user_id, start_date, 
-- end_date, and the total number of days of each subscription using DATEDIFF().
-- <br><br><em><strong>Hint:</strong> Use DATEDIFF(end_date, start_date) to get the duration.</em>as

CREATE TABLE Subscriptions (
    user_id INT,
    start_date DATE,
    end_date DATE
);

INSERT INTO Subscriptions (user_id, start_date, end_date)
VALUES
(101, '2026-01-01', '2026-01-10'),
(102, '2026-02-05', '2026-02-20'),
(103, '2026-03-10', '2026-03-25'),
(104, '2026-04-01', '2026-04-30'),
(105, '2026-05-15', '2026-05-20');

select * from subscriptions;

select 
	user_id,
	start_date,
    end_date,
	datediff(end_date,start_date) as Total_Days
from subscriptions;

-- 5.Create an SQL query for a table named AppLogins (columns: user_id, last_login_date) 
-- to find all users who haven't logged in for more than 30 days from today. 
-- Use NOW() and DATEDIFF() in your query.<br><br><em><strong>Constraint:</strong>
--  Only select user_id and last_login_date for users who meet the criteria.</em>

CREATE TABLE AppLogins (
    user_id INT,
    last_login_date DATE
);

INSERT INTO AppLogins (user_id, last_login_date)
VALUES
(101, '2026-08-15'),
(102, '2026-07-10'),
(103, '2026-06-01'),
(104, '2026-08-01'),
(105, '2026-07-01');

select * from applogins;

select 
	user_id,
    last_login_date
from applogins
where datediff(now(),last_login_date) > 30;