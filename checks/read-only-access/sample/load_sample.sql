-- Made-up app schema. Run in an EMPTY TEST database as a superuser.
-- Roles are shared by the whole server, not one database, so the sample uses its own names
-- (df_sample_reader, df_sample_owner) and never touches a role called bi_reader or app_owner.
\set reader df_sample_reader
\set owner df_sample_owner
drop table if exists invoices, customers;
do $$ begin
  if exists (select 1 from pg_roles where rolname = 'df_sample_reader') then execute 'drop owned by df_sample_reader'; execute 'drop role df_sample_reader'; end if;
  if exists (select 1 from pg_roles where rolname = 'df_sample_owner') then execute 'drop owned by df_sample_owner'; execute 'drop role df_sample_owner'; end if;
end $$;
create role df_sample_owner;
grant all on schema public to df_sample_owner;
set role df_sample_owner;
create table customers (id int primary key, email text, plan text);
insert into customers values (1,'dana@shop.co','starter'),(2,'li@mail.com','pro'),(3,'sam@corp.io','starter');
reset role;
