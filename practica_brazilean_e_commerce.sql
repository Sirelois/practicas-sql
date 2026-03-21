-- Selecciona todos los campos de la tabla customers para aquellos clientes que vivan exactamente en la ciudad de 'sao paulo'.

SELECT * FROM customers c WHERE c.customer_city = 'sao paulo'

-- Muestra el product_id, la categoría y el peso (product_weight_g) de los productos que pesen más de 10,000 gramos (10kg). Ordena el resultado de mayor a menor peso.

SELECT product_id,product_category_name, product_weight_g FROM products p WHERE p.product_weight_g > 10000 order BY p.product_weight_g DESC

-- Obtén el order_id y el review_score de todas las reseñas que tengan una puntuación de 1 o 2.

SELECT order_id, review_score FROM order_reviews o WHERE o.review_score = 1 OR o.review_score = 2;
SELECT order_id, review_score FROM order_reviews o WHERE o.review_score IN (1,2)

-- ¿Cuántas órdenes hay en cada estado (order_status)? (Ej: cuántas delivered, cuántas canceled, etc.).

SELECT count(order_id) AS total, order_status FROM orders GROUP BY orders.order_status ;

--  Muestra los diferentes tipos de pago (payment_type) y el promedio del valor pagado (payment_value) para cada uno.



--Muestra el product_id y su nombre de categoría en inglés (product_category_name_english).

SELECT t1.product_id, t2.product_category_name_english FROM products t1
JOIN product_category_name_translation t2 ON t1.product_category_name = t2.product_category_name 

-- Une las tablas orders y customers para mostrar el order_id y el customer_city de cada compra.

SELECT t1.order_id, t2.customer_city FROM orders t1
JOIN customers t2 ON t1.customer_id = t2.customer_city 

--Lista todos los seller_id junto con su latitud y longitud, uniendo la tabla sellers con geolocation a través del código postal.

SELECT t1.seller_id, t2.geolocation_lat, t2.geolocation_lng FROM sellers t1
JOIN geolocation t2 ON t1.seller_zip_code_prefix = t2.geolocation_zip_code_prefix

-- Muestra una lista de todos los estados (customer_state) junto con la cantidad de clientes que tiene cada uno. Ordena la lista de mayor a menor según el número de clientes.

SELECT c.customer_state,count( c.customer_id) AS total FROM customers c 
GROUP BY customer_state ORDER BY count (customer_id) DESC 

-- Selecciona el product_id y el volumen en centímetros cúbicos (multiplicando largo, ancho y alto) de los 10 productos con mayor volumen de la tabla products.



--  Encuentra todos los order_id que hayan sido pagados con más de un método de pago (es decir, que tengan más de un registro en la tabla order_payments).



--  Lista el order_id, la fecha en que se compró (order_purchase_timestamp) y la fecha estimada de entrega (order_estimated_delivery_date) 



-- únicamente para las órdenes que tengan un estatus de 'canceled'.



--Muestra el seller_id, la ciudad del vendedor y su latitud, uniendo las tablas sellers y geolocation. 



--Filtra para que solo aparezcan los vendedores de la ciudad de 'curitiba'.


-- Selecciona los order_id donde el valor del flete (freight_value) fue mayor al precio del producto (price). Muestra ambos valores para comparar.


-- Cuenta cuántas reseñas (order_reviews) tienen una puntuación (review_score) de 5,
-- pero no dejaron ningún mensaje escrito (el campo review_comment_message está vacío o es nulo).


--Usa un CTE para unir products con product_category_name_translation }
--y mostrar el nombre original y el traducido.
--👉 Extra: cuenta cuántos productos hay por cada categoría traducida.

WITH  traduccion as(
SELECT t1.product_category_name, t2.product_category_name_english
FROM products t1
JOIN product_category_name_translation t2 ON t1.product_category_name =
t2.product_category_name
)
SELECT count(product_category_name )AS productos_categoria, product_category_name  FROM traduccion 
GROUP BY product_category_name 


--Haz un CTE que liste los distintos payment_type de la tabla order_payments 
--y cuántas veces se usó cada uno.

WITH tipos_pago AS (
SELECT payment_type, order_id  FROM order_payments 
)

SELECT count (order_id) AS total, payment_type FROM tipos_pago GROUP BY payment_type 


--Promedio de cuotas por tipo de pago  
--Con un CTE calcula el promedio de payment_installments agrupado por payment_type.

WITH cuotas as(
SELECT payment_installments, payment_type FROM order_payments op 

)
SELECT payment_type, avg (payment_installments ) AS promedio_cuotas FROM cuotas GROUP BY payment_type

--Une orders con order_reviews en un CTE y calcula el promedio de review_score por cada order_status.

WITH promedio AS (
SELECT t1.review_score, t2.order_status FROM order_reviews t1 
JOIN orders t2 ON t1.order_id  = t2.order_id 
)
SELECT avg(review_score), ORDER_status FROM promedio GROUP BY order_status  
