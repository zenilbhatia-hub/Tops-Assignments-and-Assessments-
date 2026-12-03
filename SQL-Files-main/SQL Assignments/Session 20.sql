-- 1.Download a sample IPL match data CSV file and load it into a new SQL table called ipl_matches using your preferred SQL tool (MySQL Workbench, DBeaver, or Azure Data Studio).
select * from matches;

-- 2.Write a SQL query to select all matches where the team 'Mumbai Indians' played, then export the query results as a CSV file named mi_matches.csv.

select *
from matches
where team1 = 'Mumbai Indians'
   or team2 = 'Mumbai Indians';