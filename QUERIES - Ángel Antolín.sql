USE sakila;
 
-- 1. ¿Cuántos apellidos de actores distintos hay?
SELECT COUNT(DISTINCT last_name) AS distinct_last_names
FROM actor;
-- RESPUESTA: 121
 
-- 2. ¿En cuántos idiomas diferentes se produjeron originalmente las películas?
SELECT COUNT(DISTINCT language_id) AS num_languages
FROM film;
-- RESPUESTA: 1
 
-- 3. ¿Cuántas películas se estrenaron con clasificación "PG-13"?
SELECT COUNT(*) AS pg13_movies
FROM film
WHERE rating = 'PG-13';
-- RESPUESTA: 223
 
-- 4. Consigue 10 de las películas más largas del 2006.
SELECT title, release_year, length
FROM film
WHERE release_year = 2006
ORDER BY length DESC
LIMIT 10;
 
-- 5. ¿Cuántos días lleva funcionando la empresa?
SELECT DATEDIFF(MAX(rental_date), MIN(rental_date)) AS days_operating
FROM rental;
-- RESPUESTA: 266
 
-- 6. Mostrar información de alquiler con columnas adicionales por mes y día laborable. Obtener 20 resultados.
SELECT rental_id,
       rental_date,
       MONTH(rental_date) AS rental_month,
       DAYNAME(rental_date) AS rental_day
FROM rental
LIMIT 20;
 
-- 7. Agregar columna day_type (‘weekend’ o ‘workday’)
SELECT rental_id,
       rental_date,
       DAYNAME(rental_date) AS rental_day,
       CASE 
           WHEN DAYOFWEEK(rental_date) IN (1,7) THEN 'weekend'
           ELSE 'workday'
       END AS day_type
FROM rental
LIMIT 20;
 
-- 8. ¿Cuántos alquileres hubo en el último mes de actividad?
SELECT COUNT(*) AS rentals_last_month
FROM rental
WHERE MONTH(rental_date) = (
    SELECT MONTH(MAX(rental_date)) FROM rental
)
AND YEAR(rental_date) = (
    SELECT YEAR(MAX(rental_date)) FROM rental
);
-- RESPUESTA: 182
 
-- 9. ¿Cuántas películas hay por categoría?
SELECT c.name AS category, COUNT(fc.film_id) AS num_movies
FROM film_category fc
JOIN category c ON fc.category_id = c.category_id
GROUP BY c.name;
 
-- 10. Ingresos totales por cliente
SELECT customer_id, SUM(amount) AS total_spent
FROM payment
GROUP BY customer_id
ORDER BY total_spent DESC;
 
-- 11. Número de películas estrenadas cada año
SELECT release_year, COUNT(*) AS num_movies
FROM film
GROUP BY release_year
ORDER BY release_year;
 
-- 12. Actores en cada película
SELECT film_id, COUNT(actor_id) AS num_actors
FROM film_actor
GROUP BY film_id;
 
-- 13. Pagos promedio por tienda
SELECT s.store_id, AVG(p.amount) AS avg_payment
FROM payment p
JOIN staff st ON p.staff_id = st.staff_id
JOIN store s ON st.store_id = s.store_id
GROUP BY s.store_id;
 
-- 14. Categorías con más de 10 películas
SELECT c.name, COUNT(fc.film_id) AS num_movies
FROM film_category fc
JOIN category c ON fc.category_id = c.category_id
GROUP BY c.name
HAVING COUNT(fc.film_id) > 10;
 
-- 15. Clientes con más de 5 pagos
SELECT customer_id, COUNT(*) AS num_payments
FROM payment
GROUP BY customer_id
HAVING COUNT(*) > 5;
 
-- 16. Años con pago promedio mayor a 20
SELECT YEAR(payment_date) AS year, AVG(amount) AS avg_payment
FROM payment
GROUP BY YEAR(payment_date)
HAVING AVG(amount) > 20;
 
-- 17. Películas con más de 3 actores
SELECT film_id, COUNT(actor_id) AS num_actors
FROM film_actor
GROUP BY film_id
HAVING COUNT(actor_id) > 3;
 
-- 18. Clasificaciones de películas
SELECT DISTINCT rating
FROM film;
 
-- 19. Años de liberación
SELECT DISTINCT release_year
FROM film
ORDER BY release_year;
 
-- 20. Películas con ARMAGEDDON en el título
SELECT title
FROM film
WHERE title LIKE '%ARMAGEDDON%';
 
 
-- 21. Películas con APOLLO en el título
SELECT title
FROM film
WHERE title LIKE '%APOLLO%';
 
-- 22. Películas cuyo título termina en APOLLO
SELECT title
FROM film
WHERE title LIKE '%APOLLO';
 
-- 23. Películas con la palabra DATE en el título
SELECT title
FROM film
WHERE title LIKE '%DATE%';
 
-- 24. 10 películas con el título más largo
SELECT title, LENGTH(title) AS title_length
FROM film
ORDER BY title_length DESC
LIMIT 10;
 
-- 25. 10 de las películas más largas
SELECT title, length
FROM film
ORDER BY length DESC
LIMIT 10;
 
-- 26. ¿Cuántas películas incluyen Behind the Scenes?
SELECT COUNT(*) AS num_movies
FROM film
WHERE special_features LIKE '%Behind the Scenes%';
 
-- 27. Lista de películas ordenadas por año de estreno y título
SELECT release_year, title
FROM film
ORDER BY release_year, title;