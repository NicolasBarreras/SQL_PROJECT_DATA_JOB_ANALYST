/*
Answer: What are the top skills based on salary?
- Look at the average salary associated with each skill for Data Analyst positions
- Focuses on roles with specified salaries, regardless of location
- Why? It reveals how different skills impact salary levels for Data Analysts and 
    helps identify the most financially rewarding skills to acquire or improve
*/
SELECT
    skills,
    ROUND(AVG(salary_year_avg), 0) AS avg_salary
FROM job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
    job_title_short = 'Data Analyst'
    AND salary_year_avg IS NOT NULL
GROUP BY
    skills
ORDER BY
    avg_salary DESC
LIMIT 25;


/*
Insights — 2026

AI took over the top: in 2023 the highest-paying skills were classic big data and ML (PySpark, DataRobot, Jupyter); in 2026 the top is applied AI — fine-tuning, responsible AI, LangGraph, LlamaIndex and agentic AI. The shift is from "knowing how to analyze data" to "knowing how to work with AI models."
Orchestration pays: prefect, dagster, Fivetran and Meltano lead the ranking — the same analyst-to-engineer crossover as in 2023, but with the modern tools for moving and orchestrating data.
Only Elasticsearch survives from 2023's top: it appears in the top in both years. And 3 of the 12 top 2023 skills — PySpark, Couchbase and DataRobot — have zero salaried Data Analyst jobs listing them in 2026.
Read the averages with care: 6 of the top 25 come from a single job. The most solid ones are agentic AI (61 jobs), time series (34) and Fivetran (30).

*/
