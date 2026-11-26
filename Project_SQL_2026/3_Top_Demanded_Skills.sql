/*
Question: What are the most in-demand skills for data analysts?
- Identify the top 6 in-demand skills for a data analyst.
- Focus on FULL-TIME jobs postings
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
GROUP BY
    skills
ORDER BY
    demand_count DESC
LIMIT 6;


/* 

Data Analyst Skills Demand (2026)

In 2026, SQL is still king: it shows up in 7 out of 10 Data Analyst job postings. But the big change is below it: Power BI climbed to second place, and Excel — top 3 in 2023 — collapsed to #111 with just 26 mentions. And there are two new faces in the top 6: Statistics and ETL/ELT, which weren't in the top 6 in 2023.

One caveat: almost all the data comes from a single source, so Excel's drop could be real, or it could be that this source simply doesn't list it in its postings.
