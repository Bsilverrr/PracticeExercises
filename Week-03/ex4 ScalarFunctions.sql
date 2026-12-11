-- Warm-up
USE sakila;

SELECT AVG(rental_rate) FROM film;

SELECT title, rental_rate, ROUND(rental_rate) AS rounded_rate
FROM film;

-- Part A: Conversion functions
SELECT rental_id,
       rental_date,
       CAST(rental_date AS DATE) AS rental_day,
       CAST(rental_date AS TIME) AS rental_time
FROM rental
LIMIT 10;

SELECT title,
       CONVERT(rental_rate, CHAR) AS rate_as_text,
       CAST(rental_duration AS DECIMAL(5,2)) AS duration_decimal,
       CAST(rental_rate AS SIGNED) AS rate_as_integer
FROM film
LIMIT 10;

SELECT film_id,
       CONV(film_id, 10, 2)  AS binary_id,
       CONV(film_id, 10, 16) AS hex_id
FROM film
WHERE film_id IN (10, 255);

-- Part B: String functions
SELECT customer_id,
       CONCAT_WS(' ', first_name, last_name)  AS full_name,
       CONCAT_WS(', ', last_name, first_name) AS directory_name,
       LOWER(email) AS clean_email
FROM customer
LIMIT 10;

SELECT title,
       SUBSTRING(title, 1, 3)   AS first_three,
       LOWER(title)             AS lower_title,
       REPLACE(title, ' ', '_') AS file_name,
       REVERSE(title)           AS backwards
FROM film
LIMIT 10;

SELECT TRIM('   Sakila   ')                       AS trimmed,
       INSERT('ACADEMY DINOSAUR', 1, 7, 'MUSEUM') AS inserted,
       STRCMP('ALIEN', 'ZORRO')                   AS compare_1,
       STRCMP('ACE', 'ACE')                       AS compare_2,
       FORMAT(1234567.891, 2)                     AS formatted;

SELECT first_name,
       CONCAT(UPPER(SUBSTRING(first_name, 1, 1)),
              LOWER(SUBSTRING(first_name, 2))) AS proper_first
FROM customer
LIMIT 10;

-- Part C: Date functions
SELECT rental_id,
       rental_date,
       DATE(rental_date)      AS rental_day,
       DAYNAME(rental_date)   AS weekday,
       DAYOFWEEK(rental_date) AS weekday_number,
       DAYOFYEAR(rental_date) AS day_of_year,
       QUARTER(rental_date)   AS quarter
FROM rental
LIMIT 10;

SELECT r.rental_id,
       r.rental_date,
       r.return_date,
       DATEDIFF(r.return_date, r.rental_date) AS days_kept,
       f.rental_duration,
       DATE_ADD(r.rental_date, INTERVAL f.rental_duration DAY) AS due_date
FROM rental r
JOIN inventory i ON i.inventory_id = r.inventory_id
JOIN film f ON f.film_id = i.film_id
LIMIT 10;

SELECT payment_id,
       payment_date,
       DATE_FORMAT(payment_date, '%M %d, %Y')         AS report_date,
       DATE_FORMAT(payment_date, '%m/%d/%Y %h:%i %p') AS us_format,
       DATE_SUB(payment_date, INTERVAL 1 MONTH)       AS one_month_earlier
FROM payment
LIMIT 10;

SELECT CURDATE(), CURTIME(), CURRENT_TIMESTAMP;

-- Part D: NULL-related functions
SELECT rental_id,
       rental_date,
       IFNULL(return_date, 'Not returned') AS return_status
FROM rental
WHERE return_date IS NULL;

SELECT COUNT(*) AS total_rentals,
       SUM(ISNULL(return_date)) AS not_returned
FROM rental;

SELECT title,
       original_language_id,
       language_id,
       COALESCE(original_language_id, language_id) AS display_language
FROM film
LIMIT 10;

SELECT COUNT(*) AS all_films,
       COUNT(NULLIF(rental_rate, 0.99)) AS films_not_099
FROM film;

SELECT payment_id,
       IFNULL(rental_id, 'No rental linked') AS rental_status
FROM payment
WHERE rental_id IS NULL;

-- Part E: Numeric functions
SELECT title,
       replacement_cost,
       rental_rate,
       replacement_cost / rental_rate              AS raw_ratio,
       ROUND(replacement_cost / rental_rate, 2)    AS rounded,
       CEILING(replacement_cost / rental_rate)     AS rentals_to_break_even,
       FLOOR(replacement_cost / rental_rate)       AS floored,
       TRUNCATE(replacement_cost / rental_rate, 1) AS truncated
FROM film
LIMIT 10;

SELECT title,
       rental_rate,
       ROUND(rental_rate - (SELECT AVG(rental_rate) FROM film), 2)
           AS diff_from_avg,
       ABS(ROUND(rental_rate - (SELECT AVG(rental_rate) FROM film), 2))
           AS distance_from_avg
FROM film
LIMIT 10;

