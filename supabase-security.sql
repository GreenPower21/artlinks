-- ============================================================
--  ARTLINKS · ENDURECIMIENTO DE SEGURIDAD (OWASP)
--  Ejecutar en Supabase SQL Editor DESPUÉS de supabase-nfc.sql y supabase-admin.sql.
--  Añade: anti fuerza-bruta del PIN (bloqueo) + límites de tamaño de datos.
-- ============================================================

-- Contadores para bloquear el PIN tras varios fallos
alter table public.pages add column if not exists pin_fails        int not null default 0;
alter table public.pages add column if not exists pin_locked_until timestamptz;

-- Validación de tamaño de los datos (evita abuso / DoS por payloads enormes)
create or replace function public._validate_page_data(p_data jsonb) returns void
language plpgsql set search_path = public as $$
begin
  if length(coalesce(p_data->>'display_name','')) > 80  then raise exception 'El nombre es demasiado largo'; end if;
  if length(coalesce(p_data->>'company',''))      > 80  then raise exception 'La empresa es demasiado larga'; end if;
  if length(coalesce(p_data->>'bio',''))          > 600 then raise exception 'La bio es demasiado larga'; end if;
  if length(coalesce(p_data->>'phone',''))        > 40  then raise exception 'Teléfono inválido'; end if;
  if length(coalesce(p_data->>'email_public','')) > 120 then raise exception 'Correo inválido'; end if;
  if length(coalesce(p_data->>'location',''))     > 120 then raise exception 'La ubicación es demasiado larga'; end if;
  if length(coalesce(p_data->>'location_url','')) > 400 then raise exception 'El enlace del mapa es demasiado largo'; end if;
  if length(coalesce(p_data->>'avatar_url',''))   > 400 then raise exception 'El enlace de la imagen es demasiado largo'; end if;
  if jsonb_typeof(coalesce(p_data->'links','[]'::jsonb))   <> 'array'
     or jsonb_array_length(coalesce(p_data->'links','[]'::jsonb))   > 30 then raise exception 'Demasiados enlaces'; end if;
  if jsonb_typeof(coalesce(p_data->'socials','[]'::jsonb)) <> 'array'
     or jsonb_array_length(coalesce(p_data->'socials','[]'::jsonb)) > 30 then raise exception 'Demasiadas redes'; end if;
  if length(coalesce(p_data::text,'')) > 12000 then raise exception 'Los datos son demasiado grandes'; end if;
end; $$;
revoke all on function public._validate_page_data(jsonb) from public;

-- Verificación de PIN con bloqueo: 10 fallos => 15 min bloqueado
create or replace function public._pin_check(p_code text, p_pin text) returns boolean
language plpgsql security definer set search_path = public, extensions as $$
declare r public.pages;
begin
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
revoke all on function public._pin_check(text,text) from public;

-- check_pin ahora pasa por el bloqueo
create or replace function public.check_pin(p_code text, p_pin text) returns boolean
language sql security definer set search_path = public, extensions as $$
  select public._pin_check(p_code, p_pin);
$$;
revoke all on function public.check_pin(text,text) from public;
grant execute on function public.check_pin(text,text) to anon, authenticated;

-- claim_page: valida tamaño de datos
create or replace function public.claim_page(p_code text, p_pin text, p_data jsonb)
returns text
language plpgsql security definer set search_path = public, extensions as $fn$
declare was_claimed boolean;
begin
  if p_code !~ '^[a-z0-9_-]{3,40}$' then raise exception 'Código inválido'; end if;
  if length(p_pin) < 4 or length(p_pin) > 12 then raise exception 'El PIN debe tener entre 4 y 12 caracteres'; end if;
  perform public._validate_page_data(p_data);
  select claimed into was_claimed from public.pages where code = p_code;
  if not found then raise exception 'Este código no está disponible. Pide uno válido a quien te dio el llavero.'; end if;
  if was_claimed then raise exception 'Esta página ya fue reclamada'; end if;
  update public.pages set
     display_name=p_data->>'display_name', company=p_data->>'company', bio=p_data->>'bio',
     avatar_url=p_data->>'avatar_url', phone=p_data->>'phone', email_public=p_data->>'email_public',
     location=p_data->>'location', location_url=p_data->>'location_url',
     theme=coalesce(p_data->'theme', theme), links=coalesce(p_data->'links','[]'::jsonb),
     socials=coalesce(p_data->'socials','[]'::jsonb),
     pin_hash=extensions.crypt(p_pin, extensions.gen_salt('bf')), claimed=true, updated_at=now()
  where code = p_code;
  return 'ok';
end; $fn$;
revoke all on function public.claim_page(text,text,jsonb) from public;
grant execute on function public.claim_page(text,text,jsonb) to anon, authenticated;

-- edit_page: verifica PIN con bloqueo + valida tamaño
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
revoke all on function public.edit_page(text,text,jsonb) from public;
grant execute on function public.edit_page(text,text,jsonb) to anon, authenticated;

-- Listo: PIN con bloqueo y datos acotados.
