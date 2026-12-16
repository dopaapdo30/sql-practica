--1
select nombre, cargo
from empleados
where salario > 4000
order by salario desc;

--2
select product_name, quantity, total_price
from sales
order by total_price desc
limit 10;
select distinct product_category from sales;
--3
select *
from sales
where city = 'Chicago';
--4
select product_category, total_price, sale_date
from sales
where product_category = 'Household'
  and total_price > 100
order by sale_date desc;
--5
select count(*) as total_ventas,
       sum(total_price) as ingresos,
       avg(total_price) as ticket_promedio
from sales;
--6
select city, sum(total_price) as ingresos
from sales
group by city
order by ingresos desc;
--7 
select city, sum(total_price) as ingresos
from sales
group by city
having sum(total_price) > 50000;
--8 ¿Cuántas ventas hay en total en sales? (count)
select sale_id, count(total_price) as ventas_totales
from sales
group by sale_id
order by ventas_totales desc;

select count(*) as total_ventas
from sales;
--9 ¿Cuánto se vendió en total por cada product_category? Ordénalo de mayor a menor.
select product_category, sum(total_price) as total_vendido
from sales 
group by product_category 
order by total_vendido desc;
--10 ¿Cuál es el total_price promedio por city?
select city, avg(total_price) as promedio_total_por_ciudad
from sales 
group by city 
order by promedio_total_por_ciudad desc;
--11 ¿Cuántos empleados hay por cargo y cuál es el salario promedio de cada cargo?
select distinct cargo,salario from empleados;

select cargo,
       count(*) as cantidad_empleados,
       avg(salario) as salario_promedio
from empleados
group by cargo;
--12 Muestra solo las categorías (product_category) cuyo total vendido supere un monto que tú elijas (mira antes los resultados del ejercicio 3 para escoger uno razonable). Aquí necesitas HAVING.
select product_category, sum(total_price) as total_vendido
from sales 
group by product_category 
having sum(total_price) > 50000
order by total_vendido desc;

--13 Un join
select s.branch, g.nombre_gerente, s.total_price
from sales s
inner join gerentes g
  on s.branch = g.branch;
--14 Ejemplo de LEFT JOIN, útil para detectar ventas de sucursales que no tienen gerente registrado:
select s.branch, g.nombre_gerente
from sales s
left join gerentes g
  on s.branch = g.branch
where g.branch is null;
--15 JOIN con GROUP BY
select g.nombre_gerente, sum(s.total_price) as ingresos
from sales s
inner join gerentes g
  on s.branch = g.branch
group by g.nombre_gerente
order by ingresos desc;

select * from gerentes;
--Muestra sale_id, product_name, total_price y nombre_gerente de las ventas, uniendo sales con gerentes. Limítalo a 20 filas.
select s.sale_id,s.product_name, g.nombre_gerente, s.total_price
from  sales s
left join gerentes g
on s.branch = g.branch 
limit 20;
--¿Cuánto vendió en total cada gerente (nombre_gerente)? Ordénalo de mayor a menor.
select g.nombre_gerente, sum(s.total_price) as venta_total
from  gerentes g
left join sales s
on s.branch = g.branch 
group by g.nombre_gerente 
order by  venta_total desc;
--¿Cuántas ventas tiene cada gerente? (count)
select g.nombre_gerente, count(s.total_price) as ventas_totales
from gerentes g
left join sales s
on s.branch = g.branch
group by g.nombre_gerente 
order by ventas_totales desc;
--Muestra solo las ventas de las sucursales cuyo gerente se llama como tú elijas (mira antes los nombres en gerentes).
select s.sale_id, s.product_name, s.total_price, g.nombre_gerente
from sales s
inner join gerentes g
  on s.branch = g.branch
where g.nombre_gerente = 'Carlos Slim';
--Usa LEFT JOIN para comprobar si hay ventas cuya sucursal no tiene gerente. ¿Salió algún resultado?
select s.sale_id, s.branch, g.nombre_gerente
from sales s
left join gerentes g
  on s.branch = g.branch
where g.branch is null;
--Reto: ¿qué gerente vendió más en la categoría Household? Necesitas JOIN, WHERE, GROUP BY y ORDER BY juntos.
select g.nombre_gerente, s.product_category, sum(s.total_price) as gerente_ganador
from gerentes g
left join sales s
on s.branch = g.branch 
where s.product_category = 'Household'
group by s.product_category, g.nombre_gerente  
order by gerente_ganador desc; 