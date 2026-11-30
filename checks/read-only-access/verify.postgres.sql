-- Verify the login cannot change data, even with the read-only seat belt switched off.
-- Safe to run on a real database: it reads, and its two writes are expected to FAIL.
-- Change "customers" and the update to a real table of yours.  psql -v reader=<login> -f verify.postgres.sql
\if :{?reader} \else \set reader bi_reader \endif
\set ON_ERROR_STOP off
set role :"reader";
\echo '1. read works'
select count(*) as customers from customers;
\echo '2. write with the seat belt on: must fail'
update customers set plan = 'pro' where id = 1;
\echo '3. write with the seat belt switched off by the session: must still fail (the grants are the lock)'
set default_transaction_read_only = off;
set transaction_read_only = off;
update customers set plan = 'pro' where id = 1;
reset role;
\echo '4. settings on the role'
select unnest(rolconfig) as setting from pg_roles where rolname = :'reader' order by 1;
