-- Admin: jmax.group.world@gmail.com. Supabase > SQL Editor-da işə salın.
create table public.items(
  id bigint generated always as identity primary key,
  section text not null check (section in ('gallery','projects')),
  title text not null,
  description text,
  image_path text,
  created_at timestamptz not null default now()
);
alter table public.items enable row level security;
grant select on public.items to anon, authenticated;
grant insert, delete on public.items to authenticated;
create policy read_all on public.items for select using (true);
create policy admin_insert on public.items for insert to authenticated with check ((auth.jwt()->>'email')='jmax.group.world@gmail.com');
create policy admin_delete on public.items for delete to authenticated using ((auth.jwt()->>'email')='jmax.group.world@gmail.com');

insert into storage.buckets(id,name,public) values ('media','media',true);
create policy media_insert on storage.objects for insert to authenticated with check (bucket_id='media' and (auth.jwt()->>'email')='jmax.group.world@gmail.com');
create policy media_select on storage.objects for select to authenticated using (bucket_id='media');
create policy media_delete on storage.objects for delete to authenticated using (bucket_id='media' and (auth.jwt()->>'email')='jmax.group.world@gmail.com');
