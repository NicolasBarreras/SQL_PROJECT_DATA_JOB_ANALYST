/*
Question: What are the top-paying data analyst jobs?
- Identify the top 10 highest-paying Data Analyst roles that are available
- Focuses on job postings with specified salaries (remove nulls)
- BONUS: Include company names of top 10 roles
*/
SELECT
    Job_id,
    job_title AS role_name,
    job_location AS location,
    job_schedule_type AS job_type,
    salary_year_avg,
    job_posted_date::date AS posted_date,
    name AS company_name
FROM
    job_postings_fact
LEFT JOIN
    company_dim ON job_postings_fact.company_id = company_dim.company_id
WHERE
  job_title_short = 'Data Analyst'
  AND salary_year_avg IS NOT NULL
  AND name IS NOT NULL
  AND job_schedule_type IS NOT NULL
ORDER BY
  salary_year_avg DESC
LIMIT 10;

/*
Insights — 2026

The top 10 highest-paying Data Analyst jobs with complete data (salary, company, and job type) range from $104,000 to $167,000 per year, with an average of $133,258.
The highest-paying role is at Revenuecat ($167,000/year, Full-time, United States), followed by Harperinsure ($160,000, San Francisco).
7 of the top 10 are based in New York (Titan, Madhive, Ro, Shepherd, Shared Services, Shiftsmart, NYU Langone Health), showing a strong concentration of high-paying roles there.
Only 19 Data Analyst jobs in the 2026 database have salary, company, and job type all filled in, so this is a small, high-quality slice, not the full market.
Comparison with 2023 is limited: the 2026 data comes from several public sources with partial coverage, while the 2023 data is a single global dataset. The original remote-only filter ('Anywhere') returns zero rows in 2026.
*/