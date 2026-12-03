-- POSTELLA · tabla para respuestas del cuestionario
create table if not exists public.survey_responses (
  id bigint generated always as identity primary key,
  created_at timestamptz not null default now(),
  answers jsonb not null
);

alter table public.survey_responses enable row level security;

-- Los visitantes pueden enviar respuestas, pero no leer ni modificar respuestas.
drop policy if exists "allow anonymous survey submissions" on public.survey_responses;
create policy "allow anonymous survey submissions"
on public.survey_responses
for insert
to anon
with check (jsonb_typeof(answers) = 'object');

-- No crear políticas SELECT/UPDATE/DELETE para anon.
