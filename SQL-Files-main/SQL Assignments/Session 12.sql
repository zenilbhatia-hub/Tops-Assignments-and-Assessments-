-- 1. Write an SQL query using the WITH clause to create a temporary result set called TopArtists that selects the top 3 most-followed artists 
-- from a table SpotifyArtists (columns: artist_id, name, followers), then select all rows from TopArtists.
use assignments;
select * from spotifyartists;

with TopArtists as(
					select *
                    from spotifyartists
                    order by followers desc
                    limit 3
)
select 	* from TopArtists;

-- 2.Using a table named FlipkartOrders (columns: order_id, user_id, order_date, total_amount), 
-- write a query with a CTE called MonthlyTotals that calculates the total sales amount for each month in 2023, 
-- then select the month with the highest total sales from MonthlyTotals.<br><br><em><strong>Hint:</strong> 
-- Use EXTRACT(MONTH FROM order_date) or DATE_FORMAT(order_date, '%m') depending on your SQL dialect.</em>
select * from flipkartorders;
with MonthlyOrders as (
						select
                        month (order_date) as month,
                        sum(total_amount) as total_sales
                        from flipkartorders
                        where year (order_date) = 2023
                        group by order_date
)

select * from monthlyorders
ORDER BY total_sales DESC
LIMIT 1;

-- 3.Create a recursive CTE to generate a list of dates for the next 7 days starting from today in a table called CalendarDays 
-- (columns: day\_date).\<br>\<br>\<em>\<strong>Hint:\</strong> Use UNION ALL inside your CTE and limit recursion to 7 levels.\</em

WITH RECURSIVE CalendarDays AS (
    SELECT CURDATE() AS day_date

    UNION ALL

    SELECT day_date + INTERVAL 1 DAY
    FROM CalendarDays
    WHERE day_date < CURDATE() + INTERVAL 6 DAY
)
SELECT *
FROM CalendarDays;

-- 4.Given a table called ZomatoRestaurants (columns: id, name, city, rating), use a CTE to find the average rating for each city, 
-- then select all restaurants in cities where the average rating is above

WITH CityRatings AS (
    SELECT
        city,
        AVG(rating) AS avg_rating
    FROM zomato_reviews
    GROUP BY city
)
SELECT
    z.id,
    z.name,
    z.city,
    z.rating
FROM zomato_reviews AS z
JOIN CityRatings AS c
ON z.city = c.city
WHERE c.avg_rating > 4.5;

-- 5.Use ChatGPT or Copilot to help you write an SQL query with a CTE that, given a table IPLMatches 
-- (columns: match_id, team, runs, match_year), calculates the total runs scored by each team in 2023 and lists only teams with more than 2000 runs.

CREATE TABLE IPLMatches (
    match_id INT PRIMARY KEY,
    team VARCHAR(50),
    runs INT,
    match_year INT
);

INSERT INTO IPLMatches (match_id, team, runs, match_year)
VALUES
(1, 'MI', 550, 2023),
(2, 'MI', 600, 2023),
(3, 'MI', 700, 2023),
(4, 'MI', 400, 2023),

(5, 'CSK', 500, 2023),
(6, 'CSK', 650, 2023),
(7, 'CSK', 550, 2023),
(8, 'CSK', 450, 2023),

(9, 'RCB', 450, 2023),
(10, 'RCB', 500, 2023),
(11, 'RCB', 400, 2023),
(12, 'RCB', 350, 2023),

(13, 'GT', 600, 2023),
(14, 'GT', 550, 2023),
(15, 'GT', 500, 2023),
(16, 'GT', 450, 2023),

(17, 'MI', 700, 2022),
(18, 'CSK', 800, 2022);

select * from iplmatches;

with teamruns as(
				select
						team,
                        sum(runs) as Total_runs
                        from IPLMatches
                        where match_year = 2023
                        group by team
)
select * from teamruns
where total_runs > 2000;