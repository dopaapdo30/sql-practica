----- ejercicio 1----------
select gerentes.nombre_gerente, sales.product_name 
from gerentes
left join sales on gerentes.branch = sales.branch;
-------ejercicio 2-----------
select gerentes.nombre_gerente, sales.customer_type 
from gerentes 
left join sales on gerentes.branch = sales. branch
where sales.customer_type is null;
-------ejercicio 3----------------
select gerentes.nombre_gerente, sum (sales.quantity)
from gerentes 
left join sales on gerentes.branch = sales.branch
group by gerentes.nombre_gerente;
-------ejercicio 4---------------
select gerentes.nombre_gerente, sum (sales.quantity) as total_unidades_vendidas
from gerentes 
left join sales on gerentes.branch = sales.branch
group by gerentes.nombre_gerente 
order by total_unidades_vendidas desc nulls last;

-------ejercicio 5---------------
select 
    sale_id, 
    product_name, 
    quantity,
    case 
        when quantity >= 15 then 'Venta Mayorista'
        else 'Venta Minorista'
    end as categoria_venta
from sales;
--------ejercicio 6---------------
select sale_id, customer_type, total_price,
case 
    when total_price > 100 then 'Venta VIP'
    when total_price >= 50 then 'Venta Regular'
    else 'Venta Pequeña'
end as nivel_compra
from sales; 
--------ejercicio 7------------
select sale_id, product_name, tax,
case
	when tax = 0 OR tax is null then 'Exento' else 'con impuesto'
	end as estado_impuesto
	from sales;
---------ejercicio 8---------
select  sale_id, quantity,
case 
	when quantity >= 20 then 'Volumen Alto'
	when quantity >= 10 and quantity < 20 then 'Volumen Medio'
	else 'Volumen bajo'
end as escala_volumen
from sales;
---------ejercicio 9------------
select gerentes.nombre_gerente, sales.total_price, gerentes.branch,
case
	when gerentes.branch = 'Norte' then 'prioridad alta'
	when gerentes.branch = 'sur'  then 'prioridad media'
	else 'prioridad estandar'
	end as prioridad_concursal
	from gerentes
left join sales on gerentes.branch = sales.branch;
-----ejercicio 10------
select sale_id, total_price, quantity,
case 
	when total_price > 200 or quantity >= 30 then 'Revision Prioritaria'
	else 'Sin Riesgo'
end as alerta_transaccion
from sales;
-----ejercicio 11----------
select sale_id, product_name, total_price
from sales
where total_price > (select avg(total_price) from sales);
-------ejercicio 12----------
select sale_id, city, product_category, total_price,
case 
    when total_price >= 100 then 'Ticket Alto'
    else 'Ticket Normal'
end as tipo_ticket
from sales
where city in ('New York', 'Chicago');
-------ejercicio 13------------------
select sale_id, quantity, total_price
from sales
where quantity > (select avg(quantity) from sales);
------ejercicio 14-------------
select sale_id, city, customer_type
from sales 
where city in ('Los Angeles', 'Chicago');
------ejercicio 15--------------
select 
    sale_id, 
    city, 
    customer_type, 
    total_price,
    case 
        when total_price >= 100  then 'Ticket Alto'
        else 'Ticket Normal'
    end as tipo_ticket
from sales
where city in ('Los Angeles', 'Chicago');
------ejercicio 16-----------------------
select sale_id, city, total_price
from sales
where city = 'New York' and total_price > 50;
------ejercicio 17------------------------
select sale_id, product_category, city
from sales
where city in ('Chicago', 'Los Angeles')
-------ejercicio 18-------------------------
select total_price, city
from sales
group by city
order by total_price desc;
---------ejercicio 19-------------------------
select city, sum(total_price) as ingreso_total
from sales
group by city
order by ingreso_total desc;
----------ejercicio 20------------------
select customer_type, count(*) as cantidad_ventas
from sales
group by customer_type
having count(*) > 10;
-----------ejercicio 21-------------------
select sale_id, city, total_price
from sales
where (city = 'New York' or city = 'Chicago') and total_price > 100;
-----------ejercicio 22-----------------------
select sale_id, city, product_category 
from sales
where city in ('Chicago', 'Los Angeles');
----------ejercicio 23----------------
select sum(total_price) as suma_total
from sales;
---------ejercicio 24-------------
select city, sum(total_price) as ingreso_total
from sales 
group by city
having sum(total_price) > 10000
order by ingreso_total desc;
---------ejercicio 25-------------------
select city, count(*) as cantidad_ventas
from sales 
group by city
having count(*) > 100
order by cantidad_ventas desc;
-------ejercicio 26-------------
SELECT 
    sales.sale_id, 
    sales.total_price, 
    gerentes.nombre_gerente
