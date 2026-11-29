-- read-only-access: a login for BI tools and agents. Read only, time-limited, capped.
-- Run as an admin. Change bi_reader, the schema and app_owner (the role that runs your migrations).
create role bi_reader login connection limit 5;
grant usage on schema public to bi_reader;
-- If any table holds passwords, tokens or personal data, grant table by table instead.
grant select on all tables in schema public to bi_reader;
-- Tables your app creates later: run this as, or for, the role that runs your migrations.
alter default privileges for role app_owner in schema public grant select on tables to bi_reader;
alter role bi_reader set statement_timeout = '30s';
alter role bi_reader set idle_in_transaction_session_timeout = '60s';
alter role bi_reader set default_transaction_read_only = on;
