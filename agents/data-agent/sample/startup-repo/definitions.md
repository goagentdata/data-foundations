# Definitions and approved queries

## Glossary
### Active customer
A customer who placed a paid order in the last 90 days, excluding test accounts. Owner: Dana Rosen.

## Approved queries
### active_customers
select count(distinct customer_id) from orders
where status = 'paid' and is_test = 0 and order_date > date(:as_of, '-90 days') and order_date <= :as_of;
