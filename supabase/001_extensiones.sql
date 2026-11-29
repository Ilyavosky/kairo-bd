-- Preparacion de Supabase para los trabajos de cron/ (decision 006, D2). Solo Supabase: la CI no
-- tiene estas extensiones. Idempotente.

create extension if not exists pg_cron;
-- En el esquema extensions, no en public (aviso 0014 del linter de Supabase). Sus funciones viven
-- en el esquema net de todos modos.
create extension if not exists pg_net with schema extensions;

-- Los jobs ejecutan "set local role kairo_worker"; postgres necesita SET sobre ese rol.
-- Postgres 16+ no se lo da al creador del rol.
do $$
begin
    execute format('grant kairo_worker to %I with set true', current_user);
end
$$;
