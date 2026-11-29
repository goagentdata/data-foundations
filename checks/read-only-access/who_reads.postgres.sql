-- Who reads this database, and for how long? Set application_name in each tool's connection string.
select usename, application_name, state,
       count(*) as connections,
       max(now() - query_start) as longest_running
from pg_stat_activity
where datname = current_database() and pid <> pg_backend_pid()
group by 1, 2, 3
order by connections desc;
