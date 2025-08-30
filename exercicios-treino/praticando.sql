use sakila;

-- Lista os filmes com duração maior que 120 minutos
SELECT * FROM film WHERE length > 120;

-- Conta quantos clientes ativos
SELECT COUNT(*) FROM customer WHERE active = 1;

-- Mostrar os títulos dos filmes que começam com a letra "A"
SELECT title FROM film WHERE title LIKE 'A%' OR title LIKE 'a%';

-- Listar o nome completo dos atores, os filmes em que atuaram e o ano de estreia
SELECT CONCAT(a.first_name, " ", a.last_name) AS nome_ator, f.title, f.release_year
FROM film_actor fa
INNER JOIN actor a
	ON fa.actor_id = a.actor_id
INNER JOIN film f
	ON fa.film_id = f.film_id
ORDER BY nome_ator, f.release_year;

-- Exibir os filmes que nunca foram alugados.
SELECT f.title
FROM film f
LEFT JOIN inventory i ON f.film_id = i.film_id
LEFT JOIN rental r ON i.inventory_id = r.inventory_id
WHERE r.rental_id IS NULL;

-- Exibir a quantidade de filmes por categoria
SELECT c.name AS categoria, COUNT(f.title) AS filmes
FROM film_category fc
INNER JOIN category c
	ON  fc.category_id = c.category_id
INNER JOIN film f
	ON fc.film_id = f.film_id
GROUP BY c.name;

-- Mostrar o nome completo dos clientes e a quantidade de locações que cada um fez
SELECT CONCAT(c.first_name, " ", c.last_name) AS nome_cliente, COUNT(r.rental_id) 
FROM customer c
INNER JOIN rental r
ON r.customer_id = c.customer_id
GROUP BY r.customer_id;

-- Mostrar os clientes que gastaram mais de 100 em pagamentos
SELECT CONCAT(c.first_name, " ", c.last_name) AS nome_completo, pagamento.total_gasto
FROM customer c
INNER JOIN (
	SELECT p.customer_id, SUM(p.amount) AS total_gasto FROM payment p GROUP BY p.customer_id
) AS pagamento 
ON c.customer_id = pagamento.customer_id
WHERE pagamento.total_gasto > 100
ORDER BY pagamento.total_gasto DESC;

-- Exibir as 5 cidades com mais clientes cadastrados
SELECT ci.city, COUNT(c.customer_id) AS total
FROM city ci
INNER JOIN address a
	ON ci.city_id = a.city_id
INNER JOIN customer c
	ON c.address_id = a.address_id
GROUP BY ci.city
ORDER BY total DESC
LIMIT 5;

-- Listar os 10 filmes mais alugados
SELECT f.title, COUNT(r.rental_id) AS total_aluguel
FROM film f
INNER JOIN inventory i 
	ON f.film_id = i.film_id
INNER JOIN rental r 
	ON i.inventory_id = r.inventory_id
GROUP BY f.title
ORDER BY total_aluguel DESC
LIMIT 10;


