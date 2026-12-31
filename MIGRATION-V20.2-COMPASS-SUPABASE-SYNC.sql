-- V20.2 Mind Compass cloud sync. Review before applying; not executed here.
create table if not exists public.mindrid_compass_documents (
 user_id uuid primary key references auth.users(id) on delete cascade,
 document jsonb not null default '{}'::jsonb check (jsonb_typeof(document) = 'object'),
 updated_at timestamptz not null default now()
);
alter table public.mindrid_compass_documents enable row level security;
drop policy if exists mindrid_compass_select_own on public.mindrid_compass_documents;
create policy mindrid_compass_select_own on public.mindrid_compass_documents for select to authenticated using (user_id = (select auth.uid()));
drop policy if exists mindrid_compass_insert_own on public.mindrid_compass_documents;
create policy mindrid_compass_insert_own on public.mindrid_compass_documents for insert to authenticated with check (user_id = (select auth.uid()));
drop policy if exists mindrid_compass_update_own on public.mindrid_compass_documents;
create policy mindrid_compass_update_own on public.mindrid_compass_documents for update to authenticated using (user_id = (select auth.uid())) with check (user_id = (select auth.uid()));
revoke all on public.mindrid_compass_documents from anon, public;
grant select, insert, update on public.mindrid_compass_documents to authenticated;
