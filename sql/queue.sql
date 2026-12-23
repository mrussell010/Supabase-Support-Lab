-- Unresolved queue: high priority first, then normal and low.
select t.id, o.name, t.subject, t.priority, t.status
from public.tickets t join public.organizations o on o.id = t.organization_id
where t.status <> 'resolved'
order by case t.priority when 'high' then 1 when 'normal' then 2 else 3 end, t.id;

-- Review one organization's history, including closed cases.
select t.id, t.subject, t.status
from public.organizations o join public.tickets t on t.organization_id = o.id
where o.name = 'Birch Studio' order by t.id;

-- Count all tickets by category.
select category, count(*) as total from public.tickets group by category order by category;
