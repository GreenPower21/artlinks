-- ============================================================
--  CONFIGURACIÓN DE LA BASE DE DATOS (ejecutar en Supabase)
--  Supabase > SQL Editor > New query > pega esto > Run.
--  Crea la tabla de perfiles y las reglas de seguridad (RLS).
-- ============================================================

-- 1) Tabla de perfiles (un registro por usuario registrado)
create table if not exists public.profiles (
  id            uuid primary key references auth.users (id) on delete cascade,
  username      text unique not null,
  display_name  text,
  bio           text,
  company       text,
  avatar_url    text,
  phone         text,
  email_public  text,
  location      text,
  location_url  text,
  theme         jsonb default '{"bg1":"#0f172a","bg2":"#1e293b","accent":"#38bdf8"}'::jsonb,
  links         jsonb default '[]'::jsonb,
  socials       jsonb default '[]'::jsonb,
  updated_at    timestamptz default now()
);

-- El username solo puede tener letras minúsculas, números, guion y guion bajo
alter table public.profiles
  drop constraint if exists username_format;
alter table public.profiles
  add constraint username_format check (username ~ '^[a-z0-9_-]{3,30}$');

-- 2) Activar Row Level Security
alter table public.profiles enable row level security;

-- 2b) Permisos de acceso a la tabla para los roles de la API
grant usage on schema public to anon, authenticated;
grant select on public.profiles to anon, authenticated;
grant insert, update, delete on public.profiles to authenticated;

-- 3) Políticas de seguridad
--  a) Cualquiera puede VER los perfiles (son páginas públicas)
drop policy if exists "perfiles visibles para todos" on public.profiles;
create policy "perfiles visibles para todos"
  on public.profiles for select
  using (true);

--  b) Un usuario solo puede CREAR su propio perfil
drop policy if exists "crear mi perfil" on public.profiles;
create policy "crear mi perfil"
  on public.profiles for insert
  with check (auth.uid() = id);

--  c) Un usuario solo puede EDITAR su propio perfil
drop policy if exists "editar mi perfil" on public.profiles;
create policy "editar mi perfil"
  on public.profiles for update
  using (auth.uid() = id)
  with check (auth.uid() = id);

--  d) Un usuario solo puede BORRAR su propio perfil
drop policy if exists "borrar mi perfil" on public.profiles;
create policy "borrar mi perfil"
  on public.profiles for delete
  using (auth.uid() = id);

-- 4) Actualizar updated_at automáticamente
create or replace function public.touch_updated_at()
returns trigger language plpgsql as $$
begin
  new.updated_at = now();
  return new;
end; $$;

drop trigger if exists trg_touch_updated_at on public.profiles;
create trigger trg_touch_updated_at
  before update on public.profiles
  for each row execute function public.touch_updated_at();

-- 5) Almacenamiento de imágenes (fotos de perfil), máximo 5 MB
insert into storage.buckets (id, name, public, file_size_limit)
values ('avatars', 'avatars', true, 5242880)
on conflict (id) do update set public = true, file_size_limit = 5242880;

drop policy if exists "avatars_read" on storage.objects;
create policy "avatars_read" on storage.objects
  for select using (bucket_id = 'avatars');

drop policy if exists "avatars_insert" on storage.objects;
create policy "avatars_insert" on storage.objects
  for insert to authenticated
  with check (bucket_id = 'avatars' and (storage.foldername(name))[1] = auth.uid()::text);

drop policy if exists "avatars_update" on storage.objects;
create policy "avatars_update" on storage.objects
  for update to authenticated
  using (bucket_id = 'avatars' and (storage.foldername(name))[1] = auth.uid()::text);

drop policy if exists "avatars_delete" on storage.objects;
create policy "avatars_delete" on storage.objects
  for delete to authenticated
  using (bucket_id = 'avatars' and (storage.foldername(name))[1] = auth.uid()::text);

-- Listo. Vuelve a tu web.
