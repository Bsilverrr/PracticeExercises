-- Warm-up
USE sakila;
SELECT COUNT(*) FROM film;
SELECT AVG(rental_rate) FROM film;
-- Example 1: Films that cost more than the average rental rate
-- Step 1
SELECT AVG(rental_rate)
FROM film;
-- Step 2
USE sakila;
SELECT title, rental_rate
FROM film
WHERE rental_rate > (
    SELECT AVG(rental_rate)
    FROM film
);
-- Example 2: Customers who made a payment greater than $10
-- Step 1
SELECT customer_id
FROM payment
WHERE amount > 10;
-- Step 2
SELECT first_name, last_name
FROM customer
WHERE customer_id IN (
    SELECT customer_id
    FROM payment
    WHERE amount > 10
);
-- Changing IN to =
-- SELECT first_name, last_name FROM customer WHERE customer_id = (SELECT customer_id FROM payment WHERE amount > 10);  -- Error Code: 1242. Subquery returns more than 1 row
-- Compare: subquery vs. JOIN
SELECT c.first_name, c.last_name
FROM customer c
JOIN payment p ON p.customer_id = c.customer_id
WHERE p.amount > 10;

-- G1
SELECT title, rental_rate
FROM film
WHERE rental_rate < (
    SELECT AVG(rental_rate)
    FROM film
);

-- G2
SELECT title, rental_rate
FROM film
WHERE rental_rate > (
    SELECT AVG(rental_rate)
    FROM film
)
ORDER BY rental_rate DESC, title;

-- G3
SELECT AVG(replacement_cost)
FROM film;

SELECT title, replacement_cost
FROM film
WHERE replacement_cost > (
    SELECT AVG(replacement_cost)
    FROM film
);
-- G4
SELECT first_name, last_name
FROM customer
WHERE customer_id NOT IN (
    SELECT customer_id
    FROM payment
    WHERE amount > 10
);

-- G5
SELECT store_id, first_name, last_name
FROM customer
WHERE customer_id IN (
    SELECT customer_id
    FROM payment
    WHERE amount > 10
)
ORDER BY store_id;

-- P1
SELECT AVG(length)
FROM film;
SELECT title, length
FROM film
WHERE length > (
    SELECT AVG(length)
    FROM film
);

-- P2
SELECT title, rental_rate
FROM film
WHERE rating = 'PG-13'
  AND rental_rate > (
    SELECT AVG(rental_rate)
    FROM film
);

-- P3
SELECT MAX(amount)
FROM payment;
SELECT first_name, last_name
FROM customer
WHERE customer_id IN (
    SELECT customer_id
    FROM payment
    WHERE amount = (
        SELECT MAX(amount)
        FROM payment
    )
);

-- P4
SELECT title, rental_rate
FROM film
WHERE rental_rate > (
    SELECT AVG(rental_rate)
    FROM film
)
  AND film_id IN (
    SELECT film_id
    FROM film_category
    WHERE category_id = (
        SELECT category_id
        FROM category
        WHERE name = 'Action'
    )
);
-- P5
-- Q: The manager wants short comedy films to promote on weeknights:
-- Comedy films that shorter than the average film length. How many are there?
SELECT title, length
FROM film
WHERE length < (
    SELECT AVG(length)
    FROM film
)
  AND film_id IN (
    SELECT film_id
    FROM film_category
    WHERE category_id = (
        SELECT category_id
        FROM category
        WHERE name = 'Comedy'
    )
);
-- Answer: 30

-- Exit ticket
-- 1. The inner query runs first. 
-- 2. Use > when the subquery returns one value. Use IN when it returns a list.
-- 3. The subquery recalculates every time the query runs so the answer will stay correct when the data changes. A typed number gets outdated.
-- 4. Find every product priced higher than the average price.