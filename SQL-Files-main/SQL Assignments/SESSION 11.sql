-- 1.Write a SQL query to display the names and ratings of restaurants (from a table named Restaurants) 
-- where the rating is higher than the average rating of all restaurants in the table.
-- <br><br><em><strong>Hint:</strong> Use a subquery in the WHERE clause to calculate the average rating.</em>
use assignments;

select restaurant_name,
		rating
from restaurants
where rating > (
	select avg(rating)
from restaurants
);

-- 3.Given a Playlists table (playlist_id, user_id, playlist_name) and a Users table (user_id, username), 
-- write a SQL query using a subquery in the FROM clause to show each username and the number of playlists they have created, 
-- displaying only users who have created more playlists than the average number of playlists per user.
-- <br><br><em><strong>Hint:</strong> Use a derived table (subquery in FROM) to count playlists per user,
-- then filter with a subquery in WHERE.</em>

create table users2(
		user_id int primary key,
        username varchar(100)
);

create table playlists2(
		playlist_id int primary key,
        user_id int,
        playlist_name varchar(100),
        foreign key (user_id) references users2(user_id)
);

insert into users2(user_id,username) values
(1, 'Amit'),
(2, 'Priya'),
(3, 'Rahul'),
(4, 'Neha');

insert into playlists2(playlist_id,user_id,playlist_name) values
(101, 1, 'Workout'),
(102, 1, 'Bollywood'),
(103, 1, 'Party'),
(104, 2, 'Chill'),
(105, 2, 'Travel'),
(106, 3, 'Study'),
(107, 4, 'Gym');

-- 4. Suppose you have an Orders table (order_id, user_id, total_amount) for a food delivery app.
--  Write a query to find all user_ids who have placed at least one order with a total_amount greater than the average order amount, 
-- using a subquery in the WHERE clause.

select User_id
from orders1
where amount > (
				select avg(amount) 
                from orders1
);