FROM sales
INNER JOIN gerentes
ON sales.branch = gerentes.branch;
--------ejercicio 27-----------------
SELECT 
    gerentes.nombre_gerente, 
    sales.sale_id, 
    sales.total_price
FROM gerentes
LEFT JOIN sales
ON gerentes.branch = sales.branch;
----------ejercicio 28-----------
SELECT 
    sale_id,
    total_price,
    CASE 
        WHEN total_price > 100 THEN 'VIP'
        ELSE 'Regular'
    END AS categoria_cliente
FROM sales;
----------ejercicio 29------------
SELECT sale_id, product_name, total_price AS ventas_mayor_200
FROM sales
WHERE total_price > 200
ORDER BY ventas_mayor_200 DESC;
----------ejercicio 30---------------------
SELECT product_category, 
       SUM(total_price) AS total_dinero, 
       COUNT(*) AS cantidad_ventas
FROM sales
GROUP BY product_category
ORDER BY total_dinero DESC;
-------ejercicio 31--------------------
SELECT sales.sale_id, sales.product_name, gerentes.nombre_gerente
FROM sales
INNER JOIN gerentes
ON sales.branch = gerentes.branch;
-----------ejercicio 32----------
SELECT gerentes.nombre_gerente, sales.sale_id
FROM gerentes
LEFT JOIN sales
ON gerentes.branch = sales.branch;
--------ejercicio 33----------------
SELECT sale_id, product_name, quantity,
    CASE 
        WHEN quantity > 5 THEN 'CAJA GRANDE'
        ELSE 'CAJA PEQUEÑA'
    END AS tipo_caja
FROM sales;
-------ejercico 34-----------
select sale_id, product_name, total_price
from sales 
where total_price > (select AVG(total_price)
from sales )
order by total_price desc;
-----------ejercico 35-----------
select  sale_id, city, total_price as venta_mas_cara
from sales
where total_price = (select MAX(total_price)
from sales)
order by venta_mas_cara desc;
----------ejercicio 36-----------
select sales.sale_id, sales.product_name, sales.total_price, gerentes.nombre_gerente as gerente_ganador
from sales 
left join gerentes
on sales.branch = gerentes.branch
where total_price > (select AVG(total_price)
from sales)
order by sales.total_price desc;
----------ejercicio 37-----------------
--------Reporte de Inventario (Filtro y Orden)-----------
SELECT sale_id, product_name, quantity
FROM sales
WHERE quantity < 3
ORDER BY quantity ASC;
----------ejercicio 38---------------
---------Métricas de Sede (Agrupación)---------
select city, sum(total_price), count(branch) as tickes_ventas
from sales
group by city
order by tickes_ventas desc;
--------ejercicio 39------------------
----Auditoría de Personal (Cruce con retención)---
SELECT gerentes.nombre_gerente, sales.product_name
FROM gerentes
LEFT JOIN sales
ON gerentes.branch = sales.branch;
---------ejercicio 40------------
-------Etiquetado de Tickets (Condicionales)---------
SELECT sale_id, total_price,
    CASE 
        WHEN total_price >= 150 THEN 'PREMIUM'
        ELSE 'ECONÓMICO'
    END AS rango_precio
