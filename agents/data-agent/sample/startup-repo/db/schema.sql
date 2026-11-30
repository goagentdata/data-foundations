-- Made-up schema.
create table customers (id int primary key, email text, plan text);
create table orders (id int primary key, customer_id int, order_date date, status text, amount numeric, is_test int);
