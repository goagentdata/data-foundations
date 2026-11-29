-- Made-up app schema, owned by app_owner. Run in an empty test database as a superuser.
drop table if exists invoices, customers;
do $$ begin
  if exists (select 1 from pg_roles where rolname = 'bi_reader') then execute 'drop owned by bi_reader'; execute 'drop role bi_reader'; end if;
  if exists (select 1 from pg_roles where rolname = 'app_owner') then execute 'drop owned by app_owner'; execute 'drop role app_owner'; end if;
end $$;
create role app_owner;
grant all on schema public to app_owner;
set role app_owner;
create table customers (id int primary key, email text, plan text);
insert into customers values (1,'dana@shop.co','starter'),(2,'li@mail.com','pro'),(3,'sam@corp.io','starter');
reset role;
