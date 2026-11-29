-- Made-up data. Run in an empty test database.
drop trigger if exists customers_history_trg on customers;
drop function if exists keep_customer_history();
drop table if exists customers_history, customers;
create table customers (id int primary key, email text, plan text);
insert into customers values (1,'dana@shop.co','starter'),(2,'li@mail.com','pro'),(3,'sam@corp.io','starter');
