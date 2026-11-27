/*
Question: What skills are required for the top-paying data analyst jobs?
- Add the specific skills required for these roles
- Why? It provides a detailed look at which high-paying jobs demand certain skills, 
    helping job seekers understand which skills to develop that align with top salaries
*/
WITH Top_Paying_jobs AS (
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
  ORDER BY
     salary_year_avg DESC
  )
SELECT
   Top_Paying_jobs.*,
   Skills
FROM
   Top_Paying_jobs
INNER JOIN
   Skills_job_dim ON Top_Paying_Jobs.Job_id = Skills_Job_Dim.Job_Id
INNER JOIN
   Skills_dim ON Skills_Job_Dim.Skill_Id = Skills_Dim.Skill_Id
ORDER BY
     Salary_year_avg DESC;

/*
The best-paid Data Analyst jobs in 2026 don't ask for the longest skill list, they ask for the right one. The $110,000 role at C&M Legal Search wants just three things: Ceridian Dayforce, Excel, and Power BI. In fact, Power BI shows up in 4 of the 7 top-paying jobs, more than Python or SQL.

But there's a catch: the two US jobs pay $88,000–$110,000, while the five in India pay $5,100–$23,100. And only 7 of 16 jobs list skills at all, so this is a small snapshot, not the whole market.
*/