FROM sales
ORDER BY rango_precio DESC;
---------ejercicio 41----------------
--------El Vendedor Récord (Subconsultas y Cruce)--------
SELECT gerentes.nombre_gerente, sales.total_price AS vendedor_historico
FROM gerentes
INNER JOIN sales
ON gerentes.branch = sales.branch
WHERE sales.total_price = (
    SELECT MAX(total_price) 
    FROM sales
);
--------ejercicio 42-------------
-----------Filtrando a los mejores vendedores con CTE--------
with totalVentas as (select branch, sum(total_price) as suma_total
from sales
group by branch 
)

select branch, suma_total
from totalVentas
where suma_total > 500
order by suma_total desc;
--------ejercicio 43-----------
with conteoTickets as(select branch, count(sale_id) as total_tickets
from sales
group by branch
)
select branch, total_tickets
from conteoTickets 
where total_tickets > 500
order by total_tickets desc;
------ejercicio 42------------
SELECT EXTRACT(MONTH FROM sale_date) AS mes, COUNT(sale_id) AS total_tickets
FROM sales
GROUP BY EXTRACT(MONTH FROM sale_date);
------ejercicio 43----------
select * from sales limit 10;
-----ejercicio 44--------
SELECT DISTINCT branch FROM sales;
-----ejercicio 45---------1
select city, sum(total_price) as ciudad_top
from sales 
group by city
order by ciudad_top desc;
-----ejercicio 46----------2
select sales.product_category, gerentes.nombre_gerente as gerente_acargo
from gerentes 
inner join sales 
on gerentes.branch = sales.branch
order by gerente_acargo;
-----ejercicio 47---------3
select sale_id, total_price,
case
	when total_price >= 200 then 'TICKET ALTO'
	else 'TICKET NORMAL'
end as tickes_compra
from sales
order by tickes_compra desc;
------ejercicio 48--------4
select extract(month from sale_date) as mes, sum(quantity) as volumen_articulos
from sales
group by extract(month from sale_date)
order by volumen_articulos desc;
-------ejercicio 49-------5
with VentasporMembresia as(select sale_id, count(customer_type) as top_Cliente
from sales
group by sale_id
)
select sale_id, top_cliente
from VentasporMembresia
where top_cliente >= 2
order by top_Cliente desc;
--------ejercicio 50----------
select product_name, unit_price,
case 
when unit_price > 10 then 'Ticket Alto' 
else 'Ticket Bajo'
end as tipo_ticket
from sales
--------ejercicio 51----------
select product_category, sum(total_price) as ingreso_total
from sales
group by product_category
order by ingreso_total desc;
--------ejercicio 52-----------
select gerentes.nombre_gerente, sum(sales.total_price) as ventas_del_gerente
from gerentes
inner join sales 
on gerentes.branch = sales.branch
group by gerentes.nombre_gerente
order by ventas_del_gerente desc;
--------ejercicio 53---------------cruzar-filtrar-Agrupar
select gerentes.nombre_gerente, sum(sales.total_price) as ingreso_marzo
from gerentes 
inner join sales
on gerentes.branch = sales.branch 
where EXTRACT(MONTH FROM sales.sale_date) = 3
GROUP BY gerentes.nombre_gerente;
--------ejercicio 54----------------------
SELECT sale_id, branch, total_price 
FROM sales 
WHERE total_price = (
    SELECT MAX(total_price) 
    FROM sales
);
-------ejercicio 55--------------------
--El equipo de finanzas quiere saber cuál fue la venta de menor valor que se ha registrado.
select sale_id, product_name, total_price 
from sales
where total_price = ( select min(total_price)
from sales
);
--------ejercicio 56------------
--El gerente de la tienda quiere premiar a los cajeros que logran ventas por encima 
--del promedio general, pero primero necesita ver cuáles son esos tickets.
select sale_id, total_price
from sales
where total_price > (select avg(total_price)
from sales
);
--------ejercicio 57---------
--Imagina que desde el almacén central te avisan que hay un lote defectuoso del producto más
--barato de todo el inventario y necesitan saber en qué ciudad se vendió para retirarlo.
select city, product_name, unit_price
from sales 
where unit_price = ( select min(unit_price)
from sales
);
-- Reto del Jefe Final: Reporte de Alto Rendimiento
select gerentes.nombre_gerente ,sum(sales.total_price) as venta_primium
from gerentes 
inner join sales
on gerentes.branch = sales.branch 
where sales.total_price > (select avg(total_price)
from sales)
group by gerentes.nombre_gerente
------ejercicio 59---1
select sale_id, sale_date,
case 
	when extract(month from sale_date)= 11 then 'camapaña Noviembre'
	else 'regular'
