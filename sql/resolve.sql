-- Simulate resolving #103 after confirmation. Run the entire block together.
begin;
update public.tickets set status = 'resolved'
where id = 103 and status = 'waiting'
returning id, status;
rollback;
