#Assignment 1 

#1st questipon 

select* from customer
where first_name likE 'J%' and active =1;

#2nd question

select* from film where title like '%action%' or description like '%war%';  

#3rd question

select* from customer where last_name not like 'smith'and first_name like '%a';

#4th question

select* from film where rental_rate > 3.0 and replacement_cost is not null;

#5th question

select store_id, count(customer_id)
from customer
where active = 1
group by store_id;

#6th question 

select distinct rating
from film;

#7th question

select rental_duration, count(*), avg(length)
from film
group by rental_duration
having avg(length) >100;

#8 th question

select payment_date, sum(amount)
from payment
group by payment_date
having sum(amount) > 100;

#9 th question 

select * from customer 
where email is null or email like '%org';

#10th question 

select* from film where rating in ('pg', 'g') order by rating desc;

#11th question


select length, count(*) as total_films
from film 
where title like 't%'
group by length
having count(*) > 5;

#12th question 


SELECT a.actor_id, a.first_name, a.last_name,
       COUNT(fa.film_id) AS total_films
FROM actor a
JOIN film_actor fa
ON a.actor_id = fa.actor_id
GROUP BY a.actor_id, a.first_name, a.last_name
HAVING COUNT(fa.film_id) > 10;

#13th quetion

SELECT *
FROM film
ORDER BY rental_rate DESC, length DESC
LIMIT 5;

#question 13


DESCRIBE film;
SELECT * FROM film LIMIT 5;  

#or this

SELECT film_id, title, rental_rate, length
FROM film
ORDER BY rental_rate DESC, length DESC, film_id
LIMIT 5;


#question 14 

select c.customer_id, c.first_name, c.last_name, count(rental_id) as no_of_rentals
from customer as c
join rental as r on c.customer_id = r.customer_id
group by c.customer_id, c.first_name, c.last_name 
order by no_of_rentals desc;

#15 question

SELECT f.title
FROM film f
LEFT JOIN inventory i
ON f.film_id = i.film_id
LEFT JOIN rental r
ON i.inventory_id = r.inventory_id
WHERE r.rental_id IS NULL;
