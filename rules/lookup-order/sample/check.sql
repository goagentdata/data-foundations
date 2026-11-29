-- The approved query with :as_of = 2026-10-31, then the naive count an agent tends to write without the rule.
select 'approved query: active customers' as what, count(distinct customer_id) as n
from orders
where status = 'paid' and is_test = 0
  and order_date > date('2026-10-31', '-90 days') and order_date <= '2026-10-31'
union all
select 'naive: customers with any order in the window', count(distinct customer_id)
from orders
where order_date > date('2026-10-31', '-90 days') and order_date <= '2026-10-31';
