-- Sample only: it creates a table. A table the app creates later must be readable without new grants.
\echo '5. a table created later by the app is readable'
set role :"owner";
create table invoices (id int, amount int);
reset role;
set role :"reader";
select count(*) as invoices from invoices;
reset role;
-- Clean up, so the sample leaves nothing behind on the server.
drop table if exists invoices, customers;
drop owned by df_sample_reader; drop role df_sample_reader;
drop owned by df_sample_owner; drop role df_sample_owner;
