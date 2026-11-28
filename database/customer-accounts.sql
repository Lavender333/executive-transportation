begin;
alter table public.ride_requests add column if not exists customer_user_id uuid references auth.users(id) on delete set null;
create index if not exists ride_requests_customer_user_idx on public.ride_requests(customer_user_id, created_at desc);
grant select on public.ride_requests to authenticated;
drop policy if exists "Customers read their own requests" on public.ride_requests;
create policy "Customers read their own requests" on public.ride_requests for select to authenticated
  using (customer_user_id = (select auth.uid()));
commit;
