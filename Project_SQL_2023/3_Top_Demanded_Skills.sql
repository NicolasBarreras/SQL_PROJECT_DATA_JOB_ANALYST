/*
Question: What are the most in-demand skills for data analysts?
- Identify the top 6 in-demand skills for a data analyst.
- Focus on FULL-TIME jobs postings with no degree requirementn And Anywhere location.
- Why? Retrieves the top 6 skills with the highest demand in the job market, 
    providing insights into the most valuable skills for job seekers.
*/

SELECT 
    skills,
    COUNT(skills_job_dim.job_id) AS demand_count
FROM job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
    job_title_short = 'Data Analyst' 
    AND job_no_degree_mention = True
  /*AND job_work_from_home = True 
    AND job_location = 'Anywhere'
    AND job_schedule_type = 'Full-time'*/
GROUP BY
    skills
ORDER BY
    demand_count DESC
LIMIT 6;


/* 

Data Analyst Skills Demand (2023)

  Dataset & Source
    Data from Luke Barousse's 2023 Job Postings dataset (`Data Analyst` roles, `no degree required`).
  Key Insights
    1. SQL is #1:** Universal requirement across all markets (31k+ global mentions).
    2. Python vs. Excel: Python leads in **Remote** roles (automation/tech focus), while Excel leads in the **Global** market (traditional industries).
    3. Business Intelligence: Tableau and Power BI drive visualization demand.*/

