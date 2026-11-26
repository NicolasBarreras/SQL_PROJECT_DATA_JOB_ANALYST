-- Cargar los 4 CSV de 2026 (data real Fliar, filtrada) en PostgreSQL
-- Corre este archivo con psql desde la carpeta carga-2026
-- (las rutas data/... son relativas a esa carpeta, no hay que editar nada):
--   psql -U postgres -d sql_course_2026_real -f sql_load/3_load_csvs.sql
-- Antes: 1_create_database.sql y 2_create_tables.sql, en ese orden.

\copy company_dim FROM   'data/company_dim.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');
\copy skills_dim FROM   'data/skills_dim.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');
\copy job_postings_fact FROM   'data/job_postings_fact.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');
\copy skills_job_dim FROM   'data/skills_job_dim.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');

-- Verificacion de integridad (conteos de archivo, no analisis):
-- SELECT COUNT(*) FROM job_postings_fact; -- 2665
-- SELECT COUNT(*) FROM company_dim;      -- 904
-- SELECT COUNT(*) FROM skills_dim;       -- 4630
-- SELECT COUNT(*) FROM skills_job_dim;   -- 17350
-- SELECT MIN(job_posted_date), MAX(job_posted_date) FROM job_postings_fact; -- 2026-01-01 a 2026-06-30
