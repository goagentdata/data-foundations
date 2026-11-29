-- customer-table: match customers across tools once, keep every fact with its source and date.
-- Run in a database separate from the app's. Reads crm_export and billing_export; adds rows only.

-- Match once: one id per customer, keyed on the lower-cased email.
create table if not exists customer_ids (
  customer_id serial primary key,
  email       text unique
);
insert into customer_ids (email)
select distinct lower(email) from (
  select email from crm_export
  union select email from billing_export
) e
on conflict (email) do nothing;

-- Every fact with where it came from and when the copy saw it. Rows are only added.
create table if not exists customer_facts (
  customer_id int references customer_ids,
  fact        text,          -- 'status', 'owner', 'deal_stage'
  value       text,
  source      text,          -- 'billing', 'crm'
  valid_from  timestamptz    -- when the copy saw this value
);
insert into customer_facts
select i.customer_id, 'status', b.status, 'billing', b.exported_at
from billing_export b join customer_ids i on i.email = lower(b.email);
insert into customer_facts
select i.customer_id, 'deal_stage', c.deal_stage, 'crm', c.exported_at
from crm_export c join customer_ids i on i.email = lower(c.email);
insert into customer_facts
select i.customer_id, 'owner', c.owner, 'crm', c.exported_at
from crm_export c join customer_ids i on i.email = lower(c.email);