SELECT MOD(film_id, 2) AS even_or_odd, COUNT(*) AS films
FROM film
GROUP BY MOD(film_id, 2);

SELECT title, rental_rate,
       GREATEST(rental_rate, 2.99) AS price_with_2_99_minimum
FROM film
LIMIT 10;

SELECT LEAST(4.99, 2.99, 0.99), POW(2, 10), SQRT(144), ROUND(PI(), 4);

SELECT title FROM film ORDER BY RAND() LIMIT 5;

-- G1: First name tag is ABNEY, RAFAEL.
SELECT CONCAT_WS(', ', last_name, first_name) AS directory_name,
       LOWER(email) AS clean_email
FROM customer
ORDER BY last_name, first_name;

-- G2: July had the most rentals with 6,709.
SELECT DATE_FORMAT(rental_date, '%M') AS rental_month, COUNT(*) AS rentals
FROM rental
GROUP BY rental_month
ORDER BY rentals DESC;

-- G3: Due 2005-05-31, returned 2005-05-26, so it was returned on time.
SELECT r.rental_id,
       r.rental_date,
       DATE_ADD(r.rental_date, INTERVAL f.rental_duration DAY) AS due_date,
       r.return_date
FROM rental r
JOIN inventory i ON i.inventory_id = r.inventory_id
JOIN film f ON f.film_id = i.film_id
WHERE r.rental_id = 1;

-- G4: 183 rentals show Not returned.
SELECT rental_id,
       IFNULL(return_date, 'Not returned') AS return_status
FROM rental;

-- G5: ACADEMY DINOSAUR needs 22 rentals to break even.
SELECT title,
       CEILING(replacement_cost / rental_rate) AS rentals_to_break_even
FROM film;

-- P1: Rafael Abney is first on the list.
SELECT CONCAT_WS(' ',
         CONCAT(UPPER(SUBSTRING(first_name, 1, 1)), LOWER(SUBSTRING(first_name, 2))),
         CONCAT(UPPER(SUBSTRING(last_name, 1, 1)),  LOWER(SUBSTRING(last_name, 2)))
       ) AS full_name,
       LOWER(email) AS clean_email
FROM customer
ORDER BY last_name, first_name;

-- P2: 7,269 rentals were returned late.
SELECT COUNT(*) AS late_returns
FROM rental r
JOIN inventory i ON i.inventory_id = r.inventory_id
JOIN film f ON f.film_id = i.film_id
WHERE DATEDIFF(r.return_date, r.rental_date) > f.rental_duration;

-- P3: Tuesday is the busiest weekday with 2,463 rentals.
SELECT DAYNAME(rental_date) AS weekday, COUNT(*) AS rentals
FROM rental
GROUP BY weekday
ORDER BY rentals DESC;

-- P4: Q3 of 2005 brought in the most revenue with $52,446.02.
SELECT YEAR(payment_date) AS yr,
       QUARTER(payment_date) AS qtr,
       FORMAT(SUM(amount), 2) AS revenue
FROM payment
GROUP BY YEAR(payment_date), QUARTER(payment_date)
ORDER BY yr, qtr;

-- P5: The average is 11.17 rentals. 326 films need more than that, and ARABIA DOGMA, BALLROOM MOCKINGBIRD and BONNIE HOLOCAUST are among the films that need the most (31).
SELECT ROUND(AVG(CEILING(replacement_cost / rental_rate)), 2) AS avg_break_even
FROM film;

SELECT title,
       CEILING(replacement_cost / rental_rate) AS rentals_to_break_even
FROM film
WHERE CEILING(replacement_cost / rental_rate) >
      (SELECT AVG(CEILING(replacement_cost / rental_rate)) FROM film)
ORDER BY rentals_to_break_even DESC, title;

-- P6: 183 rentals were never returned, and the longest has been out 177 days.
SELECT rental_id,
       rental_date,
       DATEDIFF('2006-02-14', rental_date) AS days_out
FROM rental
WHERE return_date IS NULL
ORDER BY days_out DESC;

-- P7: The code for film_id 2 is ACE-4.99-2.
SELECT film_id,
       CONCAT_WS('-', UPPER(SUBSTRING(title, 1, 3)), rental_rate, film_id) AS product_code
FROM film;

-- P8: 90 customers made a payment over $10 in Q3 of 2005.
SELECT COUNT(*) AS q3_big_spenders
FROM customer
WHERE customer_id IN (
    SELECT customer_id
    FROM payment
    WHERE YEAR(payment_date) = 2005
      AND QUARTER(payment_date) = 3
      AND amount > 10
);

-- P9: Rentals are kept 5.03 days on average, and 7,161 rentals were kept longer than that.
SELECT ROUND(AVG(DATEDIFF(return_date, rental_date)), 2) AS avg_days_kept
FROM rental;

SELECT COUNT(*) AS kept_longer_than_avg
FROM rental
WHERE DATEDIFF(return_date, rental_date) >
      (SELECT AVG(DATEDIFF(return_date, rental_date)) FROM rental);