# orders: frame card
One row is: one order attempt by a customer. Revenue counts only paid orders.
Default: status paid, amount positive, currency USD, a real customer.
Known exceptions (keep the frame, leave the row out of revenue or net it):
- Emails ending @ourco.com are our own test and internal accounts. Leave them out of every customer number.
- status refunded: a refund of an earlier order, amount is negative. Subtract it from revenue in the month it happens.
- status pending: not paid yet. Not revenue.
Stop and ask a person when a row fits none of the above, for example a currency other than USD. Do not convert or guess.
Stakes: revenue is a board number. State what you excluded and why.
Run SQL for every number; never add numbers yourself.
