/*
Ex1C - Workbench Readiness Check
Name: Brandon Silverio   Date: 10/20/2026
Q1: The tile shows localhost:3306 and it logs in as root.
Q2: The plus icon next to MySQL Connections. The wrench icon next to it manages existing connections.
Q3: 1 Navigator, 2 Information, 3 Query Editor, 4 Output, 5 SQL Additions. We will not use SQL Additions in this course.
Q4: Login User: root. Port: 3306. Server Version: 8.0
Q5: Server Status and Data Export.
Q6: SMALLINT UNSIGNED. AI means auto-increment (MySQL fills in the next number automatically). PK means primary key (it uniquely identifies each row).
Q7: Columns are actor_id, film_id and last_update. It has two foreign keys, one pointing to the actor table and one pointing to the film table.
Q8: A new tab opened that ran SELECT * FROM sakila.film_actor and showed the rows in a Result Grid. The Output pane logged the query and the number of rows returned.
Q9: 200 rows. I found it in the output pane message column ("200 row(s) returned").
Q10: USE sakila, SELECT * FROM actor and SELECT * FROM sakila.film succeeded (green checks). The actr line failed: Error Code: 1146. Table 'sakila.actr' doesn't exist. After fixing the typo, all four statements succeeded.
Q11: Each record prints as its own block with one column: value pair per line instead of a table. Useful for wide tables or for copying one record into notes.
Q12: AKROYD.
Q13: 3 actors match: JENNIFER DAVIS and two named SUSAN DAVIS.
Q14: VARCHAR(45): meaning text up to 45 characters.
*/

USE sakila;
SELECT * FROM actor;
SELECT * FROM sakila.film;
SELECT * FROM actor;