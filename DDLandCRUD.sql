--1. Спроектируйте таблицу reviews

create table reviews (
	user_id integer references users(id),
	product_id integer references products(id),
	rating integer not null check (rating between 1 and 5),
	comment text,
	created_at timestamptz default now(),
	primary key (user_id, product_id)
	);
select * from reviews;

--2.  Добавьте столбец
alter table users add column phone_number text;


--3. Добавьте ограничение постфактум
alter table orders add constraint check_quantity check (quantity <= 10);

--4.Вставьте товар
insert into products (name, category, price, stock)
values ('Studio Desk Lamp', 'Office', 45.50, 25)
returning id;
select * from products
where name = 'Studio Desk Lamp';

--5.Повышение цен по всему каталогу
update products 
set price = price * 1.10
where category = 'Furniture';
	select name, category, price from products
	where category = 'Furniture';

--6. Автоматическая отмена устаревших заказов
update orders 
set status = 'cancelled'
where status = 'pending' 
and created_at < now() - interval '30 days';
select * from orders
where status = 'cancelled';

--7.Удаление и объяснение ошибки
select * from orders 
where product_id = 58;
delete from products 
where id = 58;
--SQL Error [23503]: ERROR: update or delete on table "products" violates foreign key constraint "orders_product_id_fkey" on table "orders"
  --Detail: Key (id)=(58) is still referenced from table "orders". 
  --PostgreSQL запрещает удалить товар, потому что на него ссылаются существующие заказы
 
--8.Индекс под новый шаблон запроса
select * from orders 
where status = 'pending'
order by created_at;
	create index idx_orders_status_created_at
	on orders (status, created_at);
select indexname from pg_indexes 
where tablename = 'orders';

--9.Безопасная транзакция пополнения запаса и заказа

begin;
	insert into orders (user_id, product_id, quantity, status)
	values (1, 1, 2, 'pending');
update products 
set stock = stock - 2
where id = 1;
	commit;
select * from orders 
where user_id = 1
and product_id = 1
and quantity = 2;