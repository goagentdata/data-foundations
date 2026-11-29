-- Made-up shop. Load with: sqlite3 shop.db < shop.sql
drop table if exists orders; drop table if exists customers;
create table customers (customer_id integer primary key, name text);
create table orders (order_id integer primary key, customer_id integer, order_date text, status text, amount real, is_test integer);
insert into customers values (1,'Dana'),(2,'Li'),(3,'Eva'),(4,'Sam'),(5,'Noa'),(6,'QA account');
insert into orders values
 (1,1,'2026-10-20','paid',40,0),
 (2,1,'2026-09-02','paid',25,0),
 (3,2,'2026-10-05','refunded',60,0),
 (4,2,'2026-06-15','paid',60,0),
 (5,3,'2026-08-10','paid',30,0),
 (6,4,'2026-10-28','pending',55,0),
 (7,5,'2026-07-30','paid',80,0),
 (8,6,'2026-10-15','paid',10,1),
 (9,3,'2026-10-31','failed',30,0);
