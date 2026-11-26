-- Agregar la columna source a la tabla de 2026 (una sola vez)
-- Conectate a la base sql_course_2026_real y corre este archivo.
-- Despues corre 1_load_new.sql

ALTER TABLE public.job_postings_fact ADD COLUMN IF NOT EXISTS source TEXT;

-- Las 2,665 filas que ya estan (Fliar) son la fuente 'fliar'
UPDATE public.job_postings_fact SET source = 'fliar' WHERE source IS NULL;

-- Verificacion:
-- SELECT COUNT(*) FROM job_postings_fact WHERE source = 'fliar'; -- 2665
