-- ============================================================
--  ARTLINKS · PANEL ADMIN (login + permisos de servidor)
--  Ejecutar en Supabase SQL Editor.
--  PARTE 1 (segura de correr ya). La PARTE 2 (al final) córrela
--  SOLO después de publicar el index.html nuevo que usa get_page.
-- ============================================================

create extension if not exists pgcrypto with schema extensions;

-- Columnas nuevas en pages
alter table public.pages add column if not exists active boolean default true;
alter table public.pages add column if not exists label  text;   -- etiqueta privada del vendedor (nº de cliente / nombre)

-- Quién es administrador (solo tú)
create table if not exists public.admins (
  id uuid primary key references auth.users(id) on delete cascade,
  added_at timestamptz default now()
);
alter table public.admins enable row level security;
revoke all on public.admins from anon, authenticated;  -- nadie lee la lista de admins desde el cliente

create or replace function public.is_admin() returns boolean
language sql stable security definer set search_path = public as $$
  select coalesce(auth.jwt()->>'aal', '') = 'aal2'
     and exists (select 1 from public.admins where id = auth.uid());
$$;
grant execute on function public.is_admin() to authenticated;

-- Lectura pública de UNA sola página por código (sin enumerar, sin pin, sin etiqueta)
create or replace function public.get_page(p_code text)
returns table (code text, display_name text, company text, bio text, avatar_url text,
               phone text, email_public text, location text, location_url text,
               theme jsonb, links jsonb, socials jsonb, claimed boolean, active boolean)
language sql security definer set search_path = public as $$
  select code, display_name, company, bio, avatar_url, phone, email_public, location,
         location_url, theme, links, socials, claimed, active
  from public.pages where code = p_code;
$$;
grant execute on function public.get_page(text) to anon, authenticated;

-- Admin: ver todas las personas registradas
create or replace function public.admin_list_pages()
returns table (code text, label text, display_name text, company text, claimed boolean,
               active boolean, created_at timestamptz, updated_at timestamptz)
language plpgsql security definer set search_path = public as $$
begin
  if not public.is_admin() then raise exception 'No autorizado'; end if;
  return query select p.code, p.label, p.display_name, p.company, p.claimed, p.active, p.created_at, p.updated_at
               from public.pages p order by p.created_at desc;
end; $$;
grant execute on function public.admin_list_pages() to authenticated;

-- Admin: poner/cambiar la etiqueta (pre-registra el código si aún no existe)
create or replace function public.admin_set_label(p_code text, p_label text)
returns text language plpgsql security definer set search_path = public as $$
begin
  if not public.is_admin() then raise exception 'No autorizado'; end if;
  if p_code !~ '^[a-z0-9_-]{3,40}$' then raise exception 'Código inválido'; end if;
  insert into public.pages (code, label) values (p_code, p_label)
    on conflict (code) do update set label = excluded.label, updated_at = now();
  return 'ok';
end; $$;
grant execute on function public.admin_set_label(text,text) to authenticated;

-- Admin: resetear el PIN de un cliente que lo olvidó
create or replace function public.admin_reset_pin(p_code text, p_pin text)
returns text language plpgsql security definer set search_path = public, extensions as $$
begin
  if not public.is_admin() then raise exception 'No autorizado'; end if;
  if length(p_pin) < 4 then raise exception 'El PIN debe tener al menos 4 dígitos'; end if;
  update public.pages set pin_hash = extensions.crypt(p_pin, extensions.gen_salt('bf')), updated_at = now()
    where code = p_code;
  if not found then raise exception 'No existe esa página'; end if;
  return 'ok';
end; $$;
grant execute on function public.admin_reset_pin(text,text) to authenticated;

-- Admin: activar / desactivar un llavero (p. ej. perdido)
create or replace function public.admin_set_active(p_code text, p_active boolean)
returns text language plpgsql security definer set search_path = public as $$
begin
  if not public.is_admin() then raise exception 'No autorizado'; end if;
  update public.pages set active = p_active, updated_at = now() where code = p_code;
  if not found then raise exception 'No existe esa página'; end if;
  return 'ok';
end; $$;
grant execute on function public.admin_set_active(text,boolean) to authenticated;

-- Admin: reiniciar un llavero (borra datos + PIN, queda LIBRE para re-entregar; el código no cambia)
create or replace function public.admin_reset_page(p_code text)
returns text language plpgsql security definer set search_path = public as $$
begin
  if not public.is_admin() then raise exception 'No autorizado'; end if;
  update public.pages set
    display_name=null, company=null, bio=null, avatar_url=null, phone=null, email_public=null,
    location=null, location_url=null, theme=null, links='[]'::jsonb, socials='[]'::jsonb,
    pin_hash=null, claimed=false, active=true, label=null, pin_fails=0, pin_locked_until=null, updated_at=now()
  where code = p_code;
  if not found then raise exception 'No existe esa página'; end if;
  return 'ok';
end; $$;
grant execute on function public.admin_reset_page(text) to authenticated;

-- Admin: eliminar un llavero por completo (no se puede deshacer)
create or replace function public.admin_delete_page(p_code text)
returns text language plpgsql security definer set search_path = public as $$
begin
  if not public.is_admin() then raise exception 'No autorizado'; end if;
  delete from public.pages where code = p_code;
  if not found then raise exception 'No existe esa página'; end if;
  return 'ok';
end; $$;
grant execute on function public.admin_delete_page(text) to authenticated;

-- Sesión única: el panel solo se usa en un lugar a la vez
alter table public.admins add column if not exists session_token text;

create or replace function public.admin_claim_session(p_token text) returns text
language plpgsql security definer set search_path = public as $$
begin
  if not public.is_admin() then raise exception 'No autorizado'; end if;
  update public.admins set session_token = p_token where id = auth.uid();
  return 'ok';
end; $$;
grant execute on function public.admin_claim_session(text) to authenticated;

create or replace function public.admin_session_ok(p_token text) returns boolean
language sql security definer set search_path = public as $$
  select exists (select 1 from public.admins where id = auth.uid() and session_token = p_token);
$$;
grant execute on function public.admin_session_ok(text) to authenticated;

-- ============================================================
--  PARTE 2 — CORRER SOLO DESPUÉS de publicar el index.html que usa get_page.
--  Cierra la lectura directa para que nadie pueda listar a todos tus clientes.
-- ------------------------------------------------------------
--  revoke select on public.pages from anon, authenticated;
--  drop policy if exists "pages_public_read" on public.pages;
-- ============================================================
