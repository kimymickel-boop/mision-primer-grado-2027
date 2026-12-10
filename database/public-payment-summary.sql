-- Read-only projection for the graduation payment summary.
create view public.mision_public_payment_summary
with (security_barrier = true) as
select f.child as family_label,
       coalesce(sum(p.amount), 0)::numeric(12,2) as paid,
       greatest(209.99 - coalesce(sum(p.amount), 0), 0)::numeric(12,2) as due
from public.mision_families as f
left join public.mision_payments as p
  on p.family = f.id and p.state = 'approved'
where f.id between 1 and 12 and btrim(f.child) <> ''
group by f.id, f.child;

revoke all on public.mision_public_payment_summary from public, anon, authenticated;
grant select on public.mision_public_payment_summary to anon, authenticated;
