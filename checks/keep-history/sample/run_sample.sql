-- After keep_history.postgres.sql: change, cancel and delete, then ask about before and after.
select now() as t0 \gset
do $$ begin perform pg_sleep(0.05); end $$;
update customers set plan = 'pro' where id = 1;
update customers set plan = 'cancelled' where id = 2;
delete from customers where id = 3;
\echo 'the app table now: what a count on it says today'
select count(*) filter (where plan <> 'cancelled') as paying_today from customers;
\echo 'history: paying customers before the changes'
select count(*) as paying_before from customers_history
where valid_from <= :'t0' and (valid_to is null or valid_to > :'t0') and not deleted and plan <> 'cancelled';
\echo 'history: paying customers now'
select count(*) as paying_now from customers_history
where valid_to is null and not deleted and plan <> 'cancelled';
\echo 'history rows per customer'
select id, plan, valid_to is null as current, deleted from customers_history order by id, valid_from, deleted;