end as tipo_venta
from sales;
------ejercicio 60---2
select sale_id, sale_date,
case
	when extract(month from sale_date) = 11 then 'campaña Noviembre'
	else 'regular'
	end as tipo_venta
from sales
order by tipo_venta desc;
-----Examen de Certificación Junior---------
--Agrupación Básica (GROUP BY + SUM)---1
select customer_type, sum(total_price) as total_generado_por_cliente
from sales 
group by customer_type
order by total_generado_por_cliente desc;
--Cruce Relacional (INNER JOIN + WHERE)---2
select gerentes.nombre_gerente, sales.city, sum(sales.total_price) as venta_ciudad
from gerentes
inner join sales 
on gerentes.branch = sales.branch 
where sales.city = 'New York'
group by gerentes.nombre_gerente, sales.city
order by venta_ciudad desc;
--Subconsultas (Subqueries)---3
select sale_id, product_name, total_price as precio_maximo
from sales
where total_price = (select max(total_price) from sales
)
order by precio_maximo desc;
--Manejo de Fechas (EXTRACT)--4
select sale_id, sale_date, total_price
from sales 
where extract(month from sale_date) = 1 and extract(year from sale_date) = 2026;
--Lógica Condicional (CASE WHEN)--5
SELECT product_name, unit_price,
CASE 
    WHEN unit_price > 15 THEN 'Premium'
    ELSE 'Estándar'
    END AS etiqueta
FROM sales;
---Los CTEs (Cláusula WITH).
WITH ventas_por_ciudad AS (
    SELECT city, SUM(total_price) AS dinero_generado
    FROM sales
    GROUP BY city
)
SELECT *
FROM ventas_por_ciudad
WHERE dinero_generado > 600;
--El CTE Básico (Filtro sobre agrupación)
with ventas_por_productos as(
     select product_name, sum(total_price) as total_recaudado
     from sales 
     group by product_name 
)
select *
from ventas_por_productos 
where total_recaudado > 400
---El CTE con JOIN (El reporte gerencial)
WITH promedio_sucursal AS (
     SELECT branch, AVG(total_price) AS ticket_promedio
     FROM sales
     GROUP BY branch
)
SELECT gerentes.nombre_gerente, promedio_sucursal.ticket_promedio
FROM gerentes
INNER JOIN promedio_sucursal
ON gerentes.branch = promedio_sucursal.branch;
----El CTE de Campaña (El Reto Final)
with campaña_enero as(
     select city, sum(total_price) as ingresos_enero
     from sales
     where extract(month from sale_date) =1
     group by city
)
select *
from campaña_enero
order by ingresos_enero desc;
--Las Funciones de Ventana (Window Functions)--
select sale_id, city, total_price,
        ROW_NUMBER() OVER(PARTITION BY city ORDER BY total_price DESC) AS ranking_ciudad
from sales   

------
------
select sum(total_price) as total, count(*) as cantidad
from sales_limpia
where city = 'Chicago' and product_category = 'Household';

------
select * from gerentes;
------
select sum(total_price) as total,
       count(total_price) as cantidad,
       avg(total_price) as promedio,
       max(total_price) as maxima,
       min(total_price) as minima
from sales_limpia;
-----
select sum(total_price) as total_chicago
from sales_limpia
where city = 'Chicago';

select count(*) as ventas_chicago
from sales_limpia
where city = 'Chicago';

select count(*) as ventas_household
from sales_limpia
where product_category = 'Household';


-----
select sum(total_price) as total, count(*) as cantidad
from sales_limpia
where city = 'New York' and product_category = 'Personal Care';

select * from sales_limpia;