-- Checks on the customer table. Run after every copy. Read-only.
\echo 'A. customers won in the CRM and active in billing, joined on the exact email (what a per-question join does)'
select count(*) as exact_email_join
from crm_export c join billing_export b on c.email = b.email
where c.deal_stage = 'won' and b.status = 'active';

\echo 'B. the same question on the matched table'
with latest as (
  select distinct on (customer_id, fact) customer_id, fact, value
  from customer_facts order by customer_id, fact, valid_from desc
)
select count(*) as matched_table from (
  select customer_id from latest group by customer_id
  having max(value) filter (where fact = 'deal_stage') = 'won'
     and max(value) filter (where fact = 'status') = 'active'
) t;

\echo 'Check 1. tools contradict each other: won in the CRM, not active in billing'
with latest as (
  select distinct on (customer_id, fact) customer_id, fact, value
  from customer_facts order by customer_id, fact, valid_from desc
)
select i.email,
  max(value) filter (where fact = 'deal_stage') as crm_stage,
  max(value) filter (where fact = 'status')     as billing_status
from customer_ids i join latest using (customer_id)
group by i.email
having max(value) filter (where fact = 'deal_stage') = 'won'
   and max(value) filter (where fact = 'status') is distinct from 'active'
order by i.email;

\echo 'Check 2. paying, but unknown to the CRM'
select i.email from customer_ids i
where exists (select 1 from customer_facts f
              where f.customer_id = i.customer_id and f.fact = 'status' and f.value = 'active')
  and not exists (select 1 from customer_facts f
                  where f.customer_id = i.customer_id and f.source = 'crm')
order by i.email;

\echo 'Check 3. did each copy arrive? compare last_seen with your schedule'
select source, max(valid_from)::date as last_seen from customer_facts group by source order by source;
