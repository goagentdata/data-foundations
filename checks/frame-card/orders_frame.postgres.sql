-- frame-card: the card as a view, so exceptions and the stop rule are counted, not remembered.
-- The stop rule for currency comes before the exceptions, because the first match wins:
-- a refund in euros must go to a person, not be netted as dollars.
create view orders_frame as
select o.*,
  case
    when lower(customer_email) like '%@ourco.com' then 'exception: internal or test account'
    when currency is distinct from 'USD'           then 'no slot fits: currency'
    when status = 'refunded'  then 'exception: refund'
    when status = 'pending'   then 'exception: not paid yet'
    when status = 'paid' and amount > 0 then 'fits'
    else 'no slot fits: other'
  end as frame_match
from orders o;

\echo 'naive revenue: sum of amount'
select sum(amount) as naive_sum from orders;
\echo 'each row fits, is a known exception, or fits no slot'
select frame_match, count(*), sum(amount)
from orders_frame group by 1 order by 1;
\echo 'revenue by the card: rows that fit, plus refunds'
select sum(amount) as revenue from orders_frame where frame_match in ('fits', 'exception: refund');
\echo 'rows to ask a person about'
select id, customer_email, amount, currency, status from orders_frame where frame_match like 'no slot fits%' order by id;
