-- Made-up exports. Two billing emails are capitalised differently from the CRM, on purpose.
drop table if exists customer_facts, customer_ids, crm_export, billing_export;
create table crm_export (email text, deal_stage text, owner text, exported_at timestamptz);
create table billing_export (email text, status text, exported_at timestamptz);
insert into crm_export values
 ('dana@shop.co','won','Maya','2026-11-01'),('li@mail.com','won','Maya','2026-11-01'),
 ('eva@mail.de','lost','Avi','2026-11-01'),('sam@corp.io','won','Avi','2026-11-01'),
 ('noa@kite.io','won','Maya','2026-11-01'),('omer@bay.co','open','Avi','2026-11-01'),
 ('rina@lab.ai','won','Maya','2026-11-01'),('tom@grid.dev','won','Avi','2026-11-01'),
 ('maya@arc.io','lost','Avi','2026-11-01'),('ben@loom.co','won','Maya','2026-11-01'),
 ('yael@nest.io','won','Avi','2026-11-01'),('dan@pine.co','open','Maya','2026-11-01');
insert into billing_export values
 ('dana@shop.co','active','2026-11-01'),('LI@mail.com','cancelled','2026-11-01'),
 ('sam@corp.io','active','2026-11-01'),('Noa@Kite.io','active','2026-11-01'),
 ('rina@lab.ai','past_due','2026-11-01'),('tom@grid.dev','active','2026-11-01'),
 ('ben@loom.co','cancelled','2026-11-01'),('yael@nest.io','active','2026-11-01'),
 ('dan@pine.co','active','2026-11-01'),('new@corp.io','active','2026-11-01');
