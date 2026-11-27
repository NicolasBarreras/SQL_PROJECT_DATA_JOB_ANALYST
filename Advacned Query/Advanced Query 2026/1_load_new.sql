-- Cargar el resto del 2026 en sql_course_2026_real (nuevas filas, no repite Fliar)
-- 1. Primero corre 0_add_source_column.sql (una sola vez)
-- 2. En psql, reemplaza /Users/macbook/Downloads/carga-2026-resto/data por la carpeta data/ de este pack y corre:

\copy company_dim FROM '/Users/macbook/Downloads/carga-2026-resto/data/new_company_dim.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');
\copy skills_dim FROM '/Users/macbook/Downloads/carga-2026-resto/data/new_skills_dim.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');
\copy job_postings_fact (job_id, company_id, job_title_short, job_title, job_location, job_via, job_schedule_type, job_work_from_home, search_location, job_posted_date, job_no_degree_mention, job_health_insurance, job_country, salary_rate, salary_year_avg, salary_hour_avg, source) FROM '/Users/macbook/Downloads/carga-2026-resto/data/new_job_postings_fact.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');
\copy skills_job_dim FROM '/Users/macbook/Downloads/carga-2026-resto/data/new_skills_job_dim.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');

-- Verificacion de integridad (conteos, no analisis):
-- SELECT COUNT(*) FROM job_postings_fact; -- 85700  (2665 Fliar + 83035 nuevas)
-- SELECT COUNT(*) FROM company_dim;      -- 4239   (904 + 3335 nuevas)
-- SELECT COUNT(*) FROM skills_dim;       -- 4780   (4630 + 150 nuevas)
-- SELECT COUNT(*) FROM skills_job_dim;   -- 671211 (17350 + 653861 nuevas)
-- SELECT source, COUNT(*) FROM job_postings_fact GROUP BY source ORDER BY 2 DESC;
-- SELECT MIN(job_posted_date), MAX(job_posted_date) FROM job_postings_fact; -- 2026-01-01 a 2026-11-18
