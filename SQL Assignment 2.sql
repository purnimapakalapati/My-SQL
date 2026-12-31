
#Assignment 2 questions

#duplicate

SELECT first_name, last_name, email, address_id, COUNT(*)
FROM customer
GROUP BY first_name, last_name, email, address_id
HAVING COUNT(*) > 1;

#count letter a 


SELECT SUM(
    LENGTH(description) - LENGTH(REPLACE(LOWER(description), 'a', ''))
) AS total_a
FROM film;

#vowels

SELECT
SUM(LENGTH(LOWER(description)) - LENGTH(REPLACE(LOWER(description), 'a', ''))) AS a_count,
SUM(LENGTH(LOWER(description)) - LENGTH(REPLACE(LOWER(description), 'e', ''))) AS e_count,
SUM(LENGTH(LOWER(description)) - LENGTH(REPLACE(LOWER(description), 'i', ''))) AS i_count,
SUM(LENGTH(LOWER(description)) - LENGTH(REPLACE(LOWER(description), 'o', ''))) AS o_count,
SUM(LENGTH(LOWER(description)) - LENGTH(REPLACE(LOWER(description), 'u', ''))) AS u_count
FROM film;


# by month

SELECT c.customer_id, c.first_name, c.last_name,
       YEAR(p.payment_date) AS payment_year,
       MONTH(p.payment_date) AS payment_month,
       SUM(p.amount) AS total_payment
FROM customer c
JOIN payment p
ON c.customer_id = p.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name,
         YEAR(p.payment_date), MONTH(p.payment_date)
ORDER BY c.customer_id;



#by year

SELECT c.customer_id, c.first_name, c.last_name,
       YEAR(p.payment_date) AS payment_year,
       SUM(p.amount) AS total_payment
FROM customer c
JOIN payment p
ON c.customer_id = p.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name,
         YEAR(p.payment_date)
ORDER BY c.customer_id;



#by week 

SELECT c.customer_id, c.first_name, c.last_name,
       YEARWEEK(p.payment_date, 1) AS payment_week,
       SUM(p.amount) AS total_payment
FROM customer c
JOIN payment p
ON c.customer_id = p.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name,
         YEARWEEK(p.payment_date, 1)
ORDER BY c.customer_id;

# by leap year


SELECT
CASE
    WHEN MOD(2024, 400) = 0 THEN 'Leap Year'
    WHEN MOD(2024, 100) = 0 THEN 'Not a Leap Year'
    WHEN MOD(2024, 4) = 0 THEN 'Leap Year'
    ELSE 'Not a Leap Year'
END AS result;


# date remaining


SELECT DATEDIFF(
    CONCAT(YEAR(CURDATE()), '-12-31'),
    CURDATE()
) AS days_remaining;


#quarter each

SELECT payment_id, customer_id, payment_date,
       QUARTER(payment_date) AS quarter_number
FROM payment;


