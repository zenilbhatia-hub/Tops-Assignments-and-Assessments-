-- 1.Write an SQL query using CONCAT to combine first_name and last_name columns 
-- from a users table into a single full_name column and display the result.
use assignments;

CREATE TABLE UsersName (
    user_id INT,
    first_name VARCHAR(50),
    last_name VARCHAR(50)
);

INSERT INTO UsersName (user_id, first_name, last_name)
VALUES
(1, 'Amit', 'Sharma'),
(2, 'Priya', 'Patel'),
(3, 'Rahul', 'Mehta'),
(4, 'Neha', 'Shah'),
(5, 'Karan', 'Joshi');

select 
	concat(first_name, ' ', last_name) as full_name
from usersname;

-- 2.Given a table called playlists with a column song_title, 
-- write a query to display all song titles in uppercase using the UPPER function.

select * from playlists;

select 
	upper(song_title)as Songs
from playlists;

-- 3.You have a table food_items with a column item_code that sometimes contains extra spaces at the beginning or end.
--  Write an SQL query to select item_code values after removing all leading and trailing spaces using TRIM.

CREATE TABLE food_items (
    item_id INT,
    item_code VARCHAR(50)
);

INSERT INTO food_items (item_id, item_code)
VALUES
(1, '  PIZZA101'),
(2, 'BURGER202  '),
(3, '  PASTA303  '),
(4, 'SANDWICH404'),
(5, '  BIRYANI505  ');

select 
	trim(item_code) as item_code
from food_items;

-- 4.In a table called movies, the column imdb_id contains codes like 'tt1234567'. 
-- Write a query to extract just the numeric part (the last 7 characters) using RIGHT and display it as movie_number.
-- <br><br><em><strong>Hint:</strong> Use RIGHT(imdb_id, 7) to get the numeric part.</em>

CREATE TABLE movie (
    movie_id INT,
    imdb_id VARCHAR(20)
);

INSERT INTO movie (movie_id, imdb_id)
VALUES
(1, 'tt1234567'),
(2, 'tt7654321'),
(3, 'tt9876543'),
(4, 'tt1122334'),
(5, 'tt5566778');

select 
	imdb_id,
    right(imdb_id,7) as movie_number
from movie;

-- 5.A products table has a column sku_code where some entries use dashes (e.g. 'MOB-123-XY'). 
-- Write an SQL query to replace all dashes '-' with underscores '_' in sku_code using the 
-- REPLACE function and display the updated codes.

CREATE TABLE product (
    product_id INT,
    sku_code VARCHAR(50)
);

INSERT INTO product (product_id, sku_code)
VALUES
(1, 'MOB-123-XY'),
(2, 'LAP-456-AB'),
(3, 'TV-789-CD'),
(4, 'TAB-321-EF'),
(5, 'CAM-654-GH');

SELECT
    sku_code,
    replace(sku_code,'-','_') as Updated_code
FROM products;

SELECT
    sku_code,
    REPLACE(sku_code, '-', '_') AS Updated_code
FROM products;