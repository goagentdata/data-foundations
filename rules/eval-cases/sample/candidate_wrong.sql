select count(distinct customer_id) as active_customers
from orders
where order_date > date('2026-10-31', '-90 days') and order_date <= '2026-10-31';
