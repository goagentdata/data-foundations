select count(distinct customer_id) as active_customers
from orders
where status = 'paid' and is_test = 0
  and order_date > date('2026-10-31', '-90 days') and order_date <= '2026-10-31';
