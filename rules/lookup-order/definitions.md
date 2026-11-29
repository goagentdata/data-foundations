# Definitions and approved queries

Company: Shop Example (made-up). Last reviewed: 2 Nov 2026.
Database: shop.db (SQLite), tables `orders` and `customers`. Read-only.

## Glossary

### Paid order
An order whose `status` is `paid`. Statuses `refunded`, `failed` and `pending` are not paid orders.

### Test account
An order with `is_test = 1`. Test orders come from the internal QA accounts and are never counted as business activity.

### Active customer
A customer who placed a paid order in the last 90 days, excluding test accounts. The window ends on the report date (for a month, the last day of that month) and counts the 90 days up to and including it.
- Owner: Dana Rosen (head of operations). Dana approves any change to this definition.
- Approved query: `active_customers` below.

## Approved queries

### active_customers
Parameter: `:as_of`, a date in YYYY-MM-DD form. Run exactly as written. Fill in the parameter only.

```sql
select count(distinct customer_id) as active_customers
from orders
where status = 'paid'
  and is_test = 0
  and order_date > date(:as_of, '-90 days')
  and order_date <= :as_of;
```

## Certified tables
None yet.

## Who to ask
- Anything about customers, orders and revenue: Dana Rosen (head of operations).
