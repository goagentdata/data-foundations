-- Made-up data: the same fact, "which plan is this customer on", stored in three places.
drop table if exists users, subscriptions, crm_accounts;
create table users (id int primary key, email text, plan text);
create table subscriptions (user_id int, plan text, status text, started_at date);
create table crm_accounts (email text, plan text);
insert into users values (1,'dana@shop.co','pro'),(2,'li@mail.com','pro'),(3,'eva@mail.de','starter'),(4,'sam@corp.io','starter');
insert into subscriptions values (1,'pro','active','2026-08-01'),(2,'starter','active','2026-09-01'),(3,'starter','cancelled','2026-07-01'),(4,'starter','active','2026-10-01');
insert into crm_accounts values ('dana@shop.co','Pro'),('li@mail.com','Pro'),('eva@mail.de','starter'),('sam@corp.io','enterprise');
