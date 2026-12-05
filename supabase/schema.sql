-- La Elección: muro público de agradecimientos
create table if not exists public.thanks (
  id bigint generated always as identity primary key,
  name text not null check (char_length(btrim(name)) between 1 and 36),
  message text not null check (char_length(btrim(message)) between 1 and 240),
  created_at timestamptz not null default now()
);

alter table public.thanks enable row level security;

grant select, insert on public.thanks to anon;
grant usage, select on sequence public.thanks_id_seq to anon;

drop policy if exists "Anyone can read gratitude notes" on public.thanks;
create policy "Anyone can read gratitude notes"
on public.thanks for select to anon
using (true);

drop policy if exists "Anyone can post gratitude notes" on public.thanks;
create policy "Anyone can post gratitude notes"
on public.thanks for insert to anon
with check (
  char_length(btrim(name)) between 1 and 36
  and char_length(btrim(message)) between 1 and 240
);

-- Habilitar eventos INSERT para el muro en vivo, sin tocar objetos del esquema realtime.
do $$
begin
  if not exists (
    select 1 from pg_publication_tables
    where pubname = 'supabase_realtime'
      and schemaname = 'public'
      and tablename = 'thanks'
  ) then
    alter publication supabase_realtime add table public.thanks;
  end if;
end $$;

-- Índice para cargar los agradecimientos más recientes en orden estable.
create index if not exists thanks_created_at_id_desc_idx
  on public.thanks (created_at desc, id desc);

-- El muro muestra hasta 300 agradecimientos recientes por dispositivo.
-- La tabla no limita el total de filas; puede seguir creciendo sin perder publicaciones.
-- Nota: verifica que public esté expuesto en Data API settings del proyecto.
-- RLS controla las filas; los GRANT anteriores habilitan los permisos SQL necesarios.