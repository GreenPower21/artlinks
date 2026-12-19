-- ============================================================
--  ARTLINKS · MODELO NFC CON PIN  (ejecutar en Supabase SQL Editor)
--  Cada llavero = un "code". El cliente reclama su página con un PIN.
--  Sin cuentas ni correo. Toda escritura pasa por funciones seguras.
-- ============================================================

create extension if not exists pgcrypto with schema extensions;

-- Tabla de páginas (una por llavero/código)
create table if not exists public.pages (
  code          text primary key,
  display_name  text,
  company       text,
  bio           text,
  avatar_url    text,
  phone         text,
  email_public  text,
  location      text,
  location_url  text,
  theme         jsonb default '{"bg1":"#0f172a","bg2":"#1e293b","accent":"#38bdf8"}'::jsonb,
  links         jsonb default '[]'::jsonb,
  socials       jsonb default '[]'::jsonb,
  pin_hash      text,
  claimed       boolean default false,
  created_at    timestamptz default now(),
  updated_at    timestamptz default now()
);

alter table public.pages drop constraint if exists pages_code_format;
alter table public.pages add constraint pages_code_format check (code ~ '^[a-z0-9_-]{3,40}$');

alter table public.pages enable row level security;

-- Lectura pública SOLO de columnas no sensibles (nunca pin_hash)
revoke all on public.pages from anon, authenticated;
grant usage on schema public to anon, authenticated;
grant select (code, display_name, company, bio, avatar_url, phone, email_public,
              location, location_url, theme, links, socials, claimed, created_at, updated_at)
  on public.pages to anon, authenticated;

drop policy if exists "pages_public_read" on public.pages;
create policy "pages_public_read" on public.pages for select using (true);
-- Sin políticas de insert/update/delete: nadie escribe directo, solo vía funciones.

-- Reclamar una página (crear o tomar una libre) y fijar el PIN
create or replace function public.claim_page(p_code text, p_pin text, p_data jsonb)
returns text
language plpgsql security definer set search_path = public, extensions as $fn$
begin
  if p_code !~ '^[a-z0-9_-]{3,40}$' then raise exception 'Código inválido'; end if;
  if length(p_pin) < 4 then raise exception 'El PIN debe tener al menos 4 dígitos'; end if;
  if exists (select 1 from public.pages where code = p_code and claimed) then
    raise exception 'Esta página ya fue reclamada';
  end if;
  insert into public.pages
    (code, display_name, company, bio, avatar_url, phone, email_public, location, location_url,
     theme, links, socials, pin_hash, claimed, updated_at)
  values
    (p_code, p_data->>'display_name', p_data->>'company', p_data->>'bio', p_data->>'avatar_url',
     p_data->>'phone', p_data->>'email_public', p_data->>'location', p_data->>'location_url',
     coalesce(p_data->'theme', '{"bg1":"#0f172a","bg2":"#1e293b","accent":"#38bdf8"}'::jsonb),
     coalesce(p_data->'links','[]'::jsonb), coalesce(p_data->'socials','[]'::jsonb),
     extensions.crypt(p_pin, extensions.gen_salt('bf')), true, now())
  on conflict (code) do update set
     display_name=excluded.display_name, company=excluded.company, bio=excluded.bio,
     avatar_url=excluded.avatar_url, phone=excluded.phone, email_public=excluded.email_public,
     location=excluded.location, location_url=excluded.location_url, theme=excluded.theme,
     links=excluded.links, socials=excluded.socials, pin_hash=excluded.pin_hash,
     claimed=true, updated_at=now();
  return 'ok';
end; $fn$;

-- Editar una página existente (verifica PIN)
create or replace function public.edit_page(p_code text, p_pin text, p_data jsonb)
returns text
language plpgsql security definer set search_path = public, extensions as $fn$
declare existing public.pages;
begin
  select * into existing from public.pages where code = p_code;
  if not found then raise exception 'La página no existe'; end if;
  if existing.pin_hash is null or extensions.crypt(p_pin, existing.pin_hash) <> existing.pin_hash then
    raise exception 'PIN incorrecto';
  end if;
  update public.pages set
     display_name=p_data->>'display_name', company=p_data->>'company', bio=p_data->>'bio',
     avatar_url=p_data->>'avatar_url', phone=p_data->>'phone', email_public=p_data->>'email_public',
     location=p_data->>'location', location_url=p_data->>'location_url',
     theme=coalesce(p_data->'theme', theme), links=coalesce(p_data->'links','[]'::jsonb),
     socials=coalesce(p_data->'socials','[]'::jsonb), updated_at=now()
  where code = p_code;
  return 'ok';
end; $fn$;

-- Verificar PIN (para entrar a editar)
create or replace function public.check_pin(p_code text, p_pin text)
returns boolean
language plpgsql security definer set search_path = public, extensions as $fn$
declare h text;
begin
  select pin_hash into h from public.pages where code = p_code;
  if h is null then return false; end if;
  return extensions.crypt(p_pin, h) = h;
end; $fn$;

revoke all on function public.claim_page(text,text,jsonb) from public;
revoke all on function public.edit_page(text,text,jsonb) from public;
revoke all on function public.check_pin(text,text) from public;
grant execute on function public.claim_page(text,text,jsonb) to anon, authenticated;
grant execute on function public.edit_page(text,text,jsonb) to anon, authenticated;
grant execute on function public.check_pin(text,text) to anon, authenticated;

-- Permitir subir foto sin cuenta (al bucket avatars)
drop policy if exists "avatars_insert" on storage.objects;
create policy "avatars_insert" on storage.objects
  for insert to anon, authenticated with check (bucket_id = 'avatars');
drop policy if exists "avatars_update" on storage.objects;
create policy "avatars_update" on storage.objects
  for update to anon, authenticated using (bucket_id = 'avatars');

-- Listo.
