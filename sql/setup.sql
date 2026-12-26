-- Run once in a dedicated, empty Supabase project. All records are synthetic.
begin;
create table public.organizations (
 id integer primary key, name text unique not null
);
create table public.tickets (
 id integer primary key,
 organization_id integer not null references public.organizations(id),
 subject text not null,
 category text not null check(category in ('billing','login','product')),
 priority text not null check(priority in ('high','normal','low')),
 status text not null check(status in ('open','waiting','resolved'))
);
create index tickets_organization_id_idx on public.tickets (organization_id);
alter table public.organizations enable row level security;
alter table public.tickets enable row level security;
revoke all on public.organizations, public.tickets from public, anon, authenticated;
-- Demo only: these fictional rows are intentionally readable by anyone with the publishable key.
grant select on public.organizations, public.tickets to anon;
create policy demo_orgs on public.organizations for select to anon using (true);
create policy demo_tickets on public.tickets for select to anon using (true);
insert into public.organizations values
(1,'Birch Studio'),(2,'Bayline Tutors'),(3,'Orbit Fitness');
insert into public.tickets values
(101,1,'Charged twice for December','billing','high','open'),
(102,2,'Staff cannot sign in after domain change','login','high','open'),
(103,3,'Calendar shows wrong time zone','product','normal','waiting'),
(104,1,'Need a copy of November invoice','billing','low','resolved'),
(105,3,'Password reset email missing','login','normal','waiting'),
(106,2,'Weekend sessions absent from export','product','normal','open'),
(107,1,'Cannot invite a new instructor','product','normal','open'),
(108,2,'How are extra seats billed?','billing','low','open'),
(109,3,'Invitation link expired','login','normal','resolved'),
(110,1,'Two bookings for the same slot','product','high','open');
commit;
