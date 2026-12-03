-- 1.Create a table called Orders with columns: order_id, user_id, order_amount, and app_name (e.g., 'Zomato', 'Swiggy', 'Flipkart').
-- Insert at least 10 sample records with different users and apps. Write an SQL query using the OVER() 
-- function to display each order's amount along with the total order amount for all orders.
use assignments;
CREATE TABLE Order1 (
    order_id INT PRIMARY KEY,
    user_id INT,
    order_amount DECIMAL(10,2),
    app_name VARCHAR(50)
);
	
INSERT INTO Order1 (order_id, user_id, order_amount, app_name)
VALUES
(1, 101, 500.00, 'Zomato'),
(2, 102, 750.00, 'Swiggy'),
(3, 103, 1200.00, 'Flipkart'),
(4, 101, 300.00, 'Zomato'),
(5, 104, 900.00, 'Swiggy'),
(6, 105, 1500.00, 'Flipkart'),
(7, 102, 450.00, 'Zomato'),
(8, 106, 800.00, 'Swiggy'),
(9, 107, 2000.00, 'Flipkart'),
(10, 103, 650.00, 'Zomato');

select order_id,
		user_id, 
        order_amount,
        app_name,
		sum(order_amount) over() as total_order_amount
from Order1;

-- 2.Using the Orders table, write an SQL query to show each user's order_id, order_amount,
 -- and the average order_amount for that user using the OVER(PARTITION BY user_id) clause.<br><br><em><strong>Hint:</strong>
 -- Use AVG(order_amount) OVER(PARTITION BY user_id) to get the per-user average.</em>
	SELECT
    name,
    dept,
    salary,
    AVG(salary) OVER(PARTITION BY dept) AS dept_avg
FROM employees;

select 
		user_id,
		order_id, 
        order_amount,
		round(avg(order_amount) over(partition by user_id)) as User_AVG
from Order1;

-- 3.Suppose you have a table called Playlist with columns: song_id, user_id, and duration_sec. 
-- Write an SQL query to display each song's duration, and the total duration of songs added by each user using SUM(duration_sec) 
-- OVER(PARTITION BY user_id).

select * from spotify_playlists;

select 
		song_id, 
        user_id,
        duration,
        sum(duration) over(partition by user_id) as total_duration
from spotify_playlists;

-- 4.Given a table named MovieRatings with columns: rating_id, user_id, movie_name, and rating (1-5),
-- write an SQL query to show each rating, the average rating per movie, and the difference between the user's rating and the movie's 
-- average rating using window functions.<br><br><em><strong>Hint:</strong> Use AVG(rating) OVER(PARTITION BY movie_name)
-- and subtract it from the user's rating.</em>

CREATE TABLE MovieRatings (
    rating_id INT PRIMARY KEY,
    user_id INT,
    movie_name VARCHAR(100),
    rating DECIMAL(2,1)
);

INSERT INTO MovieRatings (rating_id, user_id, movie_name, rating)
VALUES
(1, 101, '3 Idiots', 5.0),
(2, 102, '3 Idiots', 4.0),
(3, 103, '3 Idiots', 4.5),

(4, 104, 'Dangal', 5.0),
(5, 105, 'Dangal', 4.0),
(6, 106, 'Dangal', 4.5),

(7, 107, 'RRR', 4.0),
(8, 108, 'RRR', 5.0),
(9, 109, 'RRR', 4.5);	

select 
		rating_id,
        user_id,
        movie_name,
        rating,
        avg(rating) over(partition by movie_name) as Movie_avg_rating,
        rating - avg(rating) over(partition by movie_name) as Diffrence
from MovieRatings;