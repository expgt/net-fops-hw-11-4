#---1---#


SELECT 
    CONCAT(s.first_name, ' ', s.last_name) AS staff_name,
    ci.city AS city,
    COUNT(c.customer_id) AS total_customers
from customer c 
JOIN store st ON c.store_id = st.store_id
JOIN staff s ON st.store_id = s.store_id
JOIN address a ON st.address_id = a.address_id
JOIN city ci ON a.city_id = ci.city_id
GROUP BY c.store_id, staff_name, city
HAVING COUNT(c.customer_id) > 300;


#---2---#


SELECT COUNT(*) AS count_films
FROM film f 
WHERE length > (SELECT AVG(length) FROM film f);


#---3---#


SELECT 
    DATE_FORMAT(p.payment_date, '%Y-%m') AS payment_month,
    SUM(p.amount) AS total_revenue,
    COUNT(r.rental_id) AS total_rentals
FROM payment p
JOIN rental r ON p.rental_id = r.rental_id
GROUP BY payment_month
ORDER BY total_revenue DESC
LIMIT 1;


#---4---#


SELECT 
    CONCAT(s.first_name, ' ', s.last_name) AS seller_name, 
    COUNT(r.rental_id) AS sales_count,
    CASE 
        WHEN COUNT(r.rental_id) > 8000 THEN 'Да' 
        ELSE 'Нет' 
    END AS "Премия"
FROM staff s
JOIN rental r ON s.staff_id = r.staff_id
GROUP BY seller_name;


#---5---#


SELECT f.title
FROM film f
LEFT JOIN inventory i ON i.film_id = f.film_id
LEFT JOIN rental r ON r.inventory_id = i.inventory_id
GROUP BY f.title
HAVING SUM(r.rental_id) IS NULL;
