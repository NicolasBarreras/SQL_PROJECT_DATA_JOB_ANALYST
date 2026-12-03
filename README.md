# Data Analyst Jobs 2023 vs 2026 (Partial)
In this project I analyzed the Data Analyst job market in 2023 and 2026: which jobs pay the most? Which skills are most in demand? Which ones should you learn? All with real data and SQL.

The queries are in [Project_SQL_Analyst](Project_SQL_Analyst/) 
# The 5 questions

- 1. Which jobs pay the most?
- 2. Which skills do those jobs ask for?
- 3. Which skills are most in demand?
- 4. Which skills pay the most?
- 5. Which skills are worth learning? (more demand + good salary)

# Tools I Used

- **SQL**: The backbone of my analysis, allowing me to query the databases and unearth critical insights.
- **PostgreSQL**: The chosen database management system, ideal for handling the job posting data.
- **Visual Studio Code**: My go-to for database management and executing SQL queries.
- **Git & GitHub**: Essential for version control and sharing my SQL scripts and analysis, ensuring collaboration and project tracking.
- **Muse Meta IA**: To get multiple data from different sources and visual results.

# The Data

- 2023: 785,741 posted jobs, 160 countries, full year, data from Luke Barousse's SQL course.
- 2026: 85,700 posted jobs from different sources (Fliar Research, LinkedIn, Indeed). It is a sample because we do not have the full year or all the jobs posted globally like Luke Barousse's data.

# 2023 Results
### 1. Top Paying Data Analyst Jobs.
This query highlights the high paying opportunities in the field.

``` SQL
SELECT job_id, job_title, 
       job_location, 
       job_schedule_type,
       salary_year_avg, 
       job_posted_date, 
       name AS company_name
FROM job_postings_fact
LEFT JOIN company_dim ON job_postings_fact.company_id = company_dim.company_id
WHERE job_title_short = 'Data Analyst'
  AND job_location = 'Anywhere'
  AND salary_year_avg IS NOT NULL
ORDER BY salary_year_avg DESC
LIMIT 10;
```

Top: Mantys $650,000, Meta $336,500 and AT&T $255,830. Companies of all kinds and roles of all kinds, from Data Analyst to Director of Analytics.

![Top Paying Data Analyst Jobs](Project_SQL_Analyst/2023/1.1_Top_Paying_Roles_2023.png)

*Bar graph visualizing the salary for the top 10 salaries for data analysts; Muse generated this graph from my SQL query results*
### 2. Skills for those jobs
To understand what skills are required for the top-paying jobs, I joined the job postings with the skills data, providing insights into what employers value for high-compensation roles.
```SQL
WITH top_paying_jobs AS (
    SELECT	
        job_id,
        job_title,
        salary_year_avg,
        name AS company_name
    FROM
        job_postings_fact
    LEFT JOIN company_dim ON job_postings_fact.company_id = company_dim.company_id
    WHERE
        job_title_short = 'Data Analyst' AND 
        job_location = 'Anywhere' AND 
        salary_year_avg IS NOT NULL
    ORDER BY
        salary_year_avg DESC
    LIMIT 10
)

SELECT 
    top_paying_jobs.*,
    skills
FROM top_paying_jobs
INNER JOIN skills_job_dim ON top_paying_jobs.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
ORDER BY
    salary_year_avg DESC;
```
![2.1_Top_Paying_Jobs_Skills](Project_SQL_Analyst/2023/2.1_Top_Paying_Jobs_Skills.png)
*Bar graph visualizing the count of skills for the top 10 paying jobs for data analysts; Muse generated this graph from my SQL query results*
### 3. Most in-demand skills
``` SQL
SELECT 
       skills,  
       COUNT(skills_job_dim.job_id) AS demand_count
FROM job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE 
  job_title_short = 'Data Analyst'
  AND job_no_degree_mention = True
GROUP BY skills
ORDER BY demand_count DESC
LIMIT 6;
```
| Skills | Demand Count|
|-------|-------|
| SQL   | 31,980|
| Excel | 20,549|
| Python| 17,327|
|Tableau| 14,103|
|Power BI|13,450|
|R      | 7,348 |

*SQL and Excel are the base. Python, Tableau and Power BI are key for telling stories with data.*
### 4. Skills that pay the most
Exploring the average salaries associated with different skills revealed which skills are the highest paying.
```SQL
SELECT 
      skills, 
      ROUND(AVG(salary_year_avg), 0) AS avg_salary
FROM job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE 
  job_title_short = 'Data Analyst'
  AND salary_year_avg IS NOT NULL
  AND job_work_from_home = True
GROUP BY skills
ORDER BY avg_salary DESC
LIMIT 25;
```
| Skills  | Average Salary|
|---------|--------|
|PySpark  |$208,172|
|Bitbucket|$189,155|
|Couchbase|$160,515|
|Watson   |$160,515|
|DataRobot|$155,486|
|GitLab   |$154,500|
|Swift    |$153,750|
|Jupyter  |$152,777|
|Pandas   |$151,821|
|Elasticsearch|$145,000|

