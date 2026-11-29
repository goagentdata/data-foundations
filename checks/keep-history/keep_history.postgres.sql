-- keep-history: the database keeps every past value of a row, so last month stays answerable.
-- Run as the admin user, not the app login. Change customers and its columns to your table.
create table customers_history (
  id int, email text, plan text,
  valid_from timestamptz not null,
  valid_to   timestamptz,               -- null means current
  deleted    boolean not null default false
);
-- security definer: the trigger writes history with the owner's rights, so the app
-- does not need, and does not get, permission to edit the history table.
create function keep_customer_history() returns trigger language plpgsql
security definer set search_path = public as $$
begin
  if tg_op in ('UPDATE','DELETE') then
    update customers_history set valid_to = now()
     where id = old.id and valid_to is null;
  end if;
  if tg_op in ('INSERT','UPDATE') then
    insert into customers_history (id, email, plan, valid_from)
    values (new.id, new.email, new.plan, now());
  else
    insert into customers_history (id, email, plan, valid_from, deleted)
    values (old.id, old.email, old.plan, now(), true);
  end if;
  return null;
end $$;
create trigger customers_history_trg
after insert or update or delete on customers
for each row execute function keep_customer_history();

-- Run once, so today's values are the starting point.
insert into customers_history (id, email, plan, valid_from)
select id, email, plan, now() from customers;
