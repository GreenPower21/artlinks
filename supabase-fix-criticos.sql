-- ============================================================
--  ARTLINKS · Corrección de 1 fallo crítico y 3 altos
--  Ejecutar en Supabase SQL Editor DESPUÉS de publicar el index.html nuevo.
--  No borra datos ni cambia tablas. Se puede ejecutar más de una vez.
-- ============================================================
begin;

-- 1) CRÍTICO: el intento fallido de PIN debe quedar contado
create or replace function public._pin_check(p_code text, p_pin text) returns boolean
language plpgsql security definer set search_path = public, extensions as $$
declare r public.pages;
begin
  -- "for update": los intentos simultáneos sobre el mismo llavero hacen fila
  select * into r from public.pages where code = p_code for update;
  if not found then return false; end if;
  if r.pin_locked_until is not null and r.pin_locked_until > now() then
    raise exception 'Demasiados intentos. Espera unos minutos e inténtalo de nuevo.';
  end if;
  if r.pin_hash is not null and extensions.crypt(p_pin, r.pin_hash) = r.pin_hash then
    update public.pages set pin_fails = 0, pin_locked_until = null where code = p_code;
    return true;
  end if;
  update public.pages set
    pin_locked_until = case when pin_fails + 1 >= 10 then now() + interval '15 minutes' else pin_locked_until end,
    pin_fails        = case when pin_fails + 1 >= 10 then 0 else pin_fails + 1 end
  where code = p_code;
  return false;
end; $$;

create or replace function public.edit_page(p_code text, p_pin text, p_data jsonb)
returns text
language plpgsql security definer set search_path = public, extensions as $fn$
begin
  if not exists (select 1 from public.pages where code = p_code) then raise exception 'La página no existe'; end if;
  -- Devolver un valor (no lanzar error): un error desharía el contador de intentos
  if not coalesce(public._pin_check(p_code, p_pin), false) then return 'bad_pin'; end if;
  perform public._validate_page_data(p_data);
  update public.pages set
     display_name=p_data->>'display_name', company=p_data->>'company', bio=p_data->>'bio',
     avatar_url=p_data->>'avatar_url', phone=p_data->>'phone', email_public=p_data->>'email_public',
     location=p_data->>'location', location_url=p_data->>'location_url',
     theme=coalesce(p_data->'theme', theme), links=coalesce(p_data->'links','[]'::jsonb),
     socials=coalesce(p_data->'socials','[]'::jsonb), updated_at=now()
  where code = p_code;
  return 'ok';
end; $fn$;

-- 2) ALTO: ser administrador exige sesión con 2FA (aal2)
create or replace function public.is_admin() returns boolean
language sql stable security definer set search_path = public as $$
  select coalesce(auth.jwt()->>'aal', '') = 'aal2'
     and exists (select 1 from public.admins where id = auth.uid());
$$;

-- 3 y 4) ALTOS: fotos. Sin listar, sin sobrescribir; solo imágenes en carpetas de llaveros reales
create or replace function public._avatar_path_ok(p_name text) returns boolean
language sql stable security definer set search_path = public as $$
  select p_name ~ '^[a-z0-9_-]{3,40}/avatar_[0-9]{10,16}\.(jpg|png|webp|gif)$'
     and exists (select 1 from public.pages
                 where code = split_part(p_name, '/', 1) and active is not false);
$$;
revoke all on function public._avatar_path_ok(text) from public;
grant execute on function public._avatar_path_ok(text) to anon, authenticated;

drop policy if exists "avatars_read"   on storage.objects;  -- las fotos siguen viéndose por su URL pública
drop policy if exists "avatars_update" on storage.objects;
drop policy if exists "avatars_insert" on storage.objects;
create policy "avatars_insert" on storage.objects
  for insert to anon, authenticated
  with check (bucket_id = 'avatars' and public._avatar_path_ok(name));

update storage.buckets
   set file_size_limit = 5242880,
       allowed_mime_types = array['image/jpeg','image/png','image/webp','image/gif']
 where id = 'avatars';

commit;

-- Comprobación: solo debe aparecer avatars_insert (y avatars_delete) para 'avatars'
select policyname, cmd, roles, qual, with_check
  from pg_policies where schemaname = 'storage' and tablename = 'objects';
