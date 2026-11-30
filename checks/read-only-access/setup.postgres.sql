-- read-only-access: a login for BI tools and agents. Read only, time-limited, capped.
-- A person with admin rights runs this, after reading it. It creates a login with NO password:
-- set one yourself afterwards with \password <login>, and never paste it into a chat or a file.
--
-- Three names to check before running. Override them with psql -v, or edit the defaults here.
--   reader: the new login.            psql -v reader=metabase_reader ...
--   owner:  the role that OWNS your tables and runs your migrations. Find it with:
--             select tableowner, count(*) from pg_tables where schemaname = 'public' group by 1;
--           If this is wrong, tables created later will not be readable.
--   The schema is public. Change it below if yours differs.
\if :{?reader} \else \set reader bi_reader \endif
\if :{?owner}  \else \set owner app_owner \endif

create role :"reader" login connection limit 5;
grant usage on schema public to :"reader";

-- Simple case: no table in the schema holds passwords, tokens or personal data.
grant select on all tables in schema public to :"reader";
alter default privileges for role :"owner" in schema public grant select on tables to :"reader";
-- Sensitive tables or columns? Delete the two lines above and grant one by one instead, for example:
--   grant select on orders to bi_reader;
--   grant select (id, plan) on customers to bi_reader;   -- columns only, no email
-- Leave out the "alter default privileges" line in that case: new tables then need a deliberate grant.

alter role :"reader" set statement_timeout = '30s';
alter role :"reader" set idle_in_transaction_session_timeout = '60s';
alter role :"reader" set default_transaction_read_only = on;
