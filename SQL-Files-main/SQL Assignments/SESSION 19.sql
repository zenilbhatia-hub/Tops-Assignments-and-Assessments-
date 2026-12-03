-- 1. Run a SELECT query on a large 'orders' table (at least 10,000 rows) to find all orders for a specific user_id and 
-- measure the query execution time.
select *
from order1
where user_id = 101;
-- 2. Create an index on the user_id column of the 'orders' table and re-run the same SELECT query to measure the new execution time.<br><br><em><strong>Hint:</strong> Use CREATE INDEX idx_user_id ON orders(user_id); and compare the times before and after.</em>
create index idx_user_id
on orders(order_id);
select *
from order1
where order_id = 1;
-- 3. Use the EXPLAIN PLAN command to analyze how your SELECT query runs before and after adding the index, and write down the key differences you observe in the output.
create index idx_user_id on order1(user_id);

explain
select *
from order1
where user_id = 101;
-- Before adding the index, the query may perform a full table scan. After adding idx_user_id, MySQL can use the index to find matching rows more efficiently, reducing the number of rows examined.

-- 4. Write a query for a 'products' table that avoids a full table scan by using an index on the 'category' column to fetch all products in a specific category.
create index idx_category on products(category);
select *
from products
where category = 'electronics';
explain
select *
from products
where category = 'electronics';
-- 5. Suppose your SELECT query on the 'orders' table is still slow even after adding an index. Use EXPLAIN PLAN and research at least one more optimization technique (other than indexing) using an AI tool like ChatGPT or Copilot, and describe how you would apply it.
explain
select *
from order1
where user_id = 101;
select order_id, order_amount
from order1
where user_id = 101;