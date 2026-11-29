-- Paying customers on a past moment. Change the timestamp.
select count(*) as paying_customers from customers_history
where valid_from <= :'as_of' and (valid_to is null or valid_to > :'as_of')
  and not deleted and plan <> 'cancelled';
