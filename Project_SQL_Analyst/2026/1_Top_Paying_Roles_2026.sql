/*
Question: What are the top-paying data analyst jobs?
- Identify the top 10 highest-paying Data Analyst roles that are available
- Focuses on job postings with specified salaries (remove nulls)
- BONUS: Include company names of top 10 roles
*/
SELECT DISTINCT ON (salary_year_avg)
    job_id,
    job_title,
    job_location,
    job_schedule_type,
    salary_year_avg,
    job_posted_date::date AS posted_date,
    name AS company_name
FROM job_postings_fact
LEFT JOIN company_dim ON job_postings_fact.company_id = company_dim.company_id
WHERE job_title_short = 'Data Analyst'
  AND salary_year_avg IS NOT NULL
ORDER BY salary_year_avg DESC, job_id
LIMIT 10;

/*
Insights — 2026

The top 10 highest-paying Data Analyst jobs, one per salary level, range from $227,500 to $500,000 per year, with an average of $288,750.
The highest-paying role is $500,000/year, but the company is unknown — all 10 jobs come from the same source, with no company, no city, and no job type listed.
There is no city breakdown here: all 10 jobs only say "United States", so the New York concentration from the other cut does not apply.
Only 19 Data Analyst jobs in the 2026 database have salary, company, and job type all filled in — and none of the top 10 shown here is among them.
Comparison with 2023 is limited: the 2026 data comes from several public sources with partial coverage, while the 2023 data is a single global dataset. The original remote-only filter ('Anywhere') returns zero rows in 2026.
*/