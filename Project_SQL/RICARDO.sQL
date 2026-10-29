--HOLA RICARDO
SELECT
    job_title_short AS role,
    job_title AS role_name,
    job_location AS location,
    job_schedule_type AS job_type,
    job_work_from_home AS work_from_home,
    salary_year_avg

FROM 
    job_postings_fact

WHERE 
  job_title_short = 'Data Analyst'
  AND job_location = 'Anywhere'
  AND job_work_from_home IS TRUE
  AND salary_year_avg IS NOT NULL

ORDER BY 
  salary_year_avg DESC

LIMIT 100;