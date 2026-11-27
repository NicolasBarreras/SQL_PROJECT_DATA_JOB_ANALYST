/*
Answer: What are the most optimal skills to learn (aka it’s in high demand and a high-paying skill)?
- Identify skills in high demand and associated with high average salaries for Data Analyst roles
- Why? Targets skills that offer job security (high demand) and financial benefits (high salaries), 
    offering strategic insights for career development in data analysis
*/

-- Identifies skills in high demand for Data Analyst roles
WITH skills_demand AS (
    SELECT
        skills_dim.skill_id,
        skills_dim.skills,
        COUNT(skills_job_dim.job_id) AS demand_count
    FROM job_postings_fact
    INNER JOIN skills_job_dim
        ON job_postings_fact.job_id = skills_job_dim.job_id
    INNER JOIN skills_dim
        ON skills_job_dim.skill_id = skills_dim.skill_id
    WHERE
        job_title_short = 'Data Analyst'
        AND salary_year_avg IS NOT NULL
    GROUP BY
        skills_dim.skill_id,
        skills_dim.skills
),
average_salary AS (
    SELECT
        skills_dim.skill_id,
        skills_dim.skills,
        ROUND(AVG(salary_year_avg), 0) AS avg_salary
    FROM job_postings_fact
    INNER JOIN skills_job_dim
        ON job_postings_fact.job_id = skills_job_dim.job_id
    INNER JOIN skills_dim
        ON skills_job_dim.skill_id = skills_dim.skill_id
    WHERE
        job_title_short = 'Data Analyst'
        AND salary_year_avg IS NOT NULL
    GROUP BY
        skills_dim.skill_id,
        skills_dim.skills
)
SELECT
    skills_demand.skill_id,
    skills_demand.skills,
    demand_count,
    avg_salary
FROM skills_demand
INNER JOIN average_salary
    ON skills_demand.skill_id = average_salary.skill_id
WHERE demand_count > 10
ORDER BY
    avg_salary DESC,
    demand_count DESC
LIMIT 25;

/*
The 2026 optimal top is no longer classic cloud: orchestration (dagster), time series and modern data tools (Fivetran, dbt) lead, plus AI (agentic AI, generative AI, NLP).
Read it right: the list is ordered by salary, not demand. Dagster tops it because it pays the most ($160,079), but it has only 11 jobs. The most optimal combining both is dbt: 257 jobs at $135,761.
Only 1 skill from the 2023 top 25 survives in the 2026 top 25: Spark. The rest of the top turned over completely.
10 of the 25 optimal skills from 2023 no longer appear in 2026 (Confluence, SSIS, NoSQL, Redshift, Qlik, SSRS, C++, SAS, SQL Server, JavaScript). But the survivors pay more in 2026 than in 2023 (Spark $99,077 → $127,441, Looker $103,795 → $123,426, Snowflake $112,948 → $123,861), the opposite of the 4, where almost all paid less.


 [
  {
    "skill_id": 1170,
    "skills": "dagster",
    "demand_count": "11",
    "avg_salary": "160079"
  },
  {
    "skill_id": 4271,
    "skills": "time series",
    "demand_count": "34",
    "avg_salary": "140257"
  },
  {
    "skill_id": 1818,
    "skills": "fivetran",
    "demand_count": "30",
    "avg_salary": "139377"
  },
  {
    "skill_id": 1615,
    "skills": "elasticsearch",
    "demand_count": "22",
    "avg_salary": "138408"
  },
  {
    "skill_id": 3983,
    "skills": "splunk",
    "demand_count": "13",
    "avg_salary": "137612"
  },
  {
    "skill_id": 83,
    "skills": "agentic ai",
    "demand_count": "61",
    "avg_salary": "136168"
  },
  {
    "skill_id": 4228,
    "skills": "terraform",
    "demand_count": "13",
    "avg_salary": "136095"
  },
  {
    "skill_id": 1393,
    "skills": "dbt",
    "demand_count": "257",
    "avg_salary": "135761"
  },
  {
    "skill_id": 2428,
    "skills": "kubernetes",
    "demand_count": "15",
    "avg_salary": "134522"
  },
  {
    "skill_id": 793,
    "skills": "causal inference",
    "demand_count": "37",
    "avg_salary": "133796"
  },
  {
    "skill_id": 4761,
    "skills": "survival analysis",
    "demand_count": "11",
    "avg_salary": "133573"
  },
  {
    "skill_id": 2989,
    "skills": "numpy",
    "demand_count": "29",
    "avg_salary": "132256"
  },
  {
    "skill_id": 1532,
    "skills": "docker",
    "demand_count": "15",
    "avg_salary": "131777"
  },
  {
    "skill_id": 3751,
    "skills": "scikit-learn",
    "demand_count": "22",
    "avg_salary": "131734"
  },
  {
    "skill_id": 838,
    "skills": "ci/cd",
    "demand_count": "55",
    "avg_salary": "129543"
  },
  {
    "skill_id": 1931,
    "skills": "generative ai",
    "demand_count": "67",
    "avg_salary": "129283"
  },
  {
    "skill_id": 2657,
    "skills": "matplotlib",
    "demand_count": "38",
    "avg_salary": "129159"
  },
  {
    "skill_id": 209,
    "skills": "airflow",
    "demand_count": "63",
    "avg_salary": "128711"
  },
  {
    "skill_id": 2957,
    "skills": "nlp",
    "demand_count": "67",
    "avg_salary": "127537"
  },
  {
    "skill_id": 2392,
    "skills": "kafka",
    "demand_count": "18",
    "avg_salary": "127534"
  },
  {
    "skill_id": 3967,
    "skills": "spark",
    "demand_count": "168",
    "avg_salary": "127441"
  },
  {
    "skill_id": 4631,
    "skills": "a/b testing",
    "demand_count": "174",
    "avg_salary": "126692"
  },
  {
    "skill_id": 2700,
    "skills": "metabase",
    "demand_count": "30",
    "avg_salary": "125503"
  },
  {
    "skill_id": 1959,
    "skills": "gitlab",
    "demand_count": "24",
    "avg_salary": "124749"
  },
  {
    "skill_id": 3544,
    "skills": "regression analysis",
    "demand_count": "48",
    "avg_salary": "124746"
  }
]
*/
