-- The current frontend uses the public anon key and does not use Supabase Auth.
-- These policies intentionally allow public member lookup and management.
-- Any visitor can read member records and insert or delete members.

alter table public.members enable row level security;

drop policy if exists "members_anon_select" on public.members;
drop policy if exists "members_anon_insert" on public.members;
drop policy if exists "members_anon_delete" on public.members;

create policy "members_anon_select"
on public.members
for select
to anon
using (true);

create policy "members_anon_insert"
on public.members
for insert
to anon
with check (true);

create policy "members_anon_delete"
on public.members
for delete
to anon
using (true);
