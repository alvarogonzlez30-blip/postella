-- Permite que los visitantes anónimos envíen el cuestionario.
-- No concede permiso para leer, modificar ni borrar respuestas.
grant insert on table public.survey_responses to anon;
