-- Verify the login cannot change data, even with the read-only seat belt switched off.
\set ON_ERROR_STOP off
set role bi_reader;
\echo '1. read works'
select count(*) as customers from customers;
\echo '2. write with the seat belt on: must fail'
update customers set plan = 'pro' where id = 1;
\echo '3. write with the seat belt switched off by the session: must still fail (the grants are the lock)'
set default_transaction_read_only = off;
set transaction_read_only = off;
update customers set plan = 'pro' where id = 1;
reset role;
\echo '4. a table created later by the app is readable'
set role app_owner;
create table invoices (id int, amount int);
reset role;
set role bi_reader;
select count(*) as invoices from invoices;
reset role;
\echo '5. settings on the role'
select unnest(rolconfig) as setting from pg_roles where rolname = 'bi_reader' order by 1;
