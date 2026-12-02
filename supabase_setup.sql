-- Fichas de Obra V2: tablas privadas por usuario y almacenamiento para archivos.
create table if not exists public.registros (
  user_id uuid not null references auth.users(id) on delete cascade,
  id text not null,
  tipo text not null check (tipo in ('ficha','catalogo')),
  payload jsonb not null default '{}'::jsonb,
  deleted boolean not null default false,
  updated_at timestamptz not null default now(),
  primary key (user_id,id)
);
grant select,insert,update,delete on public.registros to authenticated;
create index if not exists registros_usuario_tipo on public.registros(user_id,tipo);
alter table public.registros enable row level security;
drop policy if exists "Cada usuario lee sus registros" on public.registros;
create policy "Cada usuario lee sus registros" on public.registros for select to authenticated using ((select auth.uid())=user_id);
drop policy if exists "Cada usuario inserta sus registros" on public.registros;
create policy "Cada usuario inserta sus registros" on public.registros for insert to authenticated with check ((select auth.uid())=user_id);
drop policy if exists "Cada usuario edita sus registros" on public.registros;
create policy "Cada usuario edita sus registros" on public.registros for update to authenticated
  using ((select auth.uid())=user_id) with check ((select auth.uid())=user_id);
-- Bucket privado: archivos separados por el UUID del usuario, máximo 20 MiB por archivo.
insert into storage.buckets(id,name,public,file_size_limit) values ('archivos','archivos',false,20971520)
  on conflict (id) do update set public=false;
drop policy if exists "Usuarios suben sus archivos" on storage.objects;
create policy "Usuarios suben sus archivos" on storage.objects for insert to authenticated
  with check (bucket_id='archivos' and (storage.foldername(name))[1]=(select auth.uid())::text);
drop policy if exists "Usuarios leen sus archivos" on storage.objects;
create policy "Usuarios leen sus archivos" on storage.objects for select to authenticated
  using (bucket_id='archivos' and (storage.foldername(name))[1]=(select auth.uid())::text);
drop policy if exists "Usuarios actualizan sus archivos" on storage.objects;
create policy "Usuarios actualizan sus archivos" on storage.objects for update to authenticated
  using (bucket_id='archivos' and (storage.foldername(name))[1]=(select auth.uid())::text)
  with check (bucket_id='archivos' and (storage.foldername(name))[1]=(select auth.uid())::text);
drop policy if exists "Usuarios eliminan sus archivos" on storage.objects;
create policy "Usuarios eliminan sus archivos" on storage.objects for delete to authenticated
  using (bucket_id='archivos' and (storage.foldername(name))[1]=(select auth.uid())::text);
