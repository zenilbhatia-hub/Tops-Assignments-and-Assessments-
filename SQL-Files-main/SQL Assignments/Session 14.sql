-- 1.Given a table Orders with columns (order_id, user_id, order_date, total_amount), 
-- write an SQL query using ROW_NUMBER() to assign a unique sequential number to each order per user, ordered by order_date descending.

use assignments;

select * from flipkartorders;

select 
		order_id,
		user_id, 
        order_date, 
        total_amount,
		row_number() over(partition by user_id order by order_date desc) as order_number
from flipkartorders;

INSERT INTO FlipkartOrders
(order_id, user_id, order_date, total_amount)
VALUES
(11, 101, '2023-06-15', 4500),
(12, 101, '2023-07-10', 7000),
(13, 102, '2023-06-20', 5500);

-- 2.Suppose you have a table called Songs with columns (song_id, artist, streams). 
-- Write an SQL query using RANK() to list each song along with its rank based on streams within each artist.

select * from songs;

select 
		song_id,
        artist_name,
        streams,
        rank() over(partition by artist_name order by streams desc) as song_rank
from songs;

-- 3.For a table named Movies with columns (movie_id, genre, rating), write an SQL query using DENSE_RANK() 
-- to assign a rank to each movie within its genre based on rating, with the highest rating getting rank 1.

select * from movies;

select 
		movie_id, 
        genre,
        rating,
        dense_rank() over(partition by genre order by rating desc) as D_rank
from movies;

-- 4.Imagine a table named Influencers with columns (id, platform, followers). 
-- Write an SQL query to display the top 3 influencers per platform using ROW_NUMBER(), 
-- showing id, platform, followers, and their row number.<br><br><em><strong>Hint:</strong> 
-- Use a subquery or CTE to filter for row numbers less than or equal to 3.</em>

CREATE TABLE Influencers1 (
    id INT PRIMARY KEY,
    platform VARCHAR(50),
    followers INT
);

INSERT INTO Influencers1 (id, platform, followers)
VALUES
(1, 'Instagram', 500000),
(2, 'Instagram', 800000),
(3, 'Instagram', 300000),
(4, 'Instagram', 1000000),
(5, 'Instagram', 600000),

(6, 'YouTube', 900000),
(7, 'YouTube', 1500000),
(8, 'YouTube', 700000),
(9, 'YouTube', 1200000),
(10, 'YouTube', 500000),

(11, 'Facebook', 400000),
(12, 'Facebook', 700000),
(13, 'Facebook', 300000),
(14, 'Facebook', 900000);

select *
from(
SELECT
    id,
    platform,
    followers,
    ROW_NUMBER() OVER(PARTITION BY platform ORDER BY followers DESC ) AS row_num
FROM Influencers1)as ranked	
where row_num <=3