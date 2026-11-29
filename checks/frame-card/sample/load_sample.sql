-- Made-up orders. Run in an empty test database.
drop view if exists orders_frame; drop table if exists orders;
create table orders (id int, customer_email text, amount numeric, currency text, status text, created_at date);
insert into orders values
 (1,'dana@shop.co',120,'USD','paid','2026-10-03'),
 (2,'test+1@ourco.com',999,'USD','paid','2026-10-04'),
 (3,'li@mail.com',80,'USD','paid','2026-10-07'),
 (4,'li@mail.com',-80,'USD','refunded','2026-10-09'),
 (5,'omer@corp.io',200,'USD','paid','2026-10-12'),
 (6,'qa@ourco.com',50,'USD','paid','2026-10-15'),
 (7,'eva@mail.de',150,'EUR','paid','2026-10-20'),
 (8,'sam@shop.co',60,'USD','pending','2026-10-25');
