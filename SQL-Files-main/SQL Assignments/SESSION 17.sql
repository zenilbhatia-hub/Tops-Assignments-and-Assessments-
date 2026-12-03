-- 1. Write an SQL query using CASE WHEN to classify orders in a 'FoodOrders' table as 'Small', 'Medium', or 
-- 'Large' based on the total_amount: 'Small' for less than 300, 'Medium' for 300 to 999, 
-- and 'Large' for 1000 and above

select * from food_orders;

select 
	order_id,
    user_id,
    round(amount)as Amount,
case 
	when amount < 300 then 'Small'
    when amount between 300 and 999 then 'Medium'
    when amount > 1000 then 'Large'
end as Order_category
from food_orders;

-- 2.Given a 'Movies' table with a 'rating' column (out of 10), write an SQL query that adds a new column 
-- 'popularity' which shows 'Blockbuster' for ratings 8 and above, 'Hit' for 5 to 7.9, and 
-- 'Average' for below 5 using CASE WHEN ELSE END.

select * from movieratings;

select 
	rating_id,
    user_id,
    movie_name,
    rating,
case
	when rating >= 8 then 'Blockbuster'
    when rating between 5 and 7.9 then 'Hit'
    when rating < 5 then 'Avrage'
end as popularity
from movieratings;

-- 3.For a 'FlipkartProducts' table with a 'price' column, write an SQL query to create a 'price_category' 
-- column that bins prices as 'Budget' (below 500), 'Standard' (500 to 2000),
-- and 'Premium' (above 2000) using CASE WHEN.

select * from flipkartorders;

select 
	*,
case 
	when total_amount < 500 then 'Budget' 
    when total_amount between 500 and 2000 then 'Standard'
	when total_amount > 2000 then 'Premium'
end as price_category
from flipkartorders;

-- 4.Write an SQL query for a 'SpotifyTracks' table that uses CASE WHEN to assign a 'duration_label' 
-- column: 'Short' for tracks under 180 seconds, 'Medium' for 180-300 seconds, and 
-- 'Long' for over 300 seconds.<br><br><em><strong>Hint:</strong> 
-- Use multiple WHEN conditions to cover all possible durations.</em>
select 
	*,
case 
	when duration < 180 then 'Short'
    when duration between 180 and 300 then 'Medium'
    when duration > 300 then 'Long'
end as duration_label
from spotify_playlists; 
select * from spotify_playlists