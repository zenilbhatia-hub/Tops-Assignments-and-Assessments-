-- 1.Create a SQL view named TopRatedRestaurants that selects the restaurant name, average rating, 
-- and total number of reviews from a table of Zomato-style restaurant reviews, 
-- showing only restaurants with an average rating above 4.0.

create view TopRatedRestaurants as 
select 
	restaurant_name,
    avg(rating) as Rating,
    count(*) as total_reviews
from zomato_reviews
group by restaurant_name
having avg(rating) > 4.0;

select * from TopRatedRestaurants;

-- 2.Update the TopRatedRestaurants view to also include the city column from the original restaurants table
--  by joining the relevant tables.<br><br><em><strong>Hint:</strong> 
-- Use an INNER JOIN to combine data from both tables in your view definition.</em>

create or replace view topratedrestaurants as
select
    r.restaurant_name,
    r.city,
    avg(z.rating) as average_rating,
    count(*) as total_reviews
from zomato_reviews as z
inner join restaurants as r
    on z.restaurant_name = r.restaurant_name
group by
    r.restaurant_name,
    r.city
having avg(z.rating) > 4.0;

select * from topratedrestaurants;

-- 4.Create a view called DailyOrderSummary that shows, for each date, the total number of food orders and 
-- the total revenue from a Swiggy-style orders table. Ensure the view only includes dates from 
-- the last 30 days.<br><br><em><strong>Constraint:</strong> 
-- Use WHERE and GROUP BY clauses in your view definition.</em>

create view dailyordersummary as
select
    order_date,
    count(*) as total_orders,
    sum(total_amount) as total_revenue
from swiggyorders
where order_date >= date_sub(curdate(), interval 30 day)
group by order_date;

select * from  dailyordersummary;

-- 5.List 3 good practices you should follow when creating SQL views for analytics dashboards, 
-- and for each, give a one-line example related to a Flipkart sales reporting scenario.

1.Use only required columns
Example: Show only order_date, total_orders, and total_revenue for Flipkart sales.

2.Use meaningful view names
Example: FlipkartDailySales clearly describes the view.

3.Optimize performance
Example: Aggregate large Flipkart sales data before displaying it on the dashboard.