*Big data and classic machine learning led (PySpark, DataRobot, Jupyter), development tools (GitLab, Kubernetes, Airflow) and the cloud (Elasticsearch, Databricks, GCP).*

### 5. Skills worth learning
High demand + high salary, at the same time.
``` SQL
SELECT 
       skills_dim.skill_id, skills_dim.skills,
       COUNT(skills_job_dim.job_id) AS demand_count,
       ROUND(AVG(job_postings_fact.salary_year_avg), 0) AS avg_salary
FROM job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE 
  job_title_short = 'Data Analyst'
  AND salary_year_avg IS NOT NULL
  AND job_work_from_home = True
GROUP BY skills_dim.skill_id
HAVING COUNT(skills_job_dim.job_id) > 10
ORDER BY avg_salary DESC, demand_count DESC
LIMIT 25;
```
| Skills  |Postings |Average Salary| 
|---------|--------|----------|
|Go  |27|$115,320|
|Confluence|11|$114,210|
|Hadoop|22|$113,193|
|Snowflake|37|$112,948|
|Azure|34|$111,225|
|BigQuery|13|$109,654|
|AWS |32|$108,317|
|Java|17|$106,906|
|SSIS|12|$106,683|
|Jira|20|$104,918|

*Cloud is on top (Snowflake, Azure, AWS, BigQuery). Python (236 postings, $101,397) and R (148, $100,499) are in high demand, but because many people know them, they pay less. Tableau (230, $99,288) and Looker (49, $103,795) show how important it is to know how to present data.*

# 2026 Results
The queries are the same as in 2023, removing only the filter that returns 0 results in 2026. That is why they are not repeated here in full: only what changed is noted.
### 1. Top Paying Data Analyst Jobs.
The job_location = 'Anywhere' filter was removed: in 2026 no posting with salary has that location.
The top 10 is one job per salary level: the query takes one job per salary, so the same salary is not repeated 9 times. It ranges from $227,500 to $500,000, average $288,750. Top: $500,000, no company. All 10 come from the same source, with no company, no city and no job type listed.
Only 19 postings have salary, company and job type all filled in, and none of the top 10 above is among them.
```SQL
SELECT DISTINCT ON (salary_year_avg)
    job_id, job_title, 
    job_location, 
    job_schedule_type,
    salary_year_avg, 
    job_posted_date::date AS posted_date, 
    name AS company_name
FROM job_postings_fact
LEFT JOIN company_dim ON job_postings_fact.company_id = company_dim.company_id
WHERE 
  job_title_short = 'Data Analyst'
  AND salary_year_avg IS NOT NULL
ORDER BY salary_year_avg DESC, job_id
LIMIT 10;
```
![1_Top_Paying_Roles_2026](Project_SQL_Analyst/2026/1.1_Top_Paying_Jobs_2026.png)
*Bar graph visualizing the salary for the top 10 salaries for data analysts; Muse generated this graph from my SQL query results*
### 2. Skills for those jobs
The same query, with LIMIT 10 and without the job_location = 'Anywhere' filter, on the top 10 from section 1 (one per salary level). Most asked for:
![2_Top_Paying_Jobs_Skills_2026](Project_SQL_Analyst/2026/2.1_Top_Paying_Jobs_Skills_2026.png)
*Bar graph visualizing the count of skills for the top 10 paying jobs for data analysts; Muse generated this graph from my SQL query results*
### 3. Most in-demand skills
The job_no_degree_mention filter was removed (it is blank in 2026). Base: 18,166 postings with skills.
| Skills | Demand Count|
|-------|-------|
| SQL   | 13,311|
| Power BI | 9,526|
| Python| 8,793|
|Tableau| 6,249|
|Statistics|5,530|
|ETL/ELT  | 3,962|

*SQL is still on top: 7 out of 10 postings ask for it. Power BI rose to #2. Statistics and ETL/ELT entered the top 6.
Watch out for Excel: only 26 mentions, rank #111. It is not that the market stopped asking for it: it is that the source that dominates the base almost never writes excel in its postings. It is a problem with the data, not with the market.
AI has arrived: machine learning is #8 with 2,149 mentions, and LLMs (686), generative AI (419), agentic AI (248) and prompt engineering (179) also show up*
### 4. Skills that pay the most
The remote-work filter was removed (in 2026 no remote Data Analyst has salary).
| Skills  | Average Salary|
|---------|--------|
|Prefect  |$200,100|
|Text classification|$177,250|
|Fine-tuning|$174,700|
|Lightdash  |$169,500|
|Dagster|$160,079|
|Rust   |$156,250|
|Responsible AI|$154,157|
|Bayesian Inference  |$153,750|
|CircleCI   |$152,770|
|Tabular Learning|$151,500|
*Applied AI is now on top (fine-tuning, responsible AI, LangGraph) and the tools for moving data (prefect, dagster).*
### 5. Skills Worth Learning
The remote filter was removed. The query orders by salary, not by demand.
| Skills  |Postings |Average Salary| 
|---------|--------|----------|
|Dagster  |11|$160,079|
|Time Series|34|$140,257|
|Fivetran|30|$139,377|
|Elasticsearch|22|$138,408|
|Splunk|13|$137,612|
|Agentic AI|61|$136,168|
|Terraform|13|$136,095|
|dbt|257|$135,761|
|Kubernetes|15|$134,522|
|Causal Inference|37|$133,796|
*Dagster is on top because it pays the most, but it has only 11 postings. The best combining both is dbt: 257 postings and $135,761. Only 1 skill from the 2023 top 25 is still in the 2026 top 25: Spark. And SQL does not make the top 25 in either year: its average salary falls below the cutoff because it is so common.*

