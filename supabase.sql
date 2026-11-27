-- ═══════════════════════════════════════════════════════════
-- Votos de "Elige los colores" — correr UNA vez en Supabase:
-- SQL Editor → New query → pegar todo → Run.
--
-- Qué puede hacer cualquiera con la llave anon (la que va en index.html):
--   · insertar UN voto por celular (dispositivo único)
--   · leer el conteo por paleta con la función resultados_votos()
-- Qué NO puede: ver la lista de votos, cambiarlos ni borrarlos.
-- ═══════════════════════════════════════════════════════════

create table if not exists public.votos (
  id bigint generated always as identity primary key,
  paleta text not null check (paleta in ('brasa', 'aguacate', 'pacifico', 'mezcal', 'maiz', 'mora')),
  dispositivo uuid not null unique,
  created_at timestamptz not null default now()
);

alter table public.votos enable row level security;

-- Solo insertar. Sin políticas de select/update/delete: nadie lee filas sueltas.
drop policy if exists votos_insertar on public.votos;
create policy votos_insertar on public.votos
  for insert to anon, authenticated
  with check (true);

revoke all on public.votos from anon, authenticated;
grant insert (paleta, dispositivo) on public.votos to anon, authenticated;

-- Conteo público: devuelve solo paleta + número, nunca los dispositivos.
create or replace function public.resultados_votos()
returns table (paleta text, votos bigint)
language sql stable security definer set search_path = public as $$
  select v.paleta, count(*)::bigint from public.votos v group by v.paleta
$$;

revoke all on function public.resultados_votos() from public;
grant execute on function public.resultados_votos() to anon, authenticated;

-- Para ver los votos tú mismo (como dueño), en el SQL Editor:
--   select paleta, count(*) from votos group by paleta order by 2 desc;
-- Para empezar de cero:
--   truncate votos;
