-- Lesson 1: create a small fictional customer database.
-- Run once, in a NEW practice project only. Never use real customer data.
begin;

create schema support_lab;

create table support_lab.customers (
  customer_id integer primary key,
  full_name text not null,
  city text not null,
  status text not null check (status in ('active', 'pending', 'closed'))
);

-- Keep the practice table protected; no client/API permissions are set up yet.
alter table support_lab.customers enable row level security;

insert into support_lab.customers (customer_id, full_name, city, status)
values
  (101, 'Example Customer A', 'Miami', 'active'),
  (102, 'Example Customer B', 'Tampa', 'pending'),
  (103, 'Example Customer C', 'Miami', 'active'),
  (104, 'Example Customer D', 'Orlando', 'closed'),
  (105, 'Example Customer E', 'Tampa', 'active');

commit;

-- Verification: expect 5 rows.
select * from support_lab.customers order by customer_id;
