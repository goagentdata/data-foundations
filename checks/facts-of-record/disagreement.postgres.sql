-- facts-of-record: where does the same fact disagree between the record and its copies? Read-only.
-- Record here: subscriptions, rows with status = 'active'. Copies: users.plan, crm_accounts.plan.
\echo 'Customers whose copies disagree with the record'
select u.id, u.email, u.plan as users_plan, s.plan as billing_plan, c.plan as crm_plan
from users u
left join subscriptions s on s.user_id = u.id and s.status = 'active'
left join crm_accounts c on lower(c.email) = lower(u.email)
where lower(u.plan) is distinct from lower(s.plan)
   or lower(u.plan) is distinct from lower(c.plan)
order by u.id;

\echo 'How many customers are on pro, by place'
select (select count(*) from users where plan = 'pro') as users_table,
       (select count(*) from subscriptions where plan = 'pro' and status = 'active') as billing_record,
       (select count(*) from crm_accounts where lower(plan) = 'pro') as crm;
