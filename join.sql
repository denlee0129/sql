 --1.кто что заказал;
 select 
	u.email,
	o.id,
	p.name,
	o.quantity
from orders as o
inner join users as u on o.user_id = u.id 
inner join products as p on o.product_id = p.id;

 --2. Отсортировано по дню заказа
select 
	u.email,
	o.id,
	p.name,
	o.quantity, 
	date(o.created_at) as order_date
from orders as o
inner join users as u on o.user_id = u.id 
inner join products as p on o.product_id = p.id
order by order_date asc;

 --3.пользователи, которые никогда не заказывали
select u.email
from users as u 
left join orders as o on u.id = o.user_id 
where o.user_id is null;

 --4.заказы о статусам
 select 
    o.status, 
	count(*) as order_count 
from orders as o 
group by o.status 
order by order_count desc;

  --5.выручка по категориям
select  
	p.category,
	sum(p.price * o.quantity) as total_revenue 
from orders as o 
inner join products as p on o.product_id = p.id 
group by p.category 
order by total_revenue desc;

 --6.топ 5 покупателей
select 
	u.email,
	sum(o.quantity) as item_bought
from users as u 
inner join orders as o on o.user_id = u.id
group by u.email 
order by item_bought desc
limit 5;

 --7.категории выше среднего
select  
	p.category,
	avg(p.price) as average_price
from products as p
group by p.category 
having avg(p.price) > (
	select avg(price)
	from products );
 
 --8.частые покупатели
select 
	u.email,
	count(*) as total_orders
from users as u
inner join orders as o on o.user_id = u.id
group by u.email
having count(*) > 40 
order by total_orders desc;

 --9.никогда не заказанные товары 
select p.name
from products as p 
left join orders as o on o.product_id = p.id 
where o.product_id is null;