# Comparison 2023 vs 2026

## First, the most important thing: the data is NOT the same.

This comparison shows where the market is heading, not a precise measurement. 
The differences:
- **Size**: 785,741 postings in 2023 vs 85,700 in 2026.
- **Coverage**: 2023 covers 160 countries and the full year. 2026 is partial: United States + India (January–June) and some samples from other countries.
- **Sources**: 2023 comes from a single source. In 2026 there are several, but one alone provides 88% and carries no company, description or exact dates.
- **Salaries**: in 2023 there is a range (minimum and maximum). In that 2026 source the salary is a single number.
- **Slices**: in 2023 several questions look only at remote work. In 2026 all jobs with salary are included, because the remote filter returns 0 results.
That is why here we compare **places in the ranking, not totals**. And the fair cut (2023 only United States + India, January–June) is still pending.

## What stayed the same
- **SQL is still #1** in both years. It's the base skill of the Data Analyst.
- **Elasticsearch** is the only skill in the top-paying list in both years.
- **Python, Tableau and Power BI** stay in the top of demand.
- **Spark** is the only optimal skill in the top 25 of both years.

## What changed
- **Power BI rose from #5 to #2** in demand. Statistics and ETL/ELT entered the top 6.
- **The top-paying list changed completely**: in 2023 it was big data and classic machine learning; in 2026 it is applied AI and tools for moving data.
- **Of the 25 top-paying skills of 2023, only 15 survive in 2026.** PySpark, the #1 ($208,172), is gone. Of the ones that remain, almost all pay less; only Kubernetes, Airflow, scikit-learn and Jenkins went up.
- **In the optimal skills it went the other way**: of the 25 from 2023, 10 no longer appear in 2026, but the ones that remain pay MORE (Spark $99,077 → $127,441; Looker $103,795 → $123,426; Snowflake $112,948 → $123,861). 
- **AI is here to stay**: it is already in the tops of demand, salaries and optimal skills.
- **Excel "disappearing" is only in the data,** not in the market (see above).
## What CANNOT be claimed
- That the market went up: the top 10 average is higher in 2026 ($288,750 vs $264,506), but those are different slices.
- That a one-posting average is "what a skill pays".
- World totals: the 2026 base does not cover everything.
## Comparative insights
1. **Jobs that pay the most**: in 2023 the remote top 10 ranged from $184,000 to $650,000; in 2026 the top 10, one per salary level, ranges from $227,500 to $500,000. Different slices: it shows direction, not a precise measurement.
2. **Skills for those jobs**: in 2023 SQL is in all 8 jobs of the top 10. In 2026 Python (9 of 10) and SQL (8 of 10) lead. The best-paying jobs ask for the right skills, not the longest list.
3. **Most in-demand skills**: SQL is #1 in both years. Power BI rose to #2. The base did not change: SQL and Python are still a must.
4. **Skills that pay the most**: in 2023 it was big data and classic machine learning; in 2026 it is applied AI and tools for moving data. The reward moved from "knowing how to process data" to "knowing how to work with AI models". 
5. **Skills worth learning**: in 2023 classic cloud led (Go, Snowflake, Azure, AWS); in 2026 dbt, dagster, Fivetran and AI lead. The best combining demand and salary is dbt.
![2023_vs_2026_top10_avg](Project_SQL_Analyst/2023_vs_2026_top10_avg.png)
*Bar graph visualizing the average salary for data analysts, 2023 vs 2026 comparison; Muse generated this graph from my SQL query results*
![2023_vs_2026_top6_Skills](Project_SQL_Analyst/2023_vs_2026_top6_Skills.png)
*Bar graph visualizing the most in-demand skills for data analysts, 2023 vs 2026 comparison; Muse generated this graph from my SQL query results*
# What I learned
- **Hard queries**: I learned advanced SQL, joining tables and using WITH for temporary tables.
- **Grouping data**: I learned to use GROUP BY, COUNT() and AVG().

- **Thinking like an analyst**: I learned to turn a question into a query with a useful answer.
- **Real, messy data**: I worked with several sources, each with its own gaps. I counted per source without adding everything together, I kept salaries in USD only, and I verified every number before stating it.
- **Verify before concluding**: a dramatic-looking number (Excel at #111, PySpark gone, a $500,000 salary) can be a problem with the data, not with the market.
