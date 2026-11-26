/*
Question: What skills are required for the top-paying data analyst jobs?
- Use the top 10 highest-paying Data Analyst jobs from first query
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
    job_posted_date AS posted_date,
    name AS company_name

  FROM 
    job_postings_fact
  LEFT JOIN 
    company_dim ON job_postings_fact.company_id = company_dim.company_id
  WHERE 
     job_title_short = 'Data Analyst'
     AND job_location = 'Anywhere'
     AND salary_year_avg IS NOT NULL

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
Key Insights

  To understand what companies look for when hiring Data Analysts, I analyzed 546 unique job postings from 2023, focusing on required skills and their relationship with annual salaries.
  
  SQL leads with 398 mentions, followed by Excel (256), Python (236), and Tableau (230), highlighting the importance of database management, programming, and data visualization.
  
  In terms of salary, Python, R, and Looker are associated with averages above $100K, while specialized tools like PySpark and Databricks show even higher averages.
  
  Overall, the findings reveal a combination of essential analytical skills and specialized technologies in the Data Analyst job market.
*/

  {
    "job_id": 552322,
    "role_name": "Associate Director- Data Insights",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "255829.5",
    "posted_date": "2023-06-18 16:03:12",
    "company_name": "AT&T",
    "skills": "sql"
  },
  {
    "job_id": 552322,
    "role_name": "Associate Director- Data Insights",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "255829.5",
    "posted_date": "2023-06-18 16:03:12",
    "company_name": "AT&T",
    "skills": "python"
  },
  {
    "job_id": 552322,
    "role_name": "Associate Director- Data Insights",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "255829.5",
    "posted_date": "2023-06-18 16:03:12",
    "company_name": "AT&T",
    "skills": "r"
  },
  {
    "job_id": 552322,
    "role_name": "Associate Director- Data Insights",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "255829.5",
    "posted_date": "2023-06-18 16:03:12",
    "company_name": "AT&T",
    "skills": "azure"
  },
  {
    "job_id": 552322,
    "role_name": "Associate Director- Data Insights",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "255829.5",
    "posted_date": "2023-06-18 16:03:12",
    "company_name": "AT&T",
    "skills": "databricks"
  },
  {
    "job_id": 552322,
    "role_name": "Associate Director- Data Insights",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "255829.5",
    "posted_date": "2023-06-18 16:03:12",
    "company_name": "AT&T",
    "skills": "aws"
  },
  {
    "job_id": 552322,
    "role_name": "Associate Director- Data Insights",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "255829.5",
    "posted_date": "2023-06-18 16:03:12",
    "company_name": "AT&T",
    "skills": "pandas"
  },
  {
    "job_id": 552322,
    "role_name": "Associate Director- Data Insights",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "255829.5",
    "posted_date": "2023-06-18 16:03:12",
    "company_name": "AT&T",
    "skills": "pyspark"
  },
  {
    "job_id": 552322,
    "role_name": "Associate Director- Data Insights",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "255829.5",
    "posted_date": "2023-06-18 16:03:12",
    "company_name": "AT&T",
    "skills": "jupyter"
  },
  {
    "job_id": 552322,
    "role_name": "Associate Director- Data Insights",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "255829.5",
    "posted_date": "2023-06-18 16:03:12",
    "company_name": "AT&T",
    "skills": "excel"
  },
  {
    "job_id": 552322,
    "role_name": "Associate Director- Data Insights",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "255829.5",
    "posted_date": "2023-06-18 16:03:12",
    "company_name": "AT&T",
    "skills": "tableau"
  },
  {
    "job_id": 552322,
    "role_name": "Associate Director- Data Insights",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "255829.5",
    "posted_date": "2023-06-18 16:03:12",
    "company_name": "AT&T",
    "skills": "power bi"
  },
  {
    "job_id": 552322,
    "role_name": "Associate Director- Data Insights",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "255829.5",
    "posted_date": "2023-06-18 16:03:12",
    "company_name": "AT&T",
    "skills": "powerpoint"
  },
  {
    "job_id": 99305,
    "role_name": "Data Analyst, Marketing",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "232423.0",
    "posted_date": "2023-12-05 20:00:40",
    "company_name": "Pinterest Job Advertisements",
    "skills": "sql"
  },
  {
    "job_id": 99305,
    "role_name": "Data Analyst, Marketing",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "232423.0",
    "posted_date": "2023-12-05 20:00:40",
    "company_name": "Pinterest Job Advertisements",
    "skills": "python"
  },
  {
    "job_id": 99305,
    "role_name": "Data Analyst, Marketing",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "232423.0",
    "posted_date": "2023-12-05 20:00:40",
    "company_name": "Pinterest Job Advertisements",
    "skills": "r"
  },
  {
    "job_id": 99305,
    "role_name": "Data Analyst, Marketing",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "232423.0",
    "posted_date": "2023-12-05 20:00:40",
    "company_name": "Pinterest Job Advertisements",
    "skills": "hadoop"
  },
  {
    "job_id": 99305,
    "role_name": "Data Analyst, Marketing",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "232423.0",
    "posted_date": "2023-12-05 20:00:40",
    "company_name": "Pinterest Job Advertisements",
    "skills": "tableau"
  },
  {
    "job_id": 1021647,
    "role_name": "Data Analyst (Hybrid/Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "217000.0",
    "posted_date": "2023-01-17 00:17:23",
    "company_name": "Uclahealthcareers",
    "skills": "sql"
  },
  {
    "job_id": 1021647,
    "role_name": "Data Analyst (Hybrid/Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "217000.0",
    "posted_date": "2023-01-17 00:17:23",
    "company_name": "Uclahealthcareers",
    "skills": "crystal"
  },
  {
    "job_id": 1021647,
    "role_name": "Data Analyst (Hybrid/Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "217000.0",
    "posted_date": "2023-01-17 00:17:23",
    "company_name": "Uclahealthcareers",
    "skills": "oracle"
  },
  {
    "job_id": 1021647,
    "role_name": "Data Analyst (Hybrid/Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "217000.0",
    "posted_date": "2023-01-17 00:17:23",
    "company_name": "Uclahealthcareers",
    "skills": "tableau"
  },
  {
    "job_id": 1021647,
    "role_name": "Data Analyst (Hybrid/Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "217000.0",
    "posted_date": "2023-01-17 00:17:23",
    "company_name": "Uclahealthcareers",
    "skills": "flow"
  },
  {
    "job_id": 168310,
    "role_name": "Principal Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "205000.0",
    "posted_date": "2023-08-09 11:00:01",
    "company_name": "SmartAsset",
    "skills": "sql"
  },
  {
    "job_id": 168310,
    "role_name": "Principal Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "205000.0",
    "posted_date": "2023-08-09 11:00:01",
    "company_name": "SmartAsset",
    "skills": "python"
  },
  {
    "job_id": 168310,
    "role_name": "Principal Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "205000.0",
    "posted_date": "2023-08-09 11:00:01",
    "company_name": "SmartAsset",
    "skills": "go"
  },
  {
    "job_id": 168310,
    "role_name": "Principal Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "205000.0",
    "posted_date": "2023-08-09 11:00:01",
    "company_name": "SmartAsset",
    "skills": "snowflake"
  },
  {
    "job_id": 168310,
    "role_name": "Principal Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "205000.0",
    "posted_date": "2023-08-09 11:00:01",
    "company_name": "SmartAsset",
    "skills": "pandas"
  },
  {
    "job_id": 168310,
    "role_name": "Principal Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "205000.0",
    "posted_date": "2023-08-09 11:00:01",
    "company_name": "SmartAsset",
    "skills": "numpy"
  },
  {
    "job_id": 168310,
    "role_name": "Principal Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "205000.0",
    "posted_date": "2023-08-09 11:00:01",
    "company_name": "SmartAsset",
    "skills": "excel"
  },
  {
    "job_id": 168310,
    "role_name": "Principal Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "205000.0",
    "posted_date": "2023-08-09 11:00:01",
    "company_name": "SmartAsset",
    "skills": "tableau"
  },
  {
    "job_id": 168310,
    "role_name": "Principal Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "205000.0",
    "posted_date": "2023-08-09 11:00:01",
    "company_name": "SmartAsset",
    "skills": "gitlab"
  },
  {
    "job_id": 731368,
    "role_name": "Director, Data Analyst - HYBRID",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "189309.0",
    "posted_date": "2023-12-07 15:00:13",
    "company_name": "Inclusively",
    "skills": "sql"
  },
  {
    "job_id": 731368,
    "role_name": "Director, Data Analyst - HYBRID",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "189309.0",
    "posted_date": "2023-12-07 15:00:13",
    "company_name": "Inclusively",
    "skills": "python"
  },
  {
    "job_id": 731368,
    "role_name": "Director, Data Analyst - HYBRID",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "189309.0",
    "posted_date": "2023-12-07 15:00:13",
    "company_name": "Inclusively",
    "skills": "azure"
  },
  {
    "job_id": 731368,
    "role_name": "Director, Data Analyst - HYBRID",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "189309.0",
    "posted_date": "2023-12-07 15:00:13",
    "company_name": "Inclusively",
    "skills": "aws"
  },
  {
    "job_id": 731368,
    "role_name": "Director, Data Analyst - HYBRID",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "189309.0",
    "posted_date": "2023-12-07 15:00:13",
    "company_name": "Inclusively",
    "skills": "oracle"
  },
  {
    "job_id": 731368,
    "role_name": "Director, Data Analyst - HYBRID",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "189309.0",
    "posted_date": "2023-12-07 15:00:13",
    "company_name": "Inclusively",
    "skills": "snowflake"
  },
  {
    "job_id": 731368,
    "role_name": "Director, Data Analyst - HYBRID",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "189309.0",
    "posted_date": "2023-12-07 15:00:13",
    "company_name": "Inclusively",
    "skills": "tableau"
  },
  {
    "job_id": 731368,
    "role_name": "Director, Data Analyst - HYBRID",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "189309.0",
    "posted_date": "2023-12-07 15:00:13",
    "company_name": "Inclusively",
    "skills": "power bi"
  },
  {
    "job_id": 731368,
    "role_name": "Director, Data Analyst - HYBRID",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "189309.0",
    "posted_date": "2023-12-07 15:00:13",
    "company_name": "Inclusively",
    "skills": "sap"
  },
  {
    "job_id": 731368,
    "role_name": "Director, Data Analyst - HYBRID",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "189309.0",
    "posted_date": "2023-12-07 15:00:13",
    "company_name": "Inclusively",
    "skills": "jenkins"
  },
  {
    "job_id": 731368,
    "role_name": "Director, Data Analyst - HYBRID",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "189309.0",
    "posted_date": "2023-12-07 15:00:13",
    "company_name": "Inclusively",
    "skills": "bitbucket"
  },
  {
    "job_id": 731368,
    "role_name": "Director, Data Analyst - HYBRID",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "189309.0",
    "posted_date": "2023-12-07 15:00:13",
    "company_name": "Inclusively",
    "skills": "atlassian"
  },
  {
    "job_id": 731368,
    "role_name": "Director, Data Analyst - HYBRID",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "189309.0",
    "posted_date": "2023-12-07 15:00:13",
    "company_name": "Inclusively",
    "skills": "jira"
  },
  {
    "job_id": 731368,
    "role_name": "Director, Data Analyst - HYBRID",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "189309.0",
    "posted_date": "2023-12-07 15:00:13",
    "company_name": "Inclusively",
    "skills": "confluence"
  },
  {
    "job_id": 310660,
    "role_name": "Principal Data Analyst, AV Performance Analysis",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "189000.0",
    "posted_date": "2023-01-05 00:00:25",
    "company_name": "Motional",
    "skills": "sql"
  },
  {
    "job_id": 310660,
    "role_name": "Principal Data Analyst, AV Performance Analysis",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "189000.0",
    "posted_date": "2023-01-05 00:00:25",
    "company_name": "Motional",
    "skills": "python"
  },
  {
    "job_id": 310660,
    "role_name": "Principal Data Analyst, AV Performance Analysis",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "189000.0",
    "posted_date": "2023-01-05 00:00:25",
    "company_name": "Motional",
    "skills": "r"
  },
  {
    "job_id": 310660,
    "role_name": "Principal Data Analyst, AV Performance Analysis",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "189000.0",
    "posted_date": "2023-01-05 00:00:25",
    "company_name": "Motional",
    "skills": "git"
  },
  {
    "job_id": 310660,
    "role_name": "Principal Data Analyst, AV Performance Analysis",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "189000.0",
    "posted_date": "2023-01-05 00:00:25",
    "company_name": "Motional",
    "skills": "bitbucket"
  },
  {
    "job_id": 310660,
    "role_name": "Principal Data Analyst, AV Performance Analysis",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "189000.0",
    "posted_date": "2023-01-05 00:00:25",
    "company_name": "Motional",
    "skills": "atlassian"
  },
  {
    "job_id": 310660,
    "role_name": "Principal Data Analyst, AV Performance Analysis",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "189000.0",
    "posted_date": "2023-01-05 00:00:25",
    "company_name": "Motional",
    "skills": "jira"
  },
  {
    "job_id": 310660,
    "role_name": "Principal Data Analyst, AV Performance Analysis",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "189000.0",
    "posted_date": "2023-01-05 00:00:25",
    "company_name": "Motional",
    "skills": "confluence"
  },
  {
    "job_id": 1749593,
    "role_name": "Principal Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "186000.0",
    "posted_date": "2023-07-11 16:00:05",
    "company_name": "SmartAsset",
    "skills": "sql"
  },
  {
    "job_id": 1749593,
    "role_name": "Principal Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "186000.0",
    "posted_date": "2023-07-11 16:00:05",
    "company_name": "SmartAsset",
    "skills": "python"
  },
  {
    "job_id": 1749593,
    "role_name": "Principal Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "186000.0",
    "posted_date": "2023-07-11 16:00:05",
    "company_name": "SmartAsset",
    "skills": "go"
  },
  {
    "job_id": 1749593,
    "role_name": "Principal Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "186000.0",
    "posted_date": "2023-07-11 16:00:05",
    "company_name": "SmartAsset",
    "skills": "snowflake"
  },
  {
    "job_id": 1749593,
    "role_name": "Principal Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "186000.0",
    "posted_date": "2023-07-11 16:00:05",
    "company_name": "SmartAsset",
    "skills": "pandas"
  },
  {
    "job_id": 1749593,
    "role_name": "Principal Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "186000.0",
    "posted_date": "2023-07-11 16:00:05",
    "company_name": "SmartAsset",
    "skills": "numpy"
  },
  {
    "job_id": 1749593,
    "role_name": "Principal Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "186000.0",
    "posted_date": "2023-07-11 16:00:05",
    "company_name": "SmartAsset",
    "skills": "excel"
  },
  {
    "job_id": 1749593,
    "role_name": "Principal Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "186000.0",
    "posted_date": "2023-07-11 16:00:05",
    "company_name": "SmartAsset",
    "skills": "tableau"
  },
  {
    "job_id": 1749593,
    "role_name": "Principal Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "186000.0",
    "posted_date": "2023-07-11 16:00:05",
    "company_name": "SmartAsset",
    "skills": "gitlab"
  },
  {
    "job_id": 387860,
    "role_name": "ERM Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "184000.0",
    "posted_date": "2023-06-09 08:01:04",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 387860,
    "role_name": "ERM Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "184000.0",
    "posted_date": "2023-06-09 08:01:04",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "python"
  },
  {
    "job_id": 387860,
    "role_name": "ERM Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "184000.0",
    "posted_date": "2023-06-09 08:01:04",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "r"
  },
  {
    "job_id": 987523,
    "role_name": "Azure Data Python Consultant - contract to HIRE - Citizen or Perm...",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "170000.0",
    "posted_date": "2023-01-23 22:28:01",
    "company_name": "Kelly Science, Engineering, Technology & Telecom",
    "skills": "sql"
  },
  {
    "job_id": 987523,
    "role_name": "Azure Data Python Consultant - contract to HIRE - Citizen or Perm...",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "170000.0",
    "posted_date": "2023-01-23 22:28:01",
    "company_name": "Kelly Science, Engineering, Technology & Telecom",
    "skills": "python"
  },
  {
    "job_id": 987523,
    "role_name": "Azure Data Python Consultant - contract to HIRE - Citizen or Perm...",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "170000.0",
    "posted_date": "2023-01-23 22:28:01",
    "company_name": "Kelly Science, Engineering, Technology & Telecom",
    "skills": "azure"
  },
  {
    "job_id": 987523,
    "role_name": "Azure Data Python Consultant - contract to HIRE - Citizen or Perm...",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "170000.0",
    "posted_date": "2023-01-23 22:28:01",
    "company_name": "Kelly Science, Engineering, Technology & Telecom",
    "skills": "databricks"
  },
  {
    "job_id": 987523,
    "role_name": "Azure Data Python Consultant - contract to HIRE - Citizen or Perm...",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "170000.0",
    "posted_date": "2023-01-23 22:28:01",
    "company_name": "Kelly Science, Engineering, Technology & Telecom",
    "skills": "power bi"
  },
  {
    "job_id": 1352513,
    "role_name": "REMOTE Director of Data Analytics",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "170000.0",
    "posted_date": "2023-08-09 14:02:45",
    "company_name": "A-Line Staffing Solutions",
    "skills": "sql"
  },
  {
    "job_id": 1352513,
    "role_name": "REMOTE Director of Data Analytics",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "170000.0",
    "posted_date": "2023-08-09 14:02:45",
    "company_name": "A-Line Staffing Solutions",
    "skills": "python"
  },
  {
    "job_id": 1352513,
    "role_name": "REMOTE Director of Data Analytics",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "170000.0",
    "posted_date": "2023-08-09 14:02:45",
    "company_name": "A-Line Staffing Solutions",
    "skills": "azure"
  },
  {
    "job_id": 1781684,
    "role_name": "DTCC Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "170000.0",
    "posted_date": "2023-10-06 00:01:41",
    "company_name": "Robert Half",
    "skills": "java"
  },
  {
    "job_id": 1781684,
    "role_name": "DTCC Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "170000.0",
    "posted_date": "2023-10-06 00:01:41",
    "company_name": "Robert Half",
    "skills": "go"
  },
  {
    "job_id": 1781684,
    "role_name": "DTCC Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "170000.0",
    "posted_date": "2023-10-06 00:01:41",
    "company_name": "Robert Half",
    "skills": "excel"
  },
  {
    "job_id": 1525451,
    "role_name": "Manager, Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "167000.0",
    "posted_date": "2023-04-18 07:01:17",
    "company_name": "Uber",
    "skills": "sql"
  },
  {
    "job_id": 1525451,
    "role_name": "Manager, Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "167000.0",
    "posted_date": "2023-04-18 07:01:17",
    "company_name": "Uber",
    "skills": "python"
  },
  {
    "job_id": 1525451,
    "role_name": "Manager, Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "167000.0",
    "posted_date": "2023-04-18 07:01:17",
    "company_name": "Uber",
    "skills": "r"
  },
  {
    "job_id": 1525451,
    "role_name": "Manager, Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "167000.0",
    "posted_date": "2023-04-18 07:01:17",
    "company_name": "Uber",
    "skills": "swift"
  },
  {
    "job_id": 1525451,
    "role_name": "Manager, Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "167000.0",
    "posted_date": "2023-04-18 07:01:17",
    "company_name": "Uber",
    "skills": "excel"
  },
  {
    "job_id": 1525451,
    "role_name": "Manager, Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "167000.0",
    "posted_date": "2023-04-18 07:01:17",
    "company_name": "Uber",
    "skills": "tableau"
  },
  {
    "job_id": 1525451,
    "role_name": "Manager, Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "167000.0",
    "posted_date": "2023-04-18 07:01:17",
    "company_name": "Uber",
    "skills": "looker"
  },
  {
    "job_id": 1246069,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "165000.0",
    "posted_date": "2023-12-08 09:16:37",
    "company_name": "Plexus Resource Solutions",
    "skills": "python"
  },
  {
    "job_id": 1246069,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "165000.0",
    "posted_date": "2023-12-08 09:16:37",
    "company_name": "Plexus Resource Solutions",
    "skills": "mysql"
  },
  {
    "job_id": 1246069,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "165000.0",
    "posted_date": "2023-12-08 09:16:37",
    "company_name": "Plexus Resource Solutions",
    "skills": "aws"
  },
  {
    "job_id": 712473,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "165000.0",
    "posted_date": "2023-08-14 16:01:19",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 712473,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "165000.0",
    "posted_date": "2023-08-14 16:01:19",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "python"
  },
  {
    "job_id": 712473,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "165000.0",
    "posted_date": "2023-08-14 16:01:19",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "r"
  },
  {
    "job_id": 712473,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "165000.0",
    "posted_date": "2023-08-14 16:01:19",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sas"
  },
  {
    "job_id": 712473,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "165000.0",
    "posted_date": "2023-08-14 16:01:19",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "matlab"
  },
  {
    "job_id": 712473,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "165000.0",
    "posted_date": "2023-08-14 16:01:19",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "pandas"
  },
  {
    "job_id": 712473,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "165000.0",
    "posted_date": "2023-08-14 16:01:19",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "tableau"
  },
  {
    "job_id": 712473,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "165000.0",
    "posted_date": "2023-08-14 16:01:19",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "looker"
  },
  {
    "job_id": 712473,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "165000.0",
    "posted_date": "2023-08-14 16:01:19",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sas"
  },
  {
    "job_id": 618890,
    "role_name": "Principal Data Intelligence Analyst - Cardiac - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "163500.0",
    "posted_date": "2023-09-20 13:00:44",
    "company_name": "CEDARS-SINAI",
    "skills": "sas"
  },
  {
    "job_id": 618890,
    "role_name": "Principal Data Intelligence Analyst - Cardiac - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "163500.0",
    "posted_date": "2023-09-20 13:00:44",
    "company_name": "CEDARS-SINAI",
    "skills": "go"
  },
  {
    "job_id": 618890,
    "role_name": "Principal Data Intelligence Analyst - Cardiac - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "163500.0",
    "posted_date": "2023-09-20 13:00:44",
    "company_name": "CEDARS-SINAI",
    "skills": "crystal"
  },
  {
    "job_id": 618890,
    "role_name": "Principal Data Intelligence Analyst - Cardiac - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "163500.0",
    "posted_date": "2023-09-20 13:00:44",
    "company_name": "CEDARS-SINAI",
    "skills": "tableau"
  },
  {
    "job_id": 618890,
    "role_name": "Principal Data Intelligence Analyst - Cardiac - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "163500.0",
    "posted_date": "2023-09-20 13:00:44",
    "company_name": "CEDARS-SINAI",
    "skills": "sas"
  },
  {
    "job_id": 918213,
    "role_name": "Senior - Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "160515.0",
    "posted_date": "2023-06-14 21:01:17",
    "company_name": "DIRECTV",
    "skills": "sql"
  },
  {
    "job_id": 918213,
    "role_name": "Senior - Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "160515.0",
    "posted_date": "2023-06-14 21:01:17",
    "company_name": "DIRECTV",
    "skills": "python"
  },
  {
    "job_id": 918213,
    "role_name": "Senior - Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "160515.0",
    "posted_date": "2023-06-14 21:01:17",
    "company_name": "DIRECTV",
    "skills": "scala"
  },
  {
    "job_id": 918213,
    "role_name": "Senior - Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "160515.0",
    "posted_date": "2023-06-14 21:01:17",
    "company_name": "DIRECTV",
    "skills": "r"
  },
  {
    "job_id": 918213,
    "role_name": "Senior - Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "160515.0",
    "posted_date": "2023-06-14 21:01:17",
    "company_name": "DIRECTV",
    "skills": "mysql"
  },
  {
    "job_id": 918213,
    "role_name": "Senior - Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "160515.0",
    "posted_date": "2023-06-14 21:01:17",
    "company_name": "DIRECTV",
    "skills": "postgresql"
  },
  {
    "job_id": 918213,
    "role_name": "Senior - Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "160515.0",
    "posted_date": "2023-06-14 21:01:17",
    "company_name": "DIRECTV",
    "skills": "couchbase"
  },
  {
    "job_id": 918213,
    "role_name": "Senior - Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "160515.0",
    "posted_date": "2023-06-14 21:01:17",
    "company_name": "DIRECTV",
    "skills": "azure"
  },
  {
    "job_id": 918213,
    "role_name": "Senior - Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "160515.0",
    "posted_date": "2023-06-14 21:01:17",
    "company_name": "DIRECTV",
    "skills": "databricks"
  },
  {
    "job_id": 918213,
    "role_name": "Senior - Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "160515.0",
    "posted_date": "2023-06-14 21:01:17",
    "company_name": "DIRECTV",
    "skills": "aws"
  },
  {
    "job_id": 918213,
    "role_name": "Senior - Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "160515.0",
    "posted_date": "2023-06-14 21:01:17",
    "company_name": "DIRECTV",
    "skills": "redshift"
  },
  {
    "job_id": 918213,
    "role_name": "Senior - Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "160515.0",
    "posted_date": "2023-06-14 21:01:17",
    "company_name": "DIRECTV",
    "skills": "oracle"
  },
  {
    "job_id": 918213,
    "role_name": "Senior - Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "160515.0",
    "posted_date": "2023-06-14 21:01:17",
    "company_name": "DIRECTV",
    "skills": "snowflake"
  },
  {
    "job_id": 918213,
    "role_name": "Senior - Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "160515.0",
    "posted_date": "2023-06-14 21:01:17",
    "company_name": "DIRECTV",
    "skills": "watson"
  },
  {
    "job_id": 918213,
    "role_name": "Senior - Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "160515.0",
    "posted_date": "2023-06-14 21:01:17",
    "company_name": "DIRECTV",
    "skills": "pyspark"
  },
  {
    "job_id": 918213,
    "role_name": "Senior - Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "160515.0",
    "posted_date": "2023-06-14 21:01:17",
    "company_name": "DIRECTV",
    "skills": "airflow"
  },
  {
    "job_id": 918213,
    "role_name": "Senior - Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "160515.0",
    "posted_date": "2023-06-14 21:01:17",
    "company_name": "DIRECTV",
    "skills": "linux"
  },
  {
    "job_id": 918213,
    "role_name": "Senior - Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "160515.0",
    "posted_date": "2023-06-14 21:01:17",
    "company_name": "DIRECTV",
    "skills": "tableau"
  },
  {
    "job_id": 918213,
    "role_name": "Senior - Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "160515.0",
    "posted_date": "2023-06-14 21:01:17",
    "company_name": "DIRECTV",
    "skills": "ssis"
  },
  {
    "job_id": 918213,
    "role_name": "Senior - Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "160515.0",
    "posted_date": "2023-06-14 21:01:17",
    "company_name": "DIRECTV",
    "skills": "cognos"
  },
  {
    "job_id": 918213,
    "role_name": "Senior - Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "160515.0",
    "posted_date": "2023-06-14 21:01:17",
    "company_name": "DIRECTV",
    "skills": "visio"
  },
  {
    "job_id": 783771,
    "role_name": "SQL DEVELOPER / DATA ANALYST (Insurance industry Experience) ...",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "160000.0",
    "posted_date": "2023-01-30 02:02:22",
    "company_name": "Robert Half",
    "skills": "sql"
  },
  {
    "job_id": 783771,
    "role_name": "SQL DEVELOPER / DATA ANALYST (Insurance industry Experience) ...",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "160000.0",
    "posted_date": "2023-01-30 02:02:22",
    "company_name": "Robert Half",
    "skills": "java"
  },
  {
    "job_id": 475626,
    "role_name": "Principal Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "160000.0",
    "posted_date": "2023-02-02 14:16:03",
    "company_name": "Realtime Recruitment",
    "skills": "snowflake"
  },
  {
    "job_id": 475626,
    "role_name": "Principal Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "160000.0",
    "posted_date": "2023-02-02 14:16:03",
    "company_name": "Realtime Recruitment",
    "skills": "power bi"
  },
  {
    "job_id": 475626,
    "role_name": "Principal Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "160000.0",
    "posted_date": "2023-02-02 14:16:03",
    "company_name": "Realtime Recruitment",
    "skills": "looker"
  },
  {
    "job_id": 182813,
    "role_name": "Principal Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "160000.0",
    "posted_date": "2023-10-13 09:00:52",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 182813,
    "role_name": "Principal Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "160000.0",
    "posted_date": "2023-10-13 09:00:52",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "python"
  },
  {
    "job_id": 182813,
    "role_name": "Principal Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "160000.0",
    "posted_date": "2023-10-13 09:00:52",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "r"
  },
  {
    "job_id": 182813,
    "role_name": "Principal Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "160000.0",
    "posted_date": "2023-10-13 09:00:52",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sas"
  },
  {
    "job_id": 182813,
    "role_name": "Principal Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "160000.0",
    "posted_date": "2023-10-13 09:00:52",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql server"
  },
  {
    "job_id": 182813,
    "role_name": "Principal Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "160000.0",
    "posted_date": "2023-10-13 09:00:52",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "azure"
  },
  {
    "job_id": 182813,
    "role_name": "Principal Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "160000.0",
    "posted_date": "2023-10-13 09:00:52",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "power bi"
  },
  {
    "job_id": 182813,
    "role_name": "Principal Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "160000.0",
    "posted_date": "2023-10-13 09:00:52",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sas"
  },
  {
    "job_id": 182813,
    "role_name": "Principal Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "160000.0",
    "posted_date": "2023-10-13 09:00:52",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "ssrs"
  },
  {
    "job_id": 266799,
    "role_name": "Applied Scientist - Maps",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "157500.0",
    "posted_date": "2023-10-13 07:03:27",
    "company_name": "Uber",
    "skills": "sql"
  },
  {
    "job_id": 266799,
    "role_name": "Applied Scientist - Maps",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "157500.0",
    "posted_date": "2023-10-13 07:03:27",
    "company_name": "Uber",
    "skills": "python"
  },
  {
    "job_id": 266799,
    "role_name": "Applied Scientist - Maps",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "157500.0",
    "posted_date": "2023-10-13 07:03:27",
    "company_name": "Uber",
    "skills": "r"
  },
  {
    "job_id": 266799,
    "role_name": "Applied Scientist - Maps",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "157500.0",
    "posted_date": "2023-10-13 07:03:27",
    "company_name": "Uber",
    "skills": "spark"
  },
  {
    "job_id": 485388,
    "role_name": "System Data Analyst",
    "location": "Anywhere",
    "job_type": null,
    "salary_year_avg": "157500.0",
    "posted_date": "2023-07-17 18:00:47",
    "company_name": "Edgewater Federal Solutions, Inc.",
    "skills": "sql"
  },
  {
    "job_id": 485388,
    "role_name": "System Data Analyst",
    "location": "Anywhere",
    "job_type": null,
    "salary_year_avg": "157500.0",
    "posted_date": "2023-07-17 18:00:47",
    "company_name": "Edgewater Federal Solutions, Inc.",
    "skills": "go"
  },
  {
    "job_id": 485388,
    "role_name": "System Data Analyst",
    "location": "Anywhere",
    "job_type": null,
    "salary_year_avg": "157500.0",
    "posted_date": "2023-07-17 18:00:47",
    "company_name": "Edgewater Federal Solutions, Inc.",
    "skills": "oracle"
  },
  {
    "job_id": 25761,
    "role_name": "Data Analyst - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "155485.5",
    "posted_date": "2023-09-01 16:41:57",
    "company_name": "CaptivateIQ",
    "skills": "sql"
  },
  {
    "job_id": 25761,
    "role_name": "Data Analyst - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "155485.5",
    "posted_date": "2023-09-01 16:41:57",
    "company_name": "CaptivateIQ",
    "skills": "python"
  },
  {
    "job_id": 25761,
    "role_name": "Data Analyst - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "155485.5",
    "posted_date": "2023-09-01 16:41:57",
    "company_name": "CaptivateIQ",
    "skills": "r"
  },
  {
    "job_id": 25761,
    "role_name": "Data Analyst - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "155485.5",
    "posted_date": "2023-09-01 16:41:57",
    "company_name": "CaptivateIQ",
    "skills": "tableau"
  },
  {
    "job_id": 25761,
    "role_name": "Data Analyst - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "155485.5",
    "posted_date": "2023-09-01 16:41:57",
    "company_name": "CaptivateIQ",
    "skills": "looker"
  },
  {
    "job_id": 25761,
    "role_name": "Data Analyst - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "155485.5",
    "posted_date": "2023-09-01 16:41:57",
    "company_name": "CaptivateIQ",
    "skills": "datarobot"
  },
  {
    "job_id": 105157,
    "role_name": "Lead Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "155000.0",
    "posted_date": "2023-01-05 08:00:45",
    "company_name": "Motion Recruitment",
    "skills": "sql"
  },
  {
    "job_id": 105157,
    "role_name": "Lead Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "155000.0",
    "posted_date": "2023-01-05 08:00:45",
    "company_name": "Motion Recruitment",
    "skills": "python"
  },
  {
    "job_id": 105157,
    "role_name": "Lead Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "155000.0",
    "posted_date": "2023-01-05 08:00:45",
    "company_name": "Motion Recruitment",
    "skills": "scala"
  },
  {
    "job_id": 105157,
    "role_name": "Lead Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "155000.0",
    "posted_date": "2023-01-05 08:00:45",
    "company_name": "Motion Recruitment",
    "skills": "java"
  },
  {
    "job_id": 105157,
    "role_name": "Lead Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "155000.0",
    "posted_date": "2023-01-05 08:00:45",
    "company_name": "Motion Recruitment",
    "skills": "c++"
  },
  {
    "job_id": 105157,
    "role_name": "Lead Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "155000.0",
    "posted_date": "2023-01-05 08:00:45",
    "company_name": "Motion Recruitment",
    "skills": "redshift"
  },
  {
    "job_id": 105157,
    "role_name": "Lead Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "155000.0",
    "posted_date": "2023-01-05 08:00:45",
    "company_name": "Motion Recruitment",
    "skills": "snowflake"
  },
  {
    "job_id": 105157,
    "role_name": "Lead Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "155000.0",
    "posted_date": "2023-01-05 08:00:45",
    "company_name": "Motion Recruitment",
    "skills": "spark"
  },
  {
    "job_id": 105157,
    "role_name": "Lead Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "155000.0",
    "posted_date": "2023-01-05 08:00:45",
    "company_name": "Motion Recruitment",
    "skills": "airflow"
  },
  {
    "job_id": 105157,
    "role_name": "Lead Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "155000.0",
    "posted_date": "2023-01-05 08:00:45",
    "company_name": "Motion Recruitment",
    "skills": "hadoop"
  },
  {
    "job_id": 105157,
    "role_name": "Lead Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "155000.0",
    "posted_date": "2023-01-05 08:00:45",
    "company_name": "Motion Recruitment",
    "skills": "tableau"
  },
  {
    "job_id": 795614,
    "role_name": "Staff Business Data Analyst (Remote U.S. OK)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "152625.0",
    "posted_date": "2023-03-11 07:01:56",
    "company_name": "Zscaler",
    "skills": "sql"
  },
  {
    "job_id": 795614,
    "role_name": "Staff Business Data Analyst (Remote U.S. OK)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "152625.0",
    "posted_date": "2023-03-11 07:01:56",
    "company_name": "Zscaler",
    "skills": "hadoop"
  },
  {
    "job_id": 795614,
    "role_name": "Staff Business Data Analyst (Remote U.S. OK)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "152625.0",
    "posted_date": "2023-03-11 07:01:56",
    "company_name": "Zscaler",
    "skills": "excel"
  },
  {
    "job_id": 795614,
    "role_name": "Staff Business Data Analyst (Remote U.S. OK)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "152625.0",
    "posted_date": "2023-03-11 07:01:56",
    "company_name": "Zscaler",
    "skills": "tableau"
  },
  {
    "job_id": 795614,
    "role_name": "Staff Business Data Analyst (Remote U.S. OK)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "152625.0",
    "posted_date": "2023-03-11 07:01:56",
    "company_name": "Zscaler",
    "skills": "looker"
  },
  {
    "job_id": 565646,
    "role_name": "Staff Business Data Analyst (Remote U.S. OK)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "152625.0",
    "posted_date": "2023-03-07 07:01:47",
    "company_name": "Zscaler",
    "skills": "sql"
  },
  {
    "job_id": 565646,
    "role_name": "Staff Business Data Analyst (Remote U.S. OK)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "152625.0",
    "posted_date": "2023-03-07 07:01:47",
    "company_name": "Zscaler",
    "skills": "hadoop"
  },
  {
    "job_id": 565646,
    "role_name": "Staff Business Data Analyst (Remote U.S. OK)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "152625.0",
    "posted_date": "2023-03-07 07:01:47",
    "company_name": "Zscaler",
    "skills": "excel"
  },
  {
    "job_id": 565646,
    "role_name": "Staff Business Data Analyst (Remote U.S. OK)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "152625.0",
    "posted_date": "2023-03-07 07:01:47",
    "company_name": "Zscaler",
    "skills": "tableau"
  },
  {
    "job_id": 565646,
    "role_name": "Staff Business Data Analyst (Remote U.S. OK)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "152625.0",
    "posted_date": "2023-03-07 07:01:47",
    "company_name": "Zscaler",
    "skills": "looker"
  },
  {
    "job_id": 540057,
    "role_name": "Lead Data Analyst, Growth (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "152500.0",
    "posted_date": "2023-03-24 07:00:42",
    "company_name": "Rocket Money",
    "skills": "sql"
  },
  {
    "job_id": 540057,
    "role_name": "Lead Data Analyst, Growth (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "152500.0",
    "posted_date": "2023-03-24 07:00:42",
    "company_name": "Rocket Money",
    "skills": "looker"
  },
  {
    "job_id": 72957,
    "role_name": "Management & Program Analyst (Data Analytics)",
    "location": "Anywhere",
    "job_type": "Full-time and Part-time",
    "salary_year_avg": "152221.5",
    "posted_date": "2023-09-11 16:00:30",
    "company_name": "US Patent and Trademark Office",
    "skills": "sql"
  },
  {
    "job_id": 72957,
    "role_name": "Management & Program Analyst (Data Analytics)",
    "location": "Anywhere",
    "job_type": "Full-time and Part-time",
    "salary_year_avg": "152221.5",
    "posted_date": "2023-09-11 16:00:30",
    "company_name": "US Patent and Trademark Office",
    "skills": "r"
  },
  {
    "job_id": 72957,
    "role_name": "Management & Program Analyst (Data Analytics)",
    "location": "Anywhere",
    "job_type": "Full-time and Part-time",
    "salary_year_avg": "152221.5",
    "posted_date": "2023-09-11 16:00:30",
    "company_name": "US Patent and Trademark Office",
    "skills": "go"
  },
  {
    "job_id": 72957,
    "role_name": "Management & Program Analyst (Data Analytics)",
    "location": "Anywhere",
    "job_type": "Full-time and Part-time",
    "salary_year_avg": "152221.5",
    "posted_date": "2023-09-11 16:00:30",
    "company_name": "US Patent and Trademark Office",
    "skills": "databricks"
  },
  {
    "job_id": 72957,
    "role_name": "Management & Program Analyst (Data Analytics)",
    "location": "Anywhere",
    "job_type": "Full-time and Part-time",
    "salary_year_avg": "152221.5",
    "posted_date": "2023-09-11 16:00:30",
    "company_name": "US Patent and Trademark Office",
    "skills": "tableau"
  },
  {
    "job_id": 72957,
    "role_name": "Management & Program Analyst (Data Analytics)",
    "location": "Anywhere",
    "job_type": "Full-time and Part-time",
    "salary_year_avg": "152221.5",
    "posted_date": "2023-09-11 16:00:30",
    "company_name": "US Patent and Trademark Office",
    "skills": "alteryx"
  },
  {
    "job_id": 456042,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "151500.0",
    "posted_date": "2023-09-25 10:59:56",
    "company_name": "Get It Recruit - Healthcare",
    "skills": "sql"
  },
  {
    "job_id": 456042,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "151500.0",
    "posted_date": "2023-09-25 10:59:56",
    "company_name": "Get It Recruit - Healthcare",
    "skills": "python"
  },
  {
    "job_id": 456042,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "151500.0",
    "posted_date": "2023-09-25 10:59:56",
    "company_name": "Get It Recruit - Healthcare",
    "skills": "r"
  },
  {
    "job_id": 73304,
    "role_name": "Mid-Level Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "150000.0",
    "posted_date": "2023-07-05 07:01:08",
    "company_name": "Patterned Learning AI",
    "skills": "sql"
  },
  {
    "job_id": 73304,
    "role_name": "Mid-Level Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "150000.0",
    "posted_date": "2023-07-05 07:01:08",
    "company_name": "Patterned Learning AI",
    "skills": "excel"
  },
  {
    "job_id": 73304,
    "role_name": "Mid-Level Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "150000.0",
    "posted_date": "2023-07-05 07:01:08",
    "company_name": "Patterned Learning AI",
    "skills": "tableau"
  },
  {
    "job_id": 73304,
    "role_name": "Mid-Level Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "150000.0",
    "posted_date": "2023-07-05 07:01:08",
    "company_name": "Patterned Learning AI",
    "skills": "sheets"
  },
  {
    "job_id": 591850,
    "role_name": "Mid-Level Data BI Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "150000.0",
    "posted_date": "2023-07-17 07:03:43",
    "company_name": "Patterned Learning AI",
    "skills": "sql"
  },
  {
    "job_id": 591850,
    "role_name": "Mid-Level Data BI Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "150000.0",
    "posted_date": "2023-07-17 07:03:43",
    "company_name": "Patterned Learning AI",
    "skills": "nosql"
  },
  {
    "job_id": 591850,
    "role_name": "Mid-Level Data BI Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "150000.0",
    "posted_date": "2023-07-17 07:03:43",
    "company_name": "Patterned Learning AI",
    "skills": "vba"
  },
  {
    "job_id": 591850,
    "role_name": "Mid-Level Data BI Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "150000.0",
    "posted_date": "2023-07-17 07:03:43",
    "company_name": "Patterned Learning AI",
    "skills": "oracle"
  },
  {
    "job_id": 591850,
    "role_name": "Mid-Level Data BI Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "150000.0",
    "posted_date": "2023-07-17 07:03:43",
    "company_name": "Patterned Learning AI",
    "skills": "hadoop"
  },
  {
    "job_id": 591850,
    "role_name": "Mid-Level Data BI Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "150000.0",
    "posted_date": "2023-07-17 07:03:43",
    "company_name": "Patterned Learning AI",
    "skills": "excel"
  },
  {
    "job_id": 591850,
    "role_name": "Mid-Level Data BI Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "150000.0",
    "posted_date": "2023-07-17 07:03:43",
    "company_name": "Patterned Learning AI",
    "skills": "tableau"
  },
  {
    "job_id": 1402149,
    "role_name": "Lead Data Analyst - Retirement Product Management",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "148238.5",
    "posted_date": "2023-05-09 10:04:46",
    "company_name": "Edward Jones",
    "skills": "sql"
  },
  {
    "job_id": 1402149,
    "role_name": "Lead Data Analyst - Retirement Product Management",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "148238.5",
    "posted_date": "2023-05-09 10:04:46",
    "company_name": "Edward Jones",
    "skills": "python"
  },
  {
    "job_id": 1402149,
    "role_name": "Lead Data Analyst - Retirement Product Management",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "148238.5",
    "posted_date": "2023-05-09 10:04:46",
    "company_name": "Edward Jones",
    "skills": "nosql"
  },
  {
    "job_id": 1402149,
    "role_name": "Lead Data Analyst - Retirement Product Management",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "148238.5",
    "posted_date": "2023-05-09 10:04:46",
    "company_name": "Edward Jones",
    "skills": "r"
  },
  {
    "job_id": 1402149,
    "role_name": "Lead Data Analyst - Retirement Product Management",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "148238.5",
    "posted_date": "2023-05-09 10:04:46",
    "company_name": "Edward Jones",
    "skills": "sas"
  },
  {
    "job_id": 1402149,
    "role_name": "Lead Data Analyst - Retirement Product Management",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "148238.5",
    "posted_date": "2023-05-09 10:04:46",
    "company_name": "Edward Jones",
    "skills": "vba"
  },
  {
    "job_id": 1402149,
    "role_name": "Lead Data Analyst - Retirement Product Management",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "148238.5",
    "posted_date": "2023-05-09 10:04:46",
    "company_name": "Edward Jones",
    "skills": "db2"
  },
  {
    "job_id": 1402149,
    "role_name": "Lead Data Analyst - Retirement Product Management",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "148238.5",
    "posted_date": "2023-05-09 10:04:46",
    "company_name": "Edward Jones",
    "skills": "oracle"
  },
  {
    "job_id": 1402149,
    "role_name": "Lead Data Analyst - Retirement Product Management",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "148238.5",
    "posted_date": "2023-05-09 10:04:46",
    "company_name": "Edward Jones",
    "skills": "hadoop"
  },
  {
    "job_id": 1402149,
    "role_name": "Lead Data Analyst - Retirement Product Management",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "148238.5",
    "posted_date": "2023-05-09 10:04:46",
    "company_name": "Edward Jones",
    "skills": "excel"
  },
  {
    "job_id": 1402149,
    "role_name": "Lead Data Analyst - Retirement Product Management",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "148238.5",
    "posted_date": "2023-05-09 10:04:46",
    "company_name": "Edward Jones",
    "skills": "tableau"
  },
  {
    "job_id": 1402149,
    "role_name": "Lead Data Analyst - Retirement Product Management",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "148238.5",
    "posted_date": "2023-05-09 10:04:46",
    "company_name": "Edward Jones",
    "skills": "sas"
  },
  {
    "job_id": 1402149,
    "role_name": "Lead Data Analyst - Retirement Product Management",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "148238.5",
    "posted_date": "2023-05-09 10:04:46",
    "company_name": "Edward Jones",
    "skills": "microstrategy"
  },
  {
    "job_id": 1402149,
    "role_name": "Lead Data Analyst - Retirement Product Management",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "148238.5",
    "posted_date": "2023-05-09 10:04:46",
    "company_name": "Edward Jones",
    "skills": "spss"
  },
  {
    "job_id": 1694004,
    "role_name": "Manager - Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "147285.0",
    "posted_date": "2023-10-23 07:00:06",
    "company_name": "EXL Service",
    "skills": "sql"
  },
  {
    "job_id": 1694004,
    "role_name": "Manager - Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "147285.0",
    "posted_date": "2023-10-23 07:00:06",
    "company_name": "EXL Service",
    "skills": "python"
  },
  {
    "job_id": 1694004,
    "role_name": "Manager - Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "147285.0",
    "posted_date": "2023-10-23 07:00:06",
    "company_name": "EXL Service",
    "skills": "sas"
  },
  {
    "job_id": 1694004,
    "role_name": "Manager - Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "147285.0",
    "posted_date": "2023-10-23 07:00:06",
    "company_name": "EXL Service",
    "skills": "t-sql"
  },
  {
    "job_id": 1694004,
    "role_name": "Manager - Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "147285.0",
    "posted_date": "2023-10-23 07:00:06",
    "company_name": "EXL Service",
    "skills": "snowflake"
  },
  {
    "job_id": 1694004,
    "role_name": "Manager - Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "147285.0",
    "posted_date": "2023-10-23 07:00:06",
    "company_name": "EXL Service",
    "skills": "hadoop"
  },
  {
    "job_id": 1694004,
    "role_name": "Manager - Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "147285.0",
    "posted_date": "2023-10-23 07:00:06",
    "company_name": "EXL Service",
    "skills": "excel"
  },
  {
    "job_id": 1694004,
    "role_name": "Manager - Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "147285.0",
    "posted_date": "2023-10-23 07:00:06",
    "company_name": "EXL Service",
    "skills": "sas"
  },
  {
    "job_id": 1694004,
    "role_name": "Manager - Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "147285.0",
    "posted_date": "2023-10-23 07:00:06",
    "company_name": "EXL Service",
    "skills": "ssis"
  },
  {
    "job_id": 1329162,
    "role_name": "Data Analyst - up to 160K+",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "145000.0",
    "posted_date": "2023-04-18 17:59:59",
    "company_name": "Hire With Jarvis",
    "skills": "sql"
  },
  {
    "job_id": 1329162,
    "role_name": "Data Analyst - up to 160K+",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "145000.0",
    "posted_date": "2023-04-18 17:59:59",
    "company_name": "Hire With Jarvis",
    "skills": "excel"
  },
  {
    "job_id": 1329162,
    "role_name": "Data Analyst - up to 160K+",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "145000.0",
    "posted_date": "2023-04-18 17:59:59",
    "company_name": "Hire With Jarvis",
    "skills": "tableau"
  },
  {
    "job_id": 1329162,
    "role_name": "Data Analyst - up to 160K+",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "145000.0",
    "posted_date": "2023-04-18 17:59:59",
    "company_name": "Hire With Jarvis",
    "skills": "power bi"
  },
  {
    "job_id": 405581,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "145000.0",
    "posted_date": "2023-05-01 13:00:20",
    "company_name": "CyberCoders",
    "skills": "python"
  },
  {
    "job_id": 405581,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "145000.0",
    "posted_date": "2023-05-01 13:00:20",
    "company_name": "CyberCoders",
    "skills": "java"
  },
  {
    "job_id": 405581,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "145000.0",
    "posted_date": "2023-05-01 13:00:20",
    "company_name": "CyberCoders",
    "skills": "r"
  },
  {
    "job_id": 405581,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "145000.0",
    "posted_date": "2023-05-01 13:00:20",
    "company_name": "CyberCoders",
    "skills": "javascript"
  },
  {
    "job_id": 405581,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "145000.0",
    "posted_date": "2023-05-01 13:00:20",
    "company_name": "CyberCoders",
    "skills": "c++"
  },
  {
    "job_id": 405581,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "145000.0",
    "posted_date": "2023-05-01 13:00:20",
    "company_name": "CyberCoders",
    "skills": "tableau"
  },
  {
    "job_id": 405581,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "145000.0",
    "posted_date": "2023-05-01 13:00:20",
    "company_name": "CyberCoders",
    "skills": "power bi"
  },
  {
    "job_id": 405581,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "145000.0",
    "posted_date": "2023-05-01 13:00:20",
    "company_name": "CyberCoders",
    "skills": "qlik"
  },
  {
    "job_id": 479485,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "145000.0",
    "posted_date": "2023-03-15 16:59:55",
    "company_name": "Level",
    "skills": "sql"
  },
  {
    "job_id": 479485,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "145000.0",
    "posted_date": "2023-03-15 16:59:55",
    "company_name": "Level",
    "skills": "python"
  },
  {
    "job_id": 479485,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "145000.0",
    "posted_date": "2023-03-15 16:59:55",
    "company_name": "Level",
    "skills": "r"
  },
  {
    "job_id": 479485,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "145000.0",
    "posted_date": "2023-03-15 16:59:55",
    "company_name": "Level",
    "skills": "golang"
  },
  {
    "job_id": 479485,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "145000.0",
    "posted_date": "2023-03-15 16:59:55",
    "company_name": "Level",
    "skills": "elasticsearch"
  },
  {
    "job_id": 479485,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "145000.0",
    "posted_date": "2023-03-15 16:59:55",
    "company_name": "Level",
    "skills": "aws"
  },
  {
    "job_id": 479485,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "145000.0",
    "posted_date": "2023-03-15 16:59:55",
    "company_name": "Level",
    "skills": "bigquery"
  },
  {
    "job_id": 479485,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "145000.0",
    "posted_date": "2023-03-15 16:59:55",
    "company_name": "Level",
    "skills": "gcp"
  },
  {
    "job_id": 479485,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "145000.0",
    "posted_date": "2023-03-15 16:59:55",
    "company_name": "Level",
    "skills": "pandas"
  },
  {
    "job_id": 479485,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "145000.0",
    "posted_date": "2023-03-15 16:59:55",
    "company_name": "Level",
    "skills": "scikit-learn"
  },
  {
    "job_id": 479485,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "145000.0",
    "posted_date": "2023-03-15 16:59:55",
    "company_name": "Level",
    "skills": "looker"
  },
  {
    "job_id": 479485,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "145000.0",
    "posted_date": "2023-03-15 16:59:55",
    "company_name": "Level",
    "skills": "kubernetes"
  },
  {
    "job_id": 712558,
    "role_name": "Data Scientist Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "145000.0",
    "posted_date": "2023-02-13 17:13:26",
    "company_name": "ALTA IT Services",
    "skills": "sql"
  },
  {
    "job_id": 712558,
    "role_name": "Data Scientist Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "145000.0",
    "posted_date": "2023-02-13 17:13:26",
    "company_name": "ALTA IT Services",
    "skills": "python"
  },
  {
    "job_id": 712558,
    "role_name": "Data Scientist Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "145000.0",
    "posted_date": "2023-02-13 17:13:26",
    "company_name": "ALTA IT Services",
    "skills": "r"
  },
  {
    "job_id": 712558,
    "role_name": "Data Scientist Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "145000.0",
    "posted_date": "2023-02-13 17:13:26",
    "company_name": "ALTA IT Services",
    "skills": "sas"
  },
  {
    "job_id": 712558,
    "role_name": "Data Scientist Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "145000.0",
    "posted_date": "2023-02-13 17:13:26",
    "company_name": "ALTA IT Services",
    "skills": "excel"
  },
  {
    "job_id": 712558,
    "role_name": "Data Scientist Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "145000.0",
    "posted_date": "2023-02-13 17:13:26",
    "company_name": "ALTA IT Services",
    "skills": "tableau"
  },
  {
    "job_id": 712558,
    "role_name": "Data Scientist Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "145000.0",
    "posted_date": "2023-02-13 17:13:26",
    "company_name": "ALTA IT Services",
    "skills": "power bi"
  },
  {
    "job_id": 712558,
    "role_name": "Data Scientist Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "145000.0",
    "posted_date": "2023-02-13 17:13:26",
    "company_name": "ALTA IT Services",
    "skills": "sas"
  },
  {
    "job_id": 149006,
    "role_name": "People Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "140500.0",
    "posted_date": "2023-07-31 15:05:01",
    "company_name": "Insight Global",
    "skills": "sql"
  },
  {
    "job_id": 149006,
    "role_name": "People Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "140500.0",
    "posted_date": "2023-07-31 15:05:01",
    "company_name": "Insight Global",
    "skills": "python"
  },
  {
    "job_id": 149006,
    "role_name": "People Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "140500.0",
    "posted_date": "2023-07-31 15:05:01",
    "company_name": "Insight Global",
    "skills": "oracle"
  },
  {
    "job_id": 1090975,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "140500.0",
    "posted_date": "2023-03-24 07:06:43",
    "company_name": "Uber",
    "skills": "sql"
  },
  {
    "job_id": 1090975,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "140500.0",
    "posted_date": "2023-03-24 07:06:43",
    "company_name": "Uber",
    "skills": "python"
  },
  {
    "job_id": 1090975,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "140500.0",
    "posted_date": "2023-03-24 07:06:43",
    "company_name": "Uber",
    "skills": "r"
  },
  {
    "job_id": 1090975,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "140500.0",
    "posted_date": "2023-03-24 07:06:43",
    "company_name": "Uber",
    "skills": "swift"
  },
  {
    "job_id": 1090975,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "140500.0",
    "posted_date": "2023-03-24 07:06:43",
    "company_name": "Uber",
    "skills": "excel"
  },
  {
    "job_id": 1090975,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "140500.0",
    "posted_date": "2023-03-24 07:06:43",
    "company_name": "Uber",
    "skills": "tableau"
  },
  {
    "job_id": 1090975,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "140500.0",
    "posted_date": "2023-03-24 07:06:43",
    "company_name": "Uber",
    "skills": "looker"
  },
  {
    "job_id": 762220,
    "role_name": "Qlik/Power BI Data Analyst | $130K-$150K + ESOP |100% USA-Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "140000.0",
    "posted_date": "2023-01-03 04:00:05",
    "company_name": "IT Pros",
    "skills": "bigquery"
  },
  {
    "job_id": 762220,
    "role_name": "Qlik/Power BI Data Analyst | $130K-$150K + ESOP |100% USA-Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "140000.0",
    "posted_date": "2023-01-03 04:00:05",
    "company_name": "IT Pros",
    "skills": "power bi"
  },
  {
    "job_id": 762220,
    "role_name": "Qlik/Power BI Data Analyst | $130K-$150K + ESOP |100% USA-Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "140000.0",
    "posted_date": "2023-01-03 04:00:05",
    "company_name": "IT Pros",
    "skills": "qlik"
  },
  {
    "job_id": 208403,
    "role_name": "Data Manager",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "140000.0",
    "posted_date": "2023-01-26 16:01:53",
    "company_name": "Insight Global",
    "skills": "nosql"
  },
  {
    "job_id": 1049000,
    "role_name": "Sr. Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "140000.0",
    "posted_date": "2023-07-17 22:00:04",
    "company_name": "Sisense",
    "skills": "sql"
  },
  {
    "job_id": 1049000,
    "role_name": "Sr. Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "140000.0",
    "posted_date": "2023-07-17 22:00:04",
    "company_name": "Sisense",
    "skills": "python"
  },
  {
    "job_id": 1049000,
    "role_name": "Sr. Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "140000.0",
    "posted_date": "2023-07-17 22:00:04",
    "company_name": "Sisense",
    "skills": "r"
  },
  {
    "job_id": 1049000,
    "role_name": "Sr. Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "140000.0",
    "posted_date": "2023-07-17 22:00:04",
    "company_name": "Sisense",
    "skills": "snowflake"
  },
  {
    "job_id": 1300702,
    "role_name": "Data Analyst (Product Data Analyst)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "139000.0",
    "posted_date": "2023-08-04 21:57:48",
    "company_name": "Revolut",
    "skills": "sql"
  },
  {
    "job_id": 1300702,
    "role_name": "Data Analyst (Product Data Analyst)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "139000.0",
    "posted_date": "2023-08-04 21:57:48",
    "company_name": "Revolut",
    "skills": "python"
  },
  {
    "job_id": 1300702,
    "role_name": "Data Analyst (Product Data Analyst)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "139000.0",
    "posted_date": "2023-08-04 21:57:48",
    "company_name": "Revolut",
    "skills": "scala"
  },
  {
    "job_id": 1300702,
    "role_name": "Data Analyst (Product Data Analyst)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "139000.0",
    "posted_date": "2023-08-04 21:57:48",
    "company_name": "Revolut",
    "skills": "java"
  },
  {
    "job_id": 1300702,
    "role_name": "Data Analyst (Product Data Analyst)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "139000.0",
    "posted_date": "2023-08-04 21:57:48",
    "company_name": "Revolut",
    "skills": "c++"
  },
  {
    "job_id": 388392,
    "role_name": "Digital Marketing Data Analyst (Hybrid)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "138640.0",
    "posted_date": "2023-08-13 07:01:06",
    "company_name": "United Services Automobile Association",
    "skills": "sql"
  },
  {
    "job_id": 388392,
    "role_name": "Digital Marketing Data Analyst (Hybrid)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "138640.0",
    "posted_date": "2023-08-13 07:01:06",
    "company_name": "United Services Automobile Association",
    "skills": "nosql"
  },
  {
    "job_id": 388392,
    "role_name": "Digital Marketing Data Analyst (Hybrid)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "138640.0",
    "posted_date": "2023-08-13 07:01:06",
    "company_name": "United Services Automobile Association",
    "skills": "javascript"
  },
  {
    "job_id": 388392,
    "role_name": "Digital Marketing Data Analyst (Hybrid)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "138640.0",
    "posted_date": "2023-08-13 07:01:06",
    "company_name": "United Services Automobile Association",
    "skills": "snowflake"
  },
  {
    "job_id": 388392,
    "role_name": "Digital Marketing Data Analyst (Hybrid)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "138640.0",
    "posted_date": "2023-08-13 07:01:06",
    "company_name": "United Services Automobile Association",
    "skills": "hadoop"
  },
  {
    "job_id": 388392,
    "role_name": "Digital Marketing Data Analyst (Hybrid)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "138640.0",
    "posted_date": "2023-08-13 07:01:06",
    "company_name": "United Services Automobile Association",
    "skills": "phoenix"
  },
  {
    "job_id": 388392,
    "role_name": "Digital Marketing Data Analyst (Hybrid)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "138640.0",
    "posted_date": "2023-08-13 07:01:06",
    "company_name": "United Services Automobile Association",
    "skills": "tableau"
  },
  {
    "job_id": 1482852,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "138500.0",
    "posted_date": "2023-11-23 12:38:59",
    "company_name": "Overmind",
    "skills": "sql"
  },
  {
    "job_id": 1482852,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "138500.0",
    "posted_date": "2023-11-23 12:38:59",
    "company_name": "Overmind",
    "skills": "python"
  },
  {
    "job_id": 350382,
    "role_name": "Lead I - Power BI Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "138000.0",
    "posted_date": "2023-10-13 10:01:14",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 350382,
    "role_name": "Lead I - Power BI Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "138000.0",
    "posted_date": "2023-10-13 10:01:14",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "nosql"
  },
  {
    "job_id": 350382,
    "role_name": "Lead I - Power BI Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "138000.0",
    "posted_date": "2023-10-13 10:01:14",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql server"
  },
  {
    "job_id": 350382,
    "role_name": "Lead I - Power BI Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "138000.0",
    "posted_date": "2023-10-13 10:01:14",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "azure"
  },
  {
    "job_id": 350382,
    "role_name": "Lead I - Power BI Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "138000.0",
    "posted_date": "2023-10-13 10:01:14",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "power bi"
  },
  {
    "job_id": 350382,
    "role_name": "Lead I - Power BI Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "138000.0",
    "posted_date": "2023-10-13 10:01:14",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "dax"
  },
  {
    "job_id": 835092,
    "role_name": "Secret Data Analyst Remote / Telecommute Jobs",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "137500.0",
    "posted_date": "2023-10-20 23:00:12",
    "company_name": "Insight Global, Inc.",
    "skills": "sharepoint"
  },
  {
    "job_id": 740073,
    "role_name": "Data Analytics Manager",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "137000.0",
    "posted_date": "2023-07-28 09:39:55",
    "company_name": "WhiteCrow",
    "skills": "excel"
  },
  {
    "job_id": 740073,
    "role_name": "Data Analytics Manager",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "137000.0",
    "posted_date": "2023-07-28 09:39:55",
    "company_name": "WhiteCrow",
    "skills": "powerpoint"
  },
  {
    "job_id": 479965,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "135000.0",
    "posted_date": "2023-02-26 01:04:44",
    "company_name": "InvestM Technology LLC",
    "skills": "sql"
  },
  {
    "job_id": 479965,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "135000.0",
    "posted_date": "2023-02-26 01:04:44",
    "company_name": "InvestM Technology LLC",
    "skills": "excel"
  },
  {
    "job_id": 479965,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "135000.0",
    "posted_date": "2023-02-26 01:04:44",
    "company_name": "InvestM Technology LLC",
    "skills": "power bi"
  },
  {
    "job_id": 777802,
    "role_name": "Lead Data Analyst / SQL Developer",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "135000.0",
    "posted_date": "2023-10-13 00:02:19",
    "company_name": "Robert Half",
    "skills": "sql"
  },
  {
    "job_id": 777802,
    "role_name": "Lead Data Analyst / SQL Developer",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "135000.0",
    "posted_date": "2023-10-13 00:02:19",
    "company_name": "Robert Half",
    "skills": "python"
  },
  {
    "job_id": 777802,
    "role_name": "Lead Data Analyst / SQL Developer",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "135000.0",
    "posted_date": "2023-10-13 00:02:19",
    "company_name": "Robert Half",
    "skills": "go"
  },
  {
    "job_id": 777802,
    "role_name": "Lead Data Analyst / SQL Developer",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "135000.0",
    "posted_date": "2023-10-13 00:02:19",
    "company_name": "Robert Half",
    "skills": "c"
  },
  {
    "job_id": 777802,
    "role_name": "Lead Data Analyst / SQL Developer",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "135000.0",
    "posted_date": "2023-10-13 00:02:19",
    "company_name": "Robert Half",
    "skills": "sql server"
  },
  {
    "job_id": 513988,
    "role_name": "Data Analyst - Advanced Analytics",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "135000.0",
    "posted_date": "2023-08-27 10:00:07",
    "company_name": "Get It Recruit - Hospitality",
    "skills": "sql"
  },
  {
    "job_id": 513988,
    "role_name": "Data Analyst - Advanced Analytics",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "135000.0",
    "posted_date": "2023-08-27 10:00:07",
    "company_name": "Get It Recruit - Hospitality",
    "skills": "python"
  },
  {
    "job_id": 513988,
    "role_name": "Data Analyst - Advanced Analytics",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "135000.0",
    "posted_date": "2023-08-27 10:00:07",
    "company_name": "Get It Recruit - Hospitality",
    "skills": "r"
  },
  {
    "job_id": 513988,
    "role_name": "Data Analyst - Advanced Analytics",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "135000.0",
    "posted_date": "2023-08-27 10:00:07",
    "company_name": "Get It Recruit - Hospitality",
    "skills": "sas"
  },
  {
    "job_id": 513988,
    "role_name": "Data Analyst - Advanced Analytics",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "135000.0",
    "posted_date": "2023-08-27 10:00:07",
    "company_name": "Get It Recruit - Hospitality",
    "skills": "sas"
  },
  {
    "job_id": 1326467,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "135000.0",
    "posted_date": "2023-06-26 17:00:18",
    "company_name": "EPIC Brokers",
    "skills": "excel"
  },
  {
    "job_id": 262837,
    "role_name": "Quantitative Scientist (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "132500.0",
    "posted_date": "2023-01-28 08:04:56",
    "company_name": "Osmind",
    "skills": "sql"
  },
  {
    "job_id": 262837,
    "role_name": "Quantitative Scientist (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "132500.0",
    "posted_date": "2023-01-28 08:04:56",
    "company_name": "Osmind",
    "skills": "python"
  },
  {
    "job_id": 262837,
    "role_name": "Quantitative Scientist (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "132500.0",
    "posted_date": "2023-01-28 08:04:56",
    "company_name": "Osmind",
    "skills": "r"
  },
  {
    "job_id": 311931,
    "role_name": "Data Analyst III",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "132500.0",
    "posted_date": "2023-09-16 13:02:26",
    "company_name": "SoftDev Incorporated",
    "skills": "sql"
  },
  {
    "job_id": 311931,
    "role_name": "Data Analyst III",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "132500.0",
    "posted_date": "2023-09-16 13:02:26",
    "company_name": "SoftDev Incorporated",
    "skills": "python"
  },
  {
    "job_id": 311931,
    "role_name": "Data Analyst III",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "132500.0",
    "posted_date": "2023-09-16 13:02:26",
    "company_name": "SoftDev Incorporated",
    "skills": "r"
  },
  {
    "job_id": 311931,
    "role_name": "Data Analyst III",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "132500.0",
    "posted_date": "2023-09-16 13:02:26",
    "company_name": "SoftDev Incorporated",
    "skills": "sheets"
  },
  {
    "job_id": 990420,
    "role_name": "Data Insights Analyst III",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "132500.0",
    "posted_date": "2023-12-12 08:17:27",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 990420,
    "role_name": "Data Insights Analyst III",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "132500.0",
    "posted_date": "2023-12-12 08:17:27",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "python"
  },
  {
    "job_id": 990420,
    "role_name": "Data Insights Analyst III",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "132500.0",
    "posted_date": "2023-12-12 08:17:27",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "r"
  },
  {
    "job_id": 990420,
    "role_name": "Data Insights Analyst III",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "132500.0",
    "posted_date": "2023-12-12 08:17:27",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "tableau"
  },
  {
    "job_id": 1209798,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "130000.0",
    "posted_date": "2023-05-08 19:02:19",
    "company_name": "Doximity",
    "skills": "sql"
  },
  {
    "job_id": 1209798,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "130000.0",
    "posted_date": "2023-05-08 19:02:19",
    "company_name": "Doximity",
    "skills": "python"
  },
  {
    "job_id": 1209798,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "130000.0",
    "posted_date": "2023-05-08 19:02:19",
    "company_name": "Doximity",
    "skills": "spark"
  },
  {
    "job_id": 1209798,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "130000.0",
    "posted_date": "2023-05-08 19:02:19",
    "company_name": "Doximity",
    "skills": "pandas"
  },
  {
    "job_id": 1209798,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "130000.0",
    "posted_date": "2023-05-08 19:02:19",
    "company_name": "Doximity",
    "skills": "numpy"
  },
  {
    "job_id": 1209798,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "130000.0",
    "posted_date": "2023-05-08 19:02:19",
    "company_name": "Doximity",
    "skills": "unix"
  },
  {
    "job_id": 1209798,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "130000.0",
    "posted_date": "2023-05-08 19:02:19",
    "company_name": "Doximity",
    "skills": "git"
  },
  {
    "job_id": 1209798,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "130000.0",
    "posted_date": "2023-05-08 19:02:19",
    "company_name": "Doximity",
    "skills": "github"
  },
  {
    "job_id": 92703,
    "role_name": "Sr. Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "130000.0",
    "posted_date": "2023-09-19 13:01:02",
    "company_name": "Launch Consulting Group",
    "skills": "sql"
  },
  {
    "job_id": 92703,
    "role_name": "Sr. Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "130000.0",
    "posted_date": "2023-09-19 13:01:02",
    "company_name": "Launch Consulting Group",
    "skills": "azure"
  },
  {
    "job_id": 92703,
    "role_name": "Sr. Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "130000.0",
    "posted_date": "2023-09-19 13:01:02",
    "company_name": "Launch Consulting Group",
    "skills": "aws"
  },
  {
    "job_id": 92703,
    "role_name": "Sr. Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "130000.0",
    "posted_date": "2023-09-19 13:01:02",
    "company_name": "Launch Consulting Group",
    "skills": "snowflake"
  },
  {
    "job_id": 92703,
    "role_name": "Sr. Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "130000.0",
    "posted_date": "2023-09-19 13:01:02",
    "company_name": "Launch Consulting Group",
    "skills": "excel"
  },
  {
    "job_id": 92703,
    "role_name": "Sr. Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "130000.0",
    "posted_date": "2023-09-19 13:01:02",
    "company_name": "Launch Consulting Group",
    "skills": "tableau"
  },
  {
    "job_id": 92703,
    "role_name": "Sr. Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "130000.0",
    "posted_date": "2023-09-19 13:01:02",
    "company_name": "Launch Consulting Group",
    "skills": "power bi"
  },
  {
    "job_id": 92703,
    "role_name": "Sr. Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "130000.0",
    "posted_date": "2023-09-19 13:01:02",
    "company_name": "Launch Consulting Group",
    "skills": "dax"
  },
  {
    "job_id": 92703,
    "role_name": "Sr. Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "130000.0",
    "posted_date": "2023-09-19 13:01:02",
    "company_name": "Launch Consulting Group",
    "skills": "visio"
  },
  {
    "job_id": 92703,
    "role_name": "Sr. Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "130000.0",
    "posted_date": "2023-09-19 13:01:02",
    "company_name": "Launch Consulting Group",
    "skills": "flow"
  },
  {
    "job_id": 92703,
    "role_name": "Sr. Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "130000.0",
    "posted_date": "2023-09-19 13:01:02",
    "company_name": "Launch Consulting Group",
    "skills": "jira"
  },
  {
    "job_id": 21451,
    "role_name": "Data Analyst must have telecom domain experince",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "130000.0",
    "posted_date": "2023-04-28 13:56:12",
    "company_name": "ApTask",
    "skills": "sql"
  },
  {
    "job_id": 21451,
    "role_name": "Data Analyst must have telecom domain experince",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "130000.0",
    "posted_date": "2023-04-28 13:56:12",
    "company_name": "ApTask",
    "skills": "python"
  },
  {
    "job_id": 21451,
    "role_name": "Data Analyst must have telecom domain experince",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "130000.0",
    "posted_date": "2023-04-28 13:56:12",
    "company_name": "ApTask",
    "skills": "sheets"
  },
  {
    "job_id": 21451,
    "role_name": "Data Analyst must have telecom domain experince",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "130000.0",
    "posted_date": "2023-04-28 13:56:12",
    "company_name": "ApTask",
    "skills": "flow"
  },
  {
    "job_id": 1531276,
    "role_name": "System Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "130000.0",
    "posted_date": "2023-04-11 20:00:42",
    "company_name": "Alpha Silicon",
    "skills": "sql"
  },
  {
    "job_id": 1531276,
    "role_name": "System Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "130000.0",
    "posted_date": "2023-04-11 20:00:42",
    "company_name": "Alpha Silicon",
    "skills": "python"
  },
  {
    "job_id": 1531276,
    "role_name": "System Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "130000.0",
    "posted_date": "2023-04-11 20:00:42",
    "company_name": "Alpha Silicon",
    "skills": "sheets"
  },
  {
    "job_id": 1531276,
    "role_name": "System Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "130000.0",
    "posted_date": "2023-04-11 20:00:42",
    "company_name": "Alpha Silicon",
    "skills": "flow"
  },
  {
    "job_id": 447569,
    "role_name": "Lead Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "130000.0",
    "posted_date": "2023-05-03 23:00:16",
    "company_name": "Kforce Technology Staffing",
    "skills": "sql"
  },
  {
    "job_id": 447569,
    "role_name": "Lead Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "130000.0",
    "posted_date": "2023-05-03 23:00:16",
    "company_name": "Kforce Technology Staffing",
    "skills": "python"
  },
  {
    "job_id": 447569,
    "role_name": "Lead Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "130000.0",
    "posted_date": "2023-05-03 23:00:16",
    "company_name": "Kforce Technology Staffing",
    "skills": "r"
  },
  {
    "job_id": 447569,
    "role_name": "Lead Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "130000.0",
    "posted_date": "2023-05-03 23:00:16",
    "company_name": "Kforce Technology Staffing",
    "skills": "databricks"
  },
  {
    "job_id": 447569,
    "role_name": "Lead Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "130000.0",
    "posted_date": "2023-05-03 23:00:16",
    "company_name": "Kforce Technology Staffing",
    "skills": "aws"
  },
  {
    "job_id": 447569,
    "role_name": "Lead Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "130000.0",
    "posted_date": "2023-05-03 23:00:16",
    "company_name": "Kforce Technology Staffing",
    "skills": "redshift"
  },
  {
    "job_id": 447569,
    "role_name": "Lead Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "130000.0",
    "posted_date": "2023-05-03 23:00:16",
    "company_name": "Kforce Technology Staffing",
    "skills": "snowflake"
  },
  {
    "job_id": 447569,
    "role_name": "Lead Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "130000.0",
    "posted_date": "2023-05-03 23:00:16",
    "company_name": "Kforce Technology Staffing",
    "skills": "tableau"
  },
  {
    "job_id": 1686779,
    "role_name": "Data Insights Manager",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "130000.0",
    "posted_date": "2023-12-09 09:00:33",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 1686779,
    "role_name": "Data Insights Manager",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "130000.0",
    "posted_date": "2023-12-09 09:00:33",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "python"
  },
  {
    "job_id": 1686779,
    "role_name": "Data Insights Manager",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "130000.0",
    "posted_date": "2023-12-09 09:00:33",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "r"
  },
  {
    "job_id": 1686779,
    "role_name": "Data Insights Manager",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "130000.0",
    "posted_date": "2023-12-09 09:00:33",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql server"
  },
  {
    "job_id": 1686779,
    "role_name": "Data Insights Manager",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "130000.0",
    "posted_date": "2023-12-09 09:00:33",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "excel"
  },
  {
    "job_id": 1686779,
    "role_name": "Data Insights Manager",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "130000.0",
    "posted_date": "2023-12-09 09:00:33",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "tableau"
  },
  {
    "job_id": 1686779,
    "role_name": "Data Insights Manager",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "130000.0",
    "posted_date": "2023-12-09 09:00:33",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "power bi"
  },
  {
    "job_id": 1566076,
    "role_name": "Manager, Data Analytics (Bioscience) - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "129000.0",
    "posted_date": "2023-09-19 14:00:05",
    "company_name": "Lonza",
    "skills": "python"
  },
  {
    "job_id": 1566076,
    "role_name": "Manager, Data Analytics (Bioscience) - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "129000.0",
    "posted_date": "2023-09-19 14:00:05",
    "company_name": "Lonza",
    "skills": "power bi"
  },
  {
    "job_id": 1148444,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "127000.0",
    "posted_date": "2023-06-22 21:00:56",
    "company_name": "Acorns",
    "skills": "outlook"
  },
  {
    "job_id": 1791785,
    "role_name": "Marketing Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "127000.0",
    "posted_date": "2023-03-09 07:01:13",
    "company_name": "Cash App",
    "skills": "sql"
  },
  {
    "job_id": 1791785,
    "role_name": "Marketing Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "127000.0",
    "posted_date": "2023-03-09 07:01:13",
    "company_name": "Cash App",
    "skills": "go"
  },
  {
    "job_id": 1791785,
    "role_name": "Marketing Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "127000.0",
    "posted_date": "2023-03-09 07:01:13",
    "company_name": "Cash App",
    "skills": "c"
  },
  {
    "job_id": 1791785,
    "role_name": "Marketing Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "127000.0",
    "posted_date": "2023-03-09 07:01:13",
    "company_name": "Cash App",
    "skills": "twilio"
  },
  {
    "job_id": 592669,
    "role_name": "Behavioral Health Data Analyst- REMOTE",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "126452.0",
    "posted_date": "2023-07-25 17:41:14",
    "company_name": "ICF",
    "skills": "sql"
  },
  {
    "job_id": 592669,
    "role_name": "Behavioral Health Data Analyst- REMOTE",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "126452.0",
    "posted_date": "2023-07-25 17:41:14",
    "company_name": "ICF",
    "skills": "python"
  },
  {
    "job_id": 592669,
    "role_name": "Behavioral Health Data Analyst- REMOTE",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "126452.0",
    "posted_date": "2023-07-25 17:41:14",
    "company_name": "ICF",
    "skills": "r"
  },
  {
    "job_id": 592669,
    "role_name": "Behavioral Health Data Analyst- REMOTE",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "126452.0",
    "posted_date": "2023-07-25 17:41:14",
    "company_name": "ICF",
    "skills": "sas"
  },
  {
    "job_id": 592669,
    "role_name": "Behavioral Health Data Analyst- REMOTE",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "126452.0",
    "posted_date": "2023-07-25 17:41:14",
    "company_name": "ICF",
    "skills": "tableau"
  },
  {
    "job_id": 592669,
    "role_name": "Behavioral Health Data Analyst- REMOTE",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "126452.0",
    "posted_date": "2023-07-25 17:41:14",
    "company_name": "ICF",
    "skills": "sas"
  },
  {
    "job_id": 592669,
    "role_name": "Behavioral Health Data Analyst- REMOTE",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "126452.0",
    "posted_date": "2023-07-25 17:41:14",
    "company_name": "ICF",
    "skills": "spss"
  },
  {
    "job_id": 116211,
    "role_name": "Sr Data Analyst - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "126000.0",
    "posted_date": "2023-08-31 20:00:20",
    "company_name": "UnitedHealthcare",
    "skills": "sql"
  },
  {
    "job_id": 116211,
    "role_name": "Sr Data Analyst - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "126000.0",
    "posted_date": "2023-08-31 20:00:20",
    "company_name": "UnitedHealthcare",
    "skills": "sql server"
  },
  {
    "job_id": 116211,
    "role_name": "Sr Data Analyst - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "126000.0",
    "posted_date": "2023-08-31 20:00:20",
    "company_name": "UnitedHealthcare",
    "skills": "ssis"
  },
  {
    "job_id": 116211,
    "role_name": "Sr Data Analyst - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "126000.0",
    "posted_date": "2023-08-31 20:00:20",
    "company_name": "UnitedHealthcare",
    "skills": "ssrs"
  },
  {
    "job_id": 502626,
    "role_name": "Sr Data Analyst, Consultant - Client Facing - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "126000.0",
    "posted_date": "2023-02-25 14:00:24",
    "company_name": "UnitedHealth Group",
    "skills": "sql"
  },
  {
    "job_id": 502626,
    "role_name": "Sr Data Analyst, Consultant - Client Facing - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "126000.0",
    "posted_date": "2023-02-25 14:00:24",
    "company_name": "UnitedHealth Group",
    "skills": "python"
  },
  {
    "job_id": 502626,
    "role_name": "Sr Data Analyst, Consultant - Client Facing - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "126000.0",
    "posted_date": "2023-02-25 14:00:24",
    "company_name": "UnitedHealth Group",
    "skills": "r"
  },
  {
    "job_id": 502626,
    "role_name": "Sr Data Analyst, Consultant - Client Facing - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "126000.0",
    "posted_date": "2023-02-25 14:00:24",
    "company_name": "UnitedHealth Group",
    "skills": "sas"
  },
  {
    "job_id": 502626,
    "role_name": "Sr Data Analyst, Consultant - Client Facing - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "126000.0",
    "posted_date": "2023-02-25 14:00:24",
    "company_name": "UnitedHealth Group",
    "skills": "aws"
  },
  {
    "job_id": 502626,
    "role_name": "Sr Data Analyst, Consultant - Client Facing - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "126000.0",
    "posted_date": "2023-02-25 14:00:24",
    "company_name": "UnitedHealth Group",
    "skills": "sas"
  },
  {
    "job_id": 1735665,
    "role_name": "Mid-Level Decision Science Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "125930.0",
    "posted_date": "2023-10-01 08:01:11",
    "company_name": "USAA",
    "skills": "sql"
  },
  {
    "job_id": 1735665,
    "role_name": "Mid-Level Decision Science Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "125930.0",
    "posted_date": "2023-10-01 08:01:11",
    "company_name": "USAA",
    "skills": "sas"
  },
  {
    "job_id": 1735665,
    "role_name": "Mid-Level Decision Science Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "125930.0",
    "posted_date": "2023-10-01 08:01:11",
    "company_name": "USAA",
    "skills": "phoenix"
  },
  {
    "job_id": 1735665,
    "role_name": "Mid-Level Decision Science Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "125930.0",
    "posted_date": "2023-10-01 08:01:11",
    "company_name": "USAA",
    "skills": "sas"
  },
  {
    "job_id": 748965,
    "role_name": "Strategy and Data Analyst, Sustainability",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "125500.0",
    "posted_date": "2023-12-14 08:00:06",
    "company_name": "Uber",
    "skills": "sql"
  },
  {
    "job_id": 748965,
    "role_name": "Strategy and Data Analyst, Sustainability",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "125500.0",
    "posted_date": "2023-12-14 08:00:06",
    "company_name": "Uber",
    "skills": "python"
  },
  {
    "job_id": 748965,
    "role_name": "Strategy and Data Analyst, Sustainability",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "125500.0",
    "posted_date": "2023-12-14 08:00:06",
    "company_name": "Uber",
    "skills": "r"
  },
  {
    "job_id": 748965,
    "role_name": "Strategy and Data Analyst, Sustainability",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "125500.0",
    "posted_date": "2023-12-14 08:00:06",
    "company_name": "Uber",
    "skills": "go"
  },
  {
    "job_id": 1229773,
    "role_name": "Manager, Data Analytics & Reporting - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "125000.0",
    "posted_date": "2023-03-14 04:02:08",
    "company_name": "Infinity Consulting Solutions, Inc.",
    "skills": "sql"
  },
  {
    "job_id": 1229773,
    "role_name": "Manager, Data Analytics & Reporting - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "125000.0",
    "posted_date": "2023-03-14 04:02:08",
    "company_name": "Infinity Consulting Solutions, Inc.",
    "skills": "go"
  },
  {
    "job_id": 1229773,
    "role_name": "Manager, Data Analytics & Reporting - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "125000.0",
    "posted_date": "2023-03-14 04:02:08",
    "company_name": "Infinity Consulting Solutions, Inc.",
    "skills": "excel"
  },
  {
    "job_id": 1229773,
    "role_name": "Manager, Data Analytics & Reporting - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "125000.0",
    "posted_date": "2023-03-14 04:02:08",
    "company_name": "Infinity Consulting Solutions, Inc.",
    "skills": "notion"
  },
  {
    "job_id": 595967,
    "role_name": "Data Science Analyst 2 (Pop Health)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "125000.0",
    "posted_date": "2023-01-11 21:06:26",
    "company_name": "Starbridge Partners",
    "skills": "sql"
  },
  {
    "job_id": 595967,
    "role_name": "Data Science Analyst 2 (Pop Health)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "125000.0",
    "posted_date": "2023-01-11 21:06:26",
    "company_name": "Starbridge Partners",
    "skills": "python"
  },
  {
    "job_id": 595967,
    "role_name": "Data Science Analyst 2 (Pop Health)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "125000.0",
    "posted_date": "2023-01-11 21:06:26",
    "company_name": "Starbridge Partners",
    "skills": "r"
  },
  {
    "job_id": 595967,
    "role_name": "Data Science Analyst 2 (Pop Health)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "125000.0",
    "posted_date": "2023-01-11 21:06:26",
    "company_name": "Starbridge Partners",
    "skills": "sas"
  },
  {
    "job_id": 595967,
    "role_name": "Data Science Analyst 2 (Pop Health)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "125000.0",
    "posted_date": "2023-01-11 21:06:26",
    "company_name": "Starbridge Partners",
    "skills": "sas"
  },
  {
    "job_id": 1216840,
    "role_name": "Data Analyst, Operations (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "125000.0",
    "posted_date": "2023-02-01 07:01:02",
    "company_name": "hims & hers",
    "skills": "sql"
  },
  {
    "job_id": 1216840,
    "role_name": "Data Analyst, Operations (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "125000.0",
    "posted_date": "2023-02-01 07:01:02",
    "company_name": "hims & hers",
    "skills": "python"
  },
  {
    "job_id": 1216840,
    "role_name": "Data Analyst, Operations (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "125000.0",
    "posted_date": "2023-02-01 07:01:02",
    "company_name": "hims & hers",
    "skills": "r"
  },
  {
    "job_id": 1216840,
    "role_name": "Data Analyst, Operations (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "125000.0",
    "posted_date": "2023-02-01 07:01:02",
    "company_name": "hims & hers",
    "skills": "bash"
  },
  {
    "job_id": 1216840,
    "role_name": "Data Analyst, Operations (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "125000.0",
    "posted_date": "2023-02-01 07:01:02",
    "company_name": "hims & hers",
    "skills": "postgresql"
  },
  {
    "job_id": 1216840,
    "role_name": "Data Analyst, Operations (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "125000.0",
    "posted_date": "2023-02-01 07:01:02",
    "company_name": "hims & hers",
    "skills": "bigquery"
  },
  {
    "job_id": 1216840,
    "role_name": "Data Analyst, Operations (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "125000.0",
    "posted_date": "2023-02-01 07:01:02",
    "company_name": "hims & hers",
    "skills": "airflow"
  },
  {
    "job_id": 1216840,
    "role_name": "Data Analyst, Operations (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "125000.0",
    "posted_date": "2023-02-01 07:01:02",
    "company_name": "hims & hers",
    "skills": "looker"
  },
  {
    "job_id": 300502,
    "role_name": "Healthcare Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "125000.0",
    "posted_date": "2023-08-18 17:00:58",
    "company_name": "Get It Recruit - Real Estate",
    "skills": "sql"
  },
  {
    "job_id": 300502,
    "role_name": "Healthcare Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "125000.0",
    "posted_date": "2023-08-18 17:00:58",
    "company_name": "Get It Recruit - Real Estate",
    "skills": "python"
  },
  {
    "job_id": 300502,
    "role_name": "Healthcare Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "125000.0",
    "posted_date": "2023-08-18 17:00:58",
    "company_name": "Get It Recruit - Real Estate",
    "skills": "shell"
  },
  {
    "job_id": 300502,
    "role_name": "Healthcare Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "125000.0",
    "posted_date": "2023-08-18 17:00:58",
    "company_name": "Get It Recruit - Real Estate",
    "skills": "bigquery"
  },
  {
    "job_id": 300502,
    "role_name": "Healthcare Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "125000.0",
    "posted_date": "2023-08-18 17:00:58",
    "company_name": "Get It Recruit - Real Estate",
    "skills": "redshift"
  },
  {
    "job_id": 300502,
    "role_name": "Healthcare Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "125000.0",
    "posted_date": "2023-08-18 17:00:58",
    "company_name": "Get It Recruit - Real Estate",
    "skills": "spark"
  },
  {
    "job_id": 300502,
    "role_name": "Healthcare Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "125000.0",
    "posted_date": "2023-08-18 17:00:58",
    "company_name": "Get It Recruit - Real Estate",
    "skills": "airflow"
  },
  {
    "job_id": 300502,
    "role_name": "Healthcare Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "125000.0",
    "posted_date": "2023-08-18 17:00:58",
    "company_name": "Get It Recruit - Real Estate",
    "skills": "jupyter"
  },
  {
    "job_id": 285447,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "125000.0",
    "posted_date": "2023-05-26 14:59:59",
    "company_name": "Robert Half",
    "skills": "flow"
  },
  {
    "job_id": 900945,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "125000.0",
    "posted_date": "2023-12-27 13:01:03",
    "company_name": "The Walt Disney Company",
    "skills": "sql"
  },
  {
    "job_id": 900945,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "125000.0",
    "posted_date": "2023-12-27 13:01:03",
    "company_name": "The Walt Disney Company",
    "skills": "python"
  },
  {
    "job_id": 900945,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "125000.0",
    "posted_date": "2023-12-27 13:01:03",
    "company_name": "The Walt Disney Company",
    "skills": "r"
  },
  {
    "job_id": 900945,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "125000.0",
    "posted_date": "2023-12-27 13:01:03",
    "company_name": "The Walt Disney Company",
    "skills": "sas"
  },
  {
    "job_id": 900945,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "125000.0",
    "posted_date": "2023-12-27 13:01:03",
    "company_name": "The Walt Disney Company",
    "skills": "databricks"
  },
  {
    "job_id": 900945,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "125000.0",
    "posted_date": "2023-12-27 13:01:03",
    "company_name": "The Walt Disney Company",
    "skills": "snowflake"
  },
  {
    "job_id": 900945,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "125000.0",
    "posted_date": "2023-12-27 13:01:03",
    "company_name": "The Walt Disney Company",
    "skills": "sas"
  },
  {
    "job_id": 900945,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "125000.0",
    "posted_date": "2023-12-27 13:01:03",
    "company_name": "The Walt Disney Company",
    "skills": "spss"
  },
  {
    "job_id": 400967,
    "role_name": "Healthcare Data Analyst (Manager)- $120,000-130,000/yr | Remote in PST",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "125000.0",
    "posted_date": "2023-08-21 22:01:23",
    "company_name": "PWR Staffing & Recruiting",
    "skills": "sql"
  },
  {
    "job_id": 1551308,
    "role_name": "Investment Data and Analytics Manager",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "125000.0",
    "posted_date": "2023-12-12 08:17:55",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 1551308,
    "role_name": "Investment Data and Analytics Manager",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "125000.0",
    "posted_date": "2023-12-12 08:17:55",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "python"
  },
  {
    "job_id": 1551308,
    "role_name": "Investment Data and Analytics Manager",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "125000.0",
    "posted_date": "2023-12-12 08:17:55",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "r"
  },
  {
    "job_id": 1551308,
    "role_name": "Investment Data and Analytics Manager",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "125000.0",
    "posted_date": "2023-12-12 08:17:55",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "vba"
  },
  {
    "job_id": 1551308,
    "role_name": "Investment Data and Analytics Manager",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "125000.0",
    "posted_date": "2023-12-12 08:17:55",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "excel"
  },
  {
    "job_id": 1551308,
    "role_name": "Investment Data and Analytics Manager",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "125000.0",
    "posted_date": "2023-12-12 08:17:55",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "tableau"
  },
  {
    "job_id": 1551308,
    "role_name": "Investment Data and Analytics Manager",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "125000.0",
    "posted_date": "2023-12-12 08:17:55",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "alteryx"
  },
  {
    "job_id": 1551308,
    "role_name": "Investment Data and Analytics Manager",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "125000.0",
    "posted_date": "2023-12-12 08:17:55",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "flow"
  },
  {
    "job_id": 1682817,
    "role_name": "Data Analyst: regional physical security",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "124500.0",
    "posted_date": "2023-05-27 01:00:43",
    "company_name": "Blackstone Consulting, Inc.",
    "skills": "excel"
  },
  {
    "job_id": 1682817,
    "role_name": "Data Analyst: regional physical security",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "124500.0",
    "posted_date": "2023-05-27 01:00:43",
    "company_name": "Blackstone Consulting, Inc.",
    "skills": "power bi"
  },
  {
    "job_id": 1682817,
    "role_name": "Data Analyst: regional physical security",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "124500.0",
    "posted_date": "2023-05-27 01:00:43",
    "company_name": "Blackstone Consulting, Inc.",
    "skills": "word"
  },
  {
    "job_id": 1682817,
    "role_name": "Data Analyst: regional physical security",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "124500.0",
    "posted_date": "2023-05-27 01:00:43",
    "company_name": "Blackstone Consulting, Inc.",
    "skills": "sharepoint"
  },
  {
    "job_id": 1682817,
    "role_name": "Data Analyst: regional physical security",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "124500.0",
    "posted_date": "2023-05-27 01:00:43",
    "company_name": "Blackstone Consulting, Inc.",
    "skills": "powerpoint"
  },
  {
    "job_id": 1682817,
    "role_name": "Data Analyst: regional physical security",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "124500.0",
    "posted_date": "2023-05-27 01:00:43",
    "company_name": "Blackstone Consulting, Inc.",
    "skills": "microsoft teams"
  },
  {
    "job_id": 821092,
    "role_name": "Data Analyst, Support Operations",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "124000.0",
    "posted_date": "2023-02-17 19:02:22",
    "company_name": "Cloudflare",
    "skills": "sql"
  },
  {
    "job_id": 821092,
    "role_name": "Data Analyst, Support Operations",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "124000.0",
    "posted_date": "2023-02-17 19:02:22",
    "company_name": "Cloudflare",
    "skills": "python"
  },
  {
    "job_id": 821092,
    "role_name": "Data Analyst, Support Operations",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "124000.0",
    "posted_date": "2023-02-17 19:02:22",
    "company_name": "Cloudflare",
    "skills": "r"
  },
  {
    "job_id": 821092,
    "role_name": "Data Analyst, Support Operations",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "124000.0",
    "posted_date": "2023-02-17 19:02:22",
    "company_name": "Cloudflare",
    "skills": "tableau"
  },
  {
    "job_id": 821092,
    "role_name": "Data Analyst, Support Operations",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "124000.0",
    "posted_date": "2023-02-17 19:02:22",
    "company_name": "Cloudflare",
    "skills": "looker"
  },
  {
    "job_id": 631753,
    "role_name": "Data Analytics Manager",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "123000.0",
    "posted_date": "2023-07-30 11:00:50",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 631753,
    "role_name": "Data Analytics Manager",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "123000.0",
    "posted_date": "2023-07-30 11:00:50",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "tableau"
  },
  {
    "job_id": 631753,
    "role_name": "Data Analytics Manager",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "123000.0",
    "posted_date": "2023-07-30 11:00:50",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "power bi"
  },
  {
    "job_id": 631753,
    "role_name": "Data Analytics Manager",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "123000.0",
    "posted_date": "2023-07-30 11:00:50",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "looker"
  },
  {
    "job_id": 596565,
    "role_name": "Lead Analyst - Data Analytics - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "122769.0",
    "posted_date": "2023-08-31 20:30:00",
    "company_name": "ICF",
    "skills": "sql"
  },
  {
    "job_id": 596565,
    "role_name": "Lead Analyst - Data Analytics - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "122769.0",
    "posted_date": "2023-08-31 20:30:00",
    "company_name": "ICF",
    "skills": "python"
  },
  {
    "job_id": 596565,
    "role_name": "Lead Analyst - Data Analytics - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "122769.0",
    "posted_date": "2023-08-31 20:30:00",
    "company_name": "ICF",
    "skills": "tableau"
  },
  {
    "job_id": 596565,
    "role_name": "Lead Analyst - Data Analytics - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "122769.0",
    "posted_date": "2023-08-31 20:30:00",
    "company_name": "ICF",
    "skills": "power bi"
  },
  {
    "job_id": 238020,
    "role_name": "Business Data Analyst with SQL (Strong)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "122500.0",
    "posted_date": "2023-06-19 17:01:37",
    "company_name": "Innova Solutions",
    "skills": "sql"
  },
  {
    "job_id": 238020,
    "role_name": "Business Data Analyst with SQL (Strong)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "122500.0",
    "posted_date": "2023-06-19 17:01:37",
    "company_name": "Innova Solutions",
    "skills": "aws"
  },
  {
    "job_id": 238020,
    "role_name": "Business Data Analyst with SQL (Strong)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "122500.0",
    "posted_date": "2023-06-19 17:01:37",
    "company_name": "Innova Solutions",
    "skills": "jira"
  },
  {
    "job_id": 238020,
    "role_name": "Business Data Analyst with SQL (Strong)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "122500.0",
    "posted_date": "2023-06-19 17:01:37",
    "company_name": "Innova Solutions",
    "skills": "confluence"
  },
  {
    "job_id": 1015777,
    "role_name": "Decision Science Analyst - Consumer Lending",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "122500.0",
    "posted_date": "2023-01-20 19:22:47",
    "company_name": "Analytic Recruiting Inc.",
    "skills": "sql"
  },
  {
    "job_id": 1015777,
    "role_name": "Decision Science Analyst - Consumer Lending",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "122500.0",
    "posted_date": "2023-01-20 19:22:47",
    "company_name": "Analytic Recruiting Inc.",
    "skills": "python"
  },
  {
    "job_id": 1015777,
    "role_name": "Decision Science Analyst - Consumer Lending",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "122500.0",
    "posted_date": "2023-01-20 19:22:47",
    "company_name": "Analytic Recruiting Inc.",
    "skills": "sas"
  },
  {
    "job_id": 1015777,
    "role_name": "Decision Science Analyst - Consumer Lending",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "122500.0",
    "posted_date": "2023-01-20 19:22:47",
    "company_name": "Analytic Recruiting Inc.",
    "skills": "snowflake"
  },
  {
    "job_id": 1015777,
    "role_name": "Decision Science Analyst - Consumer Lending",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "122500.0",
    "posted_date": "2023-01-20 19:22:47",
    "company_name": "Analytic Recruiting Inc.",
    "skills": "tableau"
  },
  {
    "job_id": 1015777,
    "role_name": "Decision Science Analyst - Consumer Lending",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "122500.0",
    "posted_date": "2023-01-20 19:22:47",
    "company_name": "Analytic Recruiting Inc.",
    "skills": "sas"
  },
  {
    "job_id": 298860,
    "role_name": "Sales Ops Data Analyst (Austin, TX or Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "122000.0",
    "posted_date": "2023-08-01 23:01:46",
    "company_name": "Cloudflare",
    "skills": "sql"
  },
  {
    "job_id": 298860,
    "role_name": "Sales Ops Data Analyst (Austin, TX or Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "122000.0",
    "posted_date": "2023-08-01 23:01:46",
    "company_name": "Cloudflare",
    "skills": "bigquery"
  },
  {
    "job_id": 298860,
    "role_name": "Sales Ops Data Analyst (Austin, TX or Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "122000.0",
    "posted_date": "2023-08-01 23:01:46",
    "company_name": "Cloudflare",
    "skills": "tableau"
  },
  {
    "job_id": 298860,
    "role_name": "Sales Ops Data Analyst (Austin, TX or Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "122000.0",
    "posted_date": "2023-08-01 23:01:46",
    "company_name": "Cloudflare",
    "skills": "sheets"
  },
  {
    "job_id": 426033,
    "role_name": "Sales Ops Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "122000.0",
    "posted_date": "2023-08-01 23:00:59",
    "company_name": "CloudFlare",
    "skills": "sql"
  },
  {
    "job_id": 426033,
    "role_name": "Sales Ops Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "122000.0",
    "posted_date": "2023-08-01 23:00:59",
    "company_name": "CloudFlare",
    "skills": "bigquery"
  },
  {
    "job_id": 426033,
    "role_name": "Sales Ops Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "122000.0",
    "posted_date": "2023-08-01 23:00:59",
    "company_name": "CloudFlare",
    "skills": "tableau"
  },
  {
    "job_id": 426033,
    "role_name": "Sales Ops Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "122000.0",
    "posted_date": "2023-08-01 23:00:59",
    "company_name": "CloudFlare",
    "skills": "sheets"
  },
  {
    "job_id": 236172,
    "role_name": "Data Analytics Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "120000.0",
    "posted_date": "2023-11-04 09:00:10",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "excel"
  },
  {
    "job_id": 236172,
    "role_name": "Data Analytics Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "120000.0",
    "posted_date": "2023-11-04 09:00:10",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "tableau"
  },
  {
    "job_id": 236172,
    "role_name": "Data Analytics Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "120000.0",
    "posted_date": "2023-11-04 09:00:10",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "power bi"
  },
  {
    "job_id": 236172,
    "role_name": "Data Analytics Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "120000.0",
    "posted_date": "2023-11-04 09:00:10",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sharepoint"
  },
  {
    "job_id": 236172,
    "role_name": "Data Analytics Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "120000.0",
    "posted_date": "2023-11-04 09:00:10",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "powerpoint"
  },
  {
    "job_id": 236172,
    "role_name": "Data Analytics Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "120000.0",
    "posted_date": "2023-11-04 09:00:10",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "outlook"
  },
  {
    "job_id": 236172,
    "role_name": "Data Analytics Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "120000.0",
    "posted_date": "2023-11-04 09:00:10",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "visio"
  },
  {
    "job_id": 1191992,
    "role_name": "Business Data Analyst",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "120000.0",
    "posted_date": "2023-04-04 15:56:17",
    "company_name": "Robert Half",
    "skills": "sql"
  },
  {
    "job_id": 1191992,
    "role_name": "Business Data Analyst",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "120000.0",
    "posted_date": "2023-04-04 15:56:17",
    "company_name": "Robert Half",
    "skills": "tableau"
  },
  {
    "job_id": 1191992,
    "role_name": "Business Data Analyst",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "120000.0",
    "posted_date": "2023-04-04 15:56:17",
    "company_name": "Robert Half",
    "skills": "power bi"
  },
  {
    "job_id": 1611348,
    "role_name": "Lifeforce: Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "120000.0",
    "posted_date": "2023-04-17 22:59:57",
    "company_name": "M13",
    "skills": "sql"
  },
  {
    "job_id": 1611348,
    "role_name": "Lifeforce: Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "120000.0",
    "posted_date": "2023-04-17 22:59:57",
    "company_name": "M13",
    "skills": "r"
  },
  {
    "job_id": 1611348,
    "role_name": "Lifeforce: Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "120000.0",
    "posted_date": "2023-04-17 22:59:57",
    "company_name": "M13",
    "skills": "sas"
  },
  {
    "job_id": 1611348,
    "role_name": "Lifeforce: Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "120000.0",
    "posted_date": "2023-04-17 22:59:57",
    "company_name": "M13",
    "skills": "sas"
  },
  {
    "job_id": 1611348,
    "role_name": "Lifeforce: Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "120000.0",
    "posted_date": "2023-04-17 22:59:57",
    "company_name": "M13",
    "skills": "spss"
  },
  {
    "job_id": 999820,
    "role_name": "Business Intelligence Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "120000.0",
    "posted_date": "2023-11-29 16:00:03",
    "company_name": "LAI",
    "skills": "sql"
  },
  {
    "job_id": 999820,
    "role_name": "Business Intelligence Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "120000.0",
    "posted_date": "2023-11-29 16:00:03",
    "company_name": "LAI",
    "skills": "go"
  },
  {
    "job_id": 999820,
    "role_name": "Business Intelligence Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "120000.0",
    "posted_date": "2023-11-29 16:00:03",
    "company_name": "LAI",
    "skills": "excel"
  },
  {
    "job_id": 999820,
    "role_name": "Business Intelligence Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "120000.0",
    "posted_date": "2023-11-29 16:00:03",
    "company_name": "LAI",
    "skills": "tableau"
  },
  {
    "job_id": 999820,
    "role_name": "Business Intelligence Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "120000.0",
    "posted_date": "2023-11-29 16:00:03",
    "company_name": "LAI",
    "skills": "word"
  },
  {
    "job_id": 999820,
    "role_name": "Business Intelligence Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "120000.0",
    "posted_date": "2023-11-29 16:00:03",
    "company_name": "LAI",
    "skills": "kubernetes"
  },
  {
    "job_id": 999820,
    "role_name": "Business Intelligence Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "120000.0",
    "posted_date": "2023-11-29 16:00:03",
    "company_name": "LAI",
    "skills": "jira"
  },
  {
    "job_id": 999820,
    "role_name": "Business Intelligence Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "120000.0",
    "posted_date": "2023-11-29 16:00:03",
    "company_name": "LAI",
    "skills": "confluence"
  },
  {
    "job_id": 587198,
    "role_name": "Data Architect",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "120000.0",
    "posted_date": "2023-07-18 06:35:18",
    "company_name": "Motion Recruitment",
    "skills": "sql"
  },
  {
    "job_id": 587198,
    "role_name": "Data Architect",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "120000.0",
    "posted_date": "2023-07-18 06:35:18",
    "company_name": "Motion Recruitment",
    "skills": "azure"
  },
  {
    "job_id": 587198,
    "role_name": "Data Architect",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "120000.0",
    "posted_date": "2023-07-18 06:35:18",
    "company_name": "Motion Recruitment",
    "skills": "aws"
  },
  {
    "job_id": 587198,
    "role_name": "Data Architect",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "120000.0",
    "posted_date": "2023-07-18 06:35:18",
    "company_name": "Motion Recruitment",
    "skills": "bigquery"
  },
  {
    "job_id": 587198,
    "role_name": "Data Architect",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "120000.0",
    "posted_date": "2023-07-18 06:35:18",
    "company_name": "Motion Recruitment",
    "skills": "redshift"
  },
  {
    "job_id": 587198,
    "role_name": "Data Architect",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "120000.0",
    "posted_date": "2023-07-18 06:35:18",
    "company_name": "Motion Recruitment",
    "skills": "snowflake"
  },
  {
    "job_id": 587198,
    "role_name": "Data Architect",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "120000.0",
    "posted_date": "2023-07-18 06:35:18",
    "company_name": "Motion Recruitment",
    "skills": "gcp"
  },
  {
    "job_id": 587198,
    "role_name": "Data Architect",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "120000.0",
    "posted_date": "2023-07-18 06:35:18",
    "company_name": "Motion Recruitment",
    "skills": "tableau"
  },
  {
    "job_id": 1132443,
    "role_name": "Risk Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "119908.0",
    "posted_date": "2023-06-20 16:00:30",
    "company_name": "US Development Finance Corporation (formerly Overseas Private Investment Corporation)",
    "skills": "python"
  },
  {
    "job_id": 1132443,
    "role_name": "Risk Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "119908.0",
    "posted_date": "2023-06-20 16:00:30",
    "company_name": "US Development Finance Corporation (formerly Overseas Private Investment Corporation)",
    "skills": "vba"
  },
  {
    "job_id": 1132443,
    "role_name": "Risk Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "119908.0",
    "posted_date": "2023-06-20 16:00:30",
    "company_name": "US Development Finance Corporation (formerly Overseas Private Investment Corporation)",
    "skills": "tableau"
  },
  {
    "job_id": 1132443,
    "role_name": "Risk Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "119908.0",
    "posted_date": "2023-06-20 16:00:30",
    "company_name": "US Development Finance Corporation (formerly Overseas Private Investment Corporation)",
    "skills": "power bi"
  },
  {
    "job_id": 876656,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "119200.0",
    "posted_date": "2023-03-25 07:59:55",
    "company_name": "CVS Health",
    "skills": "sql"
  },
  {
    "job_id": 876656,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "119200.0",
    "posted_date": "2023-03-25 07:59:55",
    "company_name": "CVS Health",
    "skills": "python"
  },
  {
    "job_id": 876656,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "119200.0",
    "posted_date": "2023-03-25 07:59:55",
    "company_name": "CVS Health",
    "skills": "hadoop"
  },
  {
    "job_id": 876656,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "119200.0",
    "posted_date": "2023-03-25 07:59:55",
    "company_name": "CVS Health",
    "skills": "tableau"
  },
  {
    "job_id": 446029,
    "role_name": "Data Analyst - Predictive Modeling",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "119200.0",
    "posted_date": "2023-06-09 08:00:23",
    "company_name": "CVS Health",
    "skills": "sql"
  },
  {
    "job_id": 446029,
    "role_name": "Data Analyst - Predictive Modeling",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "119200.0",
    "posted_date": "2023-06-09 08:00:23",
    "company_name": "CVS Health",
    "skills": "python"
  },
  {
    "job_id": 446029,
    "role_name": "Data Analyst - Predictive Modeling",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "119200.0",
    "posted_date": "2023-06-09 08:00:23",
    "company_name": "CVS Health",
    "skills": "hadoop"
  },
  {
    "job_id": 446029,
    "role_name": "Data Analyst - Predictive Modeling",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "119200.0",
    "posted_date": "2023-06-09 08:00:23",
    "company_name": "CVS Health",
    "skills": "tableau"
  },
  {
    "job_id": 945180,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "117713.0",
    "posted_date": "2023-11-13 10:59:58",
    "company_name": "Get It Recruit - Healthcare",
    "skills": "excel"
  },
  {
    "job_id": 945180,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "117713.0",
    "posted_date": "2023-11-13 10:59:58",
    "company_name": "Get It Recruit - Healthcare",
    "skills": "tableau"
  },
  {
    "job_id": 945180,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "117713.0",
    "posted_date": "2023-11-13 10:59:58",
    "company_name": "Get It Recruit - Healthcare",
    "skills": "word"
  },
  {
    "job_id": 945180,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "117713.0",
    "posted_date": "2023-11-13 10:59:58",
    "company_name": "Get It Recruit - Healthcare",
    "skills": "powerpoint"
  },
  {
    "job_id": 945180,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "117713.0",
    "posted_date": "2023-11-13 10:59:58",
    "company_name": "Get It Recruit - Healthcare",
    "skills": "ms access"
  },
  {
    "job_id": 436153,
    "role_name": "Lead Data Analyst / SQL Developer",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "117500.0",
    "posted_date": "2023-12-27 20:01:58",
    "company_name": "Robert Half",
    "skills": "sql"
  },
  {
    "job_id": 436153,
    "role_name": "Lead Data Analyst / SQL Developer",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "117500.0",
    "posted_date": "2023-12-27 20:01:58",
    "company_name": "Robert Half",
    "skills": "python"
  },
  {
    "job_id": 436153,
    "role_name": "Lead Data Analyst / SQL Developer",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "117500.0",
    "posted_date": "2023-12-27 20:01:58",
    "company_name": "Robert Half",
    "skills": "go"
  },
  {
    "job_id": 436153,
    "role_name": "Lead Data Analyst / SQL Developer",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "117500.0",
    "posted_date": "2023-12-27 20:01:58",
    "company_name": "Robert Half",
    "skills": "c"
  },
  {
    "job_id": 436153,
    "role_name": "Lead Data Analyst / SQL Developer",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "117500.0",
    "posted_date": "2023-12-27 20:01:58",
    "company_name": "Robert Half",
    "skills": "sql server"
  },
  {
    "job_id": 1124418,
    "role_name": "Lead Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "117500.0",
    "posted_date": "2023-12-28 10:22:27",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 1124418,
    "role_name": "Lead Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "117500.0",
    "posted_date": "2023-12-28 10:22:27",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "python"
  },
  {
    "job_id": 1124418,
    "role_name": "Lead Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "117500.0",
    "posted_date": "2023-12-28 10:22:27",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql server"
  },
  {
    "job_id": 685438,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "117500.0",
    "posted_date": "2023-09-12 23:00:51",
    "company_name": "Jobot",
    "skills": "sql"
  },
  {
    "job_id": 685438,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "117500.0",
    "posted_date": "2023-09-12 23:00:51",
    "company_name": "Jobot",
    "skills": "python"
  },
  {
    "job_id": 685438,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "117500.0",
    "posted_date": "2023-09-12 23:00:51",
    "company_name": "Jobot",
    "skills": "tableau"
  },
  {
    "job_id": 131427,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "117000.0",
    "posted_date": "2023-11-12 09:00:25",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 131427,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "117000.0",
    "posted_date": "2023-11-12 09:00:25",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "python"
  },
  {
    "job_id": 131427,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "117000.0",
    "posted_date": "2023-11-12 09:00:25",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "tableau"
  },
  {
    "job_id": 131427,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "117000.0",
    "posted_date": "2023-11-12 09:00:25",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "looker"
  },
  {
    "job_id": 1574716,
    "role_name": "BI Data Analyst IV",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "115791.5",
    "posted_date": "2023-01-05 04:01:12",
    "company_name": "Kern Health Systems",
    "skills": "sql"
  },
  {
    "job_id": 1574716,
    "role_name": "BI Data Analyst IV",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "115791.5",
    "posted_date": "2023-01-05 04:01:12",
    "company_name": "Kern Health Systems",
    "skills": "sas"
  },
  {
    "job_id": 1574716,
    "role_name": "BI Data Analyst IV",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "115791.5",
    "posted_date": "2023-01-05 04:01:12",
    "company_name": "Kern Health Systems",
    "skills": "excel"
  },
  {
    "job_id": 1574716,
    "role_name": "BI Data Analyst IV",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "115791.5",
    "posted_date": "2023-01-05 04:01:12",
    "company_name": "Kern Health Systems",
    "skills": "sas"
  },
  {
    "job_id": 16358,
    "role_name": "BI Data Analyst IV",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "115791.5",
    "posted_date": "2023-01-06 16:01:23",
    "company_name": "Kern Health Systems",
    "skills": "sql"
  },
  {
    "job_id": 16358,
    "role_name": "BI Data Analyst IV",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "115791.5",
    "posted_date": "2023-01-06 16:01:23",
    "company_name": "Kern Health Systems",
    "skills": "sas"
  },
  {
    "job_id": 16358,
    "role_name": "BI Data Analyst IV",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "115791.5",
    "posted_date": "2023-01-06 16:01:23",
    "company_name": "Kern Health Systems",
    "skills": "excel"
  },
  {
    "job_id": 16358,
    "role_name": "BI Data Analyst IV",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "115791.5",
    "posted_date": "2023-01-06 16:01:23",
    "company_name": "Kern Health Systems",
    "skills": "sas"
  },
  {
    "job_id": 1788827,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "115791.5",
    "posted_date": "2023-04-14 20:01:05",
    "company_name": "Kern Health Systems",
    "skills": "sql"
  },
  {
    "job_id": 1788827,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "115791.5",
    "posted_date": "2023-04-14 20:01:05",
    "company_name": "Kern Health Systems",
    "skills": "sas"
  },
  {
    "job_id": 1788827,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "115791.5",
    "posted_date": "2023-04-14 20:01:05",
    "company_name": "Kern Health Systems",
    "skills": "excel"
  },
  {
    "job_id": 1788827,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "115791.5",
    "posted_date": "2023-04-14 20:01:05",
    "company_name": "Kern Health Systems",
    "skills": "sas"
  },
  {
    "job_id": 1772547,
    "role_name": "QNXT/TriZetto Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "115000.0",
    "posted_date": "2023-01-11 16:02:49",
    "company_name": "Medasource",
    "skills": "sql"
  },
  {
    "job_id": 1772547,
    "role_name": "QNXT/TriZetto Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "115000.0",
    "posted_date": "2023-01-11 16:02:49",
    "company_name": "Medasource",
    "skills": "sql server"
  },
  {
    "job_id": 1772547,
    "role_name": "QNXT/TriZetto Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "115000.0",
    "posted_date": "2023-01-11 16:02:49",
    "company_name": "Medasource",
    "skills": "azure"
  },
  {
    "job_id": 1772547,
    "role_name": "QNXT/TriZetto Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "115000.0",
    "posted_date": "2023-01-11 16:02:49",
    "company_name": "Medasource",
    "skills": "excel"
  },
  {
    "job_id": 198747,
    "role_name": "Business Data Analyst",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "115000.0",
    "posted_date": "2023-02-07 19:44:58",
    "company_name": "Robert Half",
    "skills": "sql"
  },
  {
    "job_id": 198747,
    "role_name": "Business Data Analyst",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "115000.0",
    "posted_date": "2023-02-07 19:44:58",
    "company_name": "Robert Half",
    "skills": "tableau"
  },
  {
    "job_id": 198747,
    "role_name": "Business Data Analyst",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "115000.0",
    "posted_date": "2023-02-07 19:44:58",
    "company_name": "Robert Half",
    "skills": "power bi"
  },
  {
    "job_id": 357990,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "115000.0",
    "posted_date": "2023-01-19 17:00:07",
    "company_name": "Robert Half",
    "skills": "sql"
  },
  {
    "job_id": 357990,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "115000.0",
    "posted_date": "2023-01-19 17:00:07",
    "company_name": "Robert Half",
    "skills": "sql server"
  },
  {
    "job_id": 357990,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "115000.0",
    "posted_date": "2023-01-19 17:00:07",
    "company_name": "Robert Half",
    "skills": "azure"
  },
  {
    "job_id": 357990,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "115000.0",
    "posted_date": "2023-01-19 17:00:07",
    "company_name": "Robert Half",
    "skills": "databricks"
  },
  {
    "job_id": 357990,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "115000.0",
    "posted_date": "2023-01-19 17:00:07",
    "company_name": "Robert Half",
    "skills": "oracle"
  },
  {
    "job_id": 357990,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "115000.0",
    "posted_date": "2023-01-19 17:00:07",
    "company_name": "Robert Half",
    "skills": "tableau"
  },
  {
    "job_id": 357990,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "115000.0",
    "posted_date": "2023-01-19 17:00:07",
    "company_name": "Robert Half",
    "skills": "power bi"
  },
  {
    "job_id": 1139755,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "115000.0",
    "posted_date": "2023-06-01 19:00:07",
    "company_name": "Lighthouse Professional Services",
    "skills": "sql"
  },
  {
    "job_id": 1139755,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "115000.0",
    "posted_date": "2023-06-01 19:00:07",
    "company_name": "Lighthouse Professional Services",
    "skills": "python"
  },
  {
    "job_id": 1139755,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "115000.0",
    "posted_date": "2023-06-01 19:00:07",
    "company_name": "Lighthouse Professional Services",
    "skills": "r"
  },
  {
    "job_id": 1139755,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "115000.0",
    "posted_date": "2023-06-01 19:00:07",
    "company_name": "Lighthouse Professional Services",
    "skills": "vba"
  },
  {
    "job_id": 1139755,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "115000.0",
    "posted_date": "2023-06-01 19:00:07",
    "company_name": "Lighthouse Professional Services",
    "skills": "snowflake"
  },
  {
    "job_id": 1139755,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "115000.0",
    "posted_date": "2023-06-01 19:00:07",
    "company_name": "Lighthouse Professional Services",
    "skills": "tableau"
  },
  {
    "job_id": 1139755,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "115000.0",
    "posted_date": "2023-06-01 19:00:07",
    "company_name": "Lighthouse Professional Services",
    "skills": "power bi"
  },
  {
    "job_id": 1139755,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "115000.0",
    "posted_date": "2023-06-01 19:00:07",
    "company_name": "Lighthouse Professional Services",
    "skills": "dax"
  },
  {
    "job_id": 1139755,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "115000.0",
    "posted_date": "2023-06-01 19:00:07",
    "company_name": "Lighthouse Professional Services",
    "skills": "powerpoint"
  },
  {
    "job_id": 1139755,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "115000.0",
    "posted_date": "2023-06-01 19:00:07",
    "company_name": "Lighthouse Professional Services",
    "skills": "alteryx"
  },
  {
    "job_id": 1403108,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "115000.0",
    "posted_date": "2023-12-24 09:00:30",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 1403108,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "115000.0",
    "posted_date": "2023-12-24 09:00:30",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "python"
  },
  {
    "job_id": 24351,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "115000.0",
    "posted_date": "2023-04-21 14:55:10",
    "company_name": "ManyPets",
    "skills": "sql"
  },
  {
    "job_id": 24351,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "115000.0",
    "posted_date": "2023-04-21 14:55:10",
    "company_name": "ManyPets",
    "skills": "excel"
  },
  {
    "job_id": 24351,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "115000.0",
    "posted_date": "2023-04-21 14:55:10",
    "company_name": "ManyPets",
    "skills": "tableau"
  },
  {
    "job_id": 156483,
    "role_name": "Data/Information Architect",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "115000.0",
    "posted_date": "2023-07-06 19:33:59",
    "company_name": "Robert Half",
    "skills": "sql"
  },
  {
    "job_id": 156483,
    "role_name": "Data/Information Architect",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "115000.0",
    "posted_date": "2023-07-06 19:33:59",
    "company_name": "Robert Half",
    "skills": "python"
  },
  {
    "job_id": 156483,
    "role_name": "Data/Information Architect",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "115000.0",
    "posted_date": "2023-07-06 19:33:59",
    "company_name": "Robert Half",
    "skills": "postgresql"
  },
  {
    "job_id": 156483,
    "role_name": "Data/Information Architect",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "115000.0",
    "posted_date": "2023-07-06 19:33:59",
    "company_name": "Robert Half",
    "skills": "snowflake"
  },
  {
    "job_id": 156483,
    "role_name": "Data/Information Architect",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "115000.0",
    "posted_date": "2023-07-06 19:33:59",
    "company_name": "Robert Half",
    "skills": "tableau"
  },
  {
    "job_id": 945577,
    "role_name": "Behavioral Health Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "114956.5",
    "posted_date": "2023-10-24 23:09:53",
    "company_name": "ICF",
    "skills": "sql"
  },
  {
    "job_id": 945577,
    "role_name": "Behavioral Health Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "114956.5",
    "posted_date": "2023-10-24 23:09:53",
    "company_name": "ICF",
    "skills": "python"
  },
  {
    "job_id": 945577,
    "role_name": "Behavioral Health Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "114956.5",
    "posted_date": "2023-10-24 23:09:53",
    "company_name": "ICF",
    "skills": "r"
  },
  {
    "job_id": 945577,
    "role_name": "Behavioral Health Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "114956.5",
    "posted_date": "2023-10-24 23:09:53",
    "company_name": "ICF",
    "skills": "sas"
  },
  {
    "job_id": 945577,
    "role_name": "Behavioral Health Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "114956.5",
    "posted_date": "2023-10-24 23:09:53",
    "company_name": "ICF",
    "skills": "tableau"
  },
  {
    "job_id": 945577,
    "role_name": "Behavioral Health Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "114956.5",
    "posted_date": "2023-10-24 23:09:53",
    "company_name": "ICF",
    "skills": "sas"
  },
  {
    "job_id": 945577,
    "role_name": "Behavioral Health Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "114956.5",
    "posted_date": "2023-10-24 23:09:53",
    "company_name": "ICF",
    "skills": "spss"
  },
  {
    "job_id": 467403,
    "role_name": "Healthcare Analytics Expert",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "114948.0",
    "posted_date": "2023-08-13 19:01:28",
    "company_name": "Get It Recruit - Healthcare",
    "skills": "python"
  },
  {
    "job_id": 467403,
    "role_name": "Healthcare Analytics Expert",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "114948.0",
    "posted_date": "2023-08-13 19:01:28",
    "company_name": "Get It Recruit - Healthcare",
    "skills": "r"
  },
  {
    "job_id": 467403,
    "role_name": "Healthcare Analytics Expert",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "114948.0",
    "posted_date": "2023-08-13 19:01:28",
    "company_name": "Get It Recruit - Healthcare",
    "skills": "sas"
  },
  {
    "job_id": 467403,
    "role_name": "Healthcare Analytics Expert",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "114948.0",
    "posted_date": "2023-08-13 19:01:28",
    "company_name": "Get It Recruit - Healthcare",
    "skills": "tableau"
  },
  {
    "job_id": 467403,
    "role_name": "Healthcare Analytics Expert",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "114948.0",
    "posted_date": "2023-08-13 19:01:28",
    "company_name": "Get It Recruit - Healthcare",
    "skills": "power bi"
  },
  {
    "job_id": 467403,
    "role_name": "Healthcare Analytics Expert",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "114948.0",
    "posted_date": "2023-08-13 19:01:28",
    "company_name": "Get It Recruit - Healthcare",
    "skills": "sas"
  },
  {
    "job_id": 857003,
    "role_name": "Behavioral Health Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "114805.0",
    "posted_date": "2023-09-22 16:57:25",
    "company_name": "ICF",
    "skills": "sql"
  },
  {
    "job_id": 857003,
    "role_name": "Behavioral Health Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "114805.0",
    "posted_date": "2023-09-22 16:57:25",
    "company_name": "ICF",
    "skills": "python"
  },
  {
    "job_id": 857003,
    "role_name": "Behavioral Health Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "114805.0",
    "posted_date": "2023-09-22 16:57:25",
    "company_name": "ICF",
    "skills": "r"
  },
  {
    "job_id": 857003,
    "role_name": "Behavioral Health Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "114805.0",
    "posted_date": "2023-09-22 16:57:25",
    "company_name": "ICF",
    "skills": "sas"
  },
  {
    "job_id": 857003,
    "role_name": "Behavioral Health Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "114805.0",
    "posted_date": "2023-09-22 16:57:25",
    "company_name": "ICF",
    "skills": "tableau"
  },
  {
    "job_id": 857003,
    "role_name": "Behavioral Health Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "114805.0",
    "posted_date": "2023-09-22 16:57:25",
    "company_name": "ICF",
    "skills": "sas"
  },
  {
    "job_id": 857003,
    "role_name": "Behavioral Health Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "114805.0",
    "posted_date": "2023-09-22 16:57:25",
    "company_name": "ICF",
    "skills": "spss"
  },
  {
    "job_id": 1566879,
    "role_name": "Data Analyst, Global Business Development",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "114000.0",
    "posted_date": "2023-11-01 07:01:10",
    "company_name": "Uber",
    "skills": "sql"
  },
  {
    "job_id": 1566879,
    "role_name": "Data Analyst, Global Business Development",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "114000.0",
    "posted_date": "2023-11-01 07:01:10",
    "company_name": "Uber",
    "skills": "python"
  },
  {
    "job_id": 1566879,
    "role_name": "Data Analyst, Global Business Development",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "114000.0",
    "posted_date": "2023-11-01 07:01:10",
    "company_name": "Uber",
    "skills": "r"
  },
  {
    "job_id": 1566879,
    "role_name": "Data Analyst, Global Business Development",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "114000.0",
    "posted_date": "2023-11-01 07:01:10",
    "company_name": "Uber",
    "skills": "tableau"
  },
  {
    "job_id": 1566879,
    "role_name": "Data Analyst, Global Business Development",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "114000.0",
    "posted_date": "2023-11-01 07:01:10",
    "company_name": "Uber",
    "skills": "looker"
  },
  {
    "job_id": 1354909,
    "role_name": "Technical Business/Data Analyst (REMOTE)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "113500.0",
    "posted_date": "2023-03-21 17:16:32",
    "company_name": "GEICO",
    "skills": "sql"
  },
  {
    "job_id": 1354909,
    "role_name": "Technical Business/Data Analyst (REMOTE)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "113500.0",
    "posted_date": "2023-03-21 17:16:32",
    "company_name": "GEICO",
    "skills": "python"
  },
  {
    "job_id": 1354909,
    "role_name": "Technical Business/Data Analyst (REMOTE)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "113500.0",
    "posted_date": "2023-03-21 17:16:32",
    "company_name": "GEICO",
    "skills": "db2"
  },
  {
    "job_id": 1354909,
    "role_name": "Technical Business/Data Analyst (REMOTE)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "113500.0",
    "posted_date": "2023-03-21 17:16:32",
    "company_name": "GEICO",
    "skills": "azure"
  },
  {
    "job_id": 1354909,
    "role_name": "Technical Business/Data Analyst (REMOTE)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "113500.0",
    "posted_date": "2023-03-21 17:16:32",
    "company_name": "GEICO",
    "skills": "oracle"
  },
  {
    "job_id": 1354909,
    "role_name": "Technical Business/Data Analyst (REMOTE)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "113500.0",
    "posted_date": "2023-03-21 17:16:32",
    "company_name": "GEICO",
    "skills": "snowflake"
  },
  {
    "job_id": 1354909,
    "role_name": "Technical Business/Data Analyst (REMOTE)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "113500.0",
    "posted_date": "2023-03-21 17:16:32",
    "company_name": "GEICO",
    "skills": "hadoop"
  },
  {
    "job_id": 1354909,
    "role_name": "Technical Business/Data Analyst (REMOTE)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "113500.0",
    "posted_date": "2023-03-21 17:16:32",
    "company_name": "GEICO",
    "skills": "power bi"
  },
  {
    "job_id": 248219,
    "role_name": "Data Analyst, Customer Success (Chicago, IL or Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "112850.0",
    "posted_date": "2023-09-16 23:01:25",
    "company_name": "Square",
    "skills": "sql"
  },
  {
    "job_id": 248219,
    "role_name": "Data Analyst, Customer Success (Chicago, IL or Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "112850.0",
    "posted_date": "2023-09-16 23:01:25",
    "company_name": "Square",
    "skills": "python"
  },
  {
    "job_id": 248219,
    "role_name": "Data Analyst, Customer Success (Chicago, IL or Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "112850.0",
    "posted_date": "2023-09-16 23:01:25",
    "company_name": "Square",
    "skills": "go"
  },
  {
    "job_id": 248219,
    "role_name": "Data Analyst, Customer Success (Chicago, IL or Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "112850.0",
    "posted_date": "2023-09-16 23:01:25",
    "company_name": "Square",
    "skills": "c"
  },
  {
    "job_id": 248219,
    "role_name": "Data Analyst, Customer Success (Chicago, IL or Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "112850.0",
    "posted_date": "2023-09-16 23:01:25",
    "company_name": "Square",
    "skills": "tableau"
  },
  {
    "job_id": 248219,
    "role_name": "Data Analyst, Customer Success (Chicago, IL or Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "112850.0",
    "posted_date": "2023-09-16 23:01:25",
    "company_name": "Square",
    "skills": "looker"
  },
  {
    "job_id": 248219,
    "role_name": "Data Analyst, Customer Success (Chicago, IL or Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "112850.0",
    "posted_date": "2023-09-16 23:01:25",
    "company_name": "Square",
    "skills": "flow"
  },
  {
    "job_id": 236397,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "112661.0",
    "posted_date": "2023-07-29 20:00:11",
    "company_name": "Get It Recruit - Healthcare",
    "skills": "sql"
  },
  {
    "job_id": 236397,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "112661.0",
    "posted_date": "2023-07-29 20:00:11",
    "company_name": "Get It Recruit - Healthcare",
    "skills": "python"
  },
  {
    "job_id": 236397,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "112661.0",
    "posted_date": "2023-07-29 20:00:11",
    "company_name": "Get It Recruit - Healthcare",
    "skills": "tableau"
  },
  {
    "job_id": 576410,
    "role_name": "Remote Lead Business Data Analyst (Chicago, IL or Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "112500.0",
    "posted_date": "2023-05-03 02:02:40",
    "company_name": "UL Solutions",
    "skills": "excel"
  },
  {
    "job_id": 576410,
    "role_name": "Remote Lead Business Data Analyst (Chicago, IL or Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "112500.0",
    "posted_date": "2023-05-03 02:02:40",
    "company_name": "UL Solutions",
    "skills": "dax"
  },
  {
    "job_id": 185960,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "112500.0",
    "posted_date": "2023-12-03 09:00:01",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 185960,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "112500.0",
    "posted_date": "2023-12-03 09:00:01",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "python"
  },
  {
    "job_id": 185960,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "112500.0",
    "posted_date": "2023-12-03 09:00:01",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "r"
  },
  {
    "job_id": 185960,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "112500.0",
    "posted_date": "2023-12-03 09:00:01",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "tableau"
  },
  {
    "job_id": 185960,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "112500.0",
    "posted_date": "2023-12-03 09:00:01",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "looker"
  },
  {
    "job_id": 84928,
    "role_name": "Experian Data Analyst Remote / Telecommute Jobs",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "112500.0",
    "posted_date": "2023-01-03 21:27:28",
    "company_name": "Seneca Resources, LLC",
    "skills": "aws"
  },
  {
    "job_id": 84928,
    "role_name": "Experian Data Analyst Remote / Telecommute Jobs",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "112500.0",
    "posted_date": "2023-01-03 21:27:28",
    "company_name": "Seneca Resources, LLC",
    "skills": "linux"
  },
  {
    "job_id": 1728,
    "role_name": "Data Engineer/Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "112500.0",
    "posted_date": "2023-05-24 19:08:14",
    "company_name": "Segue Technologies Inc",
    "skills": "sql"
  },
  {
    "job_id": 1728,
    "role_name": "Data Engineer/Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "112500.0",
    "posted_date": "2023-05-24 19:08:14",
    "company_name": "Segue Technologies Inc",
    "skills": "nosql"
  },
  {
    "job_id": 1728,
    "role_name": "Data Engineer/Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "112500.0",
    "posted_date": "2023-05-24 19:08:14",
    "company_name": "Segue Technologies Inc",
    "skills": "sql server"
  },
  {
    "job_id": 1728,
    "role_name": "Data Engineer/Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "112500.0",
    "posted_date": "2023-05-24 19:08:14",
    "company_name": "Segue Technologies Inc",
    "skills": "aws"
  },
  {
    "job_id": 1728,
    "role_name": "Data Engineer/Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "112500.0",
    "posted_date": "2023-05-24 19:08:14",
    "company_name": "Segue Technologies Inc",
    "skills": "excel"
  },
  {
    "job_id": 1728,
    "role_name": "Data Engineer/Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "112500.0",
    "posted_date": "2023-05-24 19:08:14",
    "company_name": "Segue Technologies Inc",
    "skills": "tableau"
  },
  {
    "job_id": 1006256,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "112500.0",
    "posted_date": "2023-01-08 01:03:25",
    "company_name": "InvestM Technology LLC",
    "skills": "sql"
  },
  {
    "job_id": 1006256,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "112500.0",
    "posted_date": "2023-01-08 01:03:25",
    "company_name": "InvestM Technology LLC",
    "skills": "python"
  },
  {
    "job_id": 1006256,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "112500.0",
    "posted_date": "2023-01-08 01:03:25",
    "company_name": "InvestM Technology LLC",
    "skills": "r"
  },
  {
    "job_id": 1006256,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "112500.0",
    "posted_date": "2023-01-08 01:03:25",
    "company_name": "InvestM Technology LLC",
    "skills": "tableau"
  },
  {
    "job_id": 1006256,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "112500.0",
    "posted_date": "2023-01-08 01:03:25",
    "company_name": "InvestM Technology LLC",
    "skills": "power bi"
  },
  {
    "job_id": 71065,
    "role_name": "Data Analyst Remote / Telecommute Jobs",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "112500.0",
    "posted_date": "2023-11-21 21:00:05",
    "company_name": "Paratus Solutions LLC",
    "skills": "sql"
  },
  {
    "job_id": 71065,
    "role_name": "Data Analyst Remote / Telecommute Jobs",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "112500.0",
    "posted_date": "2023-11-21 21:00:05",
    "company_name": "Paratus Solutions LLC",
    "skills": "python"
  },
  {
    "job_id": 71065,
    "role_name": "Data Analyst Remote / Telecommute Jobs",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "112500.0",
    "posted_date": "2023-11-21 21:00:05",
    "company_name": "Paratus Solutions LLC",
    "skills": "r"
  },
  {
    "job_id": 71065,
    "role_name": "Data Analyst Remote / Telecommute Jobs",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "112500.0",
    "posted_date": "2023-11-21 21:00:05",
    "company_name": "Paratus Solutions LLC",
    "skills": "sas"
  },
  {
    "job_id": 71065,
    "role_name": "Data Analyst Remote / Telecommute Jobs",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "112500.0",
    "posted_date": "2023-11-21 21:00:05",
    "company_name": "Paratus Solutions LLC",
    "skills": "javascript"
  },
  {
    "job_id": 71065,
    "role_name": "Data Analyst Remote / Telecommute Jobs",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "112500.0",
    "posted_date": "2023-11-21 21:00:05",
    "company_name": "Paratus Solutions LLC",
    "skills": "sqlite"
  },
  {
    "job_id": 71065,
    "role_name": "Data Analyst Remote / Telecommute Jobs",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "112500.0",
    "posted_date": "2023-11-21 21:00:05",
    "company_name": "Paratus Solutions LLC",
    "skills": "excel"
  },
  {
    "job_id": 71065,
    "role_name": "Data Analyst Remote / Telecommute Jobs",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "112500.0",
    "posted_date": "2023-11-21 21:00:05",
    "company_name": "Paratus Solutions LLC",
    "skills": "tableau"
  },
  {
    "job_id": 71065,
    "role_name": "Data Analyst Remote / Telecommute Jobs",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "112500.0",
    "posted_date": "2023-11-21 21:00:05",
    "company_name": "Paratus Solutions LLC",
    "skills": "sas"
  },
  {
    "job_id": 71065,
    "role_name": "Data Analyst Remote / Telecommute Jobs",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "112500.0",
    "posted_date": "2023-11-21 21:00:05",
    "company_name": "Paratus Solutions LLC",
    "skills": "spss"
  },
  {
    "job_id": 147455,
    "role_name": "Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "112050.0",
    "posted_date": "2023-02-02 07:00:30",
    "company_name": "Cisco Meraki",
    "skills": "sql"
  },
  {
    "job_id": 147455,
    "role_name": "Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "112050.0",
    "posted_date": "2023-02-02 07:00:30",
    "company_name": "Cisco Meraki",
    "skills": "oracle"
  },
  {
    "job_id": 147455,
    "role_name": "Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "112050.0",
    "posted_date": "2023-02-02 07:00:30",
    "company_name": "Cisco Meraki",
    "skills": "excel"
  },
  {
    "job_id": 147455,
    "role_name": "Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "112050.0",
    "posted_date": "2023-02-02 07:00:30",
    "company_name": "Cisco Meraki",
    "skills": "tableau"
  },
  {
    "job_id": 147455,
    "role_name": "Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "112050.0",
    "posted_date": "2023-02-02 07:00:30",
    "company_name": "Cisco Meraki",
    "skills": "looker"
  },
  {
    "job_id": 147455,
    "role_name": "Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "112050.0",
    "posted_date": "2023-02-02 07:00:30",
    "company_name": "Cisco Meraki",
    "skills": "sap"
  },
  {
    "job_id": 958872,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time and Part-time",
    "salary_year_avg": "111500.0",
    "posted_date": "2023-10-20 16:00:12",
    "company_name": "IBM",
    "skills": "sql"
  },
  {
    "job_id": 958872,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time and Part-time",
    "salary_year_avg": "111500.0",
    "posted_date": "2023-10-20 16:00:12",
    "company_name": "IBM",
    "skills": "python"
  },
  {
    "job_id": 958872,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time and Part-time",
    "salary_year_avg": "111500.0",
    "posted_date": "2023-10-20 16:00:12",
    "company_name": "IBM",
    "skills": "azure"
  },
  {
    "job_id": 958872,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time and Part-time",
    "salary_year_avg": "111500.0",
    "posted_date": "2023-10-20 16:00:12",
    "company_name": "IBM",
    "skills": "ibm cloud"
  },
  {
    "job_id": 958872,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time and Part-time",
    "salary_year_avg": "111500.0",
    "posted_date": "2023-10-20 16:00:12",
    "company_name": "IBM",
    "skills": "tableau"
  },
  {
    "job_id": 958872,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time and Part-time",
    "salary_year_avg": "111500.0",
    "posted_date": "2023-10-20 16:00:12",
    "company_name": "IBM",
    "skills": "jira"
  },
  {
    "job_id": 382334,
    "role_name": "Energy Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-08-30 21:00:05",
    "company_name": "DNV",
    "skills": "sql"
  },
  {
    "job_id": 382334,
    "role_name": "Energy Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-08-30 21:00:05",
    "company_name": "DNV",
    "skills": "python"
  },
  {
    "job_id": 382334,
    "role_name": "Energy Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-08-30 21:00:05",
    "company_name": "DNV",
    "skills": "r"
  },
  {
    "job_id": 382334,
    "role_name": "Energy Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-08-30 21:00:05",
    "company_name": "DNV",
    "skills": "sas"
  },
  {
    "job_id": 382334,
    "role_name": "Energy Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-08-30 21:00:05",
    "company_name": "DNV",
    "skills": "javascript"
  },
  {
    "job_id": 382334,
    "role_name": "Energy Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-08-30 21:00:05",
    "company_name": "DNV",
    "skills": "azure"
  },
  {
    "job_id": 382334,
    "role_name": "Energy Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-08-30 21:00:05",
    "company_name": "DNV",
    "skills": "databricks"
  },
  {
    "job_id": 382334,
    "role_name": "Energy Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-08-30 21:00:05",
    "company_name": "DNV",
    "skills": "excel"
  },
  {
    "job_id": 382334,
    "role_name": "Energy Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-08-30 21:00:05",
    "company_name": "DNV",
    "skills": "power bi"
  },
  {
    "job_id": 382334,
    "role_name": "Energy Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-08-30 21:00:05",
    "company_name": "DNV",
    "skills": "sas"
  },
  {
    "job_id": 382334,
    "role_name": "Energy Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-08-30 21:00:05",
    "company_name": "DNV",
    "skills": "word"
  },
  {
    "job_id": 382334,
    "role_name": "Energy Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-08-30 21:00:05",
    "company_name": "DNV",
    "skills": "powerpoint"
  },
  {
    "job_id": 382334,
    "role_name": "Energy Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-08-30 21:00:05",
    "company_name": "DNV",
    "skills": "jira"
  },
  {
    "job_id": 1434170,
    "role_name": "Data Analyst III",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-11-09 00:21:53",
    "company_name": "CREDITSERVE INC",
    "skills": "sql"
  },
  {
    "job_id": 1434170,
    "role_name": "Data Analyst III",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-11-09 00:21:53",
    "company_name": "CREDITSERVE INC",
    "skills": "python"
  },
  {
    "job_id": 1434170,
    "role_name": "Data Analyst III",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-11-09 00:21:53",
    "company_name": "CREDITSERVE INC",
    "skills": "excel"
  },
  {
    "job_id": 1434170,
    "role_name": "Data Analyst III",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-11-09 00:21:53",
    "company_name": "CREDITSERVE INC",
    "skills": "tableau"
  },
  {
    "job_id": 1434170,
    "role_name": "Data Analyst III",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-11-09 00:21:53",
    "company_name": "CREDITSERVE INC",
    "skills": "word"
  },
  {
    "job_id": 1434170,
    "role_name": "Data Analyst III",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-11-09 00:21:53",
    "company_name": "CREDITSERVE INC",
    "skills": "powerpoint"
  },
  {
    "job_id": 1490432,
    "role_name": "Retail Systems Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-06-09 09:01:47",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 1490432,
    "role_name": "Retail Systems Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-06-09 09:01:47",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "excel"
  },
  {
    "job_id": 1490432,
    "role_name": "Retail Systems Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-06-09 09:01:47",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "power bi"
  },
  {
    "job_id": 1490432,
    "role_name": "Retail Systems Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-06-09 09:01:47",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "alteryx"
  },
  {
    "job_id": 1490432,
    "role_name": "Retail Systems Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-06-09 09:01:47",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "flow"
  },
  {
    "job_id": 321727,
    "role_name": "Data Analyst III",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-10-30 21:00:33",
    "company_name": "CREDITSERVE INC",
    "skills": "sql"
  },
  {
    "job_id": 321727,
    "role_name": "Data Analyst III",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-10-30 21:00:33",
    "company_name": "CREDITSERVE INC",
    "skills": "python"
  },
  {
    "job_id": 321727,
    "role_name": "Data Analyst III",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-10-30 21:00:33",
    "company_name": "CREDITSERVE INC",
    "skills": "excel"
  },
  {
    "job_id": 321727,
    "role_name": "Data Analyst III",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-10-30 21:00:33",
    "company_name": "CREDITSERVE INC",
    "skills": "tableau"
  },
  {
    "job_id": 321727,
    "role_name": "Data Analyst III",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-10-30 21:00:33",
    "company_name": "CREDITSERVE INC",
    "skills": "word"
  },
  {
    "job_id": 321727,
    "role_name": "Data Analyst III",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-10-30 21:00:33",
    "company_name": "CREDITSERVE INC",
    "skills": "powerpoint"
  },
  {
    "job_id": 412163,
    "role_name": "Medicaid Data Analyst",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-06-26 16:04:19",
    "company_name": "Apex Systems",
    "skills": "sql"
  },
  {
    "job_id": 446319,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-09-10 10:00:17",
    "company_name": "Get It Recruit - Finance",
    "skills": "javascript"
  },
  {
    "job_id": 446319,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-09-10 10:00:17",
    "company_name": "Get It Recruit - Finance",
    "skills": "looker"
  },
  {
    "job_id": 1592165,
    "role_name": "SQL DEVELOPER / DATA ANALYST (Insurance industry Experience) ...",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-01-26 13:03:57",
    "company_name": "Robert Half",
    "skills": "sql"
  },
  {
    "job_id": 1592165,
    "role_name": "SQL DEVELOPER / DATA ANALYST (Insurance industry Experience) ...",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-01-26 13:03:57",
    "company_name": "Robert Half",
    "skills": "ssis"
  },
  {
    "job_id": 1574686,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-04-13 20:38:26",
    "company_name": "Insight Global",
    "skills": "sql"
  },
  {
    "job_id": 1574686,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-04-13 20:38:26",
    "company_name": "Insight Global",
    "skills": "t-sql"
  },
  {
    "job_id": 1574686,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-04-13 20:38:26",
    "company_name": "Insight Global",
    "skills": "sql server"
  },
  {
    "job_id": 1574686,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-04-13 20:38:26",
    "company_name": "Insight Global",
    "skills": "azure"
  },
  {
    "job_id": 1574686,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-04-13 20:38:26",
    "company_name": "Insight Global",
    "skills": "aws"
  },
  {
    "job_id": 1574686,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-04-13 20:38:26",
    "company_name": "Insight Global",
    "skills": "power bi"
  },
  {
    "job_id": 1574686,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-04-13 20:38:26",
    "company_name": "Insight Global",
    "skills": "ssis"
  },
  {
    "job_id": 1574686,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-04-13 20:38:26",
    "company_name": "Insight Global",
    "skills": "ssrs"
  },
  {
    "job_id": 1210470,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-09-20 16:03:42",
    "company_name": "Convergenz",
    "skills": "sql"
  },
  {
    "job_id": 1210470,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-09-20 16:03:42",
    "company_name": "Convergenz",
    "skills": "r"
  },
  {
    "job_id": 1210470,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-09-20 16:03:42",
    "company_name": "Convergenz",
    "skills": "sas"
  },
  {
    "job_id": 1210470,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-09-20 16:03:42",
    "company_name": "Convergenz",
    "skills": "tableau"
  },
  {
    "job_id": 1210470,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-09-20 16:03:42",
    "company_name": "Convergenz",
    "skills": "power bi"
  },
  {
    "job_id": 1210470,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-09-20 16:03:42",
    "company_name": "Convergenz",
    "skills": "sas"
  },
  {
    "job_id": 1047698,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-03-14 16:45:26",
    "company_name": "Insight Global",
    "skills": "sql"
  },
  {
    "job_id": 1047698,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-03-14 16:45:26",
    "company_name": "Insight Global",
    "skills": "aws"
  },
  {
    "job_id": 991817,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-10-23 16:00:17",
    "company_name": "Get It Recruit - Finance",
    "skills": "excel"
  },
  {
    "job_id": 1814437,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-08-18 17:00:55",
    "company_name": "Get It Recruit - Real Estate",
    "skills": "sql"
  },
  {
    "job_id": 1814437,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-08-18 17:00:55",
    "company_name": "Get It Recruit - Real Estate",
    "skills": "python"
  },
  {
    "job_id": 1814437,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-08-18 17:00:55",
    "company_name": "Get It Recruit - Real Estate",
    "skills": "r"
  },
  {
    "job_id": 1814437,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-08-18 17:00:55",
    "company_name": "Get It Recruit - Real Estate",
    "skills": "tableau"
  },
  {
    "job_id": 1814437,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-08-18 17:00:55",
    "company_name": "Get It Recruit - Real Estate",
    "skills": "power bi"
  },
  {
    "job_id": 409831,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-12-21 08:00:00",
    "company_name": "Trinity Solar Careers",
    "skills": "sql"
  },
  {
    "job_id": 409831,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-12-21 08:00:00",
    "company_name": "Trinity Solar Careers",
    "skills": "t-sql"
  },
  {
    "job_id": 409831,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-12-21 08:00:00",
    "company_name": "Trinity Solar Careers",
    "skills": "sql server"
  },
  {
    "job_id": 409831,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-12-21 08:00:00",
    "company_name": "Trinity Solar Careers",
    "skills": "excel"
  },
  {
    "job_id": 409831,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-12-21 08:00:00",
    "company_name": "Trinity Solar Careers",
    "skills": "power bi"
  },
  {
    "job_id": 409831,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-12-21 08:00:00",
    "company_name": "Trinity Solar Careers",
    "skills": "dax"
  },
  {
    "job_id": 409831,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-12-21 08:00:00",
    "company_name": "Trinity Solar Careers",
    "skills": "ssis"
  },
  {
    "job_id": 894317,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-12-24 10:00:33",
    "company_name": "Get It Recruit - Transportation",
    "skills": "sql"
  },
  {
    "job_id": 894317,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-12-24 10:00:33",
    "company_name": "Get It Recruit - Transportation",
    "skills": "python"
  },
  {
    "job_id": 480243,
    "role_name": "Data Analyst - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-01-06 20:01:36",
    "company_name": "Cava Connect",
    "skills": "sql"
  },
  {
    "job_id": 480243,
    "role_name": "Data Analyst - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-01-06 20:01:36",
    "company_name": "Cava Connect",
    "skills": "python"
  },
  {
    "job_id": 480243,
    "role_name": "Data Analyst - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-01-06 20:01:36",
    "company_name": "Cava Connect",
    "skills": "vba"
  },
  {
    "job_id": 480243,
    "role_name": "Data Analyst - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-01-06 20:01:36",
    "company_name": "Cava Connect",
    "skills": "excel"
  },
  {
    "job_id": 480243,
    "role_name": "Data Analyst - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-01-06 20:01:36",
    "company_name": "Cava Connect",
    "skills": "power bi"
  },
  {
    "job_id": 480243,
    "role_name": "Data Analyst - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-01-06 20:01:36",
    "company_name": "Cava Connect",
    "skills": "dax"
  },
  {
    "job_id": 480243,
    "role_name": "Data Analyst - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-01-06 20:01:36",
    "company_name": "Cava Connect",
    "skills": "ssis"
  },
  {
    "job_id": 480243,
    "role_name": "Data Analyst - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "110000.0",
    "posted_date": "2023-01-06 20:01:36",
    "company_name": "Cava Connect",
    "skills": "ssrs"
  },
  {
    "job_id": 991303,
    "role_name": "EDI Data Analyst/Business Systems Analyst III  (Great Place to...",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "109600.0",
    "posted_date": "2023-06-05 14:02:08",
    "company_name": "Paradigm",
    "skills": "sql"
  },
  {
    "job_id": 991303,
    "role_name": "EDI Data Analyst/Business Systems Analyst III  (Great Place to...",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "109600.0",
    "posted_date": "2023-06-05 14:02:08",
    "company_name": "Paradigm",
    "skills": "python"
  },
  {
    "job_id": 991303,
    "role_name": "EDI Data Analyst/Business Systems Analyst III  (Great Place to...",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "109600.0",
    "posted_date": "2023-06-05 14:02:08",
    "company_name": "Paradigm",
    "skills": "java"
  },
  {
    "job_id": 991303,
    "role_name": "EDI Data Analyst/Business Systems Analyst III  (Great Place to...",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "109600.0",
    "posted_date": "2023-06-05 14:02:08",
    "company_name": "Paradigm",
    "skills": "shell"
  },
  {
    "job_id": 991303,
    "role_name": "EDI Data Analyst/Business Systems Analyst III  (Great Place to...",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "109600.0",
    "posted_date": "2023-06-05 14:02:08",
    "company_name": "Paradigm",
    "skills": "javascript"
  },
  {
    "job_id": 991303,
    "role_name": "EDI Data Analyst/Business Systems Analyst III  (Great Place to...",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "109600.0",
    "posted_date": "2023-06-05 14:02:08",
    "company_name": "Paradigm",
    "skills": "bash"
  },
  {
    "job_id": 991303,
    "role_name": "EDI Data Analyst/Business Systems Analyst III  (Great Place to...",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "109600.0",
    "posted_date": "2023-06-05 14:02:08",
    "company_name": "Paradigm",
    "skills": "powershell"
  },
  {
    "job_id": 991303,
    "role_name": "EDI Data Analyst/Business Systems Analyst III  (Great Place to...",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "109600.0",
    "posted_date": "2023-06-05 14:02:08",
    "company_name": "Paradigm",
    "skills": "sql server"
  },
  {
    "job_id": 991303,
    "role_name": "EDI Data Analyst/Business Systems Analyst III  (Great Place to...",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "109600.0",
    "posted_date": "2023-06-05 14:02:08",
    "company_name": "Paradigm",
    "skills": "db2"
  },
  {
    "job_id": 991303,
    "role_name": "EDI Data Analyst/Business Systems Analyst III  (Great Place to...",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "109600.0",
    "posted_date": "2023-06-05 14:02:08",
    "company_name": "Paradigm",
    "skills": "oracle"
  },
  {
    "job_id": 991303,
    "role_name": "EDI Data Analyst/Business Systems Analyst III  (Great Place to...",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "109600.0",
    "posted_date": "2023-06-05 14:02:08",
    "company_name": "Paradigm",
    "skills": "flow"
  },
  {
    "job_id": 600392,
    "role_name": "REMOTE PowerBI Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "107500.0",
    "posted_date": "2023-04-04 17:05:54",
    "company_name": "Insight Global",
    "skills": "sql"
  },
  {
    "job_id": 1795029,
    "role_name": "Data Analyst - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "107500.0",
    "posted_date": "2023-09-20 09:01:27",
    "company_name": "Dice",
    "skills": "sql"
  },
  {
    "job_id": 1795029,
    "role_name": "Data Analyst - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "107500.0",
    "posted_date": "2023-09-20 09:01:27",
    "company_name": "Dice",
    "skills": "python"
  },
  {
    "job_id": 1795029,
    "role_name": "Data Analyst - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "107500.0",
    "posted_date": "2023-09-20 09:01:27",
    "company_name": "Dice",
    "skills": "power bi"
  },
  {
    "job_id": 1795029,
    "role_name": "Data Analyst - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "107500.0",
    "posted_date": "2023-09-20 09:01:27",
    "company_name": "Dice",
    "skills": "sap"
  },
  {
    "job_id": 1026200,
    "role_name": "Data Analyst, Finance and Accounting (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "107500.0",
    "posted_date": "2023-03-24 03:00:00",
    "company_name": "Rhino",
    "skills": "sql"
  },
  {
    "job_id": 1026200,
    "role_name": "Data Analyst, Finance and Accounting (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "107500.0",
    "posted_date": "2023-03-24 03:00:00",
    "company_name": "Rhino",
    "skills": "bigquery"
  },
  {
    "job_id": 1026200,
    "role_name": "Data Analyst, Finance and Accounting (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "107500.0",
    "posted_date": "2023-03-24 03:00:00",
    "company_name": "Rhino",
    "skills": "excel"
  },
  {
    "job_id": 65900,
    "role_name": "Data and Process Modeling Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "107500.0",
    "posted_date": "2023-12-30 13:59:59",
    "company_name": "Get It Recruit - Hospitality",
    "skills": "excel"
  },
  {
    "job_id": 65900,
    "role_name": "Data and Process Modeling Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "107500.0",
    "posted_date": "2023-12-30 13:59:59",
    "company_name": "Get It Recruit - Hospitality",
    "skills": "powerpoint"
  },
  {
    "job_id": 255533,
    "role_name": "IT Data Analyst - Remote | WFH",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "107500.0",
    "posted_date": "2023-10-06 14:59:57",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 255533,
    "role_name": "IT Data Analyst - Remote | WFH",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "107500.0",
    "posted_date": "2023-10-06 14:59:57",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "python"
  },
  {
    "job_id": 255533,
    "role_name": "IT Data Analyst - Remote | WFH",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "107500.0",
    "posted_date": "2023-10-06 14:59:57",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "r"
  },
  {
    "job_id": 255533,
    "role_name": "IT Data Analyst - Remote | WFH",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "107500.0",
    "posted_date": "2023-10-06 14:59:57",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "html"
  },
  {
    "job_id": 255533,
    "role_name": "IT Data Analyst - Remote | WFH",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "107500.0",
    "posted_date": "2023-10-06 14:59:57",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql server"
  },
  {
    "job_id": 255533,
    "role_name": "IT Data Analyst - Remote | WFH",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "107500.0",
    "posted_date": "2023-10-06 14:59:57",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "azure"
  },
  {
    "job_id": 255533,
    "role_name": "IT Data Analyst - Remote | WFH",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "107500.0",
    "posted_date": "2023-10-06 14:59:57",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "aws"
  },
  {
    "job_id": 255533,
    "role_name": "IT Data Analyst - Remote | WFH",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "107500.0",
    "posted_date": "2023-10-06 14:59:57",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "excel"
  },
  {
    "job_id": 255533,
    "role_name": "IT Data Analyst - Remote | WFH",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "107500.0",
    "posted_date": "2023-10-06 14:59:57",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "tableau"
  },
  {
    "job_id": 255533,
    "role_name": "IT Data Analyst - Remote | WFH",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "107500.0",
    "posted_date": "2023-10-06 14:59:57",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "power bi"
  },
  {
    "job_id": 1119269,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "107500.0",
    "posted_date": "2023-08-28 02:01:03",
    "company_name": "CODING DOJO INC.",
    "skills": "sql"
  },
  {
    "job_id": 1119269,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "107500.0",
    "posted_date": "2023-08-28 02:01:03",
    "company_name": "CODING DOJO INC.",
    "skills": "python"
  },
  {
    "job_id": 1119269,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "107500.0",
    "posted_date": "2023-08-28 02:01:03",
    "company_name": "CODING DOJO INC.",
    "skills": "r"
  },
  {
    "job_id": 1119269,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "107500.0",
    "posted_date": "2023-08-28 02:01:03",
    "company_name": "CODING DOJO INC.",
    "skills": "sas"
  },
  {
    "job_id": 1119269,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "107500.0",
    "posted_date": "2023-08-28 02:01:03",
    "company_name": "CODING DOJO INC.",
    "skills": "hadoop"
  },
  {
    "job_id": 1119269,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "107500.0",
    "posted_date": "2023-08-28 02:01:03",
    "company_name": "CODING DOJO INC.",
    "skills": "excel"
  },
  {
    "job_id": 1119269,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "107500.0",
    "posted_date": "2023-08-28 02:01:03",
    "company_name": "CODING DOJO INC.",
    "skills": "tableau"
  },
  {
    "job_id": 1119269,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "107500.0",
    "posted_date": "2023-08-28 02:01:03",
    "company_name": "CODING DOJO INC.",
    "skills": "power bi"
  },
  {
    "job_id": 1119269,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "107500.0",
    "posted_date": "2023-08-28 02:01:03",
    "company_name": "CODING DOJO INC.",
    "skills": "sas"
  },
  {
    "job_id": 1119269,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "107500.0",
    "posted_date": "2023-08-28 02:01:03",
    "company_name": "CODING DOJO INC.",
    "skills": "word"
  },
  {
    "job_id": 1119269,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "107500.0",
    "posted_date": "2023-08-28 02:01:03",
    "company_name": "CODING DOJO INC.",
    "skills": "powerpoint"
  },
  {
    "job_id": 1119269,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "107500.0",
    "posted_date": "2023-08-28 02:01:03",
    "company_name": "CODING DOJO INC.",
    "skills": "outlook"
  },
  {
    "job_id": 107274,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "106562.5",
    "posted_date": "2023-09-05 17:00:45",
    "company_name": "Cherry Bekaert Advisory, LLC",
    "skills": "sql"
  },
  {
    "job_id": 107274,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "106562.5",
    "posted_date": "2023-09-05 17:00:45",
    "company_name": "Cherry Bekaert Advisory, LLC",
    "skills": "python"
  },
  {
    "job_id": 107274,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "106562.5",
    "posted_date": "2023-09-05 17:00:45",
    "company_name": "Cherry Bekaert Advisory, LLC",
    "skills": "r"
  },
  {
    "job_id": 107274,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "106562.5",
    "posted_date": "2023-09-05 17:00:45",
    "company_name": "Cherry Bekaert Advisory, LLC",
    "skills": "pandas"
  },
  {
    "job_id": 107274,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "106562.5",
    "posted_date": "2023-09-05 17:00:45",
    "company_name": "Cherry Bekaert Advisory, LLC",
    "skills": "numpy"
  },
  {
    "job_id": 107274,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "106562.5",
    "posted_date": "2023-09-05 17:00:45",
    "company_name": "Cherry Bekaert Advisory, LLC",
    "skills": "scikit-learn"
  },
  {
    "job_id": 107274,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "106562.5",
    "posted_date": "2023-09-05 17:00:45",
    "company_name": "Cherry Bekaert Advisory, LLC",
    "skills": "tableau"
  },
  {
    "job_id": 107274,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "106562.5",
    "posted_date": "2023-09-05 17:00:45",
    "company_name": "Cherry Bekaert Advisory, LLC",
    "skills": "power bi"
  },
  {
    "job_id": 107274,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "106562.5",
    "posted_date": "2023-09-05 17:00:45",
    "company_name": "Cherry Bekaert Advisory, LLC",
    "skills": "alteryx"
  },
  {
    "job_id": 55833,
    "role_name": "Data Governance Analyst II - Frameworks, Standards, & Policies",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "106479.0",
    "posted_date": "2023-08-03 11:02:09",
    "company_name": "Edward Jones",
    "skills": "vba"
  },
  {
    "job_id": 55833,
    "role_name": "Data Governance Analyst II - Frameworks, Standards, & Policies",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "106479.0",
    "posted_date": "2023-08-03 11:02:09",
    "company_name": "Edward Jones",
    "skills": "excel"
  },
  {
    "job_id": 55833,
    "role_name": "Data Governance Analyst II - Frameworks, Standards, & Policies",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "106479.0",
    "posted_date": "2023-08-03 11:02:09",
    "company_name": "Edward Jones",
    "skills": "word"
  },
  {
    "job_id": 55833,
    "role_name": "Data Governance Analyst II - Frameworks, Standards, & Policies",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "106479.0",
    "posted_date": "2023-08-03 11:02:09",
    "company_name": "Edward Jones",
    "skills": "powerpoint"
  },
  {
    "job_id": 228239,
    "role_name": "Data Analyst II - Firm Analytics",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "106479.0",
    "posted_date": "2023-11-15 08:02:28",
    "company_name": "Edward Jones",
    "skills": "sql"
  },
  {
    "job_id": 228239,
    "role_name": "Data Analyst II - Firm Analytics",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "106479.0",
    "posted_date": "2023-11-15 08:02:28",
    "company_name": "Edward Jones",
    "skills": "python"
  },
  {
    "job_id": 228239,
    "role_name": "Data Analyst II - Firm Analytics",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "106479.0",
    "posted_date": "2023-11-15 08:02:28",
    "company_name": "Edward Jones",
    "skills": "r"
  },
  {
    "job_id": 228239,
    "role_name": "Data Analyst II - Firm Analytics",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "106479.0",
    "posted_date": "2023-11-15 08:02:28",
    "company_name": "Edward Jones",
    "skills": "sas"
  },
  {
    "job_id": 228239,
    "role_name": "Data Analyst II - Firm Analytics",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "106479.0",
    "posted_date": "2023-11-15 08:02:28",
    "company_name": "Edward Jones",
    "skills": "oracle"
  },
  {
    "job_id": 228239,
    "role_name": "Data Analyst II - Firm Analytics",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "106479.0",
    "posted_date": "2023-11-15 08:02:28",
    "company_name": "Edward Jones",
    "skills": "snowflake"
  },
  {
    "job_id": 228239,
    "role_name": "Data Analyst II - Firm Analytics",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "106479.0",
    "posted_date": "2023-11-15 08:02:28",
    "company_name": "Edward Jones",
    "skills": "tableau"
  },
  {
    "job_id": 228239,
    "role_name": "Data Analyst II - Firm Analytics",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "106479.0",
    "posted_date": "2023-11-15 08:02:28",
    "company_name": "Edward Jones",
    "skills": "sas"
  },
  {
    "job_id": 228239,
    "role_name": "Data Analyst II - Firm Analytics",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "106479.0",
    "posted_date": "2023-11-15 08:02:28",
    "company_name": "Edward Jones",
    "skills": "spss"
  },
  {
    "job_id": 617583,
    "role_name": "Data Analyst II - Firm Analytics",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "106479.0",
    "posted_date": "2023-09-04 14:01:59",
    "company_name": "Edward Jones",
    "skills": "sql"
  },
  {
    "job_id": 617583,
    "role_name": "Data Analyst II - Firm Analytics",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "106479.0",
    "posted_date": "2023-09-04 14:01:59",
    "company_name": "Edward Jones",
    "skills": "python"
  },
  {
    "job_id": 617583,
    "role_name": "Data Analyst II - Firm Analytics",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "106479.0",
    "posted_date": "2023-09-04 14:01:59",
    "company_name": "Edward Jones",
    "skills": "r"
  },
  {
    "job_id": 617583,
    "role_name": "Data Analyst II - Firm Analytics",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "106479.0",
    "posted_date": "2023-09-04 14:01:59",
    "company_name": "Edward Jones",
    "skills": "sas"
  },
  {
    "job_id": 617583,
    "role_name": "Data Analyst II - Firm Analytics",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "106479.0",
    "posted_date": "2023-09-04 14:01:59",
    "company_name": "Edward Jones",
    "skills": "oracle"
  },
  {
    "job_id": 617583,
    "role_name": "Data Analyst II - Firm Analytics",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "106479.0",
    "posted_date": "2023-09-04 14:01:59",
    "company_name": "Edward Jones",
    "skills": "snowflake"
  },
  {
    "job_id": 617583,
    "role_name": "Data Analyst II - Firm Analytics",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "106479.0",
    "posted_date": "2023-09-04 14:01:59",
    "company_name": "Edward Jones",
    "skills": "tableau"
  },
  {
    "job_id": 617583,
    "role_name": "Data Analyst II - Firm Analytics",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "106479.0",
    "posted_date": "2023-09-04 14:01:59",
    "company_name": "Edward Jones",
    "skills": "sas"
  },
  {
    "job_id": 617583,
    "role_name": "Data Analyst II - Firm Analytics",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "106479.0",
    "posted_date": "2023-09-04 14:01:59",
    "company_name": "Edward Jones",
    "skills": "spss"
  },
  {
    "job_id": 1454946,
    "role_name": "Market Research & Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "106000.0",
    "posted_date": "2023-08-12 10:00:05",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 1454946,
    "role_name": "Market Research & Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "106000.0",
    "posted_date": "2023-08-12 10:00:05",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "excel"
  },
  {
    "job_id": 1454946,
    "role_name": "Market Research & Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "106000.0",
    "posted_date": "2023-08-12 10:00:05",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "tableau"
  },
  {
    "job_id": 1454946,
    "role_name": "Market Research & Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "106000.0",
    "posted_date": "2023-08-12 10:00:05",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "looker"
  },
  {
    "job_id": 800017,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "106000.0",
    "posted_date": "2023-08-12 09:00:10",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 800017,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "106000.0",
    "posted_date": "2023-08-12 09:00:10",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "python"
  },
  {
    "job_id": 800017,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "106000.0",
    "posted_date": "2023-08-12 09:00:10",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "snowflake"
  },
  {
    "job_id": 800017,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "106000.0",
    "posted_date": "2023-08-12 09:00:10",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "excel"
  },
  {
    "job_id": 800017,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "106000.0",
    "posted_date": "2023-08-12 09:00:10",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "tableau"
  },
  {
    "job_id": 800017,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "106000.0",
    "posted_date": "2023-08-12 09:00:10",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "git"
  },
  {
    "job_id": 426601,
    "role_name": "Product Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "105000.0",
    "posted_date": "2023-06-12 21:00:01",
    "company_name": "Syrup",
    "skills": "sql"
  },
  {
    "job_id": 426601,
    "role_name": "Product Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "105000.0",
    "posted_date": "2023-06-12 21:00:01",
    "company_name": "Syrup",
    "skills": "python"
  },
  {
    "job_id": 426601,
    "role_name": "Product Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "105000.0",
    "posted_date": "2023-06-12 21:00:01",
    "company_name": "Syrup",
    "skills": "r"
  },
  {
    "job_id": 426601,
    "role_name": "Product Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "105000.0",
    "posted_date": "2023-06-12 21:00:01",
    "company_name": "Syrup",
    "skills": "spark"
  },
  {
    "job_id": 426601,
    "role_name": "Product Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "105000.0",
    "posted_date": "2023-06-12 21:00:01",
    "company_name": "Syrup",
    "skills": "hadoop"
  },
  {
    "job_id": 426601,
    "role_name": "Product Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "105000.0",
    "posted_date": "2023-06-12 21:00:01",
    "company_name": "Syrup",
    "skills": "tableau"
  },
  {
    "job_id": 426601,
    "role_name": "Product Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "105000.0",
    "posted_date": "2023-06-12 21:00:01",
    "company_name": "Syrup",
    "skills": "power bi"
  },
  {
    "job_id": 601788,
    "role_name": "Data Visualization Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "105000.0",
    "posted_date": "2023-10-15 08:00:07",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "html"
  },
  {
    "job_id": 601788,
    "role_name": "Data Visualization Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "105000.0",
    "posted_date": "2023-10-15 08:00:07",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "excel"
  },
  {
    "job_id": 601788,
    "role_name": "Data Visualization Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "105000.0",
    "posted_date": "2023-10-15 08:00:07",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "tableau"
  },
  {
    "job_id": 601788,
    "role_name": "Data Visualization Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "105000.0",
    "posted_date": "2023-10-15 08:00:07",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "power bi"
  },
  {
    "job_id": 1069248,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "105000.0",
    "posted_date": "2023-02-09 15:26:09",
    "company_name": "Starr And Associates LLC",
    "skills": "sql"
  },
  {
    "job_id": 1069248,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "105000.0",
    "posted_date": "2023-02-09 15:26:09",
    "company_name": "Starr And Associates LLC",
    "skills": "python"
  },
  {
    "job_id": 1069248,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "105000.0",
    "posted_date": "2023-02-09 15:26:09",
    "company_name": "Starr And Associates LLC",
    "skills": "r"
  },
  {
    "job_id": 1069248,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "105000.0",
    "posted_date": "2023-02-09 15:26:09",
    "company_name": "Starr And Associates LLC",
    "skills": "excel"
  },
  {
    "job_id": 1069248,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "105000.0",
    "posted_date": "2023-02-09 15:26:09",
    "company_name": "Starr And Associates LLC",
    "skills": "tableau"
  },
  {
    "job_id": 1069248,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "105000.0",
    "posted_date": "2023-02-09 15:26:09",
    "company_name": "Starr And Associates LLC",
    "skills": "qlik"
  },
  {
    "job_id": 936268,
    "role_name": "Marketing Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "105000.0",
    "posted_date": "2023-06-29 19:01:21",
    "company_name": "Syndicatebleu",
    "skills": "sql"
  },
  {
    "job_id": 936268,
    "role_name": "Marketing Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "105000.0",
    "posted_date": "2023-06-29 19:01:21",
    "company_name": "Syndicatebleu",
    "skills": "javascript"
  },
  {
    "job_id": 936268,
    "role_name": "Marketing Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "105000.0",
    "posted_date": "2023-06-29 19:01:21",
    "company_name": "Syndicatebleu",
    "skills": "html"
  },
  {
    "job_id": 936268,
    "role_name": "Marketing Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "105000.0",
    "posted_date": "2023-06-29 19:01:21",
    "company_name": "Syndicatebleu",
    "skills": "excel"
  },
  {
    "job_id": 936268,
    "role_name": "Marketing Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "105000.0",
    "posted_date": "2023-06-29 19:01:21",
    "company_name": "Syndicatebleu",
    "skills": "looker"
  },
  {
    "job_id": 1344229,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "105000.0",
    "posted_date": "2023-10-23 13:52:28",
    "company_name": "Vista Global Solutions, LLC",
    "skills": "sql"
  },
  {
    "job_id": 1344229,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "105000.0",
    "posted_date": "2023-10-23 13:52:28",
    "company_name": "Vista Global Solutions, LLC",
    "skills": "python"
  },
  {
    "job_id": 1344229,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "105000.0",
    "posted_date": "2023-10-23 13:52:28",
    "company_name": "Vista Global Solutions, LLC",
    "skills": "r"
  },
  {
    "job_id": 1344229,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "105000.0",
    "posted_date": "2023-10-23 13:52:28",
    "company_name": "Vista Global Solutions, LLC",
    "skills": "aws"
  },
  {
    "job_id": 1344229,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "105000.0",
    "posted_date": "2023-10-23 13:52:28",
    "company_name": "Vista Global Solutions, LLC",
    "skills": "redshift"
  },
  {
    "job_id": 1344229,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "105000.0",
    "posted_date": "2023-10-23 13:52:28",
    "company_name": "Vista Global Solutions, LLC",
    "skills": "excel"
  },
  {
    "job_id": 1344229,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "105000.0",
    "posted_date": "2023-10-23 13:52:28",
    "company_name": "Vista Global Solutions, LLC",
    "skills": "tableau"
  },
  {
    "job_id": 1344229,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "105000.0",
    "posted_date": "2023-10-23 13:52:28",
    "company_name": "Vista Global Solutions, LLC",
    "skills": "qlik"
  },
  {
    "job_id": 1309967,
    "role_name": "Sr Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "105000.0",
    "posted_date": "2023-04-23 13:00:14",
    "company_name": "CyberCoders",
    "skills": "sql"
  },
  {
    "job_id": 1309967,
    "role_name": "Sr Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "105000.0",
    "posted_date": "2023-04-23 13:00:14",
    "company_name": "CyberCoders",
    "skills": "oracle"
  },
  {
    "job_id": 1309967,
    "role_name": "Sr Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "105000.0",
    "posted_date": "2023-04-23 13:00:14",
    "company_name": "CyberCoders",
    "skills": "excel"
  },
  {
    "job_id": 1309967,
    "role_name": "Sr Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "105000.0",
    "posted_date": "2023-04-23 13:00:14",
    "company_name": "CyberCoders",
    "skills": "tableau"
  },
  {
    "job_id": 1091932,
    "role_name": "Healthcare Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "105000.0",
    "posted_date": "2023-11-24 09:00:39",
    "company_name": "Get It Recruit - Healthcare",
    "skills": "sql"
  },
  {
    "job_id": 1091932,
    "role_name": "Healthcare Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "105000.0",
    "posted_date": "2023-11-24 09:00:39",
    "company_name": "Get It Recruit - Healthcare",
    "skills": "python"
  },
  {
    "job_id": 1091932,
    "role_name": "Healthcare Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "105000.0",
    "posted_date": "2023-11-24 09:00:39",
    "company_name": "Get It Recruit - Healthcare",
    "skills": "tableau"
  },
  {
    "job_id": 1091932,
    "role_name": "Healthcare Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "105000.0",
    "posted_date": "2023-11-24 09:00:39",
    "company_name": "Get It Recruit - Healthcare",
    "skills": "power bi"
  },
  {
    "job_id": 909000,
    "role_name": "Associate Director, Data Analysis",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "105000.0",
    "posted_date": "2023-01-27 16:59:59",
    "company_name": "EL Education (Formerly Expeditionary Learning)",
    "skills": "r"
  },
  {
    "job_id": 909000,
    "role_name": "Associate Director, Data Analysis",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "105000.0",
    "posted_date": "2023-01-27 16:59:59",
    "company_name": "EL Education (Formerly Expeditionary Learning)",
    "skills": "tableau"
  },
  {
    "job_id": 909000,
    "role_name": "Associate Director, Data Analysis",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "105000.0",
    "posted_date": "2023-01-27 16:59:59",
    "company_name": "EL Education (Formerly Expeditionary Learning)",
    "skills": "word"
  },
  {
    "job_id": 371104,
    "role_name": "Clinical Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "105000.0",
    "posted_date": "2023-01-23 22:01:31",
    "company_name": "Modis",
    "skills": "sql"
  },
  {
    "job_id": 371104,
    "role_name": "Clinical Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "105000.0",
    "posted_date": "2023-01-23 22:01:31",
    "company_name": "Modis",
    "skills": "azure"
  },
  {
    "job_id": 748403,
    "role_name": "Sales Comp Data Analyst (Remote, U.S.)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "104300.0",
    "posted_date": "2023-07-14 06:00:11",
    "company_name": "Pitney Bowes",
    "skills": "go"
  },
  {
    "job_id": 748403,
    "role_name": "Sales Comp Data Analyst (Remote, U.S.)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "104300.0",
    "posted_date": "2023-07-14 06:00:11",
    "company_name": "Pitney Bowes",
    "skills": "excel"
  },
  {
    "job_id": 748403,
    "role_name": "Sales Comp Data Analyst (Remote, U.S.)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "104300.0",
    "posted_date": "2023-07-14 06:00:11",
    "company_name": "Pitney Bowes",
    "skills": "tableau"
  },
  {
    "job_id": 748403,
    "role_name": "Sales Comp Data Analyst (Remote, U.S.)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "104300.0",
    "posted_date": "2023-07-14 06:00:11",
    "company_name": "Pitney Bowes",
    "skills": "power bi"
  },
  {
    "job_id": 380744,
    "role_name": "Health Information Management Data Analyst III",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "104106.5",
    "posted_date": "2023-06-06 20:00:52",
    "company_name": "Health Plan of San Mateo",
    "skills": "sas"
  },
  {
    "job_id": 380744,
    "role_name": "Health Information Management Data Analyst III",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "104106.5",
    "posted_date": "2023-06-06 20:00:52",
    "company_name": "Health Plan of San Mateo",
    "skills": "excel"
  },
  {
    "job_id": 380744,
    "role_name": "Health Information Management Data Analyst III",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "104106.5",
    "posted_date": "2023-06-06 20:00:52",
    "company_name": "Health Plan of San Mateo",
    "skills": "sas"
  },
  {
    "job_id": 380744,
    "role_name": "Health Information Management Data Analyst III",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "104106.5",
    "posted_date": "2023-06-06 20:00:52",
    "company_name": "Health Plan of San Mateo",
    "skills": "word"
  },
  {
    "job_id": 380744,
    "role_name": "Health Information Management Data Analyst III",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "104106.5",
    "posted_date": "2023-06-06 20:00:52",
    "company_name": "Health Plan of San Mateo",
    "skills": "spreadsheet"
  },
  {
    "job_id": 380744,
    "role_name": "Health Information Management Data Analyst III",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "104106.5",
    "posted_date": "2023-06-06 20:00:52",
    "company_name": "Health Plan of San Mateo",
    "skills": "powerpoint"
  },
  {
    "job_id": 380744,
    "role_name": "Health Information Management Data Analyst III",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "104106.5",
    "posted_date": "2023-06-06 20:00:52",
    "company_name": "Health Plan of San Mateo",
    "skills": "outlook"
  },
  {
    "job_id": 909351,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "104000.0",
    "posted_date": "2023-12-04 09:01:13",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 909351,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "104000.0",
    "posted_date": "2023-12-04 09:01:13",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "python"
  },
  {
    "job_id": 909351,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "104000.0",
    "posted_date": "2023-12-04 09:01:13",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "r"
  },
  {
    "job_id": 909351,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "104000.0",
    "posted_date": "2023-12-04 09:01:13",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "javascript"
  },
  {
    "job_id": 909351,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "104000.0",
    "posted_date": "2023-12-04 09:01:13",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "c++"
  },
  {
    "job_id": 909351,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "104000.0",
    "posted_date": "2023-12-04 09:01:13",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "snowflake"
  },
  {
    "job_id": 909351,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "104000.0",
    "posted_date": "2023-12-04 09:01:13",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "excel"
  },
  {
    "job_id": 909351,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "104000.0",
    "posted_date": "2023-12-04 09:01:13",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "tableau"
  },
  {
    "job_id": 909351,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "104000.0",
    "posted_date": "2023-12-04 09:01:13",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "looker"
  },
  {
    "job_id": 909351,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "104000.0",
    "posted_date": "2023-12-04 09:01:13",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "qlik"
  },
  {
    "job_id": 909351,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "104000.0",
    "posted_date": "2023-12-04 09:01:13",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "powerpoint"
  },
  {
    "job_id": 1559111,
    "role_name": "Healthcare Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "103500.0",
    "posted_date": "2023-12-15 09:01:01",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 1679633,
    "role_name": "Data Wrangling and Visualization Manager",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "103000.0",
    "posted_date": "2023-12-27 13:39:49",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 1679633,
    "role_name": "Data Wrangling and Visualization Manager",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "103000.0",
    "posted_date": "2023-12-27 13:39:49",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "python"
  },
  {
    "job_id": 1679633,
    "role_name": "Data Wrangling and Visualization Manager",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "103000.0",
    "posted_date": "2023-12-27 13:39:49",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "azure"
  },
  {
    "job_id": 1679633,
    "role_name": "Data Wrangling and Visualization Manager",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "103000.0",
    "posted_date": "2023-12-27 13:39:49",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "databricks"
  },
  {
    "job_id": 1679633,
    "role_name": "Data Wrangling and Visualization Manager",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "103000.0",
    "posted_date": "2023-12-27 13:39:49",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "aws"
  },
  {
    "job_id": 1679633,
    "role_name": "Data Wrangling and Visualization Manager",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "103000.0",
    "posted_date": "2023-12-27 13:39:49",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "spark"
  },
  {
    "job_id": 707689,
    "role_name": "Epic Chronicles Database Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "103000.0",
    "posted_date": "2023-11-23 09:01:46",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 1667594,
    "role_name": "Data Integration Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "103000.0",
    "posted_date": "2023-04-17 20:00:52",
    "company_name": "AIDS Healthcare Foundation",
    "skills": "sql"
  },
  {
    "job_id": 1667594,
    "role_name": "Data Integration Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "103000.0",
    "posted_date": "2023-04-17 20:00:52",
    "company_name": "AIDS Healthcare Foundation",
    "skills": "python"
  },
  {
    "job_id": 1667594,
    "role_name": "Data Integration Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "103000.0",
    "posted_date": "2023-04-17 20:00:52",
    "company_name": "AIDS Healthcare Foundation",
    "skills": "r"
  },
  {
    "job_id": 1667594,
    "role_name": "Data Integration Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "103000.0",
    "posted_date": "2023-04-17 20:00:52",
    "company_name": "AIDS Healthcare Foundation",
    "skills": "t-sql"
  },
  {
    "job_id": 1667594,
    "role_name": "Data Integration Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "103000.0",
    "posted_date": "2023-04-17 20:00:52",
    "company_name": "AIDS Healthcare Foundation",
    "skills": "sql server"
  },
  {
    "job_id": 1667594,
    "role_name": "Data Integration Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "103000.0",
    "posted_date": "2023-04-17 20:00:52",
    "company_name": "AIDS Healthcare Foundation",
    "skills": "oracle"
  },
  {
    "job_id": 1667594,
    "role_name": "Data Integration Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "103000.0",
    "posted_date": "2023-04-17 20:00:52",
    "company_name": "AIDS Healthcare Foundation",
    "skills": "unix"
  },
  {
    "job_id": 1667594,
    "role_name": "Data Integration Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "103000.0",
    "posted_date": "2023-04-17 20:00:52",
    "company_name": "AIDS Healthcare Foundation",
    "skills": "windows"
  },
  {
    "job_id": 1667594,
    "role_name": "Data Integration Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "103000.0",
    "posted_date": "2023-04-17 20:00:52",
    "company_name": "AIDS Healthcare Foundation",
    "skills": "tableau"
  },
  {
    "job_id": 1667594,
    "role_name": "Data Integration Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "103000.0",
    "posted_date": "2023-04-17 20:00:52",
    "company_name": "AIDS Healthcare Foundation",
    "skills": "ssis"
  },
  {
    "job_id": 1667594,
    "role_name": "Data Integration Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "103000.0",
    "posted_date": "2023-04-17 20:00:52",
    "company_name": "AIDS Healthcare Foundation",
    "skills": "ssrs"
  },
  {
    "job_id": 535535,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "102500.0",
    "posted_date": "2023-04-05 15:01:31",
    "company_name": "Orion Groups",
    "skills": "python"
  },
  {
    "job_id": 535535,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "102500.0",
    "posted_date": "2023-04-05 15:01:31",
    "company_name": "Orion Groups",
    "skills": "bash"
  },
  {
    "job_id": 535535,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "102500.0",
    "posted_date": "2023-04-05 15:01:31",
    "company_name": "Orion Groups",
    "skills": "gcp"
  },
  {
    "job_id": 535535,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "102500.0",
    "posted_date": "2023-04-05 15:01:31",
    "company_name": "Orion Groups",
    "skills": "spark"
  },
  {
    "job_id": 535535,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "102500.0",
    "posted_date": "2023-04-05 15:01:31",
    "company_name": "Orion Groups",
    "skills": "hadoop"
  },
  {
    "job_id": 535535,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "102500.0",
    "posted_date": "2023-04-05 15:01:31",
    "company_name": "Orion Groups",
    "skills": "jenkins"
  },
  {
    "job_id": 535535,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "102500.0",
    "posted_date": "2023-04-05 15:01:31",
    "company_name": "Orion Groups",
    "skills": "flow"
  },
  {
    "job_id": 535535,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "102500.0",
    "posted_date": "2023-04-05 15:01:31",
    "company_name": "Orion Groups",
    "skills": "github"
  },
  {
    "job_id": 535535,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "102500.0",
    "posted_date": "2023-04-05 15:01:31",
    "company_name": "Orion Groups",
    "skills": "jira"
  },
  {
    "job_id": 535535,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "102500.0",
    "posted_date": "2023-04-05 15:01:31",
    "company_name": "Orion Groups",
    "skills": "confluence"
  },
  {
    "job_id": 523374,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "102500.0",
    "posted_date": "2023-06-06 15:01:10",
    "company_name": "Insight Global",
    "skills": "sql"
  },
  {
    "job_id": 523374,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "102500.0",
    "posted_date": "2023-06-06 15:01:10",
    "company_name": "Insight Global",
    "skills": "javascript"
  },
  {
    "job_id": 523374,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "102500.0",
    "posted_date": "2023-06-06 15:01:10",
    "company_name": "Insight Global",
    "skills": "tableau"
  },
  {
    "job_id": 949643,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "102500.0",
    "posted_date": "2023-06-25 08:23:34",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 949643,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "102500.0",
    "posted_date": "2023-06-25 08:23:34",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "tableau"
  },
  {
    "job_id": 949643,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "102500.0",
    "posted_date": "2023-06-25 08:23:34",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "power bi"
  },
  {
    "job_id": 1277458,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "102250.0",
    "posted_date": "2023-09-20 22:00:41",
    "company_name": "ZipRecruiter",
    "skills": "sql"
  },
  {
    "job_id": 1277458,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "102250.0",
    "posted_date": "2023-09-20 22:00:41",
    "company_name": "ZipRecruiter",
    "skills": "python"
  },
  {
    "job_id": 1378977,
    "role_name": "Remote Data Analyst III",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "102000.0",
    "posted_date": "2023-04-15 08:46:46",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 1378977,
    "role_name": "Remote Data Analyst III",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "102000.0",
    "posted_date": "2023-04-15 08:46:46",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "excel"
  },
  {
    "job_id": 1526567,
    "role_name": "Data Analyst - Healthcare Industry (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "102000.0",
    "posted_date": "2023-04-21 08:00:05",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 1526567,
    "role_name": "Data Analyst - Healthcare Industry (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "102000.0",
    "posted_date": "2023-04-21 08:00:05",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "excel"
  },
  {
    "job_id": 4420,
    "role_name": "Senior System/Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "102000.0",
    "posted_date": "2023-11-04 09:00:13",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 4420,
    "role_name": "Senior System/Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "102000.0",
    "posted_date": "2023-11-04 09:00:13",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "python"
  },
  {
    "job_id": 4420,
    "role_name": "Senior System/Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "102000.0",
    "posted_date": "2023-11-04 09:00:13",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "aws"
  },
  {
    "job_id": 4420,
    "role_name": "Senior System/Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "102000.0",
    "posted_date": "2023-11-04 09:00:13",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "redshift"
  },
  {
    "job_id": 4420,
    "role_name": "Senior System/Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "102000.0",
    "posted_date": "2023-11-04 09:00:13",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "oracle"
  },
  {
    "job_id": 4420,
    "role_name": "Senior System/Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "102000.0",
    "posted_date": "2023-11-04 09:00:13",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "tableau"
  },
  {
    "job_id": 1440,
    "role_name": "Data Analyst - Empowering Insights for a Healthier Future",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "101500.0",
    "posted_date": "2023-07-15 09:01:03",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 1440,
    "role_name": "Data Analyst - Empowering Insights for a Healthier Future",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "101500.0",
    "posted_date": "2023-07-15 09:01:03",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "excel"
  },
  {
    "job_id": 1234973,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "101500.0",
    "posted_date": "2023-07-09 10:00:11",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 1234973,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "101500.0",
    "posted_date": "2023-07-09 10:00:11",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "hadoop"
  },
  {
    "job_id": 1234973,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "101500.0",
    "posted_date": "2023-07-09 10:00:11",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "tableau"
  },
  {
    "job_id": 1234973,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "101500.0",
    "posted_date": "2023-07-09 10:00:11",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "jira"
  },
  {
    "job_id": 1234973,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "101500.0",
    "posted_date": "2023-07-09 10:00:11",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "confluence"
  },
  {
    "job_id": 686507,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "101500.0",
    "posted_date": "2023-07-06 09:02:07",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 686507,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "101500.0",
    "posted_date": "2023-07-06 09:02:07",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "python"
  },
  {
    "job_id": 686507,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "101500.0",
    "posted_date": "2023-07-06 09:02:07",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "r"
  },
  {
    "job_id": 686507,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "101500.0",
    "posted_date": "2023-07-06 09:02:07",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "azure"
  },
  {
    "job_id": 1519017,
    "role_name": "Sr Supplemental Data Analyst - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100400.0",
    "posted_date": "2023-02-27 12:01:00",
    "company_name": "UnitedHealth Group",
    "skills": "sql"
  },
  {
    "job_id": 1519017,
    "role_name": "Sr Supplemental Data Analyst - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100400.0",
    "posted_date": "2023-02-27 12:01:00",
    "company_name": "UnitedHealth Group",
    "skills": "excel"
  },
  {
    "job_id": 1519017,
    "role_name": "Sr Supplemental Data Analyst - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100400.0",
    "posted_date": "2023-02-27 12:01:00",
    "company_name": "UnitedHealth Group",
    "skills": "word"
  },
  {
    "job_id": 1519017,
    "role_name": "Sr Supplemental Data Analyst - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100400.0",
    "posted_date": "2023-02-27 12:01:00",
    "company_name": "UnitedHealth Group",
    "skills": "powerpoint"
  },
  {
    "job_id": 1519017,
    "role_name": "Sr Supplemental Data Analyst - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100400.0",
    "posted_date": "2023-02-27 12:01:00",
    "company_name": "UnitedHealth Group",
    "skills": "outlook"
  },
  {
    "job_id": 1519017,
    "role_name": "Sr Supplemental Data Analyst - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100400.0",
    "posted_date": "2023-02-27 12:01:00",
    "company_name": "UnitedHealth Group",
    "skills": "ms access"
  },
  {
    "job_id": 1519017,
    "role_name": "Sr Supplemental Data Analyst - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100400.0",
    "posted_date": "2023-02-27 12:01:00",
    "company_name": "UnitedHealth Group",
    "skills": "visio"
  },
  {
    "job_id": 838504,
    "role_name": "Data Analyst 2 - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100400.0",
    "posted_date": "2023-02-26 01:01:04",
    "company_name": "Optum",
    "skills": "sql"
  },
  {
    "job_id": 838504,
    "role_name": "Data Analyst 2 - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100400.0",
    "posted_date": "2023-02-26 01:01:04",
    "company_name": "Optum",
    "skills": "c#"
  },
  {
    "job_id": 838504,
    "role_name": "Data Analyst 2 - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100400.0",
    "posted_date": "2023-02-26 01:01:04",
    "company_name": "Optum",
    "skills": "sql server"
  },
  {
    "job_id": 838504,
    "role_name": "Data Analyst 2 - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100400.0",
    "posted_date": "2023-02-26 01:01:04",
    "company_name": "Optum",
    "skills": "ssis"
  },
  {
    "job_id": 838504,
    "role_name": "Data Analyst 2 - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100400.0",
    "posted_date": "2023-02-26 01:01:04",
    "company_name": "Optum",
    "skills": "ssrs"
  },
  {
    "job_id": 838504,
    "role_name": "Data Analyst 2 - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100400.0",
    "posted_date": "2023-02-26 01:01:04",
    "company_name": "Optum",
    "skills": "github"
  },
  {
    "job_id": 136192,
    "role_name": "Healthcare Data Analyst- Hybrid",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100400.0",
    "posted_date": "2023-11-27 07:01:02",
    "company_name": "UnitedHealth Group",
    "skills": "sas"
  },
  {
    "job_id": 136192,
    "role_name": "Healthcare Data Analyst- Hybrid",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100400.0",
    "posted_date": "2023-11-27 07:01:02",
    "company_name": "UnitedHealth Group",
    "skills": "go"
  },
  {
    "job_id": 136192,
    "role_name": "Healthcare Data Analyst- Hybrid",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100400.0",
    "posted_date": "2023-11-27 07:01:02",
    "company_name": "UnitedHealth Group",
    "skills": "sas"
  },
  {
    "job_id": 1514995,
    "role_name": "Data analyst remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100400.0",
    "posted_date": "2023-12-23 23:40:47",
    "company_name": "UnitedHealth Group",
    "skills": "python"
  },
  {
    "job_id": 1514995,
    "role_name": "Data analyst remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100400.0",
    "posted_date": "2023-12-23 23:40:47",
    "company_name": "UnitedHealth Group",
    "skills": "snowflake"
  },
  {
    "job_id": 1514995,
    "role_name": "Data analyst remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100400.0",
    "posted_date": "2023-12-23 23:40:47",
    "company_name": "UnitedHealth Group",
    "skills": "excel"
  },
  {
    "job_id": 1514995,
    "role_name": "Data analyst remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100400.0",
    "posted_date": "2023-12-23 23:40:47",
    "company_name": "UnitedHealth Group",
    "skills": "tableau"
  },
  {
    "job_id": 1514995,
    "role_name": "Data analyst remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100400.0",
    "posted_date": "2023-12-23 23:40:47",
    "company_name": "UnitedHealth Group",
    "skills": "power bi"
  },
  {
    "job_id": 1514995,
    "role_name": "Data analyst remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100400.0",
    "posted_date": "2023-12-23 23:40:47",
    "company_name": "UnitedHealth Group",
    "skills": "alteryx"
  },
  {
    "job_id": 262921,
    "role_name": "Tableau Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100000.5",
    "posted_date": "2023-05-05 20:00:02",
    "company_name": "SAIC",
    "skills": "sql"
  },
  {
    "job_id": 262921,
    "role_name": "Tableau Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100000.5",
    "posted_date": "2023-05-05 20:00:02",
    "company_name": "SAIC",
    "skills": "java"
  },
  {
    "job_id": 262921,
    "role_name": "Tableau Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100000.5",
    "posted_date": "2023-05-05 20:00:02",
    "company_name": "SAIC",
    "skills": "c++"
  },
  {
    "job_id": 262921,
    "role_name": "Tableau Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100000.5",
    "posted_date": "2023-05-05 20:00:02",
    "company_name": "SAIC",
    "skills": "c#"
  },
  {
    "job_id": 262921,
    "role_name": "Tableau Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100000.5",
    "posted_date": "2023-05-05 20:00:02",
    "company_name": "SAIC",
    "skills": "c"
  },
  {
    "job_id": 262921,
    "role_name": "Tableau Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100000.5",
    "posted_date": "2023-05-05 20:00:02",
    "company_name": "SAIC",
    "skills": "sql server"
  },
  {
    "job_id": 262921,
    "role_name": "Tableau Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100000.5",
    "posted_date": "2023-05-05 20:00:02",
    "company_name": "SAIC",
    "skills": "oracle"
  },
  {
    "job_id": 262921,
    "role_name": "Tableau Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100000.5",
    "posted_date": "2023-05-05 20:00:02",
    "company_name": "SAIC",
    "skills": "excel"
  },
  {
    "job_id": 262921,
    "role_name": "Tableau Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100000.5",
    "posted_date": "2023-05-05 20:00:02",
    "company_name": "SAIC",
    "skills": "tableau"
  },
  {
    "job_id": 262921,
    "role_name": "Tableau Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100000.5",
    "posted_date": "2023-05-05 20:00:02",
    "company_name": "SAIC",
    "skills": "qlik"
  },
  {
    "job_id": 262921,
    "role_name": "Tableau Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100000.5",
    "posted_date": "2023-05-05 20:00:02",
    "company_name": "SAIC",
    "skills": "visio"
  },
  {
    "job_id": 309300,
    "role_name": "Business Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100000.0",
    "posted_date": "2023-05-15 16:00:39",
    "company_name": "Scaleai",
    "skills": "sql"
  },
  {
    "job_id": 309300,
    "role_name": "Business Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100000.0",
    "posted_date": "2023-05-15 16:00:39",
    "company_name": "Scaleai",
    "skills": "python"
  },
  {
    "job_id": 309300,
    "role_name": "Business Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100000.0",
    "posted_date": "2023-05-15 16:00:39",
    "company_name": "Scaleai",
    "skills": "tableau"
  },
  {
    "job_id": 420972,
    "role_name": "Data Conversion Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100000.0",
    "posted_date": "2023-06-23 14:22:13",
    "company_name": "Insight Global",
    "skills": "power bi"
  },
  {
    "job_id": 736533,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100000.0",
    "posted_date": "2023-05-11 20:00:22",
    "company_name": "LHH",
    "skills": "sql"
  },
  {
    "job_id": 736533,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100000.0",
    "posted_date": "2023-05-11 20:00:22",
    "company_name": "LHH",
    "skills": "oracle"
  },
  {
    "job_id": 736533,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100000.0",
    "posted_date": "2023-05-11 20:00:22",
    "company_name": "LHH",
    "skills": "excel"
  },
  {
    "job_id": 736533,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100000.0",
    "posted_date": "2023-05-11 20:00:22",
    "company_name": "LHH",
    "skills": "tableau"
  },
  {
    "job_id": 736533,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100000.0",
    "posted_date": "2023-05-11 20:00:22",
    "company_name": "LHH",
    "skills": "sap"
  },
  {
    "job_id": 327502,
    "role_name": "Lead Data Analyst / SQL Developer",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100000.0",
    "posted_date": "2023-09-08 00:02:13",
    "company_name": "Robert Half",
    "skills": "sql"
  },
  {
    "job_id": 327502,
    "role_name": "Lead Data Analyst / SQL Developer",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100000.0",
    "posted_date": "2023-09-08 00:02:13",
    "company_name": "Robert Half",
    "skills": "python"
  },
  {
    "job_id": 327502,
    "role_name": "Lead Data Analyst / SQL Developer",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100000.0",
    "posted_date": "2023-09-08 00:02:13",
    "company_name": "Robert Half",
    "skills": "go"
  },
  {
    "job_id": 327502,
    "role_name": "Lead Data Analyst / SQL Developer",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100000.0",
    "posted_date": "2023-09-08 00:02:13",
    "company_name": "Robert Half",
    "skills": "c"
  },
  {
    "job_id": 327502,
    "role_name": "Lead Data Analyst / SQL Developer",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100000.0",
    "posted_date": "2023-09-08 00:02:13",
    "company_name": "Robert Half",
    "skills": "sql server"
  },
  {
    "job_id": 524146,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100000.0",
    "posted_date": "2023-02-23 18:01:48",
    "company_name": "Hearth",
    "skills": "sql"
  },
  {
    "job_id": 524146,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100000.0",
    "posted_date": "2023-02-23 18:01:48",
    "company_name": "Hearth",
    "skills": "python"
  },
  {
    "job_id": 524146,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100000.0",
    "posted_date": "2023-02-23 18:01:48",
    "company_name": "Hearth",
    "skills": "r"
  },
  {
    "job_id": 524146,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100000.0",
    "posted_date": "2023-02-23 18:01:48",
    "company_name": "Hearth",
    "skills": "tableau"
  },
  {
    "job_id": 524146,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100000.0",
    "posted_date": "2023-02-23 18:01:48",
    "company_name": "Hearth",
    "skills": "looker"
  },
  {
    "job_id": 43545,
    "role_name": "Data Analyst - Healthcare",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100000.0",
    "posted_date": "2023-01-22 14:05:22",
    "company_name": "InvestM Technology LLC",
    "skills": "sql"
  },
  {
    "job_id": 43545,
    "role_name": "Data Analyst - Healthcare",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100000.0",
    "posted_date": "2023-01-22 14:05:22",
    "company_name": "InvestM Technology LLC",
    "skills": "python"
  },
  {
    "job_id": 43545,
    "role_name": "Data Analyst - Healthcare",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100000.0",
    "posted_date": "2023-01-22 14:05:22",
    "company_name": "InvestM Technology LLC",
    "skills": "r"
  },
  {
    "job_id": 43545,
    "role_name": "Data Analyst - Healthcare",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100000.0",
    "posted_date": "2023-01-22 14:05:22",
    "company_name": "InvestM Technology LLC",
    "skills": "tableau"
  },
  {
    "job_id": 43545,
    "role_name": "Data Analyst - Healthcare",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100000.0",
    "posted_date": "2023-01-22 14:05:22",
    "company_name": "InvestM Technology LLC",
    "skills": "power bi"
  },
  {
    "job_id": 1785328,
    "role_name": "Healthcare Quality Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100000.0",
    "posted_date": "2023-04-25 16:02:04",
    "company_name": "Insight Global Healthcare",
    "skills": "excel"
  },
  {
    "job_id": 1785328,
    "role_name": "Healthcare Quality Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100000.0",
    "posted_date": "2023-04-25 16:02:04",
    "company_name": "Insight Global Healthcare",
    "skills": "tableau"
  },
  {
    "job_id": 1785328,
    "role_name": "Healthcare Quality Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100000.0",
    "posted_date": "2023-04-25 16:02:04",
    "company_name": "Insight Global Healthcare",
    "skills": "qlik"
  },
  {
    "job_id": 1785328,
    "role_name": "Healthcare Quality Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100000.0",
    "posted_date": "2023-04-25 16:02:04",
    "company_name": "Insight Global Healthcare",
    "skills": "powerpoint"
  },
  {
    "job_id": 882690,
    "role_name": "Marketing Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100000.0",
    "posted_date": "2023-06-19 23:00:06",
    "company_name": "LHH",
    "skills": "sql"
  },
  {
    "job_id": 882690,
    "role_name": "Marketing Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100000.0",
    "posted_date": "2023-06-19 23:00:06",
    "company_name": "LHH",
    "skills": "excel"
  },
  {
    "job_id": 882690,
    "role_name": "Marketing Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100000.0",
    "posted_date": "2023-06-19 23:00:06",
    "company_name": "LHH",
    "skills": "tableau"
  },
  {
    "job_id": 734020,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100000.0",
    "posted_date": "2023-12-22 22:00:02",
    "company_name": "Govcio LLC",
    "skills": "sql"
  },
  {
    "job_id": 734020,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100000.0",
    "posted_date": "2023-12-22 22:00:02",
    "company_name": "Govcio LLC",
    "skills": "oracle"
  },
  {
    "job_id": 734020,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100000.0",
    "posted_date": "2023-12-22 22:00:02",
    "company_name": "Govcio LLC",
    "skills": "atlassian"
  },
  {
    "job_id": 1331634,
    "role_name": "Data Analyst - Investment Management",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "100000.0",
    "posted_date": "2023-04-08 16:02:36",
    "company_name": "InvestM Technology LLC",
    "skills": "sql"
  },
  {
    "job_id": 1331634,
    "role_name": "Data Analyst - Investment Management",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "100000.0",
    "posted_date": "2023-04-08 16:02:36",
    "company_name": "InvestM Technology LLC",
    "skills": "python"
  },
  {
    "job_id": 1331634,
    "role_name": "Data Analyst - Investment Management",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "100000.0",
    "posted_date": "2023-04-08 16:02:36",
    "company_name": "InvestM Technology LLC",
    "skills": "java"
  },
  {
    "job_id": 1331634,
    "role_name": "Data Analyst - Investment Management",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "100000.0",
    "posted_date": "2023-04-08 16:02:36",
    "company_name": "InvestM Technology LLC",
    "skills": "r"
  },
  {
    "job_id": 1331634,
    "role_name": "Data Analyst - Investment Management",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "100000.0",
    "posted_date": "2023-04-08 16:02:36",
    "company_name": "InvestM Technology LLC",
    "skills": "tableau"
  },
  {
    "job_id": 1331634,
    "role_name": "Data Analyst - Investment Management",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "100000.0",
    "posted_date": "2023-04-08 16:02:36",
    "company_name": "InvestM Technology LLC",
    "skills": "power bi"
  },
  {
    "job_id": 1217891,
    "role_name": "Data Analytics Manager",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "100000.0",
    "posted_date": "2023-12-19 08:01:16",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 670899,
    "role_name": "Research Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "99746.90625",
    "posted_date": "2023-10-12 04:00:55",
    "company_name": "Calbright College",
    "skills": "sql"
  },
  {
    "job_id": 670899,
    "role_name": "Research Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "99746.90625",
    "posted_date": "2023-10-12 04:00:55",
    "company_name": "Calbright College",
    "skills": "python"
  },
  {
    "job_id": 670899,
    "role_name": "Research Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "99746.90625",
    "posted_date": "2023-10-12 04:00:55",
    "company_name": "Calbright College",
    "skills": "r"
  },
  {
    "job_id": 670899,
    "role_name": "Research Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "99746.90625",
    "posted_date": "2023-10-12 04:00:55",
    "company_name": "Calbright College",
    "skills": "sas"
  },
  {
    "job_id": 670899,
    "role_name": "Research Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "99746.90625",
    "posted_date": "2023-10-12 04:00:55",
    "company_name": "Calbright College",
    "skills": "oracle"
  },
  {
    "job_id": 670899,
    "role_name": "Research Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "99746.90625",
    "posted_date": "2023-10-12 04:00:55",
    "company_name": "Calbright College",
    "skills": "windows"
  },
  {
    "job_id": 670899,
    "role_name": "Research Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "99746.90625",
    "posted_date": "2023-10-12 04:00:55",
    "company_name": "Calbright College",
    "skills": "excel"
  },
  {
    "job_id": 670899,
    "role_name": "Research Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "99746.90625",
    "posted_date": "2023-10-12 04:00:55",
    "company_name": "Calbright College",
    "skills": "sas"
  },
  {
    "job_id": 670899,
    "role_name": "Research Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "99746.90625",
    "posted_date": "2023-10-12 04:00:55",
    "company_name": "Calbright College",
    "skills": "word"
  },
  {
    "job_id": 670899,
    "role_name": "Research Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "99746.90625",
    "posted_date": "2023-10-12 04:00:55",
    "company_name": "Calbright College",
    "skills": "spreadsheet"
  },
  {
    "job_id": 670899,
    "role_name": "Research Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "99746.90625",
    "posted_date": "2023-10-12 04:00:55",
    "company_name": "Calbright College",
    "skills": "sheets"
  },
  {
    "job_id": 670899,
    "role_name": "Research Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "99746.90625",
    "posted_date": "2023-10-12 04:00:55",
    "company_name": "Calbright College",
    "skills": "spss"
  },
  {
    "job_id": 1064019,
    "role_name": "Legal Project Management Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "99500.0",
    "posted_date": "2023-07-24 17:02:21",
    "company_name": "Ogletree Deakins",
    "skills": "sql"
  },
  {
    "job_id": 1064019,
    "role_name": "Legal Project Management Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "99500.0",
    "posted_date": "2023-07-24 17:02:21",
    "company_name": "Ogletree Deakins",
    "skills": "python"
  },
  {
    "job_id": 1064019,
    "role_name": "Legal Project Management Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "99500.0",
    "posted_date": "2023-07-24 17:02:21",
    "company_name": "Ogletree Deakins",
    "skills": "r"
  },
  {
    "job_id": 1064019,
    "role_name": "Legal Project Management Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "99500.0",
    "posted_date": "2023-07-24 17:02:21",
    "company_name": "Ogletree Deakins",
    "skills": "excel"
  },
  {
    "job_id": 1064019,
    "role_name": "Legal Project Management Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "99500.0",
    "posted_date": "2023-07-24 17:02:21",
    "company_name": "Ogletree Deakins",
    "skills": "tableau"
  },
  {
    "job_id": 1733276,
    "role_name": "Senior Earth Observation Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "99500.0",
    "posted_date": "2023-07-06 09:00:14",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 1733276,
    "role_name": "Senior Earth Observation Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "99500.0",
    "posted_date": "2023-07-06 09:00:14",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "python"
  },
  {
    "job_id": 1733276,
    "role_name": "Senior Earth Observation Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "99500.0",
    "posted_date": "2023-07-06 09:00:14",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "java"
  },
  {
    "job_id": 1733276,
    "role_name": "Senior Earth Observation Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "99500.0",
    "posted_date": "2023-07-06 09:00:14",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "r"
  },
  {
    "job_id": 1733276,
    "role_name": "Senior Earth Observation Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "99500.0",
    "posted_date": "2023-07-06 09:00:14",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "bash"
  },
  {
    "job_id": 1733276,
    "role_name": "Senior Earth Observation Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "99500.0",
    "posted_date": "2023-07-06 09:00:14",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "c++"
  },
  {
    "job_id": 1733276,
    "role_name": "Senior Earth Observation Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "99500.0",
    "posted_date": "2023-07-06 09:00:14",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "c#"
  },
  {
    "job_id": 1733276,
    "role_name": "Senior Earth Observation Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "99500.0",
    "posted_date": "2023-07-06 09:00:14",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "powershell"
  },
  {
    "job_id": 1733276,
    "role_name": "Senior Earth Observation Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "99500.0",
    "posted_date": "2023-07-06 09:00:14",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "aws"
  },
  {
    "job_id": 1733276,
    "role_name": "Senior Earth Observation Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "99500.0",
    "posted_date": "2023-07-06 09:00:14",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "tableau"
  },
  {
    "job_id": 867791,
    "role_name": "Data Analyst III - SQL Analytics - Remote | WFH",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "99000.0",
    "posted_date": "2023-03-04 10:01:39",
    "company_name": "Get It Recruit - Technology",
    "skills": "sql"
  },
  {
    "job_id": 867791,
    "role_name": "Data Analyst III - SQL Analytics - Remote | WFH",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "99000.0",
    "posted_date": "2023-03-04 10:01:39",
    "company_name": "Get It Recruit - Technology",
    "skills": "excel"
  },
  {
    "job_id": 1332763,
    "role_name": "Research Data Analyst (remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "98800.0",
    "posted_date": "2023-05-04 01:00:43",
    "company_name": "Ad Hoc Team",
    "skills": "sql"
  },
  {
    "job_id": 1332763,
    "role_name": "Research Data Analyst (remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "98800.0",
    "posted_date": "2023-05-04 01:00:43",
    "company_name": "Ad Hoc Team",
    "skills": "python"
  },
  {
    "job_id": 1332763,
    "role_name": "Research Data Analyst (remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "98800.0",
    "posted_date": "2023-05-04 01:00:43",
    "company_name": "Ad Hoc Team",
    "skills": "r"
  },
  {
    "job_id": 1332763,
    "role_name": "Research Data Analyst (remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "98800.0",
    "posted_date": "2023-05-04 01:00:43",
    "company_name": "Ad Hoc Team",
    "skills": "tableau"
  },
  {
    "job_id": 1332763,
    "role_name": "Research Data Analyst (remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "98800.0",
    "posted_date": "2023-05-04 01:00:43",
    "company_name": "Ad Hoc Team",
    "skills": "looker"
  },
  {
    "job_id": 284410,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "98750.0",
    "posted_date": "2023-09-16 09:02:30",
    "company_name": "Goldbelt, Inc.",
    "skills": "sas"
  },
  {
    "job_id": 284410,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "98750.0",
    "posted_date": "2023-09-16 09:02:30",
    "company_name": "Goldbelt, Inc.",
    "skills": "sas"
  },
  {
    "job_id": 284410,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "98750.0",
    "posted_date": "2023-09-16 09:02:30",
    "company_name": "Goldbelt, Inc.",
    "skills": "flow"
  },
  {
    "job_id": 1149238,
    "role_name": "Data Analyst IV (Healthcare Analytics) - Remote | WFH",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "98500.0",
    "posted_date": "2023-02-27 08:01:19",
    "company_name": "Get It Recruit - Technology",
    "skills": "sql"
  },
  {
    "job_id": 1149238,
    "role_name": "Data Analyst IV (Healthcare Analytics) - Remote | WFH",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "98500.0",
    "posted_date": "2023-02-27 08:01:19",
    "company_name": "Get It Recruit - Technology",
    "skills": "python"
  },
  {
    "job_id": 1149238,
    "role_name": "Data Analyst IV (Healthcare Analytics) - Remote | WFH",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "98500.0",
    "posted_date": "2023-02-27 08:01:19",
    "company_name": "Get It Recruit - Technology",
    "skills": "r"
  },
  {
    "job_id": 1149238,
    "role_name": "Data Analyst IV (Healthcare Analytics) - Remote | WFH",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "98500.0",
    "posted_date": "2023-02-27 08:01:19",
    "company_name": "Get It Recruit - Technology",
    "skills": "excel"
  },
  {
    "job_id": 630777,
    "role_name": "Quantitative Data Analyst (CRE / CMBS)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "97500.0",
    "posted_date": "2023-10-20 14:00:09",
    "company_name": "CRED iQ",
    "skills": "sql"
  },
  {
    "job_id": 630777,
    "role_name": "Quantitative Data Analyst (CRE / CMBS)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "97500.0",
    "posted_date": "2023-10-20 14:00:09",
    "company_name": "CRED iQ",
    "skills": "python"
  },
  {
    "job_id": 630777,
    "role_name": "Quantitative Data Analyst (CRE / CMBS)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "97500.0",
    "posted_date": "2023-10-20 14:00:09",
    "company_name": "CRED iQ",
    "skills": "go"
  },
  {
    "job_id": 630777,
    "role_name": "Quantitative Data Analyst (CRE / CMBS)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "97500.0",
    "posted_date": "2023-10-20 14:00:09",
    "company_name": "CRED iQ",
    "skills": "rust"
  },
  {
    "job_id": 630777,
    "role_name": "Quantitative Data Analyst (CRE / CMBS)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "97500.0",
    "posted_date": "2023-10-20 14:00:09",
    "company_name": "CRED iQ",
    "skills": "excel"
  },
  {
    "job_id": 630777,
    "role_name": "Quantitative Data Analyst (CRE / CMBS)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "97500.0",
    "posted_date": "2023-10-20 14:00:09",
    "company_name": "CRED iQ",
    "skills": "word"
  },
  {
    "job_id": 630777,
    "role_name": "Quantitative Data Analyst (CRE / CMBS)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "97500.0",
    "posted_date": "2023-10-20 14:00:09",
    "company_name": "CRED iQ",
    "skills": "powerpoint"
  },
  {
    "job_id": 498516,
    "role_name": "Mid-Level Data Analyst - Python/SQL/PowerBI/Tableau",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "97500.0",
    "posted_date": "2023-05-30 07:01:57",
    "company_name": "Motion Recruitment",
    "skills": "sql"
  },
  {
    "job_id": 498516,
    "role_name": "Mid-Level Data Analyst - Python/SQL/PowerBI/Tableau",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "97500.0",
    "posted_date": "2023-05-30 07:01:57",
    "company_name": "Motion Recruitment",
    "skills": "python"
  },
  {
    "job_id": 498516,
    "role_name": "Mid-Level Data Analyst - Python/SQL/PowerBI/Tableau",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "97500.0",
    "posted_date": "2023-05-30 07:01:57",
    "company_name": "Motion Recruitment",
    "skills": "azure"
  },
  {
    "job_id": 498516,
    "role_name": "Mid-Level Data Analyst - Python/SQL/PowerBI/Tableau",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "97500.0",
    "posted_date": "2023-05-30 07:01:57",
    "company_name": "Motion Recruitment",
    "skills": "databricks"
  },
  {
    "job_id": 498516,
    "role_name": "Mid-Level Data Analyst - Python/SQL/PowerBI/Tableau",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "97500.0",
    "posted_date": "2023-05-30 07:01:57",
    "company_name": "Motion Recruitment",
    "skills": "snowflake"
  },
  {
    "job_id": 498516,
    "role_name": "Mid-Level Data Analyst - Python/SQL/PowerBI/Tableau",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "97500.0",
    "posted_date": "2023-05-30 07:01:57",
    "company_name": "Motion Recruitment",
    "skills": "spark"
  },
  {
    "job_id": 498516,
    "role_name": "Mid-Level Data Analyst - Python/SQL/PowerBI/Tableau",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "97500.0",
    "posted_date": "2023-05-30 07:01:57",
    "company_name": "Motion Recruitment",
    "skills": "tableau"
  },
  {
    "job_id": 498516,
    "role_name": "Mid-Level Data Analyst - Python/SQL/PowerBI/Tableau",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "97500.0",
    "posted_date": "2023-05-30 07:01:57",
    "company_name": "Motion Recruitment",
    "skills": "power bi"
  },
  {
    "job_id": 1691565,
    "role_name": "Data Analyst - Healthcare",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "97500.0",
    "posted_date": "2023-01-26 22:06:18",
    "company_name": "InvestM Technology LLC",
    "skills": "sql"
  },
  {
    "job_id": 1691565,
    "role_name": "Data Analyst - Healthcare",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "97500.0",
    "posted_date": "2023-01-26 22:06:18",
    "company_name": "InvestM Technology LLC",
    "skills": "python"
  },
  {
    "job_id": 1691565,
    "role_name": "Data Analyst - Healthcare",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "97500.0",
    "posted_date": "2023-01-26 22:06:18",
    "company_name": "InvestM Technology LLC",
    "skills": "r"
  },
  {
    "job_id": 1691565,
    "role_name": "Data Analyst - Healthcare",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "97500.0",
    "posted_date": "2023-01-26 22:06:18",
    "company_name": "InvestM Technology LLC",
    "skills": "tableau"
  },
  {
    "job_id": 1691565,
    "role_name": "Data Analyst - Healthcare",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "97500.0",
    "posted_date": "2023-01-26 22:06:18",
    "company_name": "InvestM Technology LLC",
    "skills": "power bi"
  },
  {
    "job_id": 1714018,
    "role_name": "Privacy Data Analyst- (remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "97500.0",
    "posted_date": "2023-01-09 20:01:32",
    "company_name": "Cognizant Technology Solutions",
    "skills": "excel"
  },
  {
    "job_id": 1714018,
    "role_name": "Privacy Data Analyst- (remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "97500.0",
    "posted_date": "2023-01-09 20:01:32",
    "company_name": "Cognizant Technology Solutions",
    "skills": "flow"
  },
  {
    "job_id": 35406,
    "role_name": "Provider Data Configuration Analyst IV",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "97070.5",
    "posted_date": "2023-12-20 22:00:34",
    "company_name": "Central California Alliance for Health (Remote)",
    "skills": "sql"
  },
  {
    "job_id": 339556,
    "role_name": "Lead Master Data Analyst (Remote or Onsite)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "97000.0",
    "posted_date": "2023-05-09 07:01:26",
    "company_name": "Driscoll's",
    "skills": "sql"
  },
  {
    "job_id": 339556,
    "role_name": "Lead Master Data Analyst (Remote or Onsite)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "97000.0",
    "posted_date": "2023-05-09 07:01:26",
    "company_name": "Driscoll's",
    "skills": "flow"
  },
  {
    "job_id": 1299756,
    "role_name": "Data Analyst (Apex Legends)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "96400.0",
    "posted_date": "2023-06-22 19:01:06",
    "company_name": "Respawn Entertainment",
    "skills": "sql"
  },
  {
    "job_id": 1299756,
    "role_name": "Data Analyst (Apex Legends)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "96400.0",
    "posted_date": "2023-06-22 19:01:06",
    "company_name": "Respawn Entertainment",
    "skills": "power bi"
  },
  {
    "job_id": 1791218,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95700.0",
    "posted_date": "2023-01-20 03:00:21",
    "company_name": "Booz Allen Hamilton",
    "skills": "sql"
  },
  {
    "job_id": 1791218,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95700.0",
    "posted_date": "2023-01-20 03:00:21",
    "company_name": "Booz Allen Hamilton",
    "skills": "python"
  },
  {
    "job_id": 1791218,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95700.0",
    "posted_date": "2023-01-20 03:00:21",
    "company_name": "Booz Allen Hamilton",
    "skills": "r"
  },
  {
    "job_id": 1791218,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95700.0",
    "posted_date": "2023-01-20 03:00:21",
    "company_name": "Booz Allen Hamilton",
    "skills": "tableau"
  },
  {
    "job_id": 1791218,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95700.0",
    "posted_date": "2023-01-20 03:00:21",
    "company_name": "Booz Allen Hamilton",
    "skills": "power bi"
  },
  {
    "job_id": 1791218,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95700.0",
    "posted_date": "2023-01-20 03:00:21",
    "company_name": "Booz Allen Hamilton",
    "skills": "qlik"
  },
  {
    "job_id": 1791218,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95700.0",
    "posted_date": "2023-01-20 03:00:21",
    "company_name": "Booz Allen Hamilton",
    "skills": "powerpoint"
  },
  {
    "job_id": 703426,
    "role_name": "Data Analyst (QA)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95680.0",
    "posted_date": "2023-01-05 16:00:49",
    "company_name": "Insight Global",
    "skills": "excel"
  },
  {
    "job_id": 1601917,
    "role_name": "Data Analyst (QA)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95680.0",
    "posted_date": "2023-01-05 04:01:14",
    "company_name": "Insight Global",
    "skills": "excel"
  },
  {
    "job_id": 1519639,
    "role_name": "Data Analyst, Mid",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95650.0",
    "posted_date": "2023-08-30 20:01:43",
    "company_name": "Booz Allen Hamilton",
    "skills": "python"
  },
  {
    "job_id": 1519639,
    "role_name": "Data Analyst, Mid",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95650.0",
    "posted_date": "2023-08-30 20:01:43",
    "company_name": "Booz Allen Hamilton",
    "skills": "r"
  },
  {
    "job_id": 1519639,
    "role_name": "Data Analyst, Mid",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95650.0",
    "posted_date": "2023-08-30 20:01:43",
    "company_name": "Booz Allen Hamilton",
    "skills": "power bi"
  },
  {
    "job_id": 1519639,
    "role_name": "Data Analyst, Mid",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95650.0",
    "posted_date": "2023-08-30 20:01:43",
    "company_name": "Booz Allen Hamilton",
    "skills": "powerpoint"
  },
  {
    "job_id": 735880,
    "role_name": "Data Analyst Lead - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95500.0",
    "posted_date": "2023-05-18 01:00:30",
    "company_name": "Olympus Corporation of the Americas",
    "skills": "sql"
  },
  {
    "job_id": 735880,
    "role_name": "Data Analyst Lead - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95500.0",
    "posted_date": "2023-05-18 01:00:30",
    "company_name": "Olympus Corporation of the Americas",
    "skills": "python"
  },
  {
    "job_id": 735880,
    "role_name": "Data Analyst Lead - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95500.0",
    "posted_date": "2023-05-18 01:00:30",
    "company_name": "Olympus Corporation of the Americas",
    "skills": "vba"
  },
  {
    "job_id": 735880,
    "role_name": "Data Analyst Lead - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95500.0",
    "posted_date": "2023-05-18 01:00:30",
    "company_name": "Olympus Corporation of the Americas",
    "skills": "excel"
  },
  {
    "job_id": 735880,
    "role_name": "Data Analyst Lead - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95500.0",
    "posted_date": "2023-05-18 01:00:30",
    "company_name": "Olympus Corporation of the Americas",
    "skills": "tableau"
  },
  {
    "job_id": 735880,
    "role_name": "Data Analyst Lead - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95500.0",
    "posted_date": "2023-05-18 01:00:30",
    "company_name": "Olympus Corporation of the Americas",
    "skills": "unity"
  },
  {
    "job_id": 354407,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95329.0",
    "posted_date": "2023-08-11 14:00:49",
    "company_name": "Get It Recruit - Finance",
    "skills": "sql"
  },
  {
    "job_id": 354407,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95329.0",
    "posted_date": "2023-08-11 14:00:49",
    "company_name": "Get It Recruit - Finance",
    "skills": "oracle"
  },
  {
    "job_id": 354407,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95329.0",
    "posted_date": "2023-08-11 14:00:49",
    "company_name": "Get It Recruit - Finance",
    "skills": "tableau"
  },
  {
    "job_id": 354407,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95329.0",
    "posted_date": "2023-08-11 14:00:49",
    "company_name": "Get It Recruit - Finance",
    "skills": "power bi"
  },
  {
    "job_id": 690438,
    "role_name": "Risk Adjustment Data Analytics Lead",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95150.0",
    "posted_date": "2023-07-26 09:00:37",
    "company_name": "CVS Health",
    "skills": "sql"
  },
  {
    "job_id": 690438,
    "role_name": "Risk Adjustment Data Analytics Lead",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95150.0",
    "posted_date": "2023-07-26 09:00:37",
    "company_name": "CVS Health",
    "skills": "sas"
  },
  {
    "job_id": 690438,
    "role_name": "Risk Adjustment Data Analytics Lead",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95150.0",
    "posted_date": "2023-07-26 09:00:37",
    "company_name": "CVS Health",
    "skills": "excel"
  },
  {
    "job_id": 690438,
    "role_name": "Risk Adjustment Data Analytics Lead",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95150.0",
    "posted_date": "2023-07-26 09:00:37",
    "company_name": "CVS Health",
    "skills": "sas"
  },
  {
    "job_id": 204667,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95000.0",
    "posted_date": "2023-10-10 20:00:44",
    "company_name": "Get It Recruit - Finance",
    "skills": "sql"
  },
  {
    "job_id": 204667,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95000.0",
    "posted_date": "2023-10-10 20:00:44",
    "company_name": "Get It Recruit - Finance",
    "skills": "oracle"
  },
  {
    "job_id": 204667,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95000.0",
    "posted_date": "2023-10-10 20:00:44",
    "company_name": "Get It Recruit - Finance",
    "skills": "tableau"
  },
  {
    "job_id": 204667,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95000.0",
    "posted_date": "2023-10-10 20:00:44",
    "company_name": "Get It Recruit - Finance",
    "skills": "power bi"
  },
  {
    "job_id": 1230135,
    "role_name": "Data Analyst, Financial Services",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95000.0",
    "posted_date": "2023-01-23 19:00:02",
    "company_name": "Earnest Analytics",
    "skills": "excel"
  },
  {
    "job_id": 1230135,
    "role_name": "Data Analyst, Financial Services",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95000.0",
    "posted_date": "2023-01-23 19:00:02",
    "company_name": "Earnest Analytics",
    "skills": "tableau"
  },
  {
    "job_id": 1491918,
    "role_name": "Informatics Data Analyst II",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95000.0",
    "posted_date": "2023-03-29 18:17:06",
    "company_name": "IDR, Inc.",
    "skills": "sql"
  },
  {
    "job_id": 1491918,
    "role_name": "Informatics Data Analyst II",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95000.0",
    "posted_date": "2023-03-29 18:17:06",
    "company_name": "IDR, Inc.",
    "skills": "python"
  },
  {
    "job_id": 1491918,
    "role_name": "Informatics Data Analyst II",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95000.0",
    "posted_date": "2023-03-29 18:17:06",
    "company_name": "IDR, Inc.",
    "skills": "r"
  },
  {
    "job_id": 334078,
    "role_name": "Data Analyst * Work from home",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95000.0",
    "posted_date": "2023-10-12 00:00:16",
    "company_name": "American Red Cross",
    "skills": "sql"
  },
  {
    "job_id": 334078,
    "role_name": "Data Analyst * Work from home",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95000.0",
    "posted_date": "2023-10-12 00:00:16",
    "company_name": "American Red Cross",
    "skills": "python"
  },
  {
    "job_id": 334078,
    "role_name": "Data Analyst * Work from home",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95000.0",
    "posted_date": "2023-10-12 00:00:16",
    "company_name": "American Red Cross",
    "skills": "r"
  },
  {
    "job_id": 542425,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95000.0",
    "posted_date": "2023-01-04 17:05:22",
    "company_name": "Jobot",
    "skills": "power bi"
  },
  {
    "job_id": 542425,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95000.0",
    "posted_date": "2023-01-04 17:05:22",
    "company_name": "Jobot",
    "skills": "dax"
  },
  {
    "job_id": 542425,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95000.0",
    "posted_date": "2023-01-04 17:05:22",
    "company_name": "Jobot",
    "skills": "microstrategy"
  },
  {
    "job_id": 1355313,
    "role_name": "Data Integration Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95000.0",
    "posted_date": "2023-07-20 09:00:43",
    "company_name": "United Site Services",
    "skills": "flow"
  },
  {
    "job_id": 796604,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95000.0",
    "posted_date": "2023-11-03 18:52:30",
    "company_name": "Polygence",
    "skills": "sql"
  },
  {
    "job_id": 796604,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95000.0",
    "posted_date": "2023-11-03 18:52:30",
    "company_name": "Polygence",
    "skills": "python"
  },
  {
    "job_id": 796604,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95000.0",
    "posted_date": "2023-11-03 18:52:30",
    "company_name": "Polygence",
    "skills": "r"
  },
  {
    "job_id": 796604,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95000.0",
    "posted_date": "2023-11-03 18:52:30",
    "company_name": "Polygence",
    "skills": "excel"
  },
  {
    "job_id": 796604,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95000.0",
    "posted_date": "2023-11-03 18:52:30",
    "company_name": "Polygence",
    "skills": "tableau"
  },
  {
    "job_id": 796604,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95000.0",
    "posted_date": "2023-11-03 18:52:30",
    "company_name": "Polygence",
    "skills": "looker"
  },
  {
    "job_id": 796604,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95000.0",
    "posted_date": "2023-11-03 18:52:30",
    "company_name": "Polygence",
    "skills": "sheets"
  },
  {
    "job_id": 369634,
    "role_name": "Data Analyst - Looker",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95000.0",
    "posted_date": "2023-02-23 14:22:02",
    "company_name": "Hays",
    "skills": "sql"
  },
  {
    "job_id": 369634,
    "role_name": "Data Analyst - Looker",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95000.0",
    "posted_date": "2023-02-23 14:22:02",
    "company_name": "Hays",
    "skills": "mongodb"
  },
  {
    "job_id": 369634,
    "role_name": "Data Analyst - Looker",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95000.0",
    "posted_date": "2023-02-23 14:22:02",
    "company_name": "Hays",
    "skills": "postgresql"
  },
  {
    "job_id": 369634,
    "role_name": "Data Analyst - Looker",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95000.0",
    "posted_date": "2023-02-23 14:22:02",
    "company_name": "Hays",
    "skills": "mongodb"
  },
  {
    "job_id": 369634,
    "role_name": "Data Analyst - Looker",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95000.0",
    "posted_date": "2023-02-23 14:22:02",
    "company_name": "Hays",
    "skills": "looker"
  },
  {
    "job_id": 1240374,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95000.0",
    "posted_date": "2023-04-18 14:00:17",
    "company_name": "Insight Global",
    "skills": "sas"
  },
  {
    "job_id": 1240374,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95000.0",
    "posted_date": "2023-04-18 14:00:17",
    "company_name": "Insight Global",
    "skills": "crystal"
  },
  {
    "job_id": 1240374,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95000.0",
    "posted_date": "2023-04-18 14:00:17",
    "company_name": "Insight Global",
    "skills": "excel"
  },
  {
    "job_id": 1240374,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95000.0",
    "posted_date": "2023-04-18 14:00:17",
    "company_name": "Insight Global",
    "skills": "tableau"
  },
  {
    "job_id": 1240374,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95000.0",
    "posted_date": "2023-04-18 14:00:17",
    "company_name": "Insight Global",
    "skills": "sas"
  },
  {
    "job_id": 1240374,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95000.0",
    "posted_date": "2023-04-18 14:00:17",
    "company_name": "Insight Global",
    "skills": "qlik"
  },
  {
    "job_id": 1467775,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "95000.0",
    "posted_date": "2023-07-12 18:04:03",
    "company_name": "Insight Global",
    "skills": "tableau"
  },
  {
    "job_id": 945198,
    "role_name": "Program/Data Analyst (Health Services) Remote!",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95000.0",
    "posted_date": "2023-07-03 08:01:42",
    "company_name": "General Dynamics Information Technology",
    "skills": "jira"
  },
  {
    "job_id": 430230,
    "role_name": "Data Analyst III (REMOTE)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95000.0",
    "posted_date": "2023-06-14 12:25:49",
    "company_name": "Ryder System",
    "skills": "python"
  },
  {
    "job_id": 430230,
    "role_name": "Data Analyst III (REMOTE)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95000.0",
    "posted_date": "2023-06-14 12:25:49",
    "company_name": "Ryder System",
    "skills": "azure"
  },
  {
    "job_id": 430230,
    "role_name": "Data Analyst III (REMOTE)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95000.0",
    "posted_date": "2023-06-14 12:25:49",
    "company_name": "Ryder System",
    "skills": "express"
  },
  {
    "job_id": 430230,
    "role_name": "Data Analyst III (REMOTE)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95000.0",
    "posted_date": "2023-06-14 12:25:49",
    "company_name": "Ryder System",
    "skills": "tableau"
  },
  {
    "job_id": 430230,
    "role_name": "Data Analyst III (REMOTE)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95000.0",
    "posted_date": "2023-06-14 12:25:49",
    "company_name": "Ryder System",
    "skills": "power bi"
  },
  {
    "job_id": 430230,
    "role_name": "Data Analyst III (REMOTE)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95000.0",
    "posted_date": "2023-06-14 12:25:49",
    "company_name": "Ryder System",
    "skills": "alteryx"
  },
  {
    "job_id": 1359967,
    "role_name": "(Remote) Marketing Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95000.0",
    "posted_date": "2023-05-26 14:00:22",
    "company_name": "Clark Associates",
    "skills": "sql"
  },
  {
    "job_id": 1359967,
    "role_name": "(Remote) Marketing Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95000.0",
    "posted_date": "2023-05-26 14:00:22",
    "company_name": "Clark Associates",
    "skills": "python"
  },
  {
    "job_id": 1359967,
    "role_name": "(Remote) Marketing Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95000.0",
    "posted_date": "2023-05-26 14:00:22",
    "company_name": "Clark Associates",
    "skills": "power bi"
  },
  {
    "job_id": 1359967,
    "role_name": "(Remote) Marketing Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95000.0",
    "posted_date": "2023-05-26 14:00:22",
    "company_name": "Clark Associates",
    "skills": "looker"
  },
  {
    "job_id": 78069,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95000.0",
    "posted_date": "2023-10-31 00:03:00",
    "company_name": "Polygence",
    "skills": "sql"
  },
  {
    "job_id": 78069,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95000.0",
    "posted_date": "2023-10-31 00:03:00",
    "company_name": "Polygence",
    "skills": "python"
  },
  {
    "job_id": 78069,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95000.0",
    "posted_date": "2023-10-31 00:03:00",
    "company_name": "Polygence",
    "skills": "r"
  },
  {
    "job_id": 78069,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95000.0",
    "posted_date": "2023-10-31 00:03:00",
    "company_name": "Polygence",
    "skills": "excel"
  },
  {
    "job_id": 78069,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95000.0",
    "posted_date": "2023-10-31 00:03:00",
    "company_name": "Polygence",
    "skills": "tableau"
  },
  {
    "job_id": 78069,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95000.0",
    "posted_date": "2023-10-31 00:03:00",
    "company_name": "Polygence",
    "skills": "looker"
  },
  {
    "job_id": 78069,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95000.0",
    "posted_date": "2023-10-31 00:03:00",
    "company_name": "Polygence",
    "skills": "sheets"
  },
  {
    "job_id": 1156421,
    "role_name": "Data Analyst Role",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95000.0",
    "posted_date": "2023-02-25 00:00:20",
    "company_name": "Motion Recruitment",
    "skills": "sql"
  },
  {
    "job_id": 1156421,
    "role_name": "Data Analyst Role",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95000.0",
    "posted_date": "2023-02-25 00:00:20",
    "company_name": "Motion Recruitment",
    "skills": "python"
  },
  {
    "job_id": 1156421,
    "role_name": "Data Analyst Role",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95000.0",
    "posted_date": "2023-02-25 00:00:20",
    "company_name": "Motion Recruitment",
    "skills": "t-sql"
  },
  {
    "job_id": 1156421,
    "role_name": "Data Analyst Role",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95000.0",
    "posted_date": "2023-02-25 00:00:20",
    "company_name": "Motion Recruitment",
    "skills": "powershell"
  },
  {
    "job_id": 1156421,
    "role_name": "Data Analyst Role",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95000.0",
    "posted_date": "2023-02-25 00:00:20",
    "company_name": "Motion Recruitment",
    "skills": "php"
  },
  {
    "job_id": 1156421,
    "role_name": "Data Analyst Role",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95000.0",
    "posted_date": "2023-02-25 00:00:20",
    "company_name": "Motion Recruitment",
    "skills": "mysql"
  },
  {
    "job_id": 1156421,
    "role_name": "Data Analyst Role",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95000.0",
    "posted_date": "2023-02-25 00:00:20",
    "company_name": "Motion Recruitment",
    "skills": "mariadb"
  },
  {
    "job_id": 1156421,
    "role_name": "Data Analyst Role",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95000.0",
    "posted_date": "2023-02-25 00:00:20",
    "company_name": "Motion Recruitment",
    "skills": "ssrs"
  },
  {
    "job_id": 328827,
    "role_name": "Data Analyst (Greater LA Area, CA or Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95000.0",
    "posted_date": "2023-01-06 19:01:21",
    "company_name": "HopSkipDrive",
    "skills": "sql"
  },
  {
    "job_id": 328827,
    "role_name": "Data Analyst (Greater LA Area, CA or Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95000.0",
    "posted_date": "2023-01-06 19:01:21",
    "company_name": "HopSkipDrive",
    "skills": "go"
  },
  {
    "job_id": 328827,
    "role_name": "Data Analyst (Greater LA Area, CA or Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95000.0",
    "posted_date": "2023-01-06 19:01:21",
    "company_name": "HopSkipDrive",
    "skills": "excel"
  },
  {
    "job_id": 328827,
    "role_name": "Data Analyst (Greater LA Area, CA or Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95000.0",
    "posted_date": "2023-01-06 19:01:21",
    "company_name": "HopSkipDrive",
    "skills": "tableau"
  },
  {
    "job_id": 328827,
    "role_name": "Data Analyst (Greater LA Area, CA or Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "95000.0",
    "posted_date": "2023-01-06 19:01:21",
    "company_name": "HopSkipDrive",
    "skills": "sheets"
  },
  {
    "job_id": 1127339,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "94871.5",
    "posted_date": "2023-08-25 15:00:17",
    "company_name": "Protect Democracy",
    "skills": "python"
  },
  {
    "job_id": 1127339,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "94871.5",
    "posted_date": "2023-08-25 15:00:17",
    "company_name": "Protect Democracy",
    "skills": "r"
  },
  {
    "job_id": 961597,
    "role_name": "Sustainability Oversight Data Lead Analyst - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "94400.0",
    "posted_date": "2023-09-05 18:00:22",
    "company_name": "The Cigna Group",
    "skills": "tableau"
  },
  {
    "job_id": 961597,
    "role_name": "Sustainability Oversight Data Lead Analyst - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "94400.0",
    "posted_date": "2023-09-05 18:00:22",
    "company_name": "The Cigna Group",
    "skills": "flow"
  },
  {
    "job_id": 1243771,
    "role_name": "Business Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "94000.0",
    "posted_date": "2023-06-16 08:00:21",
    "company_name": "Tactis LLC",
    "skills": "excel"
  },
  {
    "job_id": 1243771,
    "role_name": "Business Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "94000.0",
    "posted_date": "2023-06-16 08:00:21",
    "company_name": "Tactis LLC",
    "skills": "tableau"
  },
  {
    "job_id": 1243771,
    "role_name": "Business Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "94000.0",
    "posted_date": "2023-06-16 08:00:21",
    "company_name": "Tactis LLC",
    "skills": "jira"
  },
  {
    "job_id": 133125,
    "role_name": "Statistical Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "93000.0",
    "posted_date": "2023-11-21 15:00:03",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sas"
  },
  {
    "job_id": 133125,
    "role_name": "Statistical Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "93000.0",
    "posted_date": "2023-11-21 15:00:03",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "excel"
  },
  {
    "job_id": 133125,
    "role_name": "Statistical Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "93000.0",
    "posted_date": "2023-11-21 15:00:03",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sas"
  },
  {
    "job_id": 133125,
    "role_name": "Statistical Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "93000.0",
    "posted_date": "2023-11-21 15:00:03",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "word"
  },
  {
    "job_id": 960363,
    "role_name": "Sr. People Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "92750.0",
    "posted_date": "2023-04-12 14:59:52",
    "company_name": "Medidata Solutions",
    "skills": "sql"
  },
  {
    "job_id": 960363,
    "role_name": "Sr. People Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "92750.0",
    "posted_date": "2023-04-12 14:59:52",
    "company_name": "Medidata Solutions",
    "skills": "python"
  },
  {
    "job_id": 960363,
    "role_name": "Sr. People Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "92750.0",
    "posted_date": "2023-04-12 14:59:52",
    "company_name": "Medidata Solutions",
    "skills": "r"
  },
  {
    "job_id": 960363,
    "role_name": "Sr. People Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "92750.0",
    "posted_date": "2023-04-12 14:59:52",
    "company_name": "Medidata Solutions",
    "skills": "excel"
  },
  {
    "job_id": 960363,
    "role_name": "Sr. People Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "92750.0",
    "posted_date": "2023-04-12 14:59:52",
    "company_name": "Medidata Solutions",
    "skills": "tableau"
  },
  {
    "job_id": 960363,
    "role_name": "Sr. People Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "92750.0",
    "posted_date": "2023-04-12 14:59:52",
    "company_name": "Medidata Solutions",
    "skills": "powerpoint"
  },
  {
    "job_id": 758193,
    "role_name": "Data Analyst (US REMOTE)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "92500.0",
    "posted_date": "2023-02-15 00:50:02",
    "company_name": "LeanTaaS",
    "skills": "sql"
  },
  {
    "job_id": 758193,
    "role_name": "Data Analyst (US REMOTE)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "92500.0",
    "posted_date": "2023-02-15 00:50:02",
    "company_name": "LeanTaaS",
    "skills": "python"
  },
  {
    "job_id": 758193,
    "role_name": "Data Analyst (US REMOTE)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "92500.0",
    "posted_date": "2023-02-15 00:50:02",
    "company_name": "LeanTaaS",
    "skills": "excel"
  },
  {
    "job_id": 758193,
    "role_name": "Data Analyst (US REMOTE)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "92500.0",
    "posted_date": "2023-02-15 00:50:02",
    "company_name": "LeanTaaS",
    "skills": "tableau"
  },
  {
    "job_id": 1190547,
    "role_name": "Operations Data Analyst (Greater LA Area, CA or Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "92500.0",
    "posted_date": "2023-02-02 07:00:32",
    "company_name": "HopSkipDrive",
    "skills": "sql"
  },
  {
    "job_id": 1190547,
    "role_name": "Operations Data Analyst (Greater LA Area, CA or Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "92500.0",
    "posted_date": "2023-02-02 07:00:32",
    "company_name": "HopSkipDrive",
    "skills": "go"
  },
  {
    "job_id": 1190547,
    "role_name": "Operations Data Analyst (Greater LA Area, CA or Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "92500.0",
    "posted_date": "2023-02-02 07:00:32",
    "company_name": "HopSkipDrive",
    "skills": "excel"
  },
  {
    "job_id": 1190547,
    "role_name": "Operations Data Analyst (Greater LA Area, CA or Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "92500.0",
    "posted_date": "2023-02-02 07:00:32",
    "company_name": "HopSkipDrive",
    "skills": "tableau"
  },
  {
    "job_id": 1190547,
    "role_name": "Operations Data Analyst (Greater LA Area, CA or Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "92500.0",
    "posted_date": "2023-02-02 07:00:32",
    "company_name": "HopSkipDrive",
    "skills": "sheets"
  },
  {
    "job_id": 1098113,
    "role_name": "Data Analyst [70649]",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "92500.0",
    "posted_date": "2023-02-24 21:00:39",
    "company_name": "0nward Select",
    "skills": "sql"
  },
  {
    "job_id": 1098113,
    "role_name": "Data Analyst [70649]",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "92500.0",
    "posted_date": "2023-02-24 21:00:39",
    "company_name": "0nward Select",
    "skills": "javascript"
  },
  {
    "job_id": 1098113,
    "role_name": "Data Analyst [70649]",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "92500.0",
    "posted_date": "2023-02-24 21:00:39",
    "company_name": "0nward Select",
    "skills": "html"
  },
  {
    "job_id": 1098113,
    "role_name": "Data Analyst [70649]",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "92500.0",
    "posted_date": "2023-02-24 21:00:39",
    "company_name": "0nward Select",
    "skills": "excel"
  },
  {
    "job_id": 1098113,
    "role_name": "Data Analyst [70649]",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "92500.0",
    "posted_date": "2023-02-24 21:00:39",
    "company_name": "0nward Select",
    "skills": "sharepoint"
  },
  {
    "job_id": 1098113,
    "role_name": "Data Analyst [70649]",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "92500.0",
    "posted_date": "2023-02-24 21:00:39",
    "company_name": "0nward Select",
    "skills": "atlassian"
  },
  {
    "job_id": 1098113,
    "role_name": "Data Analyst [70649]",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "92500.0",
    "posted_date": "2023-02-24 21:00:39",
    "company_name": "0nward Select",
    "skills": "jira"
  },
  {
    "job_id": 1098113,
    "role_name": "Data Analyst [70649]",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "92500.0",
    "posted_date": "2023-02-24 21:00:39",
    "company_name": "0nward Select",
    "skills": "confluence"
  },
  {
    "job_id": 738823,
    "role_name": "Data Insights Analyst (all genders) - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "92000.0",
    "posted_date": "2023-09-04 09:18:09",
    "company_name": "OUTFITTERY",
    "skills": "sql"
  },
  {
    "job_id": 738823,
    "role_name": "Data Insights Analyst (all genders) - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "92000.0",
    "posted_date": "2023-09-04 09:18:09",
    "company_name": "OUTFITTERY",
    "skills": "python"
  },
  {
    "job_id": 738823,
    "role_name": "Data Insights Analyst (all genders) - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "92000.0",
    "posted_date": "2023-09-04 09:18:09",
    "company_name": "OUTFITTERY",
    "skills": "pascal"
  },
  {
    "job_id": 738823,
    "role_name": "Data Insights Analyst (all genders) - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "92000.0",
    "posted_date": "2023-09-04 09:18:09",
    "company_name": "OUTFITTERY",
    "skills": "tableau"
  },
  {
    "job_id": 1178655,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "91000.0",
    "posted_date": "2023-12-05 12:00:38",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 1178655,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "91000.0",
    "posted_date": "2023-12-05 12:00:38",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "python"
  },
  {
    "job_id": 1178655,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "91000.0",
    "posted_date": "2023-12-05 12:00:38",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "tableau"
  },
  {
    "job_id": 1178655,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "91000.0",
    "posted_date": "2023-12-05 12:00:38",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "powerpoint"
  },
  {
    "job_id": 581546,
    "role_name": "Clinical Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-08-10 15:11:23",
    "company_name": "Engage Partners Inc.",
    "skills": "sql"
  },
  {
    "job_id": 581546,
    "role_name": "Clinical Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-08-10 15:11:23",
    "company_name": "Engage Partners Inc.",
    "skills": "python"
  },
  {
    "job_id": 581546,
    "role_name": "Clinical Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-08-10 15:11:23",
    "company_name": "Engage Partners Inc.",
    "skills": "r"
  },
  {
    "job_id": 581546,
    "role_name": "Clinical Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-08-10 15:11:23",
    "company_name": "Engage Partners Inc.",
    "skills": "tableau"
  },
  {
    "job_id": 581546,
    "role_name": "Clinical Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-08-10 15:11:23",
    "company_name": "Engage Partners Inc.",
    "skills": "power bi"
  },
  {
    "job_id": 116825,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-04-12 17:00:09",
    "company_name": "hackajob",
    "skills": "sql"
  },
  {
    "job_id": 116825,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-04-12 17:00:09",
    "company_name": "hackajob",
    "skills": "python"
  },
  {
    "job_id": 116825,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-04-12 17:00:09",
    "company_name": "hackajob",
    "skills": "java"
  },
  {
    "job_id": 116825,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-04-12 17:00:09",
    "company_name": "hackajob",
    "skills": "r"
  },
  {
    "job_id": 116825,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-04-12 17:00:09",
    "company_name": "hackajob",
    "skills": "c++"
  },
  {
    "job_id": 116825,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-04-12 17:00:09",
    "company_name": "hackajob",
    "skills": "c#"
  },
  {
    "job_id": 116825,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-04-12 17:00:09",
    "company_name": "hackajob",
    "skills": "matlab"
  },
  {
    "job_id": 1729407,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-06-14 14:02:19",
    "company_name": "General Dynamics Information Technology",
    "skills": "python"
  },
  {
    "job_id": 1729407,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-06-14 14:02:19",
    "company_name": "General Dynamics Information Technology",
    "skills": "javascript"
  },
  {
    "job_id": 1729407,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-06-14 14:02:19",
    "company_name": "General Dynamics Information Technology",
    "skills": "excel"
  },
  {
    "job_id": 1729407,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-06-14 14:02:19",
    "company_name": "General Dynamics Information Technology",
    "skills": "tableau"
  },
  {
    "job_id": 1729407,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-06-14 14:02:19",
    "company_name": "General Dynamics Information Technology",
    "skills": "word"
  },
  {
    "job_id": 1729407,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-06-14 14:02:19",
    "company_name": "General Dynamics Information Technology",
    "skills": "sharepoint"
  },
  {
    "job_id": 1729407,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-06-14 14:02:19",
    "company_name": "General Dynamics Information Technology",
    "skills": "powerpoint"
  },
  {
    "job_id": 1729407,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-06-14 14:02:19",
    "company_name": "General Dynamics Information Technology",
    "skills": "jira"
  },
  {
    "job_id": 1729407,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-06-14 14:02:19",
    "company_name": "General Dynamics Information Technology",
    "skills": "confluence"
  },
  {
    "job_id": 1228142,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-09-22 01:00:12",
    "company_name": "Grant Leading Technology, LLC",
    "skills": "sql"
  },
  {
    "job_id": 1228142,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-09-22 01:00:12",
    "company_name": "Grant Leading Technology, LLC",
    "skills": "python"
  },
  {
    "job_id": 1228142,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-09-22 01:00:12",
    "company_name": "Grant Leading Technology, LLC",
    "skills": "java"
  },
  {
    "job_id": 1228142,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-09-22 01:00:12",
    "company_name": "Grant Leading Technology, LLC",
    "skills": "shell"
  },
  {
    "job_id": 1228142,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-09-22 01:00:12",
    "company_name": "Grant Leading Technology, LLC",
    "skills": "javascript"
  },
  {
    "job_id": 1228142,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-09-22 01:00:12",
    "company_name": "Grant Leading Technology, LLC",
    "skills": "html"
  },
  {
    "job_id": 1228142,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-09-22 01:00:12",
    "company_name": "Grant Leading Technology, LLC",
    "skills": "t-sql"
  },
  {
    "job_id": 1228142,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-09-22 01:00:12",
    "company_name": "Grant Leading Technology, LLC",
    "skills": "oracle"
  },
  {
    "job_id": 1228142,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-09-22 01:00:12",
    "company_name": "Grant Leading Technology, LLC",
    "skills": "unix"
  },
  {
    "job_id": 1228142,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-09-22 01:00:12",
    "company_name": "Grant Leading Technology, LLC",
    "skills": "excel"
  },
  {
    "job_id": 1228142,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-09-22 01:00:12",
    "company_name": "Grant Leading Technology, LLC",
    "skills": "tableau"
  },
  {
    "job_id": 1228142,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-09-22 01:00:12",
    "company_name": "Grant Leading Technology, LLC",
    "skills": "power bi"
  },
  {
    "job_id": 1228142,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-09-22 01:00:12",
    "company_name": "Grant Leading Technology, LLC",
    "skills": "visio"
  },
  {
    "job_id": 846860,
    "role_name": "Real Estate Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-09-12 10:01:41",
    "company_name": "Get It Recruit - Real Estate",
    "skills": "bigquery"
  },
  {
    "job_id": 846860,
    "role_name": "Real Estate Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-09-12 10:01:41",
    "company_name": "Get It Recruit - Real Estate",
    "skills": "tableau"
  },
  {
    "job_id": 846860,
    "role_name": "Real Estate Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-09-12 10:01:41",
    "company_name": "Get It Recruit - Real Estate",
    "skills": "ssrs"
  },
  {
    "job_id": 514485,
    "role_name": "Health Data Lead Analyst - Fully Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-07-15 10:00:20",
    "company_name": "Constant Associates",
    "skills": "sql"
  },
  {
    "job_id": 514485,
    "role_name": "Health Data Lead Analyst - Fully Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-07-15 10:00:20",
    "company_name": "Constant Associates",
    "skills": "python"
  },
  {
    "job_id": 514485,
    "role_name": "Health Data Lead Analyst - Fully Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-07-15 10:00:20",
    "company_name": "Constant Associates",
    "skills": "r"
  },
  {
    "job_id": 514485,
    "role_name": "Health Data Lead Analyst - Fully Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-07-15 10:00:20",
    "company_name": "Constant Associates",
    "skills": "sas"
  },
  {
    "job_id": 514485,
    "role_name": "Health Data Lead Analyst - Fully Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-07-15 10:00:20",
    "company_name": "Constant Associates",
    "skills": "excel"
  },
  {
    "job_id": 514485,
    "role_name": "Health Data Lead Analyst - Fully Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-07-15 10:00:20",
    "company_name": "Constant Associates",
    "skills": "sas"
  },
  {
    "job_id": 468153,
    "role_name": "Telecom Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-07-16 00:03:10",
    "company_name": "Axelerate",
    "skills": "excel"
  },
  {
    "job_id": 391159,
    "role_name": "Data Science Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-01-11 08:00:02",
    "company_name": "CVS Health",
    "skills": "sql"
  },
  {
    "job_id": 391159,
    "role_name": "Data Science Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-01-11 08:00:02",
    "company_name": "CVS Health",
    "skills": "python"
  },
  {
    "job_id": 391159,
    "role_name": "Data Science Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-01-11 08:00:02",
    "company_name": "CVS Health",
    "skills": "r"
  },
  {
    "job_id": 1560173,
    "role_name": "100% REMOTE Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-01-20 17:00:34",
    "company_name": "CyberCoders",
    "skills": "sql"
  },
  {
    "job_id": 1560173,
    "role_name": "100% REMOTE Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-01-20 17:00:34",
    "company_name": "CyberCoders",
    "skills": "python"
  },
  {
    "job_id": 1560173,
    "role_name": "100% REMOTE Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-01-20 17:00:34",
    "company_name": "CyberCoders",
    "skills": "aws"
  },
  {
    "job_id": 1560173,
    "role_name": "100% REMOTE Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-01-20 17:00:34",
    "company_name": "CyberCoders",
    "skills": "pandas"
  },
  {
    "job_id": 1560173,
    "role_name": "100% REMOTE Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-01-20 17:00:34",
    "company_name": "CyberCoders",
    "skills": "numpy"
  },
  {
    "job_id": 1560173,
    "role_name": "100% REMOTE Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-01-20 17:00:34",
    "company_name": "CyberCoders",
    "skills": "plotly"
  },
  {
    "job_id": 1560173,
    "role_name": "100% REMOTE Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-01-20 17:00:34",
    "company_name": "CyberCoders",
    "skills": "seaborn"
  },
  {
    "job_id": 1560173,
    "role_name": "100% REMOTE Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-01-20 17:00:34",
    "company_name": "CyberCoders",
    "skills": "word"
  },
  {
    "job_id": 1647550,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-04-28 10:57:37",
    "company_name": "Get It Recruit - Finance",
    "skills": "sql"
  },
  {
    "job_id": 1647550,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-04-28 10:57:37",
    "company_name": "Get It Recruit - Finance",
    "skills": "sas"
  },
  {
    "job_id": 1647550,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-04-28 10:57:37",
    "company_name": "Get It Recruit - Finance",
    "skills": "vb.net"
  },
  {
    "job_id": 1647550,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-04-28 10:57:37",
    "company_name": "Get It Recruit - Finance",
    "skills": "oracle"
  },
  {
    "job_id": 1647550,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-04-28 10:57:37",
    "company_name": "Get It Recruit - Finance",
    "skills": "sas"
  },
  {
    "job_id": 382064,
    "role_name": "Data Analyst or Data Scientist",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-12-29 12:00:51",
    "company_name": "Get It Recruit - Finance",
    "skills": "sql"
  },
  {
    "job_id": 382064,
    "role_name": "Data Analyst or Data Scientist",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-12-29 12:00:51",
    "company_name": "Get It Recruit - Finance",
    "skills": "python"
  },
  {
    "job_id": 382064,
    "role_name": "Data Analyst or Data Scientist",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-12-29 12:00:51",
    "company_name": "Get It Recruit - Finance",
    "skills": "r"
  },
  {
    "job_id": 648986,
    "role_name": "Healthcare Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-10-01 15:00:46",
    "company_name": "Get It Recruit - Finance",
    "skills": "sql"
  },
  {
    "job_id": 648986,
    "role_name": "Healthcare Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-10-01 15:00:46",
    "company_name": "Get It Recruit - Finance",
    "skills": "excel"
  },
  {
    "job_id": 354417,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-03-09 01:00:37",
    "company_name": "EcoCart",
    "skills": "sql"
  },
  {
    "job_id": 354417,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-03-09 01:00:37",
    "company_name": "EcoCart",
    "skills": "python"
  },
  {
    "job_id": 354417,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-03-09 01:00:37",
    "company_name": "EcoCart",
    "skills": "aws"
  },
  {
    "job_id": 354417,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-03-09 01:00:37",
    "company_name": "EcoCart",
    "skills": "redshift"
  },
  {
    "job_id": 354417,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-03-09 01:00:37",
    "company_name": "EcoCart",
    "skills": "tableau"
  },
  {
    "job_id": 354417,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-03-09 01:00:37",
    "company_name": "EcoCart",
    "skills": "power bi"
  },
  {
    "job_id": 354417,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-03-09 01:00:37",
    "company_name": "EcoCart",
    "skills": "clickup"
  },
  {
    "job_id": 1244897,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-09-11 10:00:24",
    "company_name": "Get It Recruit - Real Estate",
    "skills": "sql"
  },
  {
    "job_id": 1244897,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-09-11 10:00:24",
    "company_name": "Get It Recruit - Real Estate",
    "skills": "bigquery"
  },
  {
    "job_id": 1244897,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-09-11 10:00:24",
    "company_name": "Get It Recruit - Real Estate",
    "skills": "tableau"
  },
  {
    "job_id": 1244897,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-09-11 10:00:24",
    "company_name": "Get It Recruit - Real Estate",
    "skills": "ssrs"
  },
  {
    "job_id": 914174,
    "role_name": "Data Analyst, Supply Chain (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-01-04 03:34:13",
    "company_name": "Home Depot / THD",
    "skills": "sql"
  },
  {
    "job_id": 914174,
    "role_name": "Data Analyst, Supply Chain (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-01-04 03:34:13",
    "company_name": "Home Depot / THD",
    "skills": "sql server"
  },
  {
    "job_id": 914174,
    "role_name": "Data Analyst, Supply Chain (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-01-04 03:34:13",
    "company_name": "Home Depot / THD",
    "skills": "oracle"
  },
  {
    "job_id": 326110,
    "role_name": "Healthcare Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-03-06 00:00:02",
    "company_name": "Preveta",
    "skills": "sql"
  },
  {
    "job_id": 326110,
    "role_name": "Healthcare Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-03-06 00:00:02",
    "company_name": "Preveta",
    "skills": "excel"
  },
  {
    "job_id": 326110,
    "role_name": "Healthcare Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-03-06 00:00:02",
    "company_name": "Preveta",
    "skills": "tableau"
  },
  {
    "job_id": 326110,
    "role_name": "Healthcare Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-03-06 00:00:02",
    "company_name": "Preveta",
    "skills": "power bi"
  },
  {
    "job_id": 326110,
    "role_name": "Healthcare Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-03-06 00:00:02",
    "company_name": "Preveta",
    "skills": "qlik"
  },
  {
    "job_id": 258262,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-09-11 10:00:24",
    "company_name": "Get It Recruit - Real Estate",
    "skills": "sql"
  },
  {
    "job_id": 258262,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-09-11 10:00:24",
    "company_name": "Get It Recruit - Real Estate",
    "skills": "bigquery"
  },
  {
    "job_id": 258262,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-09-11 10:00:24",
    "company_name": "Get It Recruit - Real Estate",
    "skills": "tableau"
  },
  {
    "job_id": 258262,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-09-11 10:00:24",
    "company_name": "Get It Recruit - Real Estate",
    "skills": "ssrs"
  },
  {
    "job_id": 680315,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-05-28 19:14:00",
    "company_name": "Gotely",
    "skills": "sql"
  },
  {
    "job_id": 680315,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-05-28 19:14:00",
    "company_name": "Gotely",
    "skills": "python"
  },
  {
    "job_id": 680315,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-05-28 19:14:00",
    "company_name": "Gotely",
    "skills": "r"
  },
  {
    "job_id": 680315,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-05-28 19:14:00",
    "company_name": "Gotely",
    "skills": "tableau"
  },
  {
    "job_id": 680315,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-05-28 19:14:00",
    "company_name": "Gotely",
    "skills": "power bi"
  },
  {
    "job_id": 811436,
    "role_name": "Strategic Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-12-25 12:00:51",
    "company_name": "Get It Recruit - Finance",
    "skills": "excel"
  },
  {
    "job_id": 811436,
    "role_name": "Strategic Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-12-25 12:00:51",
    "company_name": "Get It Recruit - Finance",
    "skills": "word"
  },
  {
    "job_id": 811436,
    "role_name": "Strategic Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-12-25 12:00:51",
    "company_name": "Get It Recruit - Finance",
    "skills": "powerpoint"
  },
  {
    "job_id": 811436,
    "role_name": "Strategic Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-12-25 12:00:51",
    "company_name": "Get It Recruit - Finance",
    "skills": "planner"
  },
  {
    "job_id": 613034,
    "role_name": "Credit Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-09-09 18:00:51",
    "company_name": "Get It Recruit - Finance",
    "skills": "sql"
  },
  {
    "job_id": 613034,
    "role_name": "Credit Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-09-09 18:00:51",
    "company_name": "Get It Recruit - Finance",
    "skills": "python"
  },
  {
    "job_id": 613034,
    "role_name": "Credit Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-09-09 18:00:51",
    "company_name": "Get It Recruit - Finance",
    "skills": "tableau"
  },
  {
    "job_id": 613034,
    "role_name": "Credit Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-09-09 18:00:51",
    "company_name": "Get It Recruit - Finance",
    "skills": "looker"
  },
  {
    "job_id": 714930,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-01-10 08:00:06",
    "company_name": "Motion Recruitment",
    "skills": "sql"
  },
  {
    "job_id": 714930,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-01-10 08:00:06",
    "company_name": "Motion Recruitment",
    "skills": "python"
  },
  {
    "job_id": 714930,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-01-10 08:00:06",
    "company_name": "Motion Recruitment",
    "skills": "r"
  },
  {
    "job_id": 714930,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-01-10 08:00:06",
    "company_name": "Motion Recruitment",
    "skills": "tableau"
  },
  {
    "job_id": 714930,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-01-10 08:00:06",
    "company_name": "Motion Recruitment",
    "skills": "looker"
  },
  {
    "job_id": 1186631,
    "role_name": "Healthcare Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-03-22 20:07:09",
    "company_name": "Adaptive Solutions Group",
    "skills": "sql"
  },
  {
    "job_id": 1186631,
    "role_name": "Healthcare Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-03-22 20:07:09",
    "company_name": "Adaptive Solutions Group",
    "skills": "excel"
  },
  {
    "job_id": 1186631,
    "role_name": "Healthcare Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-03-22 20:07:09",
    "company_name": "Adaptive Solutions Group",
    "skills": "tableau"
  },
  {
    "job_id": 1186631,
    "role_name": "Healthcare Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-03-22 20:07:09",
    "company_name": "Adaptive Solutions Group",
    "skills": "alteryx"
  },
  {
    "job_id": 419649,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-10-10 20:01:18",
    "company_name": "Get It Recruit - Finance",
    "skills": "sql"
  },
  {
    "job_id": 419649,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-10-10 20:01:18",
    "company_name": "Get It Recruit - Finance",
    "skills": "python"
  },
  {
    "job_id": 1152523,
    "role_name": "Real Estate Transaction Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-09-21 22:00:08",
    "company_name": "Get It Recruit - Real Estate",
    "skills": "excel"
  },
  {
    "job_id": 1152523,
    "role_name": "Real Estate Transaction Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-09-21 22:00:08",
    "company_name": "Get It Recruit - Real Estate",
    "skills": "word"
  },
  {
    "job_id": 1152523,
    "role_name": "Real Estate Transaction Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-09-21 22:00:08",
    "company_name": "Get It Recruit - Real Estate",
    "skills": "powerpoint"
  },
  {
    "job_id": 1152523,
    "role_name": "Real Estate Transaction Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-09-21 22:00:08",
    "company_name": "Get It Recruit - Real Estate",
    "skills": "outlook"
  },
  {
    "job_id": 196796,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-08-19 10:21:49",
    "company_name": "Angi",
    "skills": "sql"
  },
  {
    "job_id": 196796,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-08-19 10:21:49",
    "company_name": "Angi",
    "skills": "python"
  },
  {
    "job_id": 196796,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-08-19 10:21:49",
    "company_name": "Angi",
    "skills": "r"
  },
  {
    "job_id": 196796,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-08-19 10:21:49",
    "company_name": "Angi",
    "skills": "excel"
  },
  {
    "job_id": 293077,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-12-13 10:00:11",
    "company_name": "Get It Recruit - Administrative",
    "skills": "excel"
  },
  {
    "job_id": 293077,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-12-13 10:00:11",
    "company_name": "Get It Recruit - Administrative",
    "skills": "powerpoint"
  },
  {
    "job_id": 293077,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "90000.0",
    "posted_date": "2023-12-13 10:00:11",
    "company_name": "Get It Recruit - Administrative",
    "skills": "microsoft teams"
  },
  {
    "job_id": 122927,
    "role_name": "Data Analyst (Modeling) (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "89796.0",
    "posted_date": "2023-05-01 18:01:05",
    "company_name": "Heluna Health",
    "skills": "r"
  },
  {
    "job_id": 122927,
    "role_name": "Data Analyst (Modeling) (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "89796.0",
    "posted_date": "2023-05-01 18:01:05",
    "company_name": "Heluna Health",
    "skills": "sas"
  },
  {
    "job_id": 122927,
    "role_name": "Data Analyst (Modeling) (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "89796.0",
    "posted_date": "2023-05-01 18:01:05",
    "company_name": "Heluna Health",
    "skills": "julia"
  },
  {
    "job_id": 122927,
    "role_name": "Data Analyst (Modeling) (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "89796.0",
    "posted_date": "2023-05-01 18:01:05",
    "company_name": "Heluna Health",
    "skills": "sas"
  },
  {
    "job_id": 1618146,
    "role_name": "Mobile Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "89500.0",
    "posted_date": "2023-06-28 17:00:29",
    "company_name": "Verizon",
    "skills": "power bi"
  },
  {
    "job_id": 833662,
    "role_name": "Marketing Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "89000.0",
    "posted_date": "2023-07-31 17:00:15",
    "company_name": "World Education Services",
    "skills": "sql"
  },
  {
    "job_id": 833662,
    "role_name": "Marketing Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "89000.0",
    "posted_date": "2023-07-31 17:00:15",
    "company_name": "World Education Services",
    "skills": "python"
  },
  {
    "job_id": 833662,
    "role_name": "Marketing Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "89000.0",
    "posted_date": "2023-07-31 17:00:15",
    "company_name": "World Education Services",
    "skills": "scala"
  },
  {
    "job_id": 833662,
    "role_name": "Marketing Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "89000.0",
    "posted_date": "2023-07-31 17:00:15",
    "company_name": "World Education Services",
    "skills": "java"
  },
  {
    "job_id": 833662,
    "role_name": "Marketing Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "89000.0",
    "posted_date": "2023-07-31 17:00:15",
    "company_name": "World Education Services",
    "skills": "r"
  },
  {
    "job_id": 833662,
    "role_name": "Marketing Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "89000.0",
    "posted_date": "2023-07-31 17:00:15",
    "company_name": "World Education Services",
    "skills": "javascript"
  },
  {
    "job_id": 833662,
    "role_name": "Marketing Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "89000.0",
    "posted_date": "2023-07-31 17:00:15",
    "company_name": "World Education Services",
    "skills": "snowflake"
  },
  {
    "job_id": 833662,
    "role_name": "Marketing Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "89000.0",
    "posted_date": "2023-07-31 17:00:15",
    "company_name": "World Education Services",
    "skills": "tableau"
  },
  {
    "job_id": 833662,
    "role_name": "Marketing Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "89000.0",
    "posted_date": "2023-07-31 17:00:15",
    "company_name": "World Education Services",
    "skills": "jira"
  },
  {
    "job_id": 833662,
    "role_name": "Marketing Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "89000.0",
    "posted_date": "2023-07-31 17:00:15",
    "company_name": "World Education Services",
    "skills": "confluence"
  },
  {
    "job_id": 660036,
    "role_name": "Senior Supply Chain Analytics Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "89000.0",
    "posted_date": "2023-10-12 13:02:19",
    "company_name": "Get It Recruit - Transportation",
    "skills": "python"
  },
  {
    "job_id": 660036,
    "role_name": "Senior Supply Chain Analytics Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "89000.0",
    "posted_date": "2023-10-12 13:02:19",
    "company_name": "Get It Recruit - Transportation",
    "skills": "r"
  },
  {
    "job_id": 660036,
    "role_name": "Senior Supply Chain Analytics Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "89000.0",
    "posted_date": "2023-10-12 13:02:19",
    "company_name": "Get It Recruit - Transportation",
    "skills": "tableau"
  },
  {
    "job_id": 660036,
    "role_name": "Senior Supply Chain Analytics Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "89000.0",
    "posted_date": "2023-10-12 13:02:19",
    "company_name": "Get It Recruit - Transportation",
    "skills": "alteryx"
  },
  {
    "job_id": 1657752,
    "role_name": "Supply Chain Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "88000.0",
    "posted_date": "2023-07-01 07:00:00",
    "company_name": "Get It Recruit - Transportation",
    "skills": "excel"
  },
  {
    "job_id": 1657752,
    "role_name": "Supply Chain Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "88000.0",
    "posted_date": "2023-07-01 07:00:00",
    "company_name": "Get It Recruit - Transportation",
    "skills": "word"
  },
  {
    "job_id": 1657752,
    "role_name": "Supply Chain Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "88000.0",
    "posted_date": "2023-07-01 07:00:00",
    "company_name": "Get It Recruit - Transportation",
    "skills": "powerpoint"
  },
  {
    "job_id": 1657752,
    "role_name": "Supply Chain Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "88000.0",
    "posted_date": "2023-07-01 07:00:00",
    "company_name": "Get It Recruit - Transportation",
    "skills": "outlook"
  },
  {
    "job_id": 66566,
    "role_name": "Healthcare Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "87500.0",
    "posted_date": "2023-06-26 16:56:05",
    "company_name": "Vatica Health",
    "skills": "sql"
  },
  {
    "job_id": 66566,
    "role_name": "Healthcare Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "87500.0",
    "posted_date": "2023-06-26 16:56:05",
    "company_name": "Vatica Health",
    "skills": "go"
  },
  {
    "job_id": 66566,
    "role_name": "Healthcare Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "87500.0",
    "posted_date": "2023-06-26 16:56:05",
    "company_name": "Vatica Health",
    "skills": "excel"
  },
  {
    "job_id": 66566,
    "role_name": "Healthcare Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "87500.0",
    "posted_date": "2023-06-26 16:56:05",
    "company_name": "Vatica Health",
    "skills": "tableau"
  },
  {
    "job_id": 66566,
    "role_name": "Healthcare Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "87500.0",
    "posted_date": "2023-06-26 16:56:05",
    "company_name": "Vatica Health",
    "skills": "powerpoint"
  },
  {
    "job_id": 748524,
    "role_name": "Senior Financial and Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "87500.0",
    "posted_date": "2023-06-30 21:00:14",
    "company_name": "Oxfam America",
    "skills": "sql"
  },
  {
    "job_id": 748524,
    "role_name": "Senior Financial and Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "87500.0",
    "posted_date": "2023-06-30 21:00:14",
    "company_name": "Oxfam America",
    "skills": "python"
  },
  {
    "job_id": 748524,
    "role_name": "Senior Financial and Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "87500.0",
    "posted_date": "2023-06-30 21:00:14",
    "company_name": "Oxfam America",
    "skills": "oracle"
  },
  {
    "job_id": 748524,
    "role_name": "Senior Financial and Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "87500.0",
    "posted_date": "2023-06-30 21:00:14",
    "company_name": "Oxfam America",
    "skills": "excel"
  },
  {
    "job_id": 748524,
    "role_name": "Senior Financial and Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "87500.0",
    "posted_date": "2023-06-30 21:00:14",
    "company_name": "Oxfam America",
    "skills": "tableau"
  },
  {
    "job_id": 748524,
    "role_name": "Senior Financial and Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "87500.0",
    "posted_date": "2023-06-30 21:00:14",
    "company_name": "Oxfam America",
    "skills": "power bi"
  },
  {
    "job_id": 748524,
    "role_name": "Senior Financial and Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "87500.0",
    "posted_date": "2023-06-30 21:00:14",
    "company_name": "Oxfam America",
    "skills": "powerpoint"
  },
  {
    "job_id": 748524,
    "role_name": "Senior Financial and Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "87500.0",
    "posted_date": "2023-06-30 21:00:14",
    "company_name": "Oxfam America",
    "skills": "planner"
  },
  {
    "job_id": 1433360,
    "role_name": "Data Analyst - New Grad - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "87500.0",
    "posted_date": "2023-09-04 15:01:59",
    "company_name": "SeatGeek",
    "skills": "sql"
  },
  {
    "job_id": 1433360,
    "role_name": "Data Analyst - New Grad - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "87500.0",
    "posted_date": "2023-09-04 15:01:59",
    "company_name": "SeatGeek",
    "skills": "redshift"
  },
  {
    "job_id": 1433360,
    "role_name": "Data Analyst - New Grad - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "87500.0",
    "posted_date": "2023-09-04 15:01:59",
    "company_name": "SeatGeek",
    "skills": "spring"
  },
  {
    "job_id": 1433360,
    "role_name": "Data Analyst - New Grad - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "87500.0",
    "posted_date": "2023-09-04 15:01:59",
    "company_name": "SeatGeek",
    "skills": "looker"
  },
  {
    "job_id": 915649,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "87500.0",
    "posted_date": "2023-06-01 09:01:06",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 915649,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "87500.0",
    "posted_date": "2023-06-01 09:01:06",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "excel"
  },
  {
    "job_id": 915649,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "87500.0",
    "posted_date": "2023-06-01 09:01:06",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "power bi"
  },
  {
    "job_id": 1489901,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "87500.0",
    "posted_date": "2023-03-10 17:08:02",
    "company_name": "Predictive Data Lab",
    "skills": "sql"
  },
  {
    "job_id": 1489901,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "87500.0",
    "posted_date": "2023-03-10 17:08:02",
    "company_name": "Predictive Data Lab",
    "skills": "azure"
  },
  {
    "job_id": 30317,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "87500.0",
    "posted_date": "2023-04-28 20:56:12",
    "company_name": "Insight Global",
    "skills": "sql"
  },
  {
    "job_id": 30317,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "87500.0",
    "posted_date": "2023-04-28 20:56:12",
    "company_name": "Insight Global",
    "skills": "c#"
  },
  {
    "job_id": 30317,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "87500.0",
    "posted_date": "2023-04-28 20:56:12",
    "company_name": "Insight Global",
    "skills": "sql server"
  },
  {
    "job_id": 30317,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "87500.0",
    "posted_date": "2023-04-28 20:56:12",
    "company_name": "Insight Global",
    "skills": "excel"
  },
  {
    "job_id": 30317,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "87500.0",
    "posted_date": "2023-04-28 20:56:12",
    "company_name": "Insight Global",
    "skills": "flow"
  },
  {
    "job_id": 352252,
    "role_name": "Media Data Analyst/Media Coordinator",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "87500.0",
    "posted_date": "2023-09-10 11:00:02",
    "company_name": "Get It Recruit - Administrative",
    "skills": "excel"
  },
  {
    "job_id": 352252,
    "role_name": "Media Data Analyst/Media Coordinator",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "87500.0",
    "posted_date": "2023-09-10 11:00:02",
    "company_name": "Get It Recruit - Administrative",
    "skills": "word"
  },
  {
    "job_id": 352252,
    "role_name": "Media Data Analyst/Media Coordinator",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "87500.0",
    "posted_date": "2023-09-10 11:00:02",
    "company_name": "Get It Recruit - Administrative",
    "skills": "sharepoint"
  },
  {
    "job_id": 961041,
    "role_name": "Treasury Data Analyst II",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "87000.0",
    "posted_date": "2023-12-08 09:01:07",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 961041,
    "role_name": "Treasury Data Analyst II",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "87000.0",
    "posted_date": "2023-12-08 09:01:07",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "python"
  },
  {
    "job_id": 961041,
    "role_name": "Treasury Data Analyst II",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "87000.0",
    "posted_date": "2023-12-08 09:01:07",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "r"
  },
  {
    "job_id": 961041,
    "role_name": "Treasury Data Analyst II",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "87000.0",
    "posted_date": "2023-12-08 09:01:07",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "tableau"
  },
  {
    "job_id": 961041,
    "role_name": "Treasury Data Analyst II",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "87000.0",
    "posted_date": "2023-12-08 09:01:07",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "power bi"
  },
  {
    "job_id": 916210,
    "role_name": "Treasury Data Analyst II",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "87000.0",
    "posted_date": "2023-11-22 09:01:38",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 916210,
    "role_name": "Treasury Data Analyst II",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "87000.0",
    "posted_date": "2023-11-22 09:01:38",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "python"
  },
  {
    "job_id": 916210,
    "role_name": "Treasury Data Analyst II",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "87000.0",
    "posted_date": "2023-11-22 09:01:38",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "r"
  },
  {
    "job_id": 916210,
    "role_name": "Treasury Data Analyst II",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "87000.0",
    "posted_date": "2023-11-22 09:01:38",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "tableau"
  },
  {
    "job_id": 916210,
    "role_name": "Treasury Data Analyst II",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "87000.0",
    "posted_date": "2023-11-22 09:01:38",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "power bi"
  },
  {
    "job_id": 916210,
    "role_name": "Treasury Data Analyst II",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "87000.0",
    "posted_date": "2023-11-22 09:01:38",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "flow"
  },
  {
    "job_id": 1704094,
    "role_name": "Remote Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "86500.0",
    "posted_date": "2023-04-16 10:01:19",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 1704094,
    "role_name": "Remote Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "86500.0",
    "posted_date": "2023-04-16 10:01:19",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "oracle"
  },
  {
    "job_id": 401243,
    "role_name": "Remote Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "86500.0",
    "posted_date": "2023-04-16 09:01:19",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 401243,
    "role_name": "Remote Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "86500.0",
    "posted_date": "2023-04-16 09:01:19",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "oracle"
  },
  {
    "job_id": 456839,
    "role_name": "Telecom Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "86000.0",
    "posted_date": "2023-04-21 08:01:49",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 456839,
    "role_name": "Telecom Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "86000.0",
    "posted_date": "2023-04-21 08:01:49",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "python"
  },
  {
    "job_id": 456839,
    "role_name": "Telecom Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "86000.0",
    "posted_date": "2023-04-21 08:01:49",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sheets"
  },
  {
    "job_id": 1782272,
    "role_name": "Marketing Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "85000.0",
    "posted_date": "2023-01-14 04:03:04",
    "company_name": "FocusKPI Inc.",
    "skills": "sql"
  },
  {
    "job_id": 1782272,
    "role_name": "Marketing Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "85000.0",
    "posted_date": "2023-01-14 04:03:04",
    "company_name": "FocusKPI Inc.",
    "skills": "python"
  },
  {
    "job_id": 1782272,
    "role_name": "Marketing Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "85000.0",
    "posted_date": "2023-01-14 04:03:04",
    "company_name": "FocusKPI Inc.",
    "skills": "excel"
  },
  {
    "job_id": 1782272,
    "role_name": "Marketing Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "85000.0",
    "posted_date": "2023-01-14 04:03:04",
    "company_name": "FocusKPI Inc.",
    "skills": "powerpoint"
  },
  {
    "job_id": 1762396,
    "role_name": "Data Analyst & Dashboard Developer",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "85000.0",
    "posted_date": "2023-03-11 20:00:00",
    "company_name": "Impact Genome",
    "skills": "tableau"
  },
  {
    "job_id": 1762396,
    "role_name": "Data Analyst & Dashboard Developer",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "85000.0",
    "posted_date": "2023-03-11 20:00:00",
    "company_name": "Impact Genome",
    "skills": "terminal"
  },
  {
    "job_id": 384007,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "85000.0",
    "posted_date": "2023-07-24 07:01:42",
    "company_name": "Motion Recruitment",
    "skills": "sql"
  },
  {
    "job_id": 384007,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "85000.0",
    "posted_date": "2023-07-24 07:01:42",
    "company_name": "Motion Recruitment",
    "skills": "mysql"
  },
  {
    "job_id": 384007,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "85000.0",
    "posted_date": "2023-07-24 07:01:42",
    "company_name": "Motion Recruitment",
    "skills": "sql server"
  },
  {
    "job_id": 384007,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "85000.0",
    "posted_date": "2023-07-24 07:01:42",
    "company_name": "Motion Recruitment",
    "skills": "azure"
  },
  {
    "job_id": 384007,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "85000.0",
    "posted_date": "2023-07-24 07:01:42",
    "company_name": "Motion Recruitment",
    "skills": "jira"
  },
  {
    "job_id": 1458260,
    "role_name": "Data Analyst / Software Developer",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "85000.0",
    "posted_date": "2023-12-19 14:00:20",
    "company_name": "QSE7, LLC",
    "skills": "vba"
  },
  {
    "job_id": 1458260,
    "role_name": "Data Analyst / Software Developer",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "85000.0",
    "posted_date": "2023-12-19 14:00:20",
    "company_name": "QSE7, LLC",
    "skills": "excel"
  },
  {
    "job_id": 1458260,
    "role_name": "Data Analyst / Software Developer",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "85000.0",
    "posted_date": "2023-12-19 14:00:20",
    "company_name": "QSE7, LLC",
    "skills": "tableau"
  },
  {
    "job_id": 1458260,
    "role_name": "Data Analyst / Software Developer",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "85000.0",
    "posted_date": "2023-12-19 14:00:20",
    "company_name": "QSE7, LLC",
    "skills": "power bi"
  },
  {
    "job_id": 1458260,
    "role_name": "Data Analyst / Software Developer",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "85000.0",
    "posted_date": "2023-12-19 14:00:20",
    "company_name": "QSE7, LLC",
    "skills": "sharepoint"
  },
  {
    "job_id": 50602,
    "role_name": "Data Analyst & Dashboard Developer",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "85000.0",
    "posted_date": "2023-05-17 08:59:58",
    "company_name": "Impact Genome",
    "skills": "tableau"
  },
  {
    "job_id": 50602,
    "role_name": "Data Analyst & Dashboard Developer",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "85000.0",
    "posted_date": "2023-05-17 08:59:58",
    "company_name": "Impact Genome",
    "skills": "terminal"
  },
  {
    "job_id": 1640252,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "85000.0",
    "posted_date": "2023-11-16 08:00:11",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "r"
  },
  {
    "job_id": 1640252,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "85000.0",
    "posted_date": "2023-11-16 08:00:11",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "tableau"
  },
  {
    "job_id": 1215316,
    "role_name": "Data Analyst & Dashboard Developer",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "85000.0",
    "posted_date": "2023-04-04 20:00:01",
    "company_name": "Impact Genome",
    "skills": "tableau"
  },
  {
    "job_id": 1215316,
    "role_name": "Data Analyst & Dashboard Developer",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "85000.0",
    "posted_date": "2023-04-04 20:00:01",
    "company_name": "Impact Genome",
    "skills": "terminal"
  },
  {
    "job_id": 27772,
    "role_name": "Data Analyst - DHS Clearance Required Remote / Telecommute Jobs",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "85000.0",
    "posted_date": "2023-10-04 16:00:22",
    "company_name": "Redwood Strategy Group",
    "skills": "sql"
  },
  {
    "job_id": 27772,
    "role_name": "Data Analyst - DHS Clearance Required Remote / Telecommute Jobs",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "85000.0",
    "posted_date": "2023-10-04 16:00:22",
    "company_name": "Redwood Strategy Group",
    "skills": "python"
  },
  {
    "job_id": 27772,
    "role_name": "Data Analyst - DHS Clearance Required Remote / Telecommute Jobs",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "85000.0",
    "posted_date": "2023-10-04 16:00:22",
    "company_name": "Redwood Strategy Group",
    "skills": "r"
  },
  {
    "job_id": 27772,
    "role_name": "Data Analyst - DHS Clearance Required Remote / Telecommute Jobs",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "85000.0",
    "posted_date": "2023-10-04 16:00:22",
    "company_name": "Redwood Strategy Group",
    "skills": "excel"
  },
  {
    "job_id": 27772,
    "role_name": "Data Analyst - DHS Clearance Required Remote / Telecommute Jobs",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "85000.0",
    "posted_date": "2023-10-04 16:00:22",
    "company_name": "Redwood Strategy Group",
    "skills": "tableau"
  },
  {
    "job_id": 27772,
    "role_name": "Data Analyst - DHS Clearance Required Remote / Telecommute Jobs",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "85000.0",
    "posted_date": "2023-10-04 16:00:22",
    "company_name": "Redwood Strategy Group",
    "skills": "word"
  },
  {
    "job_id": 27772,
    "role_name": "Data Analyst - DHS Clearance Required Remote / Telecommute Jobs",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "85000.0",
    "posted_date": "2023-10-04 16:00:22",
    "company_name": "Redwood Strategy Group",
    "skills": "powerpoint"
  },
  {
    "job_id": 27772,
    "role_name": "Data Analyst - DHS Clearance Required Remote / Telecommute Jobs",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "85000.0",
    "posted_date": "2023-10-04 16:00:22",
    "company_name": "Redwood Strategy Group",
    "skills": "outlook"
  },
  {
    "job_id": 27772,
    "role_name": "Data Analyst - DHS Clearance Required Remote / Telecommute Jobs",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "85000.0",
    "posted_date": "2023-10-04 16:00:22",
    "company_name": "Redwood Strategy Group",
    "skills": "visio"
  },
  {
    "job_id": 710614,
    "role_name": "Data Mining Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "85000.0",
    "posted_date": "2023-03-28 18:02:56",
    "company_name": "Envision Staffing Solutions",
    "skills": "excel"
  },
  {
    "job_id": 710614,
    "role_name": "Data Mining Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "85000.0",
    "posted_date": "2023-03-28 18:02:56",
    "company_name": "Envision Staffing Solutions",
    "skills": "word"
  },
  {
    "job_id": 710614,
    "role_name": "Data Mining Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "85000.0",
    "posted_date": "2023-03-28 18:02:56",
    "company_name": "Envision Staffing Solutions",
    "skills": "spreadsheet"
  },
  {
    "job_id": 710614,
    "role_name": "Data Mining Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "85000.0",
    "posted_date": "2023-03-28 18:02:56",
    "company_name": "Envision Staffing Solutions",
    "skills": "powerpoint"
  },
  {
    "job_id": 1085007,
    "role_name": "Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "85000.0",
    "posted_date": "2023-09-18 22:59:58",
    "company_name": "DeepIntent",
    "skills": "sql"
  },
  {
    "job_id": 1085007,
    "role_name": "Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "85000.0",
    "posted_date": "2023-09-18 22:59:58",
    "company_name": "DeepIntent",
    "skills": "r"
  },
  {
    "job_id": 1085007,
    "role_name": "Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "85000.0",
    "posted_date": "2023-09-18 22:59:58",
    "company_name": "DeepIntent",
    "skills": "excel"
  },
  {
    "job_id": 1085007,
    "role_name": "Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "85000.0",
    "posted_date": "2023-09-18 22:59:58",
    "company_name": "DeepIntent",
    "skills": "powerpoint"
  },
  {
    "job_id": 52176,
    "role_name": "PPM Data Analyst - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "85000.0",
    "posted_date": "2023-02-03 21:01:33",
    "company_name": "Mint Mobile",
    "skills": "express"
  },
  {
    "job_id": 52176,
    "role_name": "PPM Data Analyst - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "85000.0",
    "posted_date": "2023-02-03 21:01:33",
    "company_name": "Mint Mobile",
    "skills": "excel"
  },
  {
    "job_id": 52176,
    "role_name": "PPM Data Analyst - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "85000.0",
    "posted_date": "2023-02-03 21:01:33",
    "company_name": "Mint Mobile",
    "skills": "flow"
  },
  {
    "job_id": 52176,
    "role_name": "PPM Data Analyst - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "85000.0",
    "posted_date": "2023-02-03 21:01:33",
    "company_name": "Mint Mobile",
    "skills": "atlassian"
  },
  {
    "job_id": 52176,
    "role_name": "PPM Data Analyst - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "85000.0",
    "posted_date": "2023-02-03 21:01:33",
    "company_name": "Mint Mobile",
    "skills": "chef"
  },
  {
    "job_id": 196337,
    "role_name": "Predictive Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "85000.0",
    "posted_date": "2023-03-14 18:53:49",
    "company_name": "SimioCloud",
    "skills": "sql"
  },
  {
    "job_id": 196337,
    "role_name": "Predictive Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "85000.0",
    "posted_date": "2023-03-14 18:53:49",
    "company_name": "SimioCloud",
    "skills": "python"
  },
  {
    "job_id": 196337,
    "role_name": "Predictive Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "85000.0",
    "posted_date": "2023-03-14 18:53:49",
    "company_name": "SimioCloud",
    "skills": "r"
  },
  {
    "job_id": 196337,
    "role_name": "Predictive Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "85000.0",
    "posted_date": "2023-03-14 18:53:49",
    "company_name": "SimioCloud",
    "skills": "alteryx"
  },
  {
    "job_id": 1112585,
    "role_name": "Senior Data Analyst II",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "85000.0",
    "posted_date": "2023-08-28 17:00:25",
    "company_name": "BlueLabs Analytics, Inc.",
    "skills": "sql"
  },
  {
    "job_id": 1112585,
    "role_name": "Senior Data Analyst II",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "85000.0",
    "posted_date": "2023-08-28 17:00:25",
    "company_name": "BlueLabs Analytics, Inc.",
    "skills": "python"
  },
  {
    "job_id": 1112585,
    "role_name": "Senior Data Analyst II",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "85000.0",
    "posted_date": "2023-08-28 17:00:25",
    "company_name": "BlueLabs Analytics, Inc.",
    "skills": "snowflake"
  },
  {
    "job_id": 1112585,
    "role_name": "Senior Data Analyst II",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "85000.0",
    "posted_date": "2023-08-28 17:00:25",
    "company_name": "BlueLabs Analytics, Inc.",
    "skills": "tableau"
  },
  {
    "job_id": 314738,
    "role_name": "Growth Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "85000.0",
    "posted_date": "2023-11-16 08:01:44",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 314738,
    "role_name": "Growth Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "85000.0",
    "posted_date": "2023-11-16 08:01:44",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "excel"
  },
  {
    "job_id": 314738,
    "role_name": "Growth Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "85000.0",
    "posted_date": "2023-11-16 08:01:44",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "tableau"
  },
  {
    "job_id": 314738,
    "role_name": "Growth Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "85000.0",
    "posted_date": "2023-11-16 08:01:44",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "looker"
  },
  {
    "job_id": 314738,
    "role_name": "Growth Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "85000.0",
    "posted_date": "2023-11-16 08:01:44",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sheets"
  },
  {
    "job_id": 382000,
    "role_name": "Healthcare Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "85000.0",
    "posted_date": "2023-09-26 15:19:19",
    "company_name": "Prime Team Partners",
    "skills": "sql"
  },
  {
    "job_id": 382000,
    "role_name": "Healthcare Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "85000.0",
    "posted_date": "2023-09-26 15:19:19",
    "company_name": "Prime Team Partners",
    "skills": "excel"
  },
  {
    "job_id": 382000,
    "role_name": "Healthcare Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "85000.0",
    "posted_date": "2023-09-26 15:19:19",
    "company_name": "Prime Team Partners",
    "skills": "tableau"
  },
  {
    "job_id": 382000,
    "role_name": "Healthcare Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "85000.0",
    "posted_date": "2023-09-26 15:19:19",
    "company_name": "Prime Team Partners",
    "skills": "word"
  },
  {
    "job_id": 382000,
    "role_name": "Healthcare Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "85000.0",
    "posted_date": "2023-09-26 15:19:19",
    "company_name": "Prime Team Partners",
    "skills": "powerpoint"
  },
  {
    "job_id": 1766497,
    "role_name": "Healthcare Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84950.0",
    "posted_date": "2023-12-08 15:45:33",
    "company_name": "Get It Recruit - Healthcare",
    "skills": "sql"
  },
  {
    "job_id": 1766497,
    "role_name": "Healthcare Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84950.0",
    "posted_date": "2023-12-08 15:45:33",
    "company_name": "Get It Recruit - Healthcare",
    "skills": "db2"
  },
  {
    "job_id": 1766497,
    "role_name": "Healthcare Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84950.0",
    "posted_date": "2023-12-08 15:45:33",
    "company_name": "Get It Recruit - Healthcare",
    "skills": "tableau"
  },
  {
    "job_id": 1766497,
    "role_name": "Healthcare Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84950.0",
    "posted_date": "2023-12-08 15:45:33",
    "company_name": "Get It Recruit - Healthcare",
    "skills": "alteryx"
  },
  {
    "job_id": 444259,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84500.0",
    "posted_date": "2023-11-29 10:03:49",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 444259,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84500.0",
    "posted_date": "2023-11-29 10:03:49",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "python"
  },
  {
    "job_id": 444259,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84500.0",
    "posted_date": "2023-11-29 10:03:49",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "r"
  },
  {
    "job_id": 444259,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84500.0",
    "posted_date": "2023-11-29 10:03:49",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sas"
  },
  {
    "job_id": 444259,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84500.0",
    "posted_date": "2023-11-29 10:03:49",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "javascript"
  },
  {
    "job_id": 444259,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84500.0",
    "posted_date": "2023-11-29 10:03:49",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "excel"
  },
  {
    "job_id": 444259,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84500.0",
    "posted_date": "2023-11-29 10:03:49",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "tableau"
  },
  {
    "job_id": 444259,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84500.0",
    "posted_date": "2023-11-29 10:03:49",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "looker"
  },
  {
    "job_id": 444259,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84500.0",
    "posted_date": "2023-11-29 10:03:49",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sas"
  },
  {
    "job_id": 444259,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84500.0",
    "posted_date": "2023-11-29 10:03:49",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "spss"
  },
  {
    "job_id": 104800,
    "role_name": "Financial Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84500.0",
    "posted_date": "2023-11-28 08:02:06",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "excel"
  },
  {
    "job_id": 1736157,
    "role_name": "Asset Verification Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84500.0",
    "posted_date": "2023-11-06 09:00:10",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "excel"
  },
  {
    "job_id": 547661,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84500.0",
    "posted_date": "2023-11-06 08:01:33",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 547661,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84500.0",
    "posted_date": "2023-11-06 08:01:33",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "jenkins"
  },
  {
    "job_id": 1813745,
    "role_name": "Data Platform Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84500.0",
    "posted_date": "2023-11-28 08:01:02",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 1813745,
    "role_name": "Data Platform Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84500.0",
    "posted_date": "2023-11-28 08:01:02",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "python"
  },
  {
    "job_id": 1813745,
    "role_name": "Data Platform Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84500.0",
    "posted_date": "2023-11-28 08:01:02",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "r"
  },
  {
    "job_id": 133854,
    "role_name": "Pricing Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84500.0",
    "posted_date": "2023-11-18 20:00:27",
    "company_name": "Get It Recruit - Finance",
    "skills": "excel"
  },
  {
    "job_id": 133854,
    "role_name": "Pricing Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84500.0",
    "posted_date": "2023-11-18 20:00:27",
    "company_name": "Get It Recruit - Finance",
    "skills": "sap"
  },
  {
    "job_id": 1540216,
    "role_name": "Marketing Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84500.0",
    "posted_date": "2023-10-12 08:02:47",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 1540216,
    "role_name": "Marketing Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84500.0",
    "posted_date": "2023-10-12 08:02:47",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "python"
  },
  {
    "job_id": 1540216,
    "role_name": "Marketing Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84500.0",
    "posted_date": "2023-10-12 08:02:47",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "r"
  },
  {
    "job_id": 1540216,
    "role_name": "Marketing Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84500.0",
    "posted_date": "2023-10-12 08:02:47",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql server"
  },
  {
    "job_id": 1540216,
    "role_name": "Marketing Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84500.0",
    "posted_date": "2023-10-12 08:02:47",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "excel"
  },
  {
    "job_id": 1540216,
    "role_name": "Marketing Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84500.0",
    "posted_date": "2023-10-12 08:02:47",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "tableau"
  },
  {
    "job_id": 1540216,
    "role_name": "Marketing Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84500.0",
    "posted_date": "2023-10-12 08:02:47",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "power bi"
  },
  {
    "job_id": 1540216,
    "role_name": "Marketing Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84500.0",
    "posted_date": "2023-10-12 08:02:47",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "looker"
  },
  {
    "job_id": 1540216,
    "role_name": "Marketing Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84500.0",
    "posted_date": "2023-10-12 08:02:47",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sheets"
  },
  {
    "job_id": 496663,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84500.0",
    "posted_date": "2023-11-06 08:00:07",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "windows"
  },
  {
    "job_id": 496663,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84500.0",
    "posted_date": "2023-11-06 08:00:07",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sharepoint"
  },
  {
    "job_id": 496663,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84500.0",
    "posted_date": "2023-11-06 08:00:07",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "webex"
  },
  {
    "job_id": 398669,
    "role_name": "Experienced Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84500.0",
    "posted_date": "2023-10-29 09:01:47",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 398669,
    "role_name": "Experienced Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84500.0",
    "posted_date": "2023-10-29 09:01:47",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql server"
  },
  {
    "job_id": 398669,
    "role_name": "Experienced Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84500.0",
    "posted_date": "2023-10-29 09:01:47",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "azure"
  },
  {
    "job_id": 398669,
    "role_name": "Experienced Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84500.0",
    "posted_date": "2023-10-29 09:01:47",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "aws"
  },
  {
    "job_id": 398669,
    "role_name": "Experienced Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84500.0",
    "posted_date": "2023-10-29 09:01:47",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "redshift"
  },
  {
    "job_id": 398669,
    "role_name": "Experienced Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84500.0",
    "posted_date": "2023-10-29 09:01:47",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "snowflake"
  },
  {
    "job_id": 398669,
    "role_name": "Experienced Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84500.0",
    "posted_date": "2023-10-29 09:01:47",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "tableau"
  },
  {
    "job_id": 398669,
    "role_name": "Experienced Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84500.0",
    "posted_date": "2023-10-29 09:01:47",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "looker"
  },
  {
    "job_id": 398669,
    "role_name": "Experienced Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84500.0",
    "posted_date": "2023-10-29 09:01:47",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "ssis"
  },
  {
    "job_id": 367476,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84500.0",
    "posted_date": "2023-10-30 08:00:00",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 367476,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84500.0",
    "posted_date": "2023-10-30 08:00:00",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "python"
  },
  {
    "job_id": 367476,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84500.0",
    "posted_date": "2023-10-30 08:00:00",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "r"
  },
  {
    "job_id": 367476,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84500.0",
    "posted_date": "2023-10-30 08:00:00",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sas"
  },
  {
    "job_id": 367476,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84500.0",
    "posted_date": "2023-10-30 08:00:00",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "javascript"
  },
  {
    "job_id": 367476,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84500.0",
    "posted_date": "2023-10-30 08:00:00",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "excel"
  },
  {
    "job_id": 367476,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84500.0",
    "posted_date": "2023-10-30 08:00:00",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "tableau"
  },
  {
    "job_id": 367476,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84500.0",
    "posted_date": "2023-10-30 08:00:00",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "looker"
  },
  {
    "job_id": 367476,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84500.0",
    "posted_date": "2023-10-30 08:00:00",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sas"
  },
  {
    "job_id": 367476,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84500.0",
    "posted_date": "2023-10-30 08:00:00",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "spss"
  },
  {
    "job_id": 918810,
    "role_name": "Healthcare Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84000.0",
    "posted_date": "2023-10-03 06:01:16",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "excel"
  },
  {
    "job_id": 918810,
    "role_name": "Healthcare Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84000.0",
    "posted_date": "2023-10-03 06:01:16",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "powerpoint"
  },
  {
    "job_id": 894665,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84000.0",
    "posted_date": "2023-12-24 09:59:54",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 894665,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84000.0",
    "posted_date": "2023-12-24 09:59:54",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "excel"
  },
  {
    "job_id": 894665,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84000.0",
    "posted_date": "2023-12-24 09:59:54",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "tableau"
  },
  {
    "job_id": 894665,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84000.0",
    "posted_date": "2023-12-24 09:59:54",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "flow"
  },
  {
    "job_id": 23358,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84000.0",
    "posted_date": "2023-10-09 09:01:53",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 23358,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84000.0",
    "posted_date": "2023-10-09 09:01:53",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "azure"
  },
  {
    "job_id": 23358,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84000.0",
    "posted_date": "2023-10-09 09:01:53",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "power bi"
  },
  {
    "job_id": 23358,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84000.0",
    "posted_date": "2023-10-09 09:01:53",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "dax"
  },
  {
    "job_id": 1683817,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84000.0",
    "posted_date": "2023-12-14 09:01:24",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "arch"
  },
  {
    "job_id": 1683817,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84000.0",
    "posted_date": "2023-12-14 09:01:24",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "word"
  },
  {
    "job_id": 1155449,
    "role_name": "Data Analyst- Early Career Quality Engineer",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84000.0",
    "posted_date": "2023-12-19 08:01:56",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 1155449,
    "role_name": "Data Analyst- Early Career Quality Engineer",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84000.0",
    "posted_date": "2023-12-19 08:01:56",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "python"
  },
  {
    "job_id": 1155449,
    "role_name": "Data Analyst- Early Career Quality Engineer",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84000.0",
    "posted_date": "2023-12-19 08:01:56",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "java"
  },
  {
    "job_id": 1155449,
    "role_name": "Data Analyst- Early Career Quality Engineer",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84000.0",
    "posted_date": "2023-12-19 08:01:56",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "javascript"
  },
  {
    "job_id": 1155449,
    "role_name": "Data Analyst- Early Career Quality Engineer",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84000.0",
    "posted_date": "2023-12-19 08:01:56",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "html"
  },
  {
    "job_id": 1155449,
    "role_name": "Data Analyst- Early Career Quality Engineer",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84000.0",
    "posted_date": "2023-12-19 08:01:56",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "c#"
  },
  {
    "job_id": 1155449,
    "role_name": "Data Analyst- Early Career Quality Engineer",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84000.0",
    "posted_date": "2023-12-19 08:01:56",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "tableau"
  },
  {
    "job_id": 858421,
    "role_name": "Data Analyst Intern",
    "location": "Anywhere",
    "job_type": "Full-time and Internship",
    "salary_year_avg": "84000.0",
    "posted_date": "2023-12-25 09:01:14",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 858421,
    "role_name": "Data Analyst Intern",
    "location": "Anywhere",
    "job_type": "Full-time and Internship",
    "salary_year_avg": "84000.0",
    "posted_date": "2023-12-25 09:01:14",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "python"
  },
  {
    "job_id": 858421,
    "role_name": "Data Analyst Intern",
    "location": "Anywhere",
    "job_type": "Full-time and Internship",
    "salary_year_avg": "84000.0",
    "posted_date": "2023-12-25 09:01:14",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "r"
  },
  {
    "job_id": 858421,
    "role_name": "Data Analyst Intern",
    "location": "Anywhere",
    "job_type": "Full-time and Internship",
    "salary_year_avg": "84000.0",
    "posted_date": "2023-12-25 09:01:14",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sas"
  },
  {
    "job_id": 858421,
    "role_name": "Data Analyst Intern",
    "location": "Anywhere",
    "job_type": "Full-time and Internship",
    "salary_year_avg": "84000.0",
    "posted_date": "2023-12-25 09:01:14",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "tableau"
  },
  {
    "job_id": 858421,
    "role_name": "Data Analyst Intern",
    "location": "Anywhere",
    "job_type": "Full-time and Internship",
    "salary_year_avg": "84000.0",
    "posted_date": "2023-12-25 09:01:14",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sas"
  },
  {
    "job_id": 1761702,
    "role_name": "Business Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84000.0",
    "posted_date": "2023-12-24 09:59:52",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "tableau"
  },
  {
    "job_id": 122796,
    "role_name": "Marketing Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84000.0",
    "posted_date": "2023-09-22 09:03:34",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 122796,
    "role_name": "Marketing Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84000.0",
    "posted_date": "2023-09-22 09:03:34",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "python"
  },
  {
    "job_id": 122796,
    "role_name": "Marketing Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84000.0",
    "posted_date": "2023-09-22 09:03:34",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "r"
  },
  {
    "job_id": 122796,
    "role_name": "Marketing Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84000.0",
    "posted_date": "2023-09-22 09:03:34",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql server"
  },
  {
    "job_id": 122796,
    "role_name": "Marketing Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84000.0",
    "posted_date": "2023-09-22 09:03:34",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "bigquery"
  },
  {
    "job_id": 122796,
    "role_name": "Marketing Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84000.0",
    "posted_date": "2023-09-22 09:03:34",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "excel"
  },
  {
    "job_id": 122796,
    "role_name": "Marketing Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84000.0",
    "posted_date": "2023-09-22 09:03:34",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "tableau"
  },
  {
    "job_id": 122796,
    "role_name": "Marketing Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84000.0",
    "posted_date": "2023-09-22 09:03:34",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "power bi"
  },
  {
    "job_id": 122796,
    "role_name": "Marketing Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84000.0",
    "posted_date": "2023-09-22 09:03:34",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "looker"
  },
  {
    "job_id": 122796,
    "role_name": "Marketing Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84000.0",
    "posted_date": "2023-09-22 09:03:34",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sheets"
  },
  {
    "job_id": 1551217,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84000.0",
    "posted_date": "2023-12-29 11:59:56",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 1551217,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84000.0",
    "posted_date": "2023-12-29 11:59:56",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sas"
  },
  {
    "job_id": 1551217,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84000.0",
    "posted_date": "2023-12-29 11:59:56",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "javascript"
  },
  {
    "job_id": 1551217,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84000.0",
    "posted_date": "2023-12-29 11:59:56",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "excel"
  },
  {
    "job_id": 1551217,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84000.0",
    "posted_date": "2023-12-29 11:59:56",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "tableau"
  },
  {
    "job_id": 1551217,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84000.0",
    "posted_date": "2023-12-29 11:59:56",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "looker"
  },
  {
    "job_id": 1551217,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84000.0",
    "posted_date": "2023-12-29 11:59:56",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sas"
  },
  {
    "job_id": 1551217,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84000.0",
    "posted_date": "2023-12-29 11:59:56",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "spss"
  },
  {
    "job_id": 1156181,
    "role_name": "Remote Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84000.0",
    "posted_date": "2023-11-11 09:01:30",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 1156181,
    "role_name": "Remote Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84000.0",
    "posted_date": "2023-11-11 09:01:30",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql server"
  },
  {
    "job_id": 1156181,
    "role_name": "Remote Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84000.0",
    "posted_date": "2023-11-11 09:01:30",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "tableau"
  },
  {
    "job_id": 1156181,
    "role_name": "Remote Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84000.0",
    "posted_date": "2023-11-11 09:01:30",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "ssrs"
  },
  {
    "job_id": 1544793,
    "role_name": "Early Career Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84000.0",
    "posted_date": "2023-12-19 08:01:56",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 1544793,
    "role_name": "Early Career Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84000.0",
    "posted_date": "2023-12-19 08:01:56",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "python"
  },
  {
    "job_id": 1544793,
    "role_name": "Early Career Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84000.0",
    "posted_date": "2023-12-19 08:01:56",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "nosql"
  },
  {
    "job_id": 1544793,
    "role_name": "Early Career Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84000.0",
    "posted_date": "2023-12-19 08:01:56",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "r"
  },
  {
    "job_id": 1544793,
    "role_name": "Early Career Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84000.0",
    "posted_date": "2023-12-19 08:01:56",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "tableau"
  },
  {
    "job_id": 1558833,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84000.0",
    "posted_date": "2023-12-10 07:54:01",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 1558833,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84000.0",
    "posted_date": "2023-12-10 07:54:01",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "python"
  },
  {
    "job_id": 1558833,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "84000.0",
    "posted_date": "2023-12-10 07:54:01",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "r"
  },
  {
    "job_id": 1128758,
    "role_name": "Data Analyst with PowerBI expertise",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "83500.0",
    "posted_date": "2023-08-23 09:01:55",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 1128758,
    "role_name": "Data Analyst with PowerBI expertise",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "83500.0",
    "posted_date": "2023-08-23 09:01:55",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "python"
  },
  {
    "job_id": 1128758,
    "role_name": "Data Analyst with PowerBI expertise",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "83500.0",
    "posted_date": "2023-08-23 09:01:55",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "excel"
  },
  {
    "job_id": 1153109,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "83500.0",
    "posted_date": "2023-09-14 14:02:20",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "javascript"
  },
  {
    "job_id": 1153109,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "83500.0",
    "posted_date": "2023-09-14 14:02:20",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "node.js"
  },
  {
    "job_id": 197120,
    "role_name": "Accountant/Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "83500.0",
    "posted_date": "2023-05-25 19:00:40",
    "company_name": "Robert Half",
    "skills": "go"
  },
  {
    "job_id": 197120,
    "role_name": "Accountant/Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "83500.0",
    "posted_date": "2023-05-25 19:00:40",
    "company_name": "Robert Half",
    "skills": "excel"
  },
  {
    "job_id": 1618469,
    "role_name": "Data Quality Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "83500.0",
    "posted_date": "2023-09-17 09:00:12",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 1618469,
    "role_name": "Data Quality Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "83500.0",
    "posted_date": "2023-09-17 09:00:12",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "python"
  },
  {
    "job_id": 1618469,
    "role_name": "Data Quality Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "83500.0",
    "posted_date": "2023-09-17 09:00:12",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "aws"
  },
  {
    "job_id": 1632454,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "83500.0",
    "posted_date": "2023-05-09 17:13:06",
    "company_name": "Insight Global",
    "skills": "sql"
  },
  {
    "job_id": 1632454,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "83500.0",
    "posted_date": "2023-05-09 17:13:06",
    "company_name": "Insight Global",
    "skills": "excel"
  },
  {
    "job_id": 309335,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "83500.0",
    "posted_date": "2023-09-10 10:00:14",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "looker"
  },
  {
    "job_id": 1366794,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "83500.0",
    "posted_date": "2023-08-18 09:00:16",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "r"
  },
  {
    "job_id": 1366794,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "83500.0",
    "posted_date": "2023-08-18 09:00:16",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "tableau"
  },
  {
    "job_id": 457003,
    "role_name": "Data Analyst - Part Time (Greater NYC Area, NY or Remote)",
    "location": "Anywhere",
    "job_type": "Part-time",
    "salary_year_avg": "83200.0",
    "posted_date": "2023-09-22 02:59:54",
    "company_name": "Memorial Sloan Kettering Cancer Center",
    "skills": "sql"
  },
  {
    "job_id": 457003,
    "role_name": "Data Analyst - Part Time (Greater NYC Area, NY or Remote)",
    "location": "Anywhere",
    "job_type": "Part-time",
    "salary_year_avg": "83200.0",
    "posted_date": "2023-09-22 02:59:54",
    "company_name": "Memorial Sloan Kettering Cancer Center",
    "skills": "go"
  },
  {
    "job_id": 1005824,
    "role_name": "Budget Data Analyst (Power BI/Excel/VBA expert)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "83000.0",
    "posted_date": "2023-06-20 20:01:45",
    "company_name": "General Dynamics Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 1005824,
    "role_name": "Budget Data Analyst (Power BI/Excel/VBA expert)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "83000.0",
    "posted_date": "2023-06-20 20:01:45",
    "company_name": "General Dynamics Information Technology",
    "skills": "vba"
  },
  {
    "job_id": 1005824,
    "role_name": "Budget Data Analyst (Power BI/Excel/VBA expert)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "83000.0",
    "posted_date": "2023-06-20 20:01:45",
    "company_name": "General Dynamics Information Technology",
    "skills": "excel"
  },
  {
    "job_id": 1005824,
    "role_name": "Budget Data Analyst (Power BI/Excel/VBA expert)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "83000.0",
    "posted_date": "2023-06-20 20:01:45",
    "company_name": "General Dynamics Information Technology",
    "skills": "power bi"
  },
  {
    "job_id": 1005824,
    "role_name": "Budget Data Analyst (Power BI/Excel/VBA expert)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "83000.0",
    "posted_date": "2023-06-20 20:01:45",
    "company_name": "General Dynamics Information Technology",
    "skills": "word"
  },
  {
    "job_id": 1005824,
    "role_name": "Budget Data Analyst (Power BI/Excel/VBA expert)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "83000.0",
    "posted_date": "2023-06-20 20:01:45",
    "company_name": "General Dynamics Information Technology",
    "skills": "flow"
  },
  {
    "job_id": 604141,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "83000.0",
    "posted_date": "2023-03-24 13:01:53",
    "company_name": "Alameda Health Consortium/Community Health Center Network",
    "skills": "sql"
  },
  {
    "job_id": 604141,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "83000.0",
    "posted_date": "2023-03-24 13:01:53",
    "company_name": "Alameda Health Consortium/Community Health Center Network",
    "skills": "sas"
  },
  {
    "job_id": 604141,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "83000.0",
    "posted_date": "2023-03-24 13:01:53",
    "company_name": "Alameda Health Consortium/Community Health Center Network",
    "skills": "excel"
  },
  {
    "job_id": 604141,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "83000.0",
    "posted_date": "2023-03-24 13:01:53",
    "company_name": "Alameda Health Consortium/Community Health Center Network",
    "skills": "tableau"
  },
  {
    "job_id": 604141,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "83000.0",
    "posted_date": "2023-03-24 13:01:53",
    "company_name": "Alameda Health Consortium/Community Health Center Network",
    "skills": "sas"
  },
  {
    "job_id": 1656466,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "83000.0",
    "posted_date": "2023-08-13 11:00:02",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 1656466,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "83000.0",
    "posted_date": "2023-08-13 11:00:02",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "python"
  },
  {
    "job_id": 1656466,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "83000.0",
    "posted_date": "2023-08-13 11:00:02",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "redshift"
  },
  {
    "job_id": 1656466,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "83000.0",
    "posted_date": "2023-08-13 11:00:02",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "snowflake"
  },
  {
    "job_id": 1656466,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "83000.0",
    "posted_date": "2023-08-13 11:00:02",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "pandas"
  },
  {
    "job_id": 1656466,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "83000.0",
    "posted_date": "2023-08-13 11:00:02",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "matplotlib"
  },
  {
    "job_id": 1656466,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "83000.0",
    "posted_date": "2023-08-13 11:00:02",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "qlik"
  },
  {
    "job_id": 373211,
    "role_name": "Data Governance Project Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "83000.0",
    "posted_date": "2023-08-06 10:00:55",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 373211,
    "role_name": "Data Governance Project Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "83000.0",
    "posted_date": "2023-08-06 10:00:55",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "python"
  },
  {
    "job_id": 1795056,
    "role_name": "Clinical Research Data Programmer Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82500.0",
    "posted_date": "2023-10-06 15:00:05",
    "company_name": "Vitalief Inc.",
    "skills": "r"
  },
  {
    "job_id": 1795056,
    "role_name": "Clinical Research Data Programmer Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82500.0",
    "posted_date": "2023-10-06 15:00:05",
    "company_name": "Vitalief Inc.",
    "skills": "sas"
  },
  {
    "job_id": 1795056,
    "role_name": "Clinical Research Data Programmer Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82500.0",
    "posted_date": "2023-10-06 15:00:05",
    "company_name": "Vitalief Inc.",
    "skills": "excel"
  },
  {
    "job_id": 1795056,
    "role_name": "Clinical Research Data Programmer Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82500.0",
    "posted_date": "2023-10-06 15:00:05",
    "company_name": "Vitalief Inc.",
    "skills": "sas"
  },
  {
    "job_id": 1795056,
    "role_name": "Clinical Research Data Programmer Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82500.0",
    "posted_date": "2023-10-06 15:00:05",
    "company_name": "Vitalief Inc.",
    "skills": "ms access"
  },
  {
    "job_id": 1727059,
    "role_name": "Technical/Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82500.0",
    "posted_date": "2023-07-28 09:00:01",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 1727059,
    "role_name": "Technical/Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82500.0",
    "posted_date": "2023-07-28 09:00:01",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "python"
  },
  {
    "job_id": 1727059,
    "role_name": "Technical/Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82500.0",
    "posted_date": "2023-07-28 09:00:01",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "c#"
  },
  {
    "job_id": 1727059,
    "role_name": "Technical/Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82500.0",
    "posted_date": "2023-07-28 09:00:01",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "vba"
  },
  {
    "job_id": 1727059,
    "role_name": "Technical/Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82500.0",
    "posted_date": "2023-07-28 09:00:01",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "excel"
  },
  {
    "job_id": 1715658,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82500.0",
    "posted_date": "2023-07-18 14:01:01",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sas"
  },
  {
    "job_id": 1715658,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82500.0",
    "posted_date": "2023-07-18 14:01:01",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "excel"
  },
  {
    "job_id": 1715658,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82500.0",
    "posted_date": "2023-07-18 14:01:01",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sas"
  },
  {
    "job_id": 1715658,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82500.0",
    "posted_date": "2023-07-18 14:01:01",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "spss"
  },
  {
    "job_id": 672574,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82500.0",
    "posted_date": "2023-06-22 22:00:56",
    "company_name": "Emotive",
    "skills": "sql"
  },
  {
    "job_id": 672574,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82500.0",
    "posted_date": "2023-06-22 22:00:56",
    "company_name": "Emotive",
    "skills": "python"
  },
  {
    "job_id": 672574,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82500.0",
    "posted_date": "2023-06-22 22:00:56",
    "company_name": "Emotive",
    "skills": "tableau"
  },
  {
    "job_id": 672574,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82500.0",
    "posted_date": "2023-06-22 22:00:56",
    "company_name": "Emotive",
    "skills": "looker"
  },
  {
    "job_id": 103900,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82500.0",
    "posted_date": "2023-07-05 09:01:11",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 103900,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82500.0",
    "posted_date": "2023-07-05 09:01:11",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "tableau"
  },
  {
    "job_id": 103900,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82500.0",
    "posted_date": "2023-07-05 09:01:11",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "power bi"
  },
  {
    "job_id": 103900,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82500.0",
    "posted_date": "2023-07-05 09:01:11",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "looker"
  },
  {
    "job_id": 427343,
    "role_name": "Data Delivery Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82500.0",
    "posted_date": "2023-11-18 09:00:05",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 427343,
    "role_name": "Data Delivery Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82500.0",
    "posted_date": "2023-11-18 09:00:05",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "python"
  },
  {
    "job_id": 427343,
    "role_name": "Data Delivery Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82500.0",
    "posted_date": "2023-11-18 09:00:05",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "r"
  },
  {
    "job_id": 838391,
    "role_name": "Data Insight Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82500.0",
    "posted_date": "2023-07-15 09:01:46",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 838391,
    "role_name": "Data Insight Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82500.0",
    "posted_date": "2023-07-15 09:01:46",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "excel"
  },
  {
    "job_id": 838391,
    "role_name": "Data Insight Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82500.0",
    "posted_date": "2023-07-15 09:01:46",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "tableau"
  },
  {
    "job_id": 95123,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82500.0",
    "posted_date": "2023-07-24 10:01:08",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 95123,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82500.0",
    "posted_date": "2023-07-24 10:01:08",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "excel"
  },
  {
    "job_id": 95123,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82500.0",
    "posted_date": "2023-07-24 10:01:08",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sheets"
  },
  {
    "job_id": 1269187,
    "role_name": "Data Analyst with PowerBI Dashboards Experience",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82500.0",
    "posted_date": "2023-07-24 10:02:16",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 1269187,
    "role_name": "Data Analyst with PowerBI Dashboards Experience",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82500.0",
    "posted_date": "2023-07-24 10:02:16",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "python"
  },
  {
    "job_id": 1269187,
    "role_name": "Data Analyst with PowerBI Dashboards Experience",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82500.0",
    "posted_date": "2023-07-24 10:02:16",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "excel"
  },
  {
    "job_id": 863059,
    "role_name": "Accounting / Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82500.0",
    "posted_date": "2023-01-13 19:06:49",
    "company_name": "Confidential",
    "skills": "oracle"
  },
  {
    "job_id": 863059,
    "role_name": "Accounting / Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82500.0",
    "posted_date": "2023-01-13 19:06:49",
    "company_name": "Confidential",
    "skills": "sap"
  },
  {
    "job_id": 1621876,
    "role_name": "Data Analyst (Tableau)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82500.0",
    "posted_date": "2023-09-08 14:00:41",
    "company_name": "Customer Value Partners",
    "skills": "python"
  },
  {
    "job_id": 1621876,
    "role_name": "Data Analyst (Tableau)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82500.0",
    "posted_date": "2023-09-08 14:00:41",
    "company_name": "Customer Value Partners",
    "skills": "plotly"
  },
  {
    "job_id": 1621876,
    "role_name": "Data Analyst (Tableau)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82500.0",
    "posted_date": "2023-09-08 14:00:41",
    "company_name": "Customer Value Partners",
    "skills": "excel"
  },
  {
    "job_id": 1621876,
    "role_name": "Data Analyst (Tableau)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82500.0",
    "posted_date": "2023-09-08 14:00:41",
    "company_name": "Customer Value Partners",
    "skills": "tableau"
  },
  {
    "job_id": 1621876,
    "role_name": "Data Analyst (Tableau)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82500.0",
    "posted_date": "2023-09-08 14:00:41",
    "company_name": "Customer Value Partners",
    "skills": "power bi"
  },
  {
    "job_id": 1758551,
    "role_name": "Healthcare Data Analyst - Remote in RI",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82500.0",
    "posted_date": "2023-09-09 08:00:21",
    "company_name": "Complete HR Solutions",
    "skills": "sql"
  },
  {
    "job_id": 934891,
    "role_name": "Data Analysts- Capital Markets Team",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82500.0",
    "posted_date": "2023-01-30 17:02:30",
    "company_name": "CyberCoders",
    "skills": "sql"
  },
  {
    "job_id": 934891,
    "role_name": "Data Analysts- Capital Markets Team",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82500.0",
    "posted_date": "2023-01-30 17:02:30",
    "company_name": "CyberCoders",
    "skills": "excel"
  },
  {
    "job_id": 934891,
    "role_name": "Data Analysts- Capital Markets Team",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82500.0",
    "posted_date": "2023-01-30 17:02:30",
    "company_name": "CyberCoders",
    "skills": "word"
  },
  {
    "job_id": 879043,
    "role_name": "SQL Data Analyst - Healthcare",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82350.5",
    "posted_date": "2023-07-22 06:59:58",
    "company_name": "Village Care",
    "skills": "sql"
  },
  {
    "job_id": 879043,
    "role_name": "SQL Data Analyst - Healthcare",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82350.5",
    "posted_date": "2023-07-22 06:59:58",
    "company_name": "Village Care",
    "skills": "python"
  },
  {
    "job_id": 879043,
    "role_name": "SQL Data Analyst - Healthcare",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82350.5",
    "posted_date": "2023-07-22 06:59:58",
    "company_name": "Village Care",
    "skills": "r"
  },
  {
    "job_id": 879043,
    "role_name": "SQL Data Analyst - Healthcare",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82350.5",
    "posted_date": "2023-07-22 06:59:58",
    "company_name": "Village Care",
    "skills": "excel"
  },
  {
    "job_id": 879043,
    "role_name": "SQL Data Analyst - Healthcare",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82350.5",
    "posted_date": "2023-07-22 06:59:58",
    "company_name": "Village Care",
    "skills": "tableau"
  },
  {
    "job_id": 1296038,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82000.0",
    "posted_date": "2023-07-23 09:59:52",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 1296038,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82000.0",
    "posted_date": "2023-07-23 09:59:52",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "python"
  },
  {
    "job_id": 1296038,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82000.0",
    "posted_date": "2023-07-23 09:59:52",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "r"
  },
  {
    "job_id": 1296038,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82000.0",
    "posted_date": "2023-07-23 09:59:52",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "excel"
  },
  {
    "job_id": 1296038,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82000.0",
    "posted_date": "2023-07-23 09:59:52",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "tableau"
  },
  {
    "job_id": 463381,
    "role_name": "Data Analyst (Junior/Mid/Senior) - Remote - Defense Manpower Data...",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82000.0",
    "posted_date": "2023-06-25 09:00:11",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 463381,
    "role_name": "Data Analyst (Junior/Mid/Senior) - Remote - Defense Manpower Data...",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82000.0",
    "posted_date": "2023-06-25 09:00:11",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "t-sql"
  },
  {
    "job_id": 463381,
    "role_name": "Data Analyst (Junior/Mid/Senior) - Remote - Defense Manpower Data...",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82000.0",
    "posted_date": "2023-06-25 09:00:11",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "oracle"
  },
  {
    "job_id": 5174,
    "role_name": "Data Analyst - Ad Tech and Google Ad Manager Experience (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82000.0",
    "posted_date": "2023-06-21 09:52:38",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 5174,
    "role_name": "Data Analyst - Ad Tech and Google Ad Manager Experience (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82000.0",
    "posted_date": "2023-06-21 09:52:38",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "python"
  },
  {
    "job_id": 5174,
    "role_name": "Data Analyst - Ad Tech and Google Ad Manager Experience (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82000.0",
    "posted_date": "2023-06-21 09:52:38",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "r"
  },
  {
    "job_id": 5174,
    "role_name": "Data Analyst - Ad Tech and Google Ad Manager Experience (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82000.0",
    "posted_date": "2023-06-21 09:52:38",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "go"
  },
  {
    "job_id": 5174,
    "role_name": "Data Analyst - Ad Tech and Google Ad Manager Experience (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82000.0",
    "posted_date": "2023-06-21 09:52:38",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "redshift"
  },
  {
    "job_id": 5174,
    "role_name": "Data Analyst - Ad Tech and Google Ad Manager Experience (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82000.0",
    "posted_date": "2023-06-21 09:52:38",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "snowflake"
  },
  {
    "job_id": 5174,
    "role_name": "Data Analyst - Ad Tech and Google Ad Manager Experience (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82000.0",
    "posted_date": "2023-06-21 09:52:38",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "tableau"
  },
  {
    "job_id": 5174,
    "role_name": "Data Analyst - Ad Tech and Google Ad Manager Experience (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82000.0",
    "posted_date": "2023-06-21 09:52:38",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "looker"
  },
  {
    "job_id": 288466,
    "role_name": "Research Data Analyst I",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82000.0",
    "posted_date": "2023-06-18 12:01:45",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 288466,
    "role_name": "Research Data Analyst I",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82000.0",
    "posted_date": "2023-06-18 12:01:45",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "excel"
  },
  {
    "job_id": 288466,
    "role_name": "Research Data Analyst I",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82000.0",
    "posted_date": "2023-06-18 12:01:45",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "tableau"
  },
  {
    "job_id": 318830,
    "role_name": "Business Data Analyst II",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82000.0",
    "posted_date": "2023-06-26 11:56:08",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 318830,
    "role_name": "Business Data Analyst II",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82000.0",
    "posted_date": "2023-06-26 11:56:08",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "tableau"
  },
  {
    "job_id": 1115037,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82000.0",
    "posted_date": "2023-06-18 12:00:16",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 1115037,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82000.0",
    "posted_date": "2023-06-18 12:00:16",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "excel"
  },
  {
    "job_id": 1115037,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "82000.0",
    "posted_date": "2023-06-18 12:00:16",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "power bi"
  },
  {
    "job_id": 1638787,
    "role_name": "Lead Data Analyst - Looker Studio Expert",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "81500.0",
    "posted_date": "2023-06-14 09:00:32",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 1638787,
    "role_name": "Lead Data Analyst - Looker Studio Expert",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "81500.0",
    "posted_date": "2023-06-14 09:00:32",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "looker"
  },
  {
    "job_id": 223644,
    "role_name": "Pharmacy Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "81500.0",
    "posted_date": "2023-06-14 09:02:06",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 223644,
    "role_name": "Pharmacy Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "81500.0",
    "posted_date": "2023-06-14 09:02:06",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql server"
  },
  {
    "job_id": 223644,
    "role_name": "Pharmacy Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "81500.0",
    "posted_date": "2023-06-14 09:02:06",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "arch"
  },
  {
    "job_id": 223644,
    "role_name": "Pharmacy Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "81500.0",
    "posted_date": "2023-06-14 09:02:06",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "excel"
  },
  {
    "job_id": 223644,
    "role_name": "Pharmacy Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "81500.0",
    "posted_date": "2023-06-14 09:02:06",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "tableau"
  },
  {
    "job_id": 223644,
    "role_name": "Pharmacy Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "81500.0",
    "posted_date": "2023-06-14 09:02:06",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "power bi"
  },
  {
    "job_id": 223644,
    "role_name": "Pharmacy Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "81500.0",
    "posted_date": "2023-06-14 09:02:06",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "word"
  },
  {
    "job_id": 223644,
    "role_name": "Pharmacy Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "81500.0",
    "posted_date": "2023-06-14 09:02:06",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "ssrs"
  },
  {
    "job_id": 223644,
    "role_name": "Pharmacy Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "81500.0",
    "posted_date": "2023-06-14 09:02:06",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "outlook"
  },
  {
    "job_id": 1436603,
    "role_name": "Data Analyst, Mortgage Enforcement Unit, Remote Opportunity",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "81047.0",
    "posted_date": "2023-02-03 17:00:00",
    "company_name": "New York State Office of the Attorney General",
    "skills": "r"
  },
  {
    "job_id": 1436603,
    "role_name": "Data Analyst, Mortgage Enforcement Unit, Remote Opportunity",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "81047.0",
    "posted_date": "2023-02-03 17:00:00",
    "company_name": "New York State Office of the Attorney General",
    "skills": "excel"
  },
  {
    "job_id": 606788,
    "role_name": "Data Analytics and Reporting Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "81000.0",
    "posted_date": "2023-09-09 09:00:05",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 606788,
    "role_name": "Data Analytics and Reporting Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "81000.0",
    "posted_date": "2023-09-09 09:00:05",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql server"
  },
  {
    "job_id": 606788,
    "role_name": "Data Analytics and Reporting Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "81000.0",
    "posted_date": "2023-09-09 09:00:05",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "snowflake"
  },
  {
    "job_id": 606788,
    "role_name": "Data Analytics and Reporting Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "81000.0",
    "posted_date": "2023-09-09 09:00:05",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "tableau"
  },
  {
    "job_id": 606788,
    "role_name": "Data Analytics and Reporting Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "81000.0",
    "posted_date": "2023-09-09 09:00:05",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "ssrs"
  },
  {
    "job_id": 413083,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "81000.0",
    "posted_date": "2023-06-06 10:01:41",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 413083,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "81000.0",
    "posted_date": "2023-06-06 10:01:41",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "python"
  },
  {
    "job_id": 413083,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "81000.0",
    "posted_date": "2023-06-06 10:01:41",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "tableau"
  },
  {
    "job_id": 143947,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "81000.0",
    "posted_date": "2023-05-11 14:00:09",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 143947,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "81000.0",
    "posted_date": "2023-05-11 14:00:09",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "python"
  },
  {
    "job_id": 143947,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "81000.0",
    "posted_date": "2023-05-11 14:00:09",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "scala"
  },
  {
    "job_id": 143947,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "81000.0",
    "posted_date": "2023-05-11 14:00:09",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "r"
  },
  {
    "job_id": 143947,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "81000.0",
    "posted_date": "2023-05-11 14:00:09",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "matlab"
  },
  {
    "job_id": 143947,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "81000.0",
    "posted_date": "2023-05-11 14:00:09",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "excel"
  },
  {
    "job_id": 980665,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "81000.0",
    "posted_date": "2023-05-16 10:01:01",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 980665,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "81000.0",
    "posted_date": "2023-05-16 10:01:01",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "python"
  },
  {
    "job_id": 980665,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "81000.0",
    "posted_date": "2023-05-16 10:01:01",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "tableau"
  },
  {
    "job_id": 1025744,
    "role_name": "Research Data Analyst-",
    "location": "Anywhere",
    "job_type": "Full-time and Temp work",
    "salary_year_avg": "80740.0",
    "posted_date": "2023-11-25 02:00:36",
    "company_name": "InsideHigherEd",
    "skills": "python"
  },
  {
    "job_id": 1025744,
    "role_name": "Research Data Analyst-",
    "location": "Anywhere",
    "job_type": "Full-time and Temp work",
    "salary_year_avg": "80740.0",
    "posted_date": "2023-11-25 02:00:36",
    "company_name": "InsideHigherEd",
    "skills": "r"
  },
  {
    "job_id": 1025744,
    "role_name": "Research Data Analyst-",
    "location": "Anywhere",
    "job_type": "Full-time and Temp work",
    "salary_year_avg": "80740.0",
    "posted_date": "2023-11-25 02:00:36",
    "company_name": "InsideHigherEd",
    "skills": "sas"
  },
  {
    "job_id": 1025744,
    "role_name": "Research Data Analyst-",
    "location": "Anywhere",
    "job_type": "Full-time and Temp work",
    "salary_year_avg": "80740.0",
    "posted_date": "2023-11-25 02:00:36",
    "company_name": "InsideHigherEd",
    "skills": "sas"
  },
  {
    "job_id": 1025744,
    "role_name": "Research Data Analyst-",
    "location": "Anywhere",
    "job_type": "Full-time and Temp work",
    "salary_year_avg": "80740.0",
    "posted_date": "2023-11-25 02:00:36",
    "company_name": "InsideHigherEd",
    "skills": "zoom"
  },
  {
    "job_id": 670376,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80500.0",
    "posted_date": "2023-09-01 10:00:32",
    "company_name": "Get It Recruit - Finance",
    "skills": "sql"
  },
  {
    "job_id": 670376,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80500.0",
    "posted_date": "2023-09-01 10:00:32",
    "company_name": "Get It Recruit - Finance",
    "skills": "excel"
  },
  {
    "job_id": 711091,
    "role_name": "Data Analyst - Underwriting",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80250.0",
    "posted_date": "2023-04-01 11:01:29",
    "company_name": "Automobile Club of Southern California",
    "skills": "sql"
  },
  {
    "job_id": 711091,
    "role_name": "Data Analyst - Underwriting",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80250.0",
    "posted_date": "2023-04-01 11:01:29",
    "company_name": "Automobile Club of Southern California",
    "skills": "python"
  },
  {
    "job_id": 711091,
    "role_name": "Data Analyst - Underwriting",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80250.0",
    "posted_date": "2023-04-01 11:01:29",
    "company_name": "Automobile Club of Southern California",
    "skills": "java"
  },
  {
    "job_id": 711091,
    "role_name": "Data Analyst - Underwriting",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80250.0",
    "posted_date": "2023-04-01 11:01:29",
    "company_name": "Automobile Club of Southern California",
    "skills": "bash"
  },
  {
    "job_id": 711091,
    "role_name": "Data Analyst - Underwriting",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80250.0",
    "posted_date": "2023-04-01 11:01:29",
    "company_name": "Automobile Club of Southern California",
    "skills": "vba"
  },
  {
    "job_id": 711091,
    "role_name": "Data Analyst - Underwriting",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80250.0",
    "posted_date": "2023-04-01 11:01:29",
    "company_name": "Automobile Club of Southern California",
    "skills": "tableau"
  },
  {
    "job_id": 664113,
    "role_name": "Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-09-15 23:01:19",
    "company_name": "CrowdStrike",
    "skills": "sql"
  },
  {
    "job_id": 664113,
    "role_name": "Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-09-15 23:01:19",
    "company_name": "CrowdStrike",
    "skills": "python"
  },
  {
    "job_id": 664113,
    "role_name": "Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-09-15 23:01:19",
    "company_name": "CrowdStrike",
    "skills": "snowflake"
  },
  {
    "job_id": 6083,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-02-27 21:37:51",
    "company_name": "EUCON AMERICAS LLC",
    "skills": "sql"
  },
  {
    "job_id": 6083,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-02-27 21:37:51",
    "company_name": "EUCON AMERICAS LLC",
    "skills": "sas"
  },
  {
    "job_id": 6083,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-02-27 21:37:51",
    "company_name": "EUCON AMERICAS LLC",
    "skills": "excel"
  },
  {
    "job_id": 6083,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-02-27 21:37:51",
    "company_name": "EUCON AMERICAS LLC",
    "skills": "sas"
  },
  {
    "job_id": 6083,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-02-27 21:37:51",
    "company_name": "EUCON AMERICAS LLC",
    "skills": "powerpoint"
  },
  {
    "job_id": 6083,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-02-27 21:37:51",
    "company_name": "EUCON AMERICAS LLC",
    "skills": "spss"
  },
  {
    "job_id": 690454,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-04-03 21:00:08",
    "company_name": "Gravy Analytics",
    "skills": "sql"
  },
  {
    "job_id": 690454,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-04-03 21:00:08",
    "company_name": "Gravy Analytics",
    "skills": "python"
  },
  {
    "job_id": 690454,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-04-03 21:00:08",
    "company_name": "Gravy Analytics",
    "skills": "r"
  },
  {
    "job_id": 690454,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-04-03 21:00:08",
    "company_name": "Gravy Analytics",
    "skills": "javascript"
  },
  {
    "job_id": 690454,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-04-03 21:00:08",
    "company_name": "Gravy Analytics",
    "skills": "aws"
  },
  {
    "job_id": 690454,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-04-03 21:00:08",
    "company_name": "Gravy Analytics",
    "skills": "snowflake"
  },
  {
    "job_id": 690454,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-04-03 21:00:08",
    "company_name": "Gravy Analytics",
    "skills": "excel"
  },
  {
    "job_id": 690454,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-04-03 21:00:08",
    "company_name": "Gravy Analytics",
    "skills": "tableau"
  },
  {
    "job_id": 911869,
    "role_name": "Sr. Business Analyst/Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-06-21 16:02:08",
    "company_name": "CBRE",
    "skills": "excel"
  },
  {
    "job_id": 911869,
    "role_name": "Sr. Business Analyst/Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-06-21 16:02:08",
    "company_name": "CBRE",
    "skills": "power bi"
  },
  {
    "job_id": 911869,
    "role_name": "Sr. Business Analyst/Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-06-21 16:02:08",
    "company_name": "CBRE",
    "skills": "alteryx"
  },
  {
    "job_id": 1236616,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-02-28 08:01:19",
    "company_name": "Peraton",
    "skills": "sql"
  },
  {
    "job_id": 1236616,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-02-28 08:01:19",
    "company_name": "Peraton",
    "skills": "python"
  },
  {
    "job_id": 1236616,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-02-28 08:01:19",
    "company_name": "Peraton",
    "skills": "sas"
  },
  {
    "job_id": 1236616,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-02-28 08:01:19",
    "company_name": "Peraton",
    "skills": "aws"
  },
  {
    "job_id": 1236616,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-02-28 08:01:19",
    "company_name": "Peraton",
    "skills": "sas"
  },
  {
    "job_id": 1236616,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-02-28 08:01:19",
    "company_name": "Peraton",
    "skills": "qlik"
  },
  {
    "job_id": 276098,
    "role_name": "Data Analyst- Power BI (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-06-19 23:43:42",
    "company_name": "HighGround",
    "skills": "sql"
  },
  {
    "job_id": 276098,
    "role_name": "Data Analyst- Power BI (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-06-19 23:43:42",
    "company_name": "HighGround",
    "skills": "azure"
  },
  {
    "job_id": 276098,
    "role_name": "Data Analyst- Power BI (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-06-19 23:43:42",
    "company_name": "HighGround",
    "skills": "excel"
  },
  {
    "job_id": 276098,
    "role_name": "Data Analyst- Power BI (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-06-19 23:43:42",
    "company_name": "HighGround",
    "skills": "spreadsheet"
  },
  {
    "job_id": 550113,
    "role_name": "Junior Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-06-20 07:01:39",
    "company_name": "Motion Recruitment",
    "skills": "python"
  },
  {
    "job_id": 1354750,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-08-03 20:00:20",
    "company_name": "Coders Data",
    "skills": "sql"
  },
  {
    "job_id": 1354750,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-08-03 20:00:20",
    "company_name": "Coders Data",
    "skills": "python"
  },
  {
    "job_id": 1354750,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-08-03 20:00:20",
    "company_name": "Coders Data",
    "skills": "r"
  },
  {
    "job_id": 1354750,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-08-03 20:00:20",
    "company_name": "Coders Data",
    "skills": "excel"
  },
  {
    "job_id": 1354750,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-08-03 20:00:20",
    "company_name": "Coders Data",
    "skills": "tableau"
  },
  {
    "job_id": 1354750,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-08-03 20:00:20",
    "company_name": "Coders Data",
    "skills": "power bi"
  },
  {
    "job_id": 1354750,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-08-03 20:00:20",
    "company_name": "Coders Data",
    "skills": "sharepoint"
  },
  {
    "job_id": 1354750,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-08-03 20:00:20",
    "company_name": "Coders Data",
    "skills": "jira"
  },
  {
    "job_id": 1354750,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-08-03 20:00:20",
    "company_name": "Coders Data",
    "skills": "confluence"
  },
  {
    "job_id": 566131,
    "role_name": "Claims Data Analyst - 208554",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-07-28 16:03:55",
    "company_name": "Medix Technology",
    "skills": "sql"
  },
  {
    "job_id": 566131,
    "role_name": "Claims Data Analyst - 208554",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-07-28 16:03:55",
    "company_name": "Medix Technology",
    "skills": "tableau"
  },
  {
    "job_id": 566131,
    "role_name": "Claims Data Analyst - 208554",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-07-28 16:03:55",
    "company_name": "Medix Technology",
    "skills": "power bi"
  },
  {
    "job_id": 566131,
    "role_name": "Claims Data Analyst - 208554",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-07-28 16:03:55",
    "company_name": "Medix Technology",
    "skills": "alteryx"
  },
  {
    "job_id": 319413,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-08-07 21:00:38",
    "company_name": "Coders Data",
    "skills": "excel"
  },
  {
    "job_id": 319413,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-08-07 21:00:38",
    "company_name": "Coders Data",
    "skills": "word"
  },
  {
    "job_id": 319413,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-08-07 21:00:38",
    "company_name": "Coders Data",
    "skills": "powerpoint"
  },
  {
    "job_id": 319413,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-08-07 21:00:38",
    "company_name": "Coders Data",
    "skills": "outlook"
  },
  {
    "job_id": 319413,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-08-07 21:00:38",
    "company_name": "Coders Data",
    "skills": "ms access"
  },
  {
    "job_id": 1075985,
    "role_name": "AI-focused Data Analyst/Tableau Developer",
    "location": "Anywhere",
    "job_type": "Full-time and Contractor",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-11-04 09:01:25",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "java"
  },
  {
    "job_id": 1075985,
    "role_name": "AI-focused Data Analyst/Tableau Developer",
    "location": "Anywhere",
    "job_type": "Full-time and Contractor",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-11-04 09:01:25",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "excel"
  },
  {
    "job_id": 1075985,
    "role_name": "AI-focused Data Analyst/Tableau Developer",
    "location": "Anywhere",
    "job_type": "Full-time and Contractor",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-11-04 09:01:25",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "tableau"
  },
  {
    "job_id": 1075985,
    "role_name": "AI-focused Data Analyst/Tableau Developer",
    "location": "Anywhere",
    "job_type": "Full-time and Contractor",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-11-04 09:01:25",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "power bi"
  },
  {
    "job_id": 483152,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-01-06 20:02:41",
    "company_name": "New World Now LLC",
    "skills": "sql"
  },
  {
    "job_id": 1333002,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-07-20 10:01:51",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 1333002,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-07-20 10:01:51",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "tableau"
  },
  {
    "job_id": 1333002,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-07-20 10:01:51",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "power bi"
  },
  {
    "job_id": 1434052,
    "role_name": "Data Analytics Consultant",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-08-03 18:00:27",
    "company_name": "FutureNET",
    "skills": "r"
  },
  {
    "job_id": 1434052,
    "role_name": "Data Analytics Consultant",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-08-03 18:00:27",
    "company_name": "FutureNET",
    "skills": "tableau"
  },
  {
    "job_id": 1434052,
    "role_name": "Data Analytics Consultant",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-08-03 18:00:27",
    "company_name": "FutureNET",
    "skills": "powerpoint"
  },
  {
    "job_id": 1434052,
    "role_name": "Data Analytics Consultant",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-08-03 18:00:27",
    "company_name": "FutureNET",
    "skills": "cognos"
  },
  {
    "job_id": 564679,
    "role_name": "Junior Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-10-09 20:01:53",
    "company_name": "Coders Data",
    "skills": "sql"
  },
  {
    "job_id": 564679,
    "role_name": "Junior Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-10-09 20:01:53",
    "company_name": "Coders Data",
    "skills": "python"
  },
  {
    "job_id": 564679,
    "role_name": "Junior Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-10-09 20:01:53",
    "company_name": "Coders Data",
    "skills": "r"
  },
  {
    "job_id": 564679,
    "role_name": "Junior Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-10-09 20:01:53",
    "company_name": "Coders Data",
    "skills": "excel"
  },
  {
    "job_id": 564679,
    "role_name": "Junior Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-10-09 20:01:53",
    "company_name": "Coders Data",
    "skills": "tableau"
  },
  {
    "job_id": 564679,
    "role_name": "Junior Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-10-09 20:01:53",
    "company_name": "Coders Data",
    "skills": "sharepoint"
  },
  {
    "job_id": 564679,
    "role_name": "Junior Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-10-09 20:01:53",
    "company_name": "Coders Data",
    "skills": "jira"
  },
  {
    "job_id": 564679,
    "role_name": "Junior Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-10-09 20:01:53",
    "company_name": "Coders Data",
    "skills": "confluence"
  },
  {
    "job_id": 519106,
    "role_name": "Data Analytics Manager",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-10-11 23:31:55",
    "company_name": "Itemize Corp.",
    "skills": "sql"
  },
  {
    "job_id": 519106,
    "role_name": "Data Analytics Manager",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-10-11 23:31:55",
    "company_name": "Itemize Corp.",
    "skills": "mysql"
  },
  {
    "job_id": 519106,
    "role_name": "Data Analytics Manager",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-10-11 23:31:55",
    "company_name": "Itemize Corp.",
    "skills": "aws"
  },
  {
    "job_id": 794255,
    "role_name": "Manufacturing Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-09-27 17:17:33",
    "company_name": "ATR International",
    "skills": "sql"
  },
  {
    "job_id": 794255,
    "role_name": "Manufacturing Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-09-27 17:17:33",
    "company_name": "ATR International",
    "skills": "python"
  },
  {
    "job_id": 794255,
    "role_name": "Manufacturing Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-09-27 17:17:33",
    "company_name": "ATR International",
    "skills": "r"
  },
  {
    "job_id": 794255,
    "role_name": "Manufacturing Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-09-27 17:17:33",
    "company_name": "ATR International",
    "skills": "matplotlib"
  },
  {
    "job_id": 794255,
    "role_name": "Manufacturing Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-09-27 17:17:33",
    "company_name": "ATR International",
    "skills": "excel"
  },
  {
    "job_id": 794255,
    "role_name": "Manufacturing Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-09-27 17:17:33",
    "company_name": "ATR International",
    "skills": "tableau"
  },
  {
    "job_id": 940759,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-07-30 10:59:59",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 940759,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-07-30 10:59:59",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "excel"
  },
  {
    "job_id": 940759,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "80000.0",
    "posted_date": "2023-07-30 10:59:59",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sheets"
  },
  {
    "job_id": 430789,
    "role_name": "Data Analyst - Remote | WFH",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "79968.0",
    "posted_date": "2023-02-21 16:21:59",
    "company_name": "Get It Recruit - Technology",
    "skills": "sql"
  },
  {
    "job_id": 430789,
    "role_name": "Data Analyst - Remote | WFH",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "79968.0",
    "posted_date": "2023-02-21 16:21:59",
    "company_name": "Get It Recruit - Technology",
    "skills": "python"
  },
  {
    "job_id": 430789,
    "role_name": "Data Analyst - Remote | WFH",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "79968.0",
    "posted_date": "2023-02-21 16:21:59",
    "company_name": "Get It Recruit - Technology",
    "skills": "r"
  },
  {
    "job_id": 430789,
    "role_name": "Data Analyst - Remote | WFH",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "79968.0",
    "posted_date": "2023-02-21 16:21:59",
    "company_name": "Get It Recruit - Technology",
    "skills": "redshift"
  },
  {
    "job_id": 430789,
    "role_name": "Data Analyst - Remote | WFH",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "79968.0",
    "posted_date": "2023-02-21 16:21:59",
    "company_name": "Get It Recruit - Technology",
    "skills": "snowflake"
  },
  {
    "job_id": 430789,
    "role_name": "Data Analyst - Remote | WFH",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "79968.0",
    "posted_date": "2023-02-21 16:21:59",
    "company_name": "Get It Recruit - Technology",
    "skills": "tableau"
  },
  {
    "job_id": 430789,
    "role_name": "Data Analyst - Remote | WFH",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "79968.0",
    "posted_date": "2023-02-21 16:21:59",
    "company_name": "Get It Recruit - Technology",
    "skills": "looker"
  },
  {
    "job_id": 36488,
    "role_name": "Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "79415.5",
    "posted_date": "2023-11-17 17:01:39",
    "company_name": "Texas Workforce Commission",
    "skills": "sql"
  },
  {
    "job_id": 36488,
    "role_name": "Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "79415.5",
    "posted_date": "2023-11-17 17:01:39",
    "company_name": "Texas Workforce Commission",
    "skills": "python"
  },
  {
    "job_id": 36488,
    "role_name": "Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "79415.5",
    "posted_date": "2023-11-17 17:01:39",
    "company_name": "Texas Workforce Commission",
    "skills": "r"
  },
  {
    "job_id": 36488,
    "role_name": "Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "79415.5",
    "posted_date": "2023-11-17 17:01:39",
    "company_name": "Texas Workforce Commission",
    "skills": "sas"
  },
  {
    "job_id": 36488,
    "role_name": "Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "79415.5",
    "posted_date": "2023-11-17 17:01:39",
    "company_name": "Texas Workforce Commission",
    "skills": "go"
  },
  {
    "job_id": 36488,
    "role_name": "Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "79415.5",
    "posted_date": "2023-11-17 17:01:39",
    "company_name": "Texas Workforce Commission",
    "skills": "tableau"
  },
  {
    "job_id": 36488,
    "role_name": "Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "79415.5",
    "posted_date": "2023-11-17 17:01:39",
    "company_name": "Texas Workforce Commission",
    "skills": "power bi"
  },
  {
    "job_id": 36488,
    "role_name": "Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "79415.5",
    "posted_date": "2023-11-17 17:01:39",
    "company_name": "Texas Workforce Commission",
    "skills": "sas"
  },
  {
    "job_id": 36488,
    "role_name": "Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "79415.5",
    "posted_date": "2023-11-17 17:01:39",
    "company_name": "Texas Workforce Commission",
    "skills": "spss"
  },
  {
    "job_id": 36488,
    "role_name": "Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "79415.5",
    "posted_date": "2023-11-17 17:01:39",
    "company_name": "Texas Workforce Commission",
    "skills": "microsoft teams"
  },
  {
    "job_id": 401772,
    "role_name": "Health Data Analyst - Hybrid",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "79060.5",
    "posted_date": "2023-11-09 07:01:18",
    "company_name": "Teacher Retirement System of Texas",
    "skills": "sql"
  },
  {
    "job_id": 401772,
    "role_name": "Health Data Analyst - Hybrid",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "79060.5",
    "posted_date": "2023-11-09 07:01:18",
    "company_name": "Teacher Retirement System of Texas",
    "skills": "python"
  },
  {
    "job_id": 401772,
    "role_name": "Health Data Analyst - Hybrid",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "79060.5",
    "posted_date": "2023-11-09 07:01:18",
    "company_name": "Teacher Retirement System of Texas",
    "skills": "r"
  },
  {
    "job_id": 189043,
    "role_name": "Remote - Data Analyst - Permanent - W2",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "79000.0",
    "posted_date": "2023-02-21 12:32:53",
    "company_name": "Apex Systems",
    "skills": "sql"
  },
  {
    "job_id": 189043,
    "role_name": "Remote - Data Analyst - Permanent - W2",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "79000.0",
    "posted_date": "2023-02-21 12:32:53",
    "company_name": "Apex Systems",
    "skills": "python"
  },
  {
    "job_id": 189043,
    "role_name": "Remote - Data Analyst - Permanent - W2",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "79000.0",
    "posted_date": "2023-02-21 12:32:53",
    "company_name": "Apex Systems",
    "skills": "c++"
  },
  {
    "job_id": 189043,
    "role_name": "Remote - Data Analyst - Permanent - W2",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "79000.0",
    "posted_date": "2023-02-21 12:32:53",
    "company_name": "Apex Systems",
    "skills": "c#"
  },
  {
    "job_id": 1723219,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "78000.0",
    "posted_date": "2023-03-13 11:00:54",
    "company_name": "Visual Connections, LLC",
    "skills": "sql"
  },
  {
    "job_id": 1723219,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "78000.0",
    "posted_date": "2023-03-13 11:00:54",
    "company_name": "Visual Connections, LLC",
    "skills": "python"
  },
  {
    "job_id": 1723219,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "78000.0",
    "posted_date": "2023-03-13 11:00:54",
    "company_name": "Visual Connections, LLC",
    "skills": "r"
  },
  {
    "job_id": 1723219,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "78000.0",
    "posted_date": "2023-03-13 11:00:54",
    "company_name": "Visual Connections, LLC",
    "skills": "sas"
  },
  {
    "job_id": 1723219,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "78000.0",
    "posted_date": "2023-03-13 11:00:54",
    "company_name": "Visual Connections, LLC",
    "skills": "excel"
  },
  {
    "job_id": 1723219,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "78000.0",
    "posted_date": "2023-03-13 11:00:54",
    "company_name": "Visual Connections, LLC",
    "skills": "sas"
  },
  {
    "job_id": 1723219,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "78000.0",
    "posted_date": "2023-03-13 11:00:54",
    "company_name": "Visual Connections, LLC",
    "skills": "word"
  },
  {
    "job_id": 1723219,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "78000.0",
    "posted_date": "2023-03-13 11:00:54",
    "company_name": "Visual Connections, LLC",
    "skills": "powerpoint"
  },
  {
    "job_id": 1723219,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "78000.0",
    "posted_date": "2023-03-13 11:00:54",
    "company_name": "Visual Connections, LLC",
    "skills": "cognos"
  },
  {
    "job_id": 1723219,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "78000.0",
    "posted_date": "2023-03-13 11:00:54",
    "company_name": "Visual Connections, LLC",
    "skills": "webex"
  },
  {
    "job_id": 704236,
    "role_name": "Data Analysis and Production Support Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "77500.0",
    "posted_date": "2023-10-05 10:00:13",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "python"
  },
  {
    "job_id": 704236,
    "role_name": "Data Analysis and Production Support Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "77500.0",
    "posted_date": "2023-10-05 10:00:13",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "jupyter"
  },
  {
    "job_id": 1745486,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "77500.0",
    "posted_date": "2023-11-09 08:01:11",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 1745486,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "77500.0",
    "posted_date": "2023-11-09 08:01:11",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "python"
  },
  {
    "job_id": 435726,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "77500.0",
    "posted_date": "2023-12-15 06:00:07",
    "company_name": "JDC",
    "skills": "excel"
  },
  {
    "job_id": 397963,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "77500.0",
    "posted_date": "2023-07-31 19:00:25",
    "company_name": "Coders Data",
    "skills": "sql"
  },
  {
    "job_id": 397963,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "77500.0",
    "posted_date": "2023-07-31 19:00:25",
    "company_name": "Coders Data",
    "skills": "python"
  },
  {
    "job_id": 397963,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "77500.0",
    "posted_date": "2023-07-31 19:00:25",
    "company_name": "Coders Data",
    "skills": "mysql"
  },
  {
    "job_id": 397963,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "77500.0",
    "posted_date": "2023-07-31 19:00:25",
    "company_name": "Coders Data",
    "skills": "excel"
  },
  {
    "job_id": 397963,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "77500.0",
    "posted_date": "2023-07-31 19:00:25",
    "company_name": "Coders Data",
    "skills": "tableau"
  },
  {
    "job_id": 1236681,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "77500.0",
    "posted_date": "2023-11-08 18:21:53",
    "company_name": "Simplex",
    "skills": "sql"
  },
  {
    "job_id": 1236681,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "77500.0",
    "posted_date": "2023-11-08 18:21:53",
    "company_name": "Simplex",
    "skills": "python"
  },
  {
    "job_id": 1236681,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "77500.0",
    "posted_date": "2023-11-08 18:21:53",
    "company_name": "Simplex",
    "skills": "sqlite"
  },
  {
    "job_id": 1236681,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "77500.0",
    "posted_date": "2023-11-08 18:21:53",
    "company_name": "Simplex",
    "skills": "azure"
  },
  {
    "job_id": 1236681,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "77500.0",
    "posted_date": "2023-11-08 18:21:53",
    "company_name": "Simplex",
    "skills": "snowflake"
  },
  {
    "job_id": 1101994,
    "role_name": "Product Specialist (Data Analytics) (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "77500.0",
    "posted_date": "2023-02-02 07:00:37",
    "company_name": "NBCUniversal",
    "skills": "sql"
  },
  {
    "job_id": 1101994,
    "role_name": "Product Specialist (Data Analytics) (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "77500.0",
    "posted_date": "2023-02-02 07:00:37",
    "company_name": "NBCUniversal",
    "skills": "excel"
  },
  {
    "job_id": 1101994,
    "role_name": "Product Specialist (Data Analytics) (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "77500.0",
    "posted_date": "2023-02-02 07:00:37",
    "company_name": "NBCUniversal",
    "skills": "power bi"
  },
  {
    "job_id": 1101994,
    "role_name": "Product Specialist (Data Analytics) (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "77500.0",
    "posted_date": "2023-02-02 07:00:37",
    "company_name": "NBCUniversal",
    "skills": "dax"
  },
  {
    "job_id": 1101994,
    "role_name": "Product Specialist (Data Analytics) (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "77500.0",
    "posted_date": "2023-02-02 07:00:37",
    "company_name": "NBCUniversal",
    "skills": "jira"
  },
  {
    "job_id": 1311958,
    "role_name": "Northeast Territory Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "77500.0",
    "posted_date": "2023-08-18 10:00:06",
    "company_name": "Get It Recruit - Administrative",
    "skills": "excel"
  },
  {
    "job_id": 1311958,
    "role_name": "Northeast Territory Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "77500.0",
    "posted_date": "2023-08-18 10:00:06",
    "company_name": "Get It Recruit - Administrative",
    "skills": "power bi"
  },
  {
    "job_id": 1311958,
    "role_name": "Northeast Territory Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "77500.0",
    "posted_date": "2023-08-18 10:00:06",
    "company_name": "Get It Recruit - Administrative",
    "skills": "smartsheet"
  },
  {
    "job_id": 502625,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "77500.0",
    "posted_date": "2023-10-09 13:40:58",
    "company_name": "Simplex.",
    "skills": "sql"
  },
  {
    "job_id": 502625,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "77500.0",
    "posted_date": "2023-10-09 13:40:58",
    "company_name": "Simplex.",
    "skills": "python"
  },
  {
    "job_id": 502625,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "77500.0",
    "posted_date": "2023-10-09 13:40:58",
    "company_name": "Simplex.",
    "skills": "sqlite"
  },
  {
    "job_id": 502625,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "77500.0",
    "posted_date": "2023-10-09 13:40:58",
    "company_name": "Simplex.",
    "skills": "azure"
  },
  {
    "job_id": 502625,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "77500.0",
    "posted_date": "2023-10-09 13:40:58",
    "company_name": "Simplex.",
    "skills": "snowflake"
  },
  {
    "job_id": 1379514,
    "role_name": "Data Analyst - CropSights, a Precision Ag Platform (Remote - Must...",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "77350.0",
    "posted_date": "2023-07-03 00:00:50",
    "company_name": "Wilbur-Ellis Company",
    "skills": "sql"
  },
  {
    "job_id": 1379514,
    "role_name": "Data Analyst - CropSights, a Precision Ag Platform (Remote - Must...",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "77350.0",
    "posted_date": "2023-07-03 00:00:50",
    "company_name": "Wilbur-Ellis Company",
    "skills": "python"
  },
  {
    "job_id": 1379514,
    "role_name": "Data Analyst - CropSights, a Precision Ag Platform (Remote - Must...",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "77350.0",
    "posted_date": "2023-07-03 00:00:50",
    "company_name": "Wilbur-Ellis Company",
    "skills": "r"
  },
  {
    "job_id": 1379514,
    "role_name": "Data Analyst - CropSights, a Precision Ag Platform (Remote - Must...",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "77350.0",
    "posted_date": "2023-07-03 00:00:50",
    "company_name": "Wilbur-Ellis Company",
    "skills": "excel"
  },
  {
    "job_id": 974504,
    "role_name": "Information Protection Data Analyst - Remote | WFH",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "77000.0",
    "posted_date": "2023-03-17 10:04:52",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 974504,
    "role_name": "Information Protection Data Analyst - Remote | WFH",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "77000.0",
    "posted_date": "2023-03-17 10:04:52",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "python"
  },
  {
    "job_id": 974504,
    "role_name": "Information Protection Data Analyst - Remote | WFH",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "77000.0",
    "posted_date": "2023-03-17 10:04:52",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "powershell"
  },
  {
    "job_id": 974504,
    "role_name": "Information Protection Data Analyst - Remote | WFH",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "77000.0",
    "posted_date": "2023-03-17 10:04:52",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql server"
  },
  {
    "job_id": 974504,
    "role_name": "Information Protection Data Analyst - Remote | WFH",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "77000.0",
    "posted_date": "2023-03-17 10:04:52",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "azure"
  },
  {
    "job_id": 974504,
    "role_name": "Information Protection Data Analyst - Remote | WFH",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "77000.0",
    "posted_date": "2023-03-17 10:04:52",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "excel"
  },
  {
    "job_id": 974504,
    "role_name": "Information Protection Data Analyst - Remote | WFH",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "77000.0",
    "posted_date": "2023-03-17 10:04:52",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "powerpoint"
  },
  {
    "job_id": 974504,
    "role_name": "Information Protection Data Analyst - Remote | WFH",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "77000.0",
    "posted_date": "2023-03-17 10:04:52",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "outlook"
  },
  {
    "job_id": 411881,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "76842.0",
    "posted_date": "2023-12-05 14:01:22",
    "company_name": "Get It Recruit - Healthcare",
    "skills": "sql"
  },
  {
    "job_id": 411881,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "76842.0",
    "posted_date": "2023-12-05 14:01:22",
    "company_name": "Get It Recruit - Healthcare",
    "skills": "sas"
  },
  {
    "job_id": 411881,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "76842.0",
    "posted_date": "2023-12-05 14:01:22",
    "company_name": "Get It Recruit - Healthcare",
    "skills": "excel"
  },
  {
    "job_id": 411881,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "76842.0",
    "posted_date": "2023-12-05 14:01:22",
    "company_name": "Get It Recruit - Healthcare",
    "skills": "tableau"
  },
  {
    "job_id": 411881,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "76842.0",
    "posted_date": "2023-12-05 14:01:22",
    "company_name": "Get It Recruit - Healthcare",
    "skills": "sas"
  },
  {
    "job_id": 411881,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "76842.0",
    "posted_date": "2023-12-05 14:01:22",
    "company_name": "Get It Recruit - Healthcare",
    "skills": "alteryx"
  },
  {
    "job_id": 1500082,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "76783.0",
    "posted_date": "2023-09-15 15:00:02",
    "company_name": "Get It Recruit - Healthcare",
    "skills": "sql"
  },
  {
    "job_id": 487133,
    "role_name": "Healthcare Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "76559.0",
    "posted_date": "2023-09-20 10:00:05",
    "company_name": "Get It Recruit - Healthcare",
    "skills": "sql"
  },
  {
    "job_id": 487133,
    "role_name": "Healthcare Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "76559.0",
    "posted_date": "2023-09-20 10:00:05",
    "company_name": "Get It Recruit - Healthcare",
    "skills": "sas"
  },
  {
    "job_id": 487133,
    "role_name": "Healthcare Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "76559.0",
    "posted_date": "2023-09-20 10:00:05",
    "company_name": "Get It Recruit - Healthcare",
    "skills": "vba"
  },
  {
    "job_id": 487133,
    "role_name": "Healthcare Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "76559.0",
    "posted_date": "2023-09-20 10:00:05",
    "company_name": "Get It Recruit - Healthcare",
    "skills": "excel"
  },
  {
    "job_id": 487133,
    "role_name": "Healthcare Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "76559.0",
    "posted_date": "2023-09-20 10:00:05",
    "company_name": "Get It Recruit - Healthcare",
    "skills": "sas"
  },
  {
    "job_id": 558598,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "76500.0",
    "posted_date": "2023-04-14 01:01:03",
    "company_name": "Invitae",
    "skills": "sql"
  },
  {
    "job_id": 558598,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "76500.0",
    "posted_date": "2023-04-14 01:01:03",
    "company_name": "Invitae",
    "skills": "spring"
  },
  {
    "job_id": 558598,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "76500.0",
    "posted_date": "2023-04-14 01:01:03",
    "company_name": "Invitae",
    "skills": "excel"
  },
  {
    "job_id": 558598,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "76500.0",
    "posted_date": "2023-04-14 01:01:03",
    "company_name": "Invitae",
    "skills": "tableau"
  },
  {
    "job_id": 558598,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "76500.0",
    "posted_date": "2023-04-14 01:01:03",
    "company_name": "Invitae",
    "skills": "looker"
  },
  {
    "job_id": 558598,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "76500.0",
    "posted_date": "2023-04-14 01:01:03",
    "company_name": "Invitae",
    "skills": "sheets"
  },
  {
    "job_id": 1219618,
    "role_name": "Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "76364.5",
    "posted_date": "2023-06-09 22:00:04",
    "company_name": "Stride inc",
    "skills": "sql"
  },
  {
    "job_id": 1219618,
    "role_name": "Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "76364.5",
    "posted_date": "2023-06-09 22:00:04",
    "company_name": "Stride inc",
    "skills": "vba"
  },
  {
    "job_id": 1219618,
    "role_name": "Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "76364.5",
    "posted_date": "2023-06-09 22:00:04",
    "company_name": "Stride inc",
    "skills": "c"
  },
  {
    "job_id": 1219618,
    "role_name": "Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "76364.5",
    "posted_date": "2023-06-09 22:00:04",
    "company_name": "Stride inc",
    "skills": "excel"
  },
  {
    "job_id": 1219618,
    "role_name": "Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "76364.5",
    "posted_date": "2023-06-09 22:00:04",
    "company_name": "Stride inc",
    "skills": "word"
  },
  {
    "job_id": 1219618,
    "role_name": "Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "76364.5",
    "posted_date": "2023-06-09 22:00:04",
    "company_name": "Stride inc",
    "skills": "sharepoint"
  },
  {
    "job_id": 1219618,
    "role_name": "Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "76364.5",
    "posted_date": "2023-06-09 22:00:04",
    "company_name": "Stride inc",
    "skills": "powerpoint"
  },
  {
    "job_id": 164596,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "76007.0",
    "posted_date": "2023-08-03 13:02:41",
    "company_name": "Get It Recruit - Healthcare",
    "skills": "sql"
  },
  {
    "job_id": 164596,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "76007.0",
    "posted_date": "2023-08-03 13:02:41",
    "company_name": "Get It Recruit - Healthcare",
    "skills": "python"
  },
  {
    "job_id": 164596,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "76007.0",
    "posted_date": "2023-08-03 13:02:41",
    "company_name": "Get It Recruit - Healthcare",
    "skills": "r"
  },
  {
    "job_id": 164596,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "76007.0",
    "posted_date": "2023-08-03 13:02:41",
    "company_name": "Get It Recruit - Healthcare",
    "skills": "sas"
  },
  {
    "job_id": 164596,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "76007.0",
    "posted_date": "2023-08-03 13:02:41",
    "company_name": "Get It Recruit - Healthcare",
    "skills": "matplotlib"
  },
  {
    "job_id": 164596,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "76007.0",
    "posted_date": "2023-08-03 13:02:41",
    "company_name": "Get It Recruit - Healthcare",
    "skills": "tableau"
  },
  {
    "job_id": 164596,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "76007.0",
    "posted_date": "2023-08-03 13:02:41",
    "company_name": "Get It Recruit - Healthcare",
    "skills": "power bi"
  },
  {
    "job_id": 164596,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "76007.0",
    "posted_date": "2023-08-03 13:02:41",
    "company_name": "Get It Recruit - Healthcare",
    "skills": "sas"
  },
  {
    "job_id": 959874,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "76007.0",
    "posted_date": "2023-08-05 14:17:09",
    "company_name": "Get It Recruit - Healthcare",
    "skills": "excel"
  },
  {
    "job_id": 757196,
    "role_name": "GTM Revenue Operations Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "76000.0",
    "posted_date": "2023-01-25 01:01:52",
    "company_name": "UiPath",
    "skills": "go"
  },
  {
    "job_id": 757196,
    "role_name": "GTM Revenue Operations Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "76000.0",
    "posted_date": "2023-01-25 01:01:52",
    "company_name": "UiPath",
    "skills": "excel"
  },
  {
    "job_id": 757196,
    "role_name": "GTM Revenue Operations Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "76000.0",
    "posted_date": "2023-01-25 01:01:52",
    "company_name": "UiPath",
    "skills": "tableau"
  },
  {
    "job_id": 757196,
    "role_name": "GTM Revenue Operations Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "76000.0",
    "posted_date": "2023-01-25 01:01:52",
    "company_name": "UiPath",
    "skills": "powerpoint"
  },
  {
    "job_id": 1259256,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "76000.0",
    "posted_date": "2023-08-05 07:00:10",
    "company_name": "Get It Recruit - Transportation",
    "skills": "sql"
  },
  {
    "job_id": 1259256,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "76000.0",
    "posted_date": "2023-08-05 07:00:10",
    "company_name": "Get It Recruit - Transportation",
    "skills": "excel"
  },
  {
    "job_id": 371461,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75566.0",
    "posted_date": "2023-09-21 20:01:29",
    "company_name": "Get It Recruit - Marketing",
    "skills": "sql"
  },
  {
    "job_id": 371461,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75566.0",
    "posted_date": "2023-09-21 20:01:29",
    "company_name": "Get It Recruit - Marketing",
    "skills": "tableau"
  },
  {
    "job_id": 371461,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75566.0",
    "posted_date": "2023-09-21 20:01:29",
    "company_name": "Get It Recruit - Marketing",
    "skills": "power bi"
  },
  {
    "job_id": 371461,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75566.0",
    "posted_date": "2023-09-21 20:01:29",
    "company_name": "Get It Recruit - Marketing",
    "skills": "looker"
  },
  {
    "job_id": 1068141,
    "role_name": "Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75500.0",
    "posted_date": "2023-02-04 07:00:30",
    "company_name": "ServiceTitan",
    "skills": "sql"
  },
  {
    "job_id": 1068141,
    "role_name": "Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75500.0",
    "posted_date": "2023-02-04 07:00:30",
    "company_name": "ServiceTitan",
    "skills": "azure"
  },
  {
    "job_id": 1068141,
    "role_name": "Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75500.0",
    "posted_date": "2023-02-04 07:00:30",
    "company_name": "ServiceTitan",
    "skills": "aws"
  },
  {
    "job_id": 1068141,
    "role_name": "Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75500.0",
    "posted_date": "2023-02-04 07:00:30",
    "company_name": "ServiceTitan",
    "skills": "snowflake"
  },
  {
    "job_id": 1068141,
    "role_name": "Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75500.0",
    "posted_date": "2023-02-04 07:00:30",
    "company_name": "ServiceTitan",
    "skills": "tableau"
  },
  {
    "job_id": 1068141,
    "role_name": "Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75500.0",
    "posted_date": "2023-02-04 07:00:30",
    "company_name": "ServiceTitan",
    "skills": "flow"
  },
  {
    "job_id": 1365513,
    "role_name": "Health Data Analyst - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75296.0",
    "posted_date": "2023-07-29 07:01:16",
    "company_name": "Teacher Retirement System of Texas",
    "skills": "sql"
  },
  {
    "job_id": 1365513,
    "role_name": "Health Data Analyst - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75296.0",
    "posted_date": "2023-07-29 07:01:16",
    "company_name": "Teacher Retirement System of Texas",
    "skills": "python"
  },
  {
    "job_id": 1365513,
    "role_name": "Health Data Analyst - Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75296.0",
    "posted_date": "2023-07-29 07:01:16",
    "company_name": "Teacher Retirement System of Texas",
    "skills": "r"
  },
  {
    "job_id": 368638,
    "role_name": "Data Analyst - Department of Surgery/JRSC (Greater NYC Area, NY or...",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75250.0",
    "posted_date": "2023-09-29 22:59:52",
    "company_name": "Memorial Sloan Kettering Cancer Center",
    "skills": "sql"
  },
  {
    "job_id": 368638,
    "role_name": "Data Analyst - Department of Surgery/JRSC (Greater NYC Area, NY or...",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75250.0",
    "posted_date": "2023-09-29 22:59:52",
    "company_name": "Memorial Sloan Kettering Cancer Center",
    "skills": "r"
  },
  {
    "job_id": 368638,
    "role_name": "Data Analyst - Department of Surgery/JRSC (Greater NYC Area, NY or...",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75250.0",
    "posted_date": "2023-09-29 22:59:52",
    "company_name": "Memorial Sloan Kettering Cancer Center",
    "skills": "go"
  },
  {
    "job_id": 368638,
    "role_name": "Data Analyst - Department of Surgery/JRSC (Greater NYC Area, NY or...",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75250.0",
    "posted_date": "2023-09-29 22:59:52",
    "company_name": "Memorial Sloan Kettering Cancer Center",
    "skills": "excel"
  },
  {
    "job_id": 368638,
    "role_name": "Data Analyst - Department of Surgery/JRSC (Greater NYC Area, NY or...",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75250.0",
    "posted_date": "2023-09-29 22:59:52",
    "company_name": "Memorial Sloan Kettering Cancer Center",
    "skills": "tableau"
  },
  {
    "job_id": 341807,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75000.0",
    "posted_date": "2023-11-24 09:20:25",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "excel"
  },
  {
    "job_id": 341807,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75000.0",
    "posted_date": "2023-11-24 09:20:25",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "powerpoint"
  },
  {
    "job_id": 1406540,
    "role_name": "Associate Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75000.0",
    "posted_date": "2023-07-10 19:01:00",
    "company_name": "Beyond 12",
    "skills": "sql"
  },
  {
    "job_id": 1406540,
    "role_name": "Associate Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75000.0",
    "posted_date": "2023-07-10 19:01:00",
    "company_name": "Beyond 12",
    "skills": "python"
  },
  {
    "job_id": 1406540,
    "role_name": "Associate Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75000.0",
    "posted_date": "2023-07-10 19:01:00",
    "company_name": "Beyond 12",
    "skills": "excel"
  },
  {
    "job_id": 1406540,
    "role_name": "Associate Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75000.0",
    "posted_date": "2023-07-10 19:01:00",
    "company_name": "Beyond 12",
    "skills": "looker"
  },
  {
    "job_id": 193923,
    "role_name": "Supply Chain Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75000.0",
    "posted_date": "2023-08-19 18:00:54",
    "company_name": "Get It Recruit - Transportation",
    "skills": "excel"
  },
  {
    "job_id": 193923,
    "role_name": "Supply Chain Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75000.0",
    "posted_date": "2023-08-19 18:00:54",
    "company_name": "Get It Recruit - Transportation",
    "skills": "power bi"
  },
  {
    "job_id": 479282,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75000.0",
    "posted_date": "2023-04-05 18:00:19",
    "company_name": "hackajob",
    "skills": "sql"
  },
  {
    "job_id": 479282,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75000.0",
    "posted_date": "2023-04-05 18:00:19",
    "company_name": "hackajob",
    "skills": "python"
  },
  {
    "job_id": 479282,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75000.0",
    "posted_date": "2023-04-05 18:00:19",
    "company_name": "hackajob",
    "skills": "java"
  },
  {
    "job_id": 479282,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75000.0",
    "posted_date": "2023-04-05 18:00:19",
    "company_name": "hackajob",
    "skills": "r"
  },
  {
    "job_id": 479282,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75000.0",
    "posted_date": "2023-04-05 18:00:19",
    "company_name": "hackajob",
    "skills": "c++"
  },
  {
    "job_id": 479282,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75000.0",
    "posted_date": "2023-04-05 18:00:19",
    "company_name": "hackajob",
    "skills": "c#"
  },
  {
    "job_id": 479282,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75000.0",
    "posted_date": "2023-04-05 18:00:19",
    "company_name": "hackajob",
    "skills": "matlab"
  },
  {
    "job_id": 240037,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75000.0",
    "posted_date": "2023-11-24 19:20:27",
    "company_name": "Get It Recruit - Hospitality",
    "skills": "excel"
  },
  {
    "job_id": 240037,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75000.0",
    "posted_date": "2023-11-24 19:20:27",
    "company_name": "Get It Recruit - Hospitality",
    "skills": "powerpoint"
  },
  {
    "job_id": 156786,
    "role_name": "Junior Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75000.0",
    "posted_date": "2023-07-26 07:02:26",
    "company_name": "Patterned Learning AI",
    "skills": "sql"
  },
  {
    "job_id": 156786,
    "role_name": "Junior Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75000.0",
    "posted_date": "2023-07-26 07:02:26",
    "company_name": "Patterned Learning AI",
    "skills": "excel"
  },
  {
    "job_id": 156786,
    "role_name": "Junior Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75000.0",
    "posted_date": "2023-07-26 07:02:26",
    "company_name": "Patterned Learning AI",
    "skills": "sheets"
  },
  {
    "job_id": 1513802,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75000.0",
    "posted_date": "2023-01-13 17:06:49",
    "company_name": "In Technology Group Inc (US)",
    "skills": "sql"
  },
  {
    "job_id": 1513802,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75000.0",
    "posted_date": "2023-01-13 17:06:49",
    "company_name": "In Technology Group Inc (US)",
    "skills": "python"
  },
  {
    "job_id": 1513802,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75000.0",
    "posted_date": "2023-01-13 17:06:49",
    "company_name": "In Technology Group Inc (US)",
    "skills": "snowflake"
  },
  {
    "job_id": 1513802,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75000.0",
    "posted_date": "2023-01-13 17:06:49",
    "company_name": "In Technology Group Inc (US)",
    "skills": "excel"
  },
  {
    "job_id": 1513802,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75000.0",
    "posted_date": "2023-01-13 17:06:49",
    "company_name": "In Technology Group Inc (US)",
    "skills": "tableau"
  },
  {
    "job_id": 1513802,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75000.0",
    "posted_date": "2023-01-13 17:06:49",
    "company_name": "In Technology Group Inc (US)",
    "skills": "power bi"
  },
  {
    "job_id": 1065749,
    "role_name": "HR Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75000.0",
    "posted_date": "2023-01-26 19:01:47",
    "company_name": "Chicken of the Sea",
    "skills": "spark"
  },
  {
    "job_id": 1065749,
    "role_name": "HR Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75000.0",
    "posted_date": "2023-01-26 19:01:47",
    "company_name": "Chicken of the Sea",
    "skills": "excel"
  },
  {
    "job_id": 1065749,
    "role_name": "HR Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75000.0",
    "posted_date": "2023-01-26 19:01:47",
    "company_name": "Chicken of the Sea",
    "skills": "powerpoint"
  },
  {
    "job_id": 1241014,
    "role_name": "Research Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75000.0",
    "posted_date": "2023-08-22 19:02:59",
    "company_name": "Health Choice Network",
    "skills": "sql"
  },
  {
    "job_id": 1241014,
    "role_name": "Research Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75000.0",
    "posted_date": "2023-08-22 19:02:59",
    "company_name": "Health Choice Network",
    "skills": "sql server"
  },
  {
    "job_id": 1241014,
    "role_name": "Research Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75000.0",
    "posted_date": "2023-08-22 19:02:59",
    "company_name": "Health Choice Network",
    "skills": "word"
  },
  {
    "job_id": 210881,
    "role_name": "Data Analyst - ggplot2, R, SQL, Python- Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75000.0",
    "posted_date": "2023-03-07 23:02:19",
    "company_name": "CyberCoders",
    "skills": "sql"
  },
  {
    "job_id": 210881,
    "role_name": "Data Analyst - ggplot2, R, SQL, Python- Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75000.0",
    "posted_date": "2023-03-07 23:02:19",
    "company_name": "CyberCoders",
    "skills": "python"
  },
  {
    "job_id": 210881,
    "role_name": "Data Analyst - ggplot2, R, SQL, Python- Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75000.0",
    "posted_date": "2023-03-07 23:02:19",
    "company_name": "CyberCoders",
    "skills": "r"
  },
  {
    "job_id": 210881,
    "role_name": "Data Analyst - ggplot2, R, SQL, Python- Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75000.0",
    "posted_date": "2023-03-07 23:02:19",
    "company_name": "CyberCoders",
    "skills": "ggplot2"
  },
  {
    "job_id": 210881,
    "role_name": "Data Analyst - ggplot2, R, SQL, Python- Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75000.0",
    "posted_date": "2023-03-07 23:02:19",
    "company_name": "CyberCoders",
    "skills": "word"
  },
  {
    "job_id": 221984,
    "role_name": "Data Analyst, Category Management & Demand Planning",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75000.0",
    "posted_date": "2023-11-23 09:00:57",
    "company_name": "MaryRuth's",
    "skills": "excel"
  },
  {
    "job_id": 221984,
    "role_name": "Data Analyst, Category Management & Demand Planning",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75000.0",
    "posted_date": "2023-11-23 09:00:57",
    "company_name": "MaryRuth's",
    "skills": "sap"
  },
  {
    "job_id": 221984,
    "role_name": "Data Analyst, Category Management & Demand Planning",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75000.0",
    "posted_date": "2023-11-23 09:00:57",
    "company_name": "MaryRuth's",
    "skills": "flow"
  },
  {
    "job_id": 1517483,
    "role_name": "Data Analyst - SaaS - EdTech",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75000.0",
    "posted_date": "2023-07-17 07:50:34",
    "company_name": "KodeKloud",
    "skills": "sql"
  },
  {
    "job_id": 1517483,
    "role_name": "Data Analyst - SaaS - EdTech",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75000.0",
    "posted_date": "2023-07-17 07:50:34",
    "company_name": "KodeKloud",
    "skills": "hadoop"
  },
  {
    "job_id": 1517483,
    "role_name": "Data Analyst - SaaS - EdTech",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75000.0",
    "posted_date": "2023-07-17 07:50:34",
    "company_name": "KodeKloud",
    "skills": "tableau"
  },
  {
    "job_id": 1517483,
    "role_name": "Data Analyst - SaaS - EdTech",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75000.0",
    "posted_date": "2023-07-17 07:50:34",
    "company_name": "KodeKloud",
    "skills": "power bi"
  },
  {
    "job_id": 1170721,
    "role_name": "Junior Data BI Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75000.0",
    "posted_date": "2023-07-27 07:02:24",
    "company_name": "Patterned Learning AI",
    "skills": "sql"
  },
  {
    "job_id": 1170721,
    "role_name": "Junior Data BI Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75000.0",
    "posted_date": "2023-07-27 07:02:24",
    "company_name": "Patterned Learning AI",
    "skills": "nosql"
  },
  {
    "job_id": 1170721,
    "role_name": "Junior Data BI Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75000.0",
    "posted_date": "2023-07-27 07:02:24",
    "company_name": "Patterned Learning AI",
    "skills": "vba"
  },
  {
    "job_id": 1170721,
    "role_name": "Junior Data BI Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75000.0",
    "posted_date": "2023-07-27 07:02:24",
    "company_name": "Patterned Learning AI",
    "skills": "oracle"
  },
  {
    "job_id": 1170721,
    "role_name": "Junior Data BI Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75000.0",
    "posted_date": "2023-07-27 07:02:24",
    "company_name": "Patterned Learning AI",
    "skills": "hadoop"
  },
  {
    "job_id": 1170721,
    "role_name": "Junior Data BI Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75000.0",
    "posted_date": "2023-07-27 07:02:24",
    "company_name": "Patterned Learning AI",
    "skills": "excel"
  },
  {
    "job_id": 1170721,
    "role_name": "Junior Data BI Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75000.0",
    "posted_date": "2023-07-27 07:02:24",
    "company_name": "Patterned Learning AI",
    "skills": "tableau"
  },
  {
    "job_id": 764861,
    "role_name": "HR Jr. Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75000.0",
    "posted_date": "2023-03-30 21:01:08",
    "company_name": "Chicken of the Sea",
    "skills": "spark"
  },
  {
    "job_id": 764861,
    "role_name": "HR Jr. Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75000.0",
    "posted_date": "2023-03-30 21:01:08",
    "company_name": "Chicken of the Sea",
    "skills": "excel"
  },
  {
    "job_id": 764861,
    "role_name": "HR Jr. Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75000.0",
    "posted_date": "2023-03-30 21:01:08",
    "company_name": "Chicken of the Sea",
    "skills": "powerpoint"
  },
  {
    "job_id": 1210145,
    "role_name": "Research Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75000.0",
    "posted_date": "2023-08-17 16:03:02",
    "company_name": "Health Choice Network",
    "skills": "sql"
  },
  {
    "job_id": 1210145,
    "role_name": "Research Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75000.0",
    "posted_date": "2023-08-17 16:03:02",
    "company_name": "Health Choice Network",
    "skills": "sql server"
  },
  {
    "job_id": 1210145,
    "role_name": "Research Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75000.0",
    "posted_date": "2023-08-17 16:03:02",
    "company_name": "Health Choice Network",
    "skills": "word"
  },
  {
    "job_id": 555049,
    "role_name": "Data Analyst/Epic Cogito",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75000.0",
    "posted_date": "2023-08-31 18:00:41",
    "company_name": "Engage Partners Inc.",
    "skills": "sql"
  },
  {
    "job_id": 555049,
    "role_name": "Data Analyst/Epic Cogito",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75000.0",
    "posted_date": "2023-08-31 18:00:41",
    "company_name": "Engage Partners Inc.",
    "skills": "tableau"
  },
  {
    "job_id": 1321085,
    "role_name": "Junior Data Analyst - US/Canada",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75000.0",
    "posted_date": "2023-07-20 07:00:27",
    "company_name": "Patterned Learning AI",
    "skills": "sql"
  },
  {
    "job_id": 1321085,
    "role_name": "Junior Data Analyst - US/Canada",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75000.0",
    "posted_date": "2023-07-20 07:00:27",
    "company_name": "Patterned Learning AI",
    "skills": "excel"
  },
  {
    "job_id": 1321085,
    "role_name": "Junior Data Analyst - US/Canada",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75000.0",
    "posted_date": "2023-07-20 07:00:27",
    "company_name": "Patterned Learning AI",
    "skills": "sheets"
  },
  {
    "job_id": 1461191,
    "role_name": "DATA ANALYST - We offer career advancement, a work-life balance...",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75000.0",
    "posted_date": "2023-02-08 20:00:52",
    "company_name": "Zunch Staffing",
    "skills": "sql"
  },
  {
    "job_id": 1461191,
    "role_name": "DATA ANALYST - We offer career advancement, a work-life balance...",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75000.0",
    "posted_date": "2023-02-08 20:00:52",
    "company_name": "Zunch Staffing",
    "skills": "sas"
  },
  {
    "job_id": 1461191,
    "role_name": "DATA ANALYST - We offer career advancement, a work-life balance...",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75000.0",
    "posted_date": "2023-02-08 20:00:52",
    "company_name": "Zunch Staffing",
    "skills": "sas"
  },
  {
    "job_id": 1461191,
    "role_name": "DATA ANALYST - We offer career advancement, a work-life balance...",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "75000.0",
    "posted_date": "2023-02-08 20:00:52",
    "company_name": "Zunch Staffing",
    "skills": "spss"
  },
  {
    "job_id": 813827,
    "role_name": "Research Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "74500.0",
    "posted_date": "2023-08-16 12:01:01",
    "company_name": "Southern California University",
    "skills": "r"
  },
  {
    "job_id": 813827,
    "role_name": "Research Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "74500.0",
    "posted_date": "2023-08-16 12:01:01",
    "company_name": "Southern California University",
    "skills": "sas"
  },
  {
    "job_id": 813827,
    "role_name": "Research Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "74500.0",
    "posted_date": "2023-08-16 12:01:01",
    "company_name": "Southern California University",
    "skills": "excel"
  },
  {
    "job_id": 813827,
    "role_name": "Research Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "74500.0",
    "posted_date": "2023-08-16 12:01:01",
    "company_name": "Southern California University",
    "skills": "tableau"
  },
  {
    "job_id": 813827,
    "role_name": "Research Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "74500.0",
    "posted_date": "2023-08-16 12:01:01",
    "company_name": "Southern California University",
    "skills": "sas"
  },
  {
    "job_id": 813827,
    "role_name": "Research Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "74500.0",
    "posted_date": "2023-08-16 12:01:01",
    "company_name": "Southern California University",
    "skills": "word"
  },
  {
    "job_id": 813827,
    "role_name": "Research Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "74500.0",
    "posted_date": "2023-08-16 12:01:01",
    "company_name": "Southern California University",
    "skills": "powerpoint"
  },
  {
    "job_id": 813827,
    "role_name": "Research Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "74500.0",
    "posted_date": "2023-08-16 12:01:01",
    "company_name": "Southern California University",
    "skills": "spss"
  },
  {
    "job_id": 47248,
    "role_name": "Data Scientist/Financial Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "74224.5",
    "posted_date": "2023-05-10 13:56:58",
    "company_name": "NCUA",
    "skills": "python"
  },
  {
    "job_id": 47248,
    "role_name": "Data Scientist/Financial Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "74224.5",
    "posted_date": "2023-05-10 13:56:58",
    "company_name": "NCUA",
    "skills": "r"
  },
  {
    "job_id": 47248,
    "role_name": "Data Scientist/Financial Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "74224.5",
    "posted_date": "2023-05-10 13:56:58",
    "company_name": "NCUA",
    "skills": "c"
  },
  {
    "job_id": 425984,
    "role_name": "Healthcare Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "74049.0",
    "posted_date": "2023-12-05 18:00:59",
    "company_name": "Get It Recruit - Healthcare",
    "skills": "sql"
  },
  {
    "job_id": 425984,
    "role_name": "Healthcare Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "74049.0",
    "posted_date": "2023-12-05 18:00:59",
    "company_name": "Get It Recruit - Healthcare",
    "skills": "python"
  },
  {
    "job_id": 425984,
    "role_name": "Healthcare Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "74049.0",
    "posted_date": "2023-12-05 18:00:59",
    "company_name": "Get It Recruit - Healthcare",
    "skills": "r"
  },
  {
    "job_id": 425984,
    "role_name": "Healthcare Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "74049.0",
    "posted_date": "2023-12-05 18:00:59",
    "company_name": "Get It Recruit - Healthcare",
    "skills": "sas"
  },
  {
    "job_id": 425984,
    "role_name": "Healthcare Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "74049.0",
    "posted_date": "2023-12-05 18:00:59",
    "company_name": "Get It Recruit - Healthcare",
    "skills": "sas"
  },
  {
    "job_id": 425984,
    "role_name": "Healthcare Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "74049.0",
    "posted_date": "2023-12-05 18:00:59",
    "company_name": "Get It Recruit - Healthcare",
    "skills": "jira"
  },
  {
    "job_id": 1726747,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "74000.0",
    "posted_date": "2023-07-13 10:00:17",
    "company_name": "Applied Engineering Management Corporation",
    "skills": "python"
  },
  {
    "job_id": 1726747,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "74000.0",
    "posted_date": "2023-07-13 10:00:17",
    "company_name": "Applied Engineering Management Corporation",
    "skills": "r"
  },
  {
    "job_id": 1726747,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "74000.0",
    "posted_date": "2023-07-13 10:00:17",
    "company_name": "Applied Engineering Management Corporation",
    "skills": "sas"
  },
  {
    "job_id": 1726747,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "74000.0",
    "posted_date": "2023-07-13 10:00:17",
    "company_name": "Applied Engineering Management Corporation",
    "skills": "excel"
  },
  {
    "job_id": 1726747,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "74000.0",
    "posted_date": "2023-07-13 10:00:17",
    "company_name": "Applied Engineering Management Corporation",
    "skills": "sas"
  },
  {
    "job_id": 1338279,
    "role_name": "Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "74000.0",
    "posted_date": "2023-03-16 22:00:13",
    "company_name": "Retriever Medial Dental Payments LLC",
    "skills": "sql"
  },
  {
    "job_id": 1338279,
    "role_name": "Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "74000.0",
    "posted_date": "2023-03-16 22:00:13",
    "company_name": "Retriever Medial Dental Payments LLC",
    "skills": "python"
  },
  {
    "job_id": 1338279,
    "role_name": "Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "74000.0",
    "posted_date": "2023-03-16 22:00:13",
    "company_name": "Retriever Medial Dental Payments LLC",
    "skills": "r"
  },
  {
    "job_id": 1338279,
    "role_name": "Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "74000.0",
    "posted_date": "2023-03-16 22:00:13",
    "company_name": "Retriever Medial Dental Payments LLC",
    "skills": "vba"
  },
  {
    "job_id": 1338279,
    "role_name": "Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "74000.0",
    "posted_date": "2023-03-16 22:00:13",
    "company_name": "Retriever Medial Dental Payments LLC",
    "skills": "sql server"
  },
  {
    "job_id": 1338279,
    "role_name": "Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "74000.0",
    "posted_date": "2023-03-16 22:00:13",
    "company_name": "Retriever Medial Dental Payments LLC",
    "skills": "excel"
  },
  {
    "job_id": 1338279,
    "role_name": "Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "74000.0",
    "posted_date": "2023-03-16 22:00:13",
    "company_name": "Retriever Medial Dental Payments LLC",
    "skills": "tableau"
  },
  {
    "job_id": 669824,
    "role_name": "Data Insight Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "73696.0",
    "posted_date": "2023-10-31 13:01:51",
    "company_name": "Get It Recruit - Healthcare",
    "skills": "sql"
  },
  {
    "job_id": 669824,
    "role_name": "Data Insight Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "73696.0",
    "posted_date": "2023-10-31 13:01:51",
    "company_name": "Get It Recruit - Healthcare",
    "skills": "excel"
  },
  {
    "job_id": 669824,
    "role_name": "Data Insight Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "73696.0",
    "posted_date": "2023-10-31 13:01:51",
    "company_name": "Get It Recruit - Healthcare",
    "skills": "tableau"
  },
  {
    "job_id": 1553132,
    "role_name": "Medicare Compliance Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "73631.0",
    "posted_date": "2023-12-02 16:00:09",
    "company_name": "Get It Recruit - Healthcare",
    "skills": "sql"
  },
  {
    "job_id": 1553132,
    "role_name": "Medicare Compliance Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "73631.0",
    "posted_date": "2023-12-02 16:00:09",
    "company_name": "Get It Recruit - Healthcare",
    "skills": "excel"
  },
  {
    "job_id": 1553132,
    "role_name": "Medicare Compliance Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "73631.0",
    "posted_date": "2023-12-02 16:00:09",
    "company_name": "Get It Recruit - Healthcare",
    "skills": "powerpoint"
  },
  {
    "job_id": 1553132,
    "role_name": "Medicare Compliance Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "73631.0",
    "posted_date": "2023-12-02 16:00:09",
    "company_name": "Get It Recruit - Healthcare",
    "skills": "alteryx"
  },
  {
    "job_id": 769341,
    "role_name": "Research Scientist (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "73000.0",
    "posted_date": "2023-02-02 11:04:54",
    "company_name": "Center for Open Science",
    "skills": "r"
  },
  {
    "job_id": 1395633,
    "role_name": "Financial Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "73000.0",
    "posted_date": "2023-12-23 16:59:57",
    "company_name": "Get It Recruit - Finance",
    "skills": "sql"
  },
  {
    "job_id": 1395633,
    "role_name": "Financial Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "73000.0",
    "posted_date": "2023-12-23 16:59:57",
    "company_name": "Get It Recruit - Finance",
    "skills": "python"
  },
  {
    "job_id": 1395633,
    "role_name": "Financial Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "73000.0",
    "posted_date": "2023-12-23 16:59:57",
    "company_name": "Get It Recruit - Finance",
    "skills": "vba"
  },
  {
    "job_id": 1395633,
    "role_name": "Financial Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "73000.0",
    "posted_date": "2023-12-23 16:59:57",
    "company_name": "Get It Recruit - Finance",
    "skills": "excel"
  },
  {
    "job_id": 1395633,
    "role_name": "Financial Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "73000.0",
    "posted_date": "2023-12-23 16:59:57",
    "company_name": "Get It Recruit - Finance",
    "skills": "tableau"
  },
  {
    "job_id": 1395633,
    "role_name": "Financial Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "73000.0",
    "posted_date": "2023-12-23 16:59:57",
    "company_name": "Get It Recruit - Finance",
    "skills": "power bi"
  },
  {
    "job_id": 1395633,
    "role_name": "Financial Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "73000.0",
    "posted_date": "2023-12-23 16:59:57",
    "company_name": "Get It Recruit - Finance",
    "skills": "dax"
  },
  {
    "job_id": 1583314,
    "role_name": "Pricing Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "72500.0",
    "posted_date": "2023-12-18 09:00:33",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "excel"
  },
  {
    "job_id": 1583314,
    "role_name": "Pricing Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "72500.0",
    "posted_date": "2023-12-18 09:00:33",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sap"
  },
  {
    "job_id": 1262610,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "72500.0",
    "posted_date": "2023-02-06 15:06:52",
    "company_name": "Insight Global",
    "skills": "sql"
  },
  {
    "job_id": 1262610,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "72500.0",
    "posted_date": "2023-02-06 15:06:52",
    "company_name": "Insight Global",
    "skills": "excel"
  },
  {
    "job_id": 1446024,
    "role_name": "Contact Center Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "72500.0",
    "posted_date": "2023-10-06 23:37:00",
    "company_name": "CharterUP",
    "skills": "erlang"
  },
  {
    "job_id": 1446024,
    "role_name": "Contact Center Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "72500.0",
    "posted_date": "2023-10-06 23:37:00",
    "company_name": "CharterUP",
    "skills": "express"
  },
  {
    "job_id": 1446024,
    "role_name": "Contact Center Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "72500.0",
    "posted_date": "2023-10-06 23:37:00",
    "company_name": "CharterUP",
    "skills": "excel"
  },
  {
    "job_id": 1446024,
    "role_name": "Contact Center Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "72500.0",
    "posted_date": "2023-10-06 23:37:00",
    "company_name": "CharterUP",
    "skills": "tableau"
  },
  {
    "job_id": 1446024,
    "role_name": "Contact Center Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "72500.0",
    "posted_date": "2023-10-06 23:37:00",
    "company_name": "CharterUP",
    "skills": "power bi"
  },
  {
    "job_id": 1446024,
    "role_name": "Contact Center Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "72500.0",
    "posted_date": "2023-10-06 23:37:00",
    "company_name": "CharterUP",
    "skills": "sheets"
  },
  {
    "job_id": 468876,
    "role_name": "Data Analyst Marketing",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "72500.0",
    "posted_date": "2023-01-30 19:02:17",
    "company_name": "Coda Staffing",
    "skills": "sql"
  },
  {
    "job_id": 468876,
    "role_name": "Data Analyst Marketing",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "72500.0",
    "posted_date": "2023-01-30 19:02:17",
    "company_name": "Coda Staffing",
    "skills": "python"
  },
  {
    "job_id": 468876,
    "role_name": "Data Analyst Marketing",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "72500.0",
    "posted_date": "2023-01-30 19:02:17",
    "company_name": "Coda Staffing",
    "skills": "r"
  },
  {
    "job_id": 468876,
    "role_name": "Data Analyst Marketing",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "72500.0",
    "posted_date": "2023-01-30 19:02:17",
    "company_name": "Coda Staffing",
    "skills": "sas"
  },
  {
    "job_id": 468876,
    "role_name": "Data Analyst Marketing",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "72500.0",
    "posted_date": "2023-01-30 19:02:17",
    "company_name": "Coda Staffing",
    "skills": "matplotlib"
  },
  {
    "job_id": 468876,
    "role_name": "Data Analyst Marketing",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "72500.0",
    "posted_date": "2023-01-30 19:02:17",
    "company_name": "Coda Staffing",
    "skills": "plotly"
  },
  {
    "job_id": 468876,
    "role_name": "Data Analyst Marketing",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "72500.0",
    "posted_date": "2023-01-30 19:02:17",
    "company_name": "Coda Staffing",
    "skills": "seaborn"
  },
  {
    "job_id": 468876,
    "role_name": "Data Analyst Marketing",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "72500.0",
    "posted_date": "2023-01-30 19:02:17",
    "company_name": "Coda Staffing",
    "skills": "sas"
  },
  {
    "job_id": 468876,
    "role_name": "Data Analyst Marketing",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "72500.0",
    "posted_date": "2023-01-30 19:02:17",
    "company_name": "Coda Staffing",
    "skills": "spss"
  },
  {
    "job_id": 621498,
    "role_name": "Data Analyst III",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "72500.0",
    "posted_date": "2023-04-19 19:01:49",
    "company_name": "Global Healthcare Exchange, Inc.",
    "skills": "sql"
  },
  {
    "job_id": 621498,
    "role_name": "Data Analyst III",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "72500.0",
    "posted_date": "2023-04-19 19:01:49",
    "company_name": "Global Healthcare Exchange, Inc.",
    "skills": "python"
  },
  {
    "job_id": 621498,
    "role_name": "Data Analyst III",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "72500.0",
    "posted_date": "2023-04-19 19:01:49",
    "company_name": "Global Healthcare Exchange, Inc.",
    "skills": "r"
  },
  {
    "job_id": 621498,
    "role_name": "Data Analyst III",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "72500.0",
    "posted_date": "2023-04-19 19:01:49",
    "company_name": "Global Healthcare Exchange, Inc.",
    "skills": "excel"
  },
  {
    "job_id": 621498,
    "role_name": "Data Analyst III",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "72500.0",
    "posted_date": "2023-04-19 19:01:49",
    "company_name": "Global Healthcare Exchange, Inc.",
    "skills": "gitlab"
  },
  {
    "job_id": 93604,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "72500.0",
    "posted_date": "2023-08-08 20:49:34",
    "company_name": "Bluesight",
    "skills": "sql"
  },
  {
    "job_id": 93604,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "72500.0",
    "posted_date": "2023-08-08 20:49:34",
    "company_name": "Bluesight",
    "skills": "python"
  },
  {
    "job_id": 93604,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "72500.0",
    "posted_date": "2023-08-08 20:49:34",
    "company_name": "Bluesight",
    "skills": "r"
  },
  {
    "job_id": 93604,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "72500.0",
    "posted_date": "2023-08-08 20:49:34",
    "company_name": "Bluesight",
    "skills": "ruby"
  },
  {
    "job_id": 93604,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "72500.0",
    "posted_date": "2023-08-08 20:49:34",
    "company_name": "Bluesight",
    "skills": "ruby"
  },
  {
    "job_id": 93604,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "72500.0",
    "posted_date": "2023-08-08 20:49:34",
    "company_name": "Bluesight",
    "skills": "excel"
  },
  {
    "job_id": 93604,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "72500.0",
    "posted_date": "2023-08-08 20:49:34",
    "company_name": "Bluesight",
    "skills": "sheets"
  },
  {
    "job_id": 1684855,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "72500.0",
    "posted_date": "2023-03-28 17:02:52",
    "company_name": "Every Body Texas",
    "skills": "sql"
  },
  {
    "job_id": 1684855,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "72500.0",
    "posted_date": "2023-03-28 17:02:52",
    "company_name": "Every Body Texas",
    "skills": "r"
  },
  {
    "job_id": 1684855,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "72500.0",
    "posted_date": "2023-03-28 17:02:52",
    "company_name": "Every Body Texas",
    "skills": "azure"
  },
  {
    "job_id": 1684855,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "72500.0",
    "posted_date": "2023-03-28 17:02:52",
    "company_name": "Every Body Texas",
    "skills": "power bi"
  },
  {
    "job_id": 1684855,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "72500.0",
    "posted_date": "2023-03-28 17:02:52",
    "company_name": "Every Body Texas",
    "skills": "spss"
  },
  {
    "job_id": 432310,
    "role_name": "Junior Business/Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "72000.0",
    "posted_date": "2023-07-28 09:00:20",
    "company_name": "Get It Recruit - Transportation",
    "skills": "sql"
  },
  {
    "job_id": 432310,
    "role_name": "Junior Business/Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "72000.0",
    "posted_date": "2023-07-28 09:00:20",
    "company_name": "Get It Recruit - Transportation",
    "skills": "nosql"
  },
  {
    "job_id": 897644,
    "role_name": "Financial Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "71850.0",
    "posted_date": "2023-04-15 07:46:41",
    "company_name": "CVS Health",
    "skills": "sql"
  },
  {
    "job_id": 1698696,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "71850.0",
    "posted_date": "2023-01-12 08:00:40",
    "company_name": "CVS Health",
    "skills": "sql"
  },
  {
    "job_id": 1698696,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "71850.0",
    "posted_date": "2023-01-12 08:00:40",
    "company_name": "CVS Health",
    "skills": "python"
  },
  {
    "job_id": 1698696,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "71850.0",
    "posted_date": "2023-01-12 08:00:40",
    "company_name": "CVS Health",
    "skills": "r"
  },
  {
    "job_id": 1698696,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "71850.0",
    "posted_date": "2023-01-12 08:00:40",
    "company_name": "CVS Health",
    "skills": "phoenix"
  },
  {
    "job_id": 1698696,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "71850.0",
    "posted_date": "2023-01-12 08:00:40",
    "company_name": "CVS Health",
    "skills": "tableau"
  },
  {
    "job_id": 361990,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "71850.0",
    "posted_date": "2022-12-31 08:01:47",
    "company_name": "CVS Health",
    "skills": "excel"
  },
  {
    "job_id": 361990,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "71850.0",
    "posted_date": "2022-12-31 08:01:47",
    "company_name": "CVS Health",
    "skills": "tableau"
  },
  {
    "job_id": 361990,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "71850.0",
    "posted_date": "2022-12-31 08:01:47",
    "company_name": "CVS Health",
    "skills": "power bi"
  },
  {
    "job_id": 361990,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "71850.0",
    "posted_date": "2022-12-31 08:01:47",
    "company_name": "CVS Health",
    "skills": "alteryx"
  },
  {
    "job_id": 225308,
    "role_name": "Data Analyst Intern",
    "location": "Anywhere",
    "job_type": "Full-time and Internship",
    "salary_year_avg": "71000.0",
    "posted_date": "2023-12-04 09:00:41",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 225308,
    "role_name": "Data Analyst Intern",
    "location": "Anywhere",
    "job_type": "Full-time and Internship",
    "salary_year_avg": "71000.0",
    "posted_date": "2023-12-04 09:00:41",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "python"
  },
  {
    "job_id": 225308,
    "role_name": "Data Analyst Intern",
    "location": "Anywhere",
    "job_type": "Full-time and Internship",
    "salary_year_avg": "71000.0",
    "posted_date": "2023-12-04 09:00:41",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "looker"
  },
  {
    "job_id": 1096460,
    "role_name": "Investment Operations Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "70500.0",
    "posted_date": "2023-05-03 13:52:22",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 683865,
    "role_name": "Financial Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "70000.0",
    "posted_date": "2023-03-02 15:49:09",
    "company_name": "Global Accounting Network",
    "skills": "sql"
  },
  {
    "job_id": 683865,
    "role_name": "Financial Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "70000.0",
    "posted_date": "2023-03-02 15:49:09",
    "company_name": "Global Accounting Network",
    "skills": "python"
  },
  {
    "job_id": 683865,
    "role_name": "Financial Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "70000.0",
    "posted_date": "2023-03-02 15:49:09",
    "company_name": "Global Accounting Network",
    "skills": "power bi"
  },
  {
    "job_id": 339742,
    "role_name": "Healthcare Contract/Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "70000.0",
    "posted_date": "2023-04-20 09:00:04",
    "company_name": "Kermit",
    "skills": "excel"
  },
  {
    "job_id": 330595,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "70000.0",
    "posted_date": "2023-11-22 22:09:17",
    "company_name": "Ohio Shared Information Services Inc",
    "skills": "sql"
  },
  {
    "job_id": 330595,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "70000.0",
    "posted_date": "2023-11-22 22:09:17",
    "company_name": "Ohio Shared Information Services Inc",
    "skills": "t-sql"
  },
  {
    "job_id": 330595,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "70000.0",
    "posted_date": "2023-11-22 22:09:17",
    "company_name": "Ohio Shared Information Services Inc",
    "skills": "crystal"
  },
  {
    "job_id": 330595,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "70000.0",
    "posted_date": "2023-11-22 22:09:17",
    "company_name": "Ohio Shared Information Services Inc",
    "skills": "sql server"
  },
  {
    "job_id": 330595,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "70000.0",
    "posted_date": "2023-11-22 22:09:17",
    "company_name": "Ohio Shared Information Services Inc",
    "skills": "azure"
  },
  {
    "job_id": 330595,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "70000.0",
    "posted_date": "2023-11-22 22:09:17",
    "company_name": "Ohio Shared Information Services Inc",
    "skills": "power bi"
  },
  {
    "job_id": 330595,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "70000.0",
    "posted_date": "2023-11-22 22:09:17",
    "company_name": "Ohio Shared Information Services Inc",
    "skills": "git"
  },
  {
    "job_id": 330595,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "70000.0",
    "posted_date": "2023-11-22 22:09:17",
    "company_name": "Ohio Shared Information Services Inc",
    "skills": "flow"
  },
  {
    "job_id": 539154,
    "role_name": "Fraud Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "70000.0",
    "posted_date": "2023-09-20 22:00:17",
    "company_name": "Pentasia",
    "skills": "sql"
  },
  {
    "job_id": 539154,
    "role_name": "Fraud Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "70000.0",
    "posted_date": "2023-09-20 22:00:17",
    "company_name": "Pentasia",
    "skills": "python"
  },
  {
    "job_id": 539154,
    "role_name": "Fraud Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "70000.0",
    "posted_date": "2023-09-20 22:00:17",
    "company_name": "Pentasia",
    "skills": "r"
  },
  {
    "job_id": 539154,
    "role_name": "Fraud Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "70000.0",
    "posted_date": "2023-09-20 22:00:17",
    "company_name": "Pentasia",
    "skills": "excel"
  },
  {
    "job_id": 1264889,
    "role_name": "Junior Reporting Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "70000.0",
    "posted_date": "2023-07-08 10:00:04",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 1264889,
    "role_name": "Junior Reporting Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "70000.0",
    "posted_date": "2023-07-08 10:00:04",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "python"
  },
  {
    "job_id": 1264889,
    "role_name": "Junior Reporting Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "70000.0",
    "posted_date": "2023-07-08 10:00:04",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "vba"
  },
  {
    "job_id": 1264889,
    "role_name": "Junior Reporting Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "70000.0",
    "posted_date": "2023-07-08 10:00:04",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "excel"
  },
  {
    "job_id": 1264889,
    "role_name": "Junior Reporting Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "70000.0",
    "posted_date": "2023-07-08 10:00:04",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "tableau"
  },
  {
    "job_id": 1264889,
    "role_name": "Junior Reporting Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "70000.0",
    "posted_date": "2023-07-08 10:00:04",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sharepoint"
  },
  {
    "job_id": 1473524,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "70000.0",
    "posted_date": "2023-01-25 22:59:51",
    "company_name": "Partnership Employment",
    "skills": "sql"
  },
  {
    "job_id": 1473524,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "70000.0",
    "posted_date": "2023-01-25 22:59:51",
    "company_name": "Partnership Employment",
    "skills": "redshift"
  },
  {
    "job_id": 1473524,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "70000.0",
    "posted_date": "2023-01-25 22:59:51",
    "company_name": "Partnership Employment",
    "skills": "excel"
  },
  {
    "job_id": 1527329,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "70000.0",
    "posted_date": "2023-05-30 07:59:57",
    "company_name": "Zelo Digital Recruitment",
    "skills": "sql"
  },
  {
    "job_id": 1527329,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "70000.0",
    "posted_date": "2023-05-30 07:59:57",
    "company_name": "Zelo Digital Recruitment",
    "skills": "python"
  },
  {
    "job_id": 1527329,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "70000.0",
    "posted_date": "2023-05-30 07:59:57",
    "company_name": "Zelo Digital Recruitment",
    "skills": "r"
  },
  {
    "job_id": 1527329,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "70000.0",
    "posted_date": "2023-05-30 07:59:57",
    "company_name": "Zelo Digital Recruitment",
    "skills": "tableau"
  },
  {
    "job_id": 1527329,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "70000.0",
    "posted_date": "2023-05-30 07:59:57",
    "company_name": "Zelo Digital Recruitment",
    "skills": "power bi"
  },
  {
    "job_id": 1625061,
    "role_name": "Asset Verification Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "70000.0",
    "posted_date": "2023-05-17 09:01:09",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "excel"
  },
  {
    "job_id": 442024,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "70000.0",
    "posted_date": "2023-02-02 22:01:05",
    "company_name": "Coda Search│Staffing",
    "skills": "sql"
  },
  {
    "job_id": 442024,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "70000.0",
    "posted_date": "2023-02-02 22:01:05",
    "company_name": "Coda Search│Staffing",
    "skills": "python"
  },
  {
    "job_id": 442024,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "70000.0",
    "posted_date": "2023-02-02 22:01:05",
    "company_name": "Coda Search│Staffing",
    "skills": "r"
  },
  {
    "job_id": 442024,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "70000.0",
    "posted_date": "2023-02-02 22:01:05",
    "company_name": "Coda Search│Staffing",
    "skills": "sas"
  },
  {
    "job_id": 442024,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "70000.0",
    "posted_date": "2023-02-02 22:01:05",
    "company_name": "Coda Search│Staffing",
    "skills": "matplotlib"
  },
  {
    "job_id": 442024,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "70000.0",
    "posted_date": "2023-02-02 22:01:05",
    "company_name": "Coda Search│Staffing",
    "skills": "plotly"
  },
  {
    "job_id": 442024,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "70000.0",
    "posted_date": "2023-02-02 22:01:05",
    "company_name": "Coda Search│Staffing",
    "skills": "seaborn"
  },
  {
    "job_id": 442024,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "70000.0",
    "posted_date": "2023-02-02 22:01:05",
    "company_name": "Coda Search│Staffing",
    "skills": "sas"
  },
  {
    "job_id": 442024,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "70000.0",
    "posted_date": "2023-02-02 22:01:05",
    "company_name": "Coda Search│Staffing",
    "skills": "spss"
  },
  {
    "job_id": 50512,
    "role_name": "Loan Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "70000.0",
    "posted_date": "2023-09-17 15:01:07",
    "company_name": "AdelFi",
    "skills": "spreadsheet"
  },
  {
    "job_id": 723713,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "70000.0",
    "posted_date": "2023-02-13 20:06:14",
    "company_name": "Amplified Sourcing",
    "skills": "sql"
  },
  {
    "job_id": 723713,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "70000.0",
    "posted_date": "2023-02-13 20:06:14",
    "company_name": "Amplified Sourcing",
    "skills": "python"
  },
  {
    "job_id": 723713,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "70000.0",
    "posted_date": "2023-02-13 20:06:14",
    "company_name": "Amplified Sourcing",
    "skills": "r"
  },
  {
    "job_id": 723713,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "70000.0",
    "posted_date": "2023-02-13 20:06:14",
    "company_name": "Amplified Sourcing",
    "skills": "sas"
  },
  {
    "job_id": 723713,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "70000.0",
    "posted_date": "2023-02-13 20:06:14",
    "company_name": "Amplified Sourcing",
    "skills": "sas"
  },
  {
    "job_id": 1128522,
    "role_name": "Manufacturing Operations Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "70000.0",
    "posted_date": "2023-08-16 13:01:01",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 1128522,
    "role_name": "Manufacturing Operations Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "70000.0",
    "posted_date": "2023-08-16 13:01:01",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "planner"
  },
  {
    "job_id": 134039,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "70000.0",
    "posted_date": "2023-11-03 00:00:01",
    "company_name": "Class Action Capital Recovery LLC",
    "skills": "sql"
  },
  {
    "job_id": 134039,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "70000.0",
    "posted_date": "2023-11-03 00:00:01",
    "company_name": "Class Action Capital Recovery LLC",
    "skills": "excel"
  },
  {
    "job_id": 1397514,
    "role_name": "Community Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "70000.0",
    "posted_date": "2023-12-26 09:01:09",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "python"
  },
  {
    "job_id": 1397514,
    "role_name": "Community Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "70000.0",
    "posted_date": "2023-12-26 09:01:09",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "planner"
  },
  {
    "job_id": 482909,
    "role_name": "Data & Analytics Analyst - Virtual, USA",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "69500.0",
    "posted_date": "2023-08-16 17:14:31",
    "company_name": "Diversified",
    "skills": "sql"
  },
  {
    "job_id": 482909,
    "role_name": "Data & Analytics Analyst - Virtual, USA",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "69500.0",
    "posted_date": "2023-08-16 17:14:31",
    "company_name": "Diversified",
    "skills": "python"
  },
  {
    "job_id": 482909,
    "role_name": "Data & Analytics Analyst - Virtual, USA",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "69500.0",
    "posted_date": "2023-08-16 17:14:31",
    "company_name": "Diversified",
    "skills": "power bi"
  },
  {
    "job_id": 297571,
    "role_name": "Clinical Data Analyst I (REMOTE-USA)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "69000.0",
    "posted_date": "2023-08-21 15:00:52",
    "company_name": "Ambry Genetics Corporation",
    "skills": "mysql"
  },
  {
    "job_id": 297571,
    "role_name": "Clinical Data Analyst I (REMOTE-USA)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "69000.0",
    "posted_date": "2023-08-21 15:00:52",
    "company_name": "Ambry Genetics Corporation",
    "skills": "aws"
  },
  {
    "job_id": 297571,
    "role_name": "Clinical Data Analyst I (REMOTE-USA)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "69000.0",
    "posted_date": "2023-08-21 15:00:52",
    "company_name": "Ambry Genetics Corporation",
    "skills": "excel"
  },
  {
    "job_id": 297571,
    "role_name": "Clinical Data Analyst I (REMOTE-USA)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "69000.0",
    "posted_date": "2023-08-21 15:00:52",
    "company_name": "Ambry Genetics Corporation",
    "skills": "tableau"
  },
  {
    "job_id": 243487,
    "role_name": "Survey Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "67500.0",
    "posted_date": "2023-06-27 19:02:16",
    "company_name": "CyberCoders",
    "skills": "r"
  },
  {
    "job_id": 243487,
    "role_name": "Survey Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "67500.0",
    "posted_date": "2023-06-27 19:02:16",
    "company_name": "CyberCoders",
    "skills": "excel"
  },
  {
    "job_id": 243487,
    "role_name": "Survey Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "67500.0",
    "posted_date": "2023-06-27 19:02:16",
    "company_name": "CyberCoders",
    "skills": "tableau"
  },
  {
    "job_id": 60732,
    "role_name": "Data Analyst (SQL) :Role 3354",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "67500.0",
    "posted_date": "2023-04-11 17:01:23",
    "company_name": "iTalent Digital",
    "skills": "sql"
  },
  {
    "job_id": 60732,
    "role_name": "Data Analyst (SQL) :Role 3354",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "67500.0",
    "posted_date": "2023-04-11 17:01:23",
    "company_name": "iTalent Digital",
    "skills": "python"
  },
  {
    "job_id": 60732,
    "role_name": "Data Analyst (SQL) :Role 3354",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "67500.0",
    "posted_date": "2023-04-11 17:01:23",
    "company_name": "iTalent Digital",
    "skills": "express"
  },
  {
    "job_id": 60732,
    "role_name": "Data Analyst (SQL) :Role 3354",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "67500.0",
    "posted_date": "2023-04-11 17:01:23",
    "company_name": "iTalent Digital",
    "skills": "excel"
  },
  {
    "job_id": 60732,
    "role_name": "Data Analyst (SQL) :Role 3354",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "67500.0",
    "posted_date": "2023-04-11 17:01:23",
    "company_name": "iTalent Digital",
    "skills": "tableau"
  },
  {
    "job_id": 605922,
    "role_name": "Data Analyst for Democratic Attorneys General and AG Candidates",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "67500.0",
    "posted_date": "2023-05-02 08:00:26",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 605922,
    "role_name": "Data Analyst for Democratic Attorneys General and AG Candidates",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "67500.0",
    "posted_date": "2023-05-02 08:00:26",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "python"
  },
  {
    "job_id": 605922,
    "role_name": "Data Analyst for Democratic Attorneys General and AG Candidates",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "67500.0",
    "posted_date": "2023-05-02 08:00:26",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "r"
  },
  {
    "job_id": 605922,
    "role_name": "Data Analyst for Democratic Attorneys General and AG Candidates",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "67500.0",
    "posted_date": "2023-05-02 08:00:26",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "looker"
  },
  {
    "job_id": 618426,
    "role_name": "Research/Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "67500.0",
    "posted_date": "2023-09-11 10:44:32",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "ms access"
  },
  {
    "job_id": 38696,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "67500.0",
    "posted_date": "2023-01-26 15:51:48",
    "company_name": "Insight Global",
    "skills": "colocation"
  },
  {
    "job_id": 1400357,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "67500.0",
    "posted_date": "2023-01-25 19:01:59",
    "company_name": "AllianceChicago",
    "skills": "sql"
  },
  {
    "job_id": 1400357,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "67500.0",
    "posted_date": "2023-01-25 19:01:59",
    "company_name": "AllianceChicago",
    "skills": "python"
  },
  {
    "job_id": 1400357,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "67500.0",
    "posted_date": "2023-01-25 19:01:59",
    "company_name": "AllianceChicago",
    "skills": "c#"
  },
  {
    "job_id": 1400357,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "67500.0",
    "posted_date": "2023-01-25 19:01:59",
    "company_name": "AllianceChicago",
    "skills": "sass"
  },
  {
    "job_id": 1400357,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "67500.0",
    "posted_date": "2023-01-25 19:01:59",
    "company_name": "AllianceChicago",
    "skills": "sql server"
  },
  {
    "job_id": 1400357,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "67500.0",
    "posted_date": "2023-01-25 19:01:59",
    "company_name": "AllianceChicago",
    "skills": "azure"
  },
  {
    "job_id": 1400357,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "67500.0",
    "posted_date": "2023-01-25 19:01:59",
    "company_name": "AllianceChicago",
    "skills": "power bi"
  },
  {
    "job_id": 1400357,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "67500.0",
    "posted_date": "2023-01-25 19:01:59",
    "company_name": "AllianceChicago",
    "skills": "ssis"
  },
  {
    "job_id": 1400357,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "67500.0",
    "posted_date": "2023-01-25 19:01:59",
    "company_name": "AllianceChicago",
    "skills": "ssrs"
  },
  {
    "job_id": 1400357,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "67500.0",
    "posted_date": "2023-01-25 19:01:59",
    "company_name": "AllianceChicago",
    "skills": "flow"
  },
  {
    "job_id": 1400357,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "67500.0",
    "posted_date": "2023-01-25 19:01:59",
    "company_name": "AllianceChicago",
    "skills": "terminal"
  },
  {
    "job_id": 1010619,
    "role_name": "Community Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "66500.0",
    "posted_date": "2023-11-26 08:01:03",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "python"
  },
  {
    "job_id": 1010619,
    "role_name": "Community Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "66500.0",
    "posted_date": "2023-11-26 08:01:03",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "r"
  },
  {
    "job_id": 1010619,
    "role_name": "Community Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "66500.0",
    "posted_date": "2023-11-26 08:01:03",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "spss"
  },
  {
    "job_id": 1010619,
    "role_name": "Community Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "66500.0",
    "posted_date": "2023-11-26 08:01:03",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "planner"
  },
  {
    "job_id": 871527,
    "role_name": "Analyst, Master Data Management",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65062.3984375",
    "posted_date": "2023-10-31 10:01:40",
    "company_name": "Ascension",
    "skills": "excel"
  },
  {
    "job_id": 871527,
    "role_name": "Analyst, Master Data Management",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65062.3984375",
    "posted_date": "2023-10-31 10:01:40",
    "company_name": "Ascension",
    "skills": "sheets"
  },
  {
    "job_id": 1403912,
    "role_name": "Data BI Analyst (Entry Level) - US/Canada",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-08-25 07:03:31",
    "company_name": "Patterned Learning AI",
    "skills": "sql"
  },
  {
    "job_id": 1403912,
    "role_name": "Data BI Analyst (Entry Level) - US/Canada",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-08-25 07:03:31",
    "company_name": "Patterned Learning AI",
    "skills": "nosql"
  },
  {
    "job_id": 1403912,
    "role_name": "Data BI Analyst (Entry Level) - US/Canada",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-08-25 07:03:31",
    "company_name": "Patterned Learning AI",
    "skills": "vba"
  },
  {
    "job_id": 1403912,
    "role_name": "Data BI Analyst (Entry Level) - US/Canada",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-08-25 07:03:31",
    "company_name": "Patterned Learning AI",
    "skills": "oracle"
  },
  {
    "job_id": 1403912,
    "role_name": "Data BI Analyst (Entry Level) - US/Canada",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-08-25 07:03:31",
    "company_name": "Patterned Learning AI",
    "skills": "hadoop"
  },
  {
    "job_id": 1403912,
    "role_name": "Data BI Analyst (Entry Level) - US/Canada",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-08-25 07:03:31",
    "company_name": "Patterned Learning AI",
    "skills": "excel"
  },
  {
    "job_id": 1403912,
    "role_name": "Data BI Analyst (Entry Level) - US/Canada",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-08-25 07:03:31",
    "company_name": "Patterned Learning AI",
    "skills": "tableau"
  },
  {
    "job_id": 946898,
    "role_name": "Data BI Analyst (Entry Level) - US",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-07-28 07:00:17",
    "company_name": "Patterned Learning AI",
    "skills": "sql"
  },
  {
    "job_id": 946898,
    "role_name": "Data BI Analyst (Entry Level) - US",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-07-28 07:00:17",
    "company_name": "Patterned Learning AI",
    "skills": "nosql"
  },
  {
    "job_id": 946898,
    "role_name": "Data BI Analyst (Entry Level) - US",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-07-28 07:00:17",
    "company_name": "Patterned Learning AI",
    "skills": "vba"
  },
  {
    "job_id": 946898,
    "role_name": "Data BI Analyst (Entry Level) - US",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-07-28 07:00:17",
    "company_name": "Patterned Learning AI",
    "skills": "oracle"
  },
  {
    "job_id": 946898,
    "role_name": "Data BI Analyst (Entry Level) - US",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-07-28 07:00:17",
    "company_name": "Patterned Learning AI",
    "skills": "hadoop"
  },
  {
    "job_id": 946898,
    "role_name": "Data BI Analyst (Entry Level) - US",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-07-28 07:00:17",
    "company_name": "Patterned Learning AI",
    "skills": "excel"
  },
  {
    "job_id": 946898,
    "role_name": "Data BI Analyst (Entry Level) - US",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-07-28 07:00:17",
    "company_name": "Patterned Learning AI",
    "skills": "tableau"
  },
  {
    "job_id": 384112,
    "role_name": "Data BI Analyst (Entry Level) - US/Canada",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-07-30 07:00:15",
    "company_name": "Patterned Learning AI",
    "skills": "sql"
  },
  {
    "job_id": 384112,
    "role_name": "Data BI Analyst (Entry Level) - US/Canada",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-07-30 07:00:15",
    "company_name": "Patterned Learning AI",
    "skills": "nosql"
  },
  {
    "job_id": 384112,
    "role_name": "Data BI Analyst (Entry Level) - US/Canada",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-07-30 07:00:15",
    "company_name": "Patterned Learning AI",
    "skills": "vba"
  },
  {
    "job_id": 384112,
    "role_name": "Data BI Analyst (Entry Level) - US/Canada",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-07-30 07:00:15",
    "company_name": "Patterned Learning AI",
    "skills": "oracle"
  },
  {
    "job_id": 384112,
    "role_name": "Data BI Analyst (Entry Level) - US/Canada",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-07-30 07:00:15",
    "company_name": "Patterned Learning AI",
    "skills": "hadoop"
  },
  {
    "job_id": 384112,
    "role_name": "Data BI Analyst (Entry Level) - US/Canada",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-07-30 07:00:15",
    "company_name": "Patterned Learning AI",
    "skills": "excel"
  },
  {
    "job_id": 384112,
    "role_name": "Data BI Analyst (Entry Level) - US/Canada",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-07-30 07:00:15",
    "company_name": "Patterned Learning AI",
    "skills": "tableau"
  },
  {
    "job_id": 1596146,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-05-02 20:56:56",
    "company_name": "Insight Global",
    "skills": "sql"
  },
  {
    "job_id": 1596146,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-05-02 20:56:56",
    "company_name": "Insight Global",
    "skills": "oracle"
  },
  {
    "job_id": 1596146,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-05-02 20:56:56",
    "company_name": "Insight Global",
    "skills": "excel"
  },
  {
    "job_id": 1596146,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-05-02 20:56:56",
    "company_name": "Insight Global",
    "skills": "tableau"
  },
  {
    "job_id": 1596146,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-05-02 20:56:56",
    "company_name": "Insight Global",
    "skills": "power bi"
  },
  {
    "job_id": 1596146,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-05-02 20:56:56",
    "company_name": "Insight Global",
    "skills": "alteryx"
  },
  {
    "job_id": 1441940,
    "role_name": "Junior Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-07-22 08:01:52",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 1441940,
    "role_name": "Junior Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-07-22 08:01:52",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "visual basic"
  },
  {
    "job_id": 1441940,
    "role_name": "Junior Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-07-22 08:01:52",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "vba"
  },
  {
    "job_id": 1441940,
    "role_name": "Junior Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-07-22 08:01:52",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "excel"
  },
  {
    "job_id": 1441940,
    "role_name": "Junior Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-07-22 08:01:52",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "tableau"
  },
  {
    "job_id": 1441940,
    "role_name": "Junior Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-07-22 08:01:52",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "power bi"
  },
  {
    "job_id": 1441940,
    "role_name": "Junior Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-07-22 08:01:52",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "word"
  },
  {
    "job_id": 1441940,
    "role_name": "Junior Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-07-22 08:01:52",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "powerpoint"
  },
  {
    "job_id": 1441940,
    "role_name": "Junior Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-07-22 08:01:52",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "ms access"
  },
  {
    "job_id": 466817,
    "role_name": "Jr. Marketing Data Analyst- Ecommerce",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-01-04 16:00:23",
    "company_name": "Aquent Studios",
    "skills": "sql"
  },
  {
    "job_id": 466817,
    "role_name": "Jr. Marketing Data Analyst- Ecommerce",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-01-04 16:00:23",
    "company_name": "Aquent Studios",
    "skills": "excel"
  },
  {
    "job_id": 466817,
    "role_name": "Jr. Marketing Data Analyst- Ecommerce",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-01-04 16:00:23",
    "company_name": "Aquent Studios",
    "skills": "tableau"
  },
  {
    "job_id": 179983,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-09-26 18:04:34",
    "company_name": "24 Seven Talent",
    "skills": "sql"
  },
  {
    "job_id": 179983,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-09-26 18:04:34",
    "company_name": "24 Seven Talent",
    "skills": "python"
  },
  {
    "job_id": 179983,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-09-26 18:04:34",
    "company_name": "24 Seven Talent",
    "skills": "r"
  },
  {
    "job_id": 179983,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-09-26 18:04:34",
    "company_name": "24 Seven Talent",
    "skills": "bigquery"
  },
  {
    "job_id": 179983,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-09-26 18:04:34",
    "company_name": "24 Seven Talent",
    "skills": "airflow"
  },
  {
    "job_id": 179983,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-09-26 18:04:34",
    "company_name": "24 Seven Talent",
    "skills": "excel"
  },
  {
    "job_id": 179983,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-09-26 18:04:34",
    "company_name": "24 Seven Talent",
    "skills": "git"
  },
  {
    "job_id": 394469,
    "role_name": "Data Analyst (Entry Level) - US/Canada",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-07-30 07:00:12",
    "company_name": "Patterned Learning AI",
    "skills": "sql"
  },
  {
    "job_id": 394469,
    "role_name": "Data Analyst (Entry Level) - US/Canada",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-07-30 07:00:12",
    "company_name": "Patterned Learning AI",
    "skills": "excel"
  },
  {
    "job_id": 394469,
    "role_name": "Data Analyst (Entry Level) - US/Canada",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-07-30 07:00:12",
    "company_name": "Patterned Learning AI",
    "skills": "sheets"
  },
  {
    "job_id": 549336,
    "role_name": "HR Reporting & Analytics Manager",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-09-21 19:01:35",
    "company_name": "Get It Recruit - Administrative",
    "skills": "flow"
  },
  {
    "job_id": 1463732,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-01-17 23:02:07",
    "company_name": "Insight Global",
    "skills": "excel"
  },
  {
    "job_id": 450752,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-12-16 01:00:26",
    "company_name": "Mothership Strategies, LLC",
    "skills": "sql"
  },
  {
    "job_id": 450752,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-12-16 01:00:26",
    "company_name": "Mothership Strategies, LLC",
    "skills": "python"
  },
  {
    "job_id": 450752,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-12-16 01:00:26",
    "company_name": "Mothership Strategies, LLC",
    "skills": "r"
  },
  {
    "job_id": 450752,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-12-16 01:00:26",
    "company_name": "Mothership Strategies, LLC",
    "skills": "spark"
  },
  {
    "job_id": 1705282,
    "role_name": "Electronic Data Interchange Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-01-18 23:02:57",
    "company_name": "Insight Global",
    "skills": "excel"
  },
  {
    "job_id": 262937,
    "role_name": "SQL Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-10-30 07:00:33",
    "company_name": "Citron IT, Inc.",
    "skills": "sql"
  },
  {
    "job_id": 262937,
    "role_name": "SQL Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-10-30 07:00:33",
    "company_name": "Citron IT, Inc.",
    "skills": "python"
  },
  {
    "job_id": 262937,
    "role_name": "SQL Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-10-30 07:00:33",
    "company_name": "Citron IT, Inc.",
    "skills": "r"
  },
  {
    "job_id": 262937,
    "role_name": "SQL Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-10-30 07:00:33",
    "company_name": "Citron IT, Inc.",
    "skills": "azure"
  },
  {
    "job_id": 262937,
    "role_name": "SQL Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-10-30 07:00:33",
    "company_name": "Citron IT, Inc.",
    "skills": "tableau"
  },
  {
    "job_id": 262937,
    "role_name": "SQL Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-10-30 07:00:33",
    "company_name": "Citron IT, Inc.",
    "skills": "power bi"
  },
  {
    "job_id": 1785615,
    "role_name": "Data Analyst (Entry Level) - US/Canada",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-07-31 07:02:38",
    "company_name": "Patterned Learning AI",
    "skills": "sql"
  },
  {
    "job_id": 1785615,
    "role_name": "Data Analyst (Entry Level) - US/Canada",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-07-31 07:02:38",
    "company_name": "Patterned Learning AI",
    "skills": "excel"
  },
  {
    "job_id": 1785615,
    "role_name": "Data Analyst (Entry Level) - US/Canada",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-07-31 07:02:38",
    "company_name": "Patterned Learning AI",
    "skills": "sheets"
  },
  {
    "job_id": 1334734,
    "role_name": "Data Analyst (Entry Level)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-07-08 06:59:57",
    "company_name": "Patterned Learning AI",
    "skills": "sql"
  },
  {
    "job_id": 1334734,
    "role_name": "Data Analyst (Entry Level)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-07-08 06:59:57",
    "company_name": "Patterned Learning AI",
    "skills": "excel"
  },
  {
    "job_id": 1334734,
    "role_name": "Data Analyst (Entry Level)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-07-08 06:59:57",
    "company_name": "Patterned Learning AI",
    "skills": "sheets"
  },
  {
    "job_id": 604011,
    "role_name": "Data BI Analyst (Entry Level)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-07-11 07:00:10",
    "company_name": "Patterned Learning AI",
    "skills": "sql"
  },
  {
    "job_id": 604011,
    "role_name": "Data BI Analyst (Entry Level)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-07-11 07:00:10",
    "company_name": "Patterned Learning AI",
    "skills": "nosql"
  },
  {
    "job_id": 604011,
    "role_name": "Data BI Analyst (Entry Level)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-07-11 07:00:10",
    "company_name": "Patterned Learning AI",
    "skills": "vba"
  },
  {
    "job_id": 604011,
    "role_name": "Data BI Analyst (Entry Level)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-07-11 07:00:10",
    "company_name": "Patterned Learning AI",
    "skills": "oracle"
  },
  {
    "job_id": 604011,
    "role_name": "Data BI Analyst (Entry Level)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-07-11 07:00:10",
    "company_name": "Patterned Learning AI",
    "skills": "hadoop"
  },
  {
    "job_id": 604011,
    "role_name": "Data BI Analyst (Entry Level)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-07-11 07:00:10",
    "company_name": "Patterned Learning AI",
    "skills": "excel"
  },
  {
    "job_id": 604011,
    "role_name": "Data BI Analyst (Entry Level)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-07-11 07:00:10",
    "company_name": "Patterned Learning AI",
    "skills": "tableau"
  },
  {
    "job_id": 1812494,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-07-15 01:59:54",
    "company_name": "Bright Power",
    "skills": "sql"
  },
  {
    "job_id": 1812494,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-07-15 01:59:54",
    "company_name": "Bright Power",
    "skills": "python"
  },
  {
    "job_id": 1812494,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-07-15 01:59:54",
    "company_name": "Bright Power",
    "skills": "mysql"
  },
  {
    "job_id": 1812494,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-07-15 01:59:54",
    "company_name": "Bright Power",
    "skills": "excel"
  },
  {
    "job_id": 1812494,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-07-15 01:59:54",
    "company_name": "Bright Power",
    "skills": "tableau"
  },
  {
    "job_id": 1812494,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-07-15 01:59:54",
    "company_name": "Bright Power",
    "skills": "flow"
  },
  {
    "job_id": 1812494,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "65000.0",
    "posted_date": "2023-07-15 01:59:54",
    "company_name": "Bright Power",
    "skills": "jira"
  },
  {
    "job_id": 1566988,
    "role_name": "Data Analyst - Bargersville, IN",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "63000.0",
    "posted_date": "2023-05-17 08:01:46",
    "company_name": "VetJobs & Military Spouse Jobs",
    "skills": "sql"
  },
  {
    "job_id": 1566988,
    "role_name": "Data Analyst - Bargersville, IN",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "63000.0",
    "posted_date": "2023-05-17 08:01:46",
    "company_name": "VetJobs & Military Spouse Jobs",
    "skills": "excel"
  },
  {
    "job_id": 553921,
    "role_name": "Supply Chain Data Integrity Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "62500.0",
    "posted_date": "2023-12-03 08:01:03",
    "company_name": "Get It Recruit - Transportation",
    "skills": "excel"
  },
  {
    "job_id": 215071,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "62500.0",
    "posted_date": "2023-01-08 00:01:54",
    "company_name": "OZ",
    "skills": "sql"
  },
  {
    "job_id": 215071,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "62500.0",
    "posted_date": "2023-01-08 00:01:54",
    "company_name": "OZ",
    "skills": "python"
  },
  {
    "job_id": 215071,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "62500.0",
    "posted_date": "2023-01-08 00:01:54",
    "company_name": "OZ",
    "skills": "bash"
  },
  {
    "job_id": 215071,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "62500.0",
    "posted_date": "2023-01-08 00:01:54",
    "company_name": "OZ",
    "skills": "aws"
  },
  {
    "job_id": 215071,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "62500.0",
    "posted_date": "2023-01-08 00:01:54",
    "company_name": "OZ",
    "skills": "redshift"
  },
  {
    "job_id": 215071,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "62500.0",
    "posted_date": "2023-01-08 00:01:54",
    "company_name": "OZ",
    "skills": "spark"
  },
  {
    "job_id": 43776,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "62500.0",
    "posted_date": "2023-05-24 16:01:05",
    "company_name": "Kaye/Bassman International",
    "skills": "sql"
  },
  {
    "job_id": 43776,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "62500.0",
    "posted_date": "2023-05-24 16:01:05",
    "company_name": "Kaye/Bassman International",
    "skills": "excel"
  },
  {
    "job_id": 43776,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "62500.0",
    "posted_date": "2023-05-24 16:01:05",
    "company_name": "Kaye/Bassman International",
    "skills": "sheets"
  },
  {
    "job_id": 43776,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "62500.0",
    "posted_date": "2023-05-24 16:01:05",
    "company_name": "Kaye/Bassman International",
    "skills": "github"
  },
  {
    "job_id": 43776,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "62500.0",
    "posted_date": "2023-05-24 16:01:05",
    "company_name": "Kaye/Bassman International",
    "skills": "smartsheet"
  },
  {
    "job_id": 329855,
    "role_name": "Internal Audit Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "62500.0",
    "posted_date": "2023-01-06 21:02:36",
    "company_name": "Aegon",
    "skills": "sql"
  },
  {
    "job_id": 329855,
    "role_name": "Internal Audit Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "62500.0",
    "posted_date": "2023-01-06 21:02:36",
    "company_name": "Aegon",
    "skills": "python"
  },
  {
    "job_id": 329855,
    "role_name": "Internal Audit Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "62500.0",
    "posted_date": "2023-01-06 21:02:36",
    "company_name": "Aegon",
    "skills": "excel"
  },
  {
    "job_id": 329855,
    "role_name": "Internal Audit Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "62500.0",
    "posted_date": "2023-01-06 21:02:36",
    "company_name": "Aegon",
    "skills": "tableau"
  },
  {
    "job_id": 329855,
    "role_name": "Internal Audit Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "62500.0",
    "posted_date": "2023-01-06 21:02:36",
    "company_name": "Aegon",
    "skills": "power bi"
  },
  {
    "job_id": 1650439,
    "role_name": "Technology and Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "62500.0",
    "posted_date": "2023-07-17 14:00:50",
    "company_name": "McAllister & Quinn, LLC",
    "skills": "excel"
  },
  {
    "job_id": 1513216,
    "role_name": "HR Report Writer and Data Analyst- REMOTE",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "62500.0",
    "posted_date": "2023-05-20 00:29:59",
    "company_name": "Ryder System",
    "skills": "excel"
  },
  {
    "job_id": 1513216,
    "role_name": "HR Report Writer and Data Analyst- REMOTE",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "62500.0",
    "posted_date": "2023-05-20 00:29:59",
    "company_name": "Ryder System",
    "skills": "tableau"
  },
  {
    "job_id": 1513216,
    "role_name": "HR Report Writer and Data Analyst- REMOTE",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "62500.0",
    "posted_date": "2023-05-20 00:29:59",
    "company_name": "Ryder System",
    "skills": "word"
  },
  {
    "job_id": 1513216,
    "role_name": "HR Report Writer and Data Analyst- REMOTE",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "62500.0",
    "posted_date": "2023-05-20 00:29:59",
    "company_name": "Ryder System",
    "skills": "sharepoint"
  },
  {
    "job_id": 376277,
    "role_name": "Operations Reporting and Data Analyst - Boston, MA",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "62500.0",
    "posted_date": "2023-02-14 12:00:21",
    "company_name": "Crescentia GTS",
    "skills": "sql"
  },
  {
    "job_id": 376277,
    "role_name": "Operations Reporting and Data Analyst - Boston, MA",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "62500.0",
    "posted_date": "2023-02-14 12:00:21",
    "company_name": "Crescentia GTS",
    "skills": "sas"
  },
  {
    "job_id": 376277,
    "role_name": "Operations Reporting and Data Analyst - Boston, MA",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "62500.0",
    "posted_date": "2023-02-14 12:00:21",
    "company_name": "Crescentia GTS",
    "skills": "windows"
  },
  {
    "job_id": 376277,
    "role_name": "Operations Reporting and Data Analyst - Boston, MA",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "62500.0",
    "posted_date": "2023-02-14 12:00:21",
    "company_name": "Crescentia GTS",
    "skills": "excel"
  },
  {
    "job_id": 376277,
    "role_name": "Operations Reporting and Data Analyst - Boston, MA",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "62500.0",
    "posted_date": "2023-02-14 12:00:21",
    "company_name": "Crescentia GTS",
    "skills": "sas"
  },
  {
    "job_id": 1301761,
    "role_name": "Business Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "62500.0",
    "posted_date": "2023-06-20 17:01:17",
    "company_name": "Kaye/Bassman International",
    "skills": "sql"
  },
  {
    "job_id": 1301761,
    "role_name": "Business Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "62500.0",
    "posted_date": "2023-06-20 17:01:17",
    "company_name": "Kaye/Bassman International",
    "skills": "excel"
  },
  {
    "job_id": 1301761,
    "role_name": "Business Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "62500.0",
    "posted_date": "2023-06-20 17:01:17",
    "company_name": "Kaye/Bassman International",
    "skills": "sheets"
  },
  {
    "job_id": 1301761,
    "role_name": "Business Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "62500.0",
    "posted_date": "2023-06-20 17:01:17",
    "company_name": "Kaye/Bassman International",
    "skills": "github"
  },
  {
    "job_id": 1301761,
    "role_name": "Business Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "62500.0",
    "posted_date": "2023-06-20 17:01:17",
    "company_name": "Kaye/Bassman International",
    "skills": "smartsheet"
  },
  {
    "job_id": 272662,
    "role_name": "Business Intelligence Engineer",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "62000.0",
    "posted_date": "2023-05-31 17:53:38",
    "company_name": "Neurons Lab",
    "skills": "sql"
  },
  {
    "job_id": 272662,
    "role_name": "Business Intelligence Engineer",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "62000.0",
    "posted_date": "2023-05-31 17:53:38",
    "company_name": "Neurons Lab",
    "skills": "aws"
  },
  {
    "job_id": 272662,
    "role_name": "Business Intelligence Engineer",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "62000.0",
    "posted_date": "2023-05-31 17:53:38",
    "company_name": "Neurons Lab",
    "skills": "redshift"
  },
  {
    "job_id": 272662,
    "role_name": "Business Intelligence Engineer",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "62000.0",
    "posted_date": "2023-05-31 17:53:38",
    "company_name": "Neurons Lab",
    "skills": "tableau"
  },
  {
    "job_id": 272662,
    "role_name": "Business Intelligence Engineer",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "62000.0",
    "posted_date": "2023-05-31 17:53:38",
    "company_name": "Neurons Lab",
    "skills": "power bi"
  },
  {
    "job_id": 634102,
    "role_name": "Data Processing and Reporting Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "62000.0",
    "posted_date": "2023-09-08 09:39:55",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "excel"
  },
  {
    "job_id": 286007,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "60000.0",
    "posted_date": "2023-08-20 10:00:02",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sheets"
  },
  {
    "job_id": 1424729,
    "role_name": "Atmospheric Scientist/Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "60000.0",
    "posted_date": "2023-03-23 11:54:49",
    "company_name": "BLUE STORM ASSOCIATES INC",
    "skills": "python"
  },
  {
    "job_id": 1424729,
    "role_name": "Atmospheric Scientist/Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "60000.0",
    "posted_date": "2023-03-23 11:54:49",
    "company_name": "BLUE STORM ASSOCIATES INC",
    "skills": "matlab"
  },
  {
    "job_id": 179907,
    "role_name": "Data Analyst - Payroll Operations",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "60000.0",
    "posted_date": "2023-10-10 07:00:12",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "excel"
  },
  {
    "job_id": 1138427,
    "role_name": "Data Science Analyst I",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "60000.0",
    "posted_date": "2023-07-24 20:04:05",
    "company_name": "Aflac, Incorporated",
    "skills": "sql"
  },
  {
    "job_id": 1138427,
    "role_name": "Data Science Analyst I",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "60000.0",
    "posted_date": "2023-07-24 20:04:05",
    "company_name": "Aflac, Incorporated",
    "skills": "python"
  },
  {
    "job_id": 1138427,
    "role_name": "Data Science Analyst I",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "60000.0",
    "posted_date": "2023-07-24 20:04:05",
    "company_name": "Aflac, Incorporated",
    "skills": "r"
  },
  {
    "job_id": 1138427,
    "role_name": "Data Science Analyst I",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "60000.0",
    "posted_date": "2023-07-24 20:04:05",
    "company_name": "Aflac, Incorporated",
    "skills": "excel"
  },
  {
    "job_id": 1138427,
    "role_name": "Data Science Analyst I",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "60000.0",
    "posted_date": "2023-07-24 20:04:05",
    "company_name": "Aflac, Incorporated",
    "skills": "word"
  },
  {
    "job_id": 1138427,
    "role_name": "Data Science Analyst I",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "60000.0",
    "posted_date": "2023-07-24 20:04:05",
    "company_name": "Aflac, Incorporated",
    "skills": "powerpoint"
  },
  {
    "job_id": 697068,
    "role_name": "Remote Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "60000.0",
    "posted_date": "2023-05-12 19:19:12",
    "company_name": "Kaye/Bassman International, Corp.",
    "skills": "sql"
  },
  {
    "job_id": 697068,
    "role_name": "Remote Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "60000.0",
    "posted_date": "2023-05-12 19:19:12",
    "company_name": "Kaye/Bassman International, Corp.",
    "skills": "excel"
  },
  {
    "job_id": 697068,
    "role_name": "Remote Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "60000.0",
    "posted_date": "2023-05-12 19:19:12",
    "company_name": "Kaye/Bassman International, Corp.",
    "skills": "sheets"
  },
  {
    "job_id": 697068,
    "role_name": "Remote Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "60000.0",
    "posted_date": "2023-05-12 19:19:12",
    "company_name": "Kaye/Bassman International, Corp.",
    "skills": "smartsheet"
  },
  {
    "job_id": 758435,
    "role_name": "HR Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "60000.0",
    "posted_date": "2023-02-25 09:00:07",
    "company_name": "SHI International Corp.",
    "skills": "visual basic"
  },
  {
    "job_id": 758435,
    "role_name": "HR Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "60000.0",
    "posted_date": "2023-02-25 09:00:07",
    "company_name": "SHI International Corp.",
    "skills": "vba"
  },
  {
    "job_id": 758435,
    "role_name": "HR Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "60000.0",
    "posted_date": "2023-02-25 09:00:07",
    "company_name": "SHI International Corp.",
    "skills": "excel"
  },
  {
    "job_id": 758435,
    "role_name": "HR Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "60000.0",
    "posted_date": "2023-02-25 09:00:07",
    "company_name": "SHI International Corp.",
    "skills": "power bi"
  },
  {
    "job_id": 758435,
    "role_name": "HR Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "60000.0",
    "posted_date": "2023-02-25 09:00:07",
    "company_name": "SHI International Corp.",
    "skills": "sharepoint"
  },
  {
    "job_id": 616124,
    "role_name": "Junior Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "60000.0",
    "posted_date": "2023-09-16 19:03:22",
    "company_name": "Get It Recruit - Finance",
    "skills": "sql"
  },
  {
    "job_id": 616124,
    "role_name": "Junior Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "60000.0",
    "posted_date": "2023-09-16 19:03:22",
    "company_name": "Get It Recruit - Finance",
    "skills": "excel"
  },
  {
    "job_id": 616124,
    "role_name": "Junior Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "60000.0",
    "posted_date": "2023-09-16 19:03:22",
    "company_name": "Get It Recruit - Finance",
    "skills": "tableau"
  },
  {
    "job_id": 616124,
    "role_name": "Junior Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "60000.0",
    "posted_date": "2023-09-16 19:03:22",
    "company_name": "Get It Recruit - Finance",
    "skills": "power bi"
  },
  {
    "job_id": 1431520,
    "role_name": "Entry Level Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "60000.0",
    "posted_date": "2023-01-18 14:46:40",
    "company_name": "Jumpvine",
    "skills": "go"
  },
  {
    "job_id": 163009,
    "role_name": "Social Media Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "60000.0",
    "posted_date": "2023-08-20 14:00:02",
    "company_name": "Get It Recruit - Marketing",
    "skills": "sheets"
  },
  {
    "job_id": 212308,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "60000.0",
    "posted_date": "2023-10-10 18:01:22",
    "company_name": "El Buen Samaritano",
    "skills": "sql"
  },
  {
    "job_id": 212308,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "60000.0",
    "posted_date": "2023-10-10 18:01:22",
    "company_name": "El Buen Samaritano",
    "skills": "t-sql"
  },
  {
    "job_id": 212308,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "60000.0",
    "posted_date": "2023-10-10 18:01:22",
    "company_name": "El Buen Samaritano",
    "skills": "mysql"
  },
  {
    "job_id": 212308,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "60000.0",
    "posted_date": "2023-10-10 18:01:22",
    "company_name": "El Buen Samaritano",
    "skills": "excel"
  },
  {
    "job_id": 212308,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "60000.0",
    "posted_date": "2023-10-10 18:01:22",
    "company_name": "El Buen Samaritano",
    "skills": "tableau"
  },
  {
    "job_id": 212308,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "60000.0",
    "posted_date": "2023-10-10 18:01:22",
    "company_name": "El Buen Samaritano",
    "skills": "power bi"
  },
  {
    "job_id": 212308,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "60000.0",
    "posted_date": "2023-10-10 18:01:22",
    "company_name": "El Buen Samaritano",
    "skills": "spss"
  },
  {
    "job_id": 719006,
    "role_name": "Data Analyst - Call Center",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "59500.0",
    "posted_date": "2023-12-22 09:01:35",
    "company_name": "Suncoast Credit Union",
    "skills": "sql"
  },
  {
    "job_id": 719006,
    "role_name": "Data Analyst - Call Center",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "59500.0",
    "posted_date": "2023-12-22 09:01:35",
    "company_name": "Suncoast Credit Union",
    "skills": "python"
  },
  {
    "job_id": 719006,
    "role_name": "Data Analyst - Call Center",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "59500.0",
    "posted_date": "2023-12-22 09:01:35",
    "company_name": "Suncoast Credit Union",
    "skills": "excel"
  },
  {
    "job_id": 1117967,
    "role_name": "HR Data Analyst- REMOTE",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "59000.0",
    "posted_date": "2023-01-18 11:58:39",
    "company_name": "Ryder System",
    "skills": "excel"
  },
  {
    "job_id": 1117967,
    "role_name": "HR Data Analyst- REMOTE",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "59000.0",
    "posted_date": "2023-01-18 11:58:39",
    "company_name": "Ryder System",
    "skills": "tableau"
  },
  {
    "job_id": 1117967,
    "role_name": "HR Data Analyst- REMOTE",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "59000.0",
    "posted_date": "2023-01-18 11:58:39",
    "company_name": "Ryder System",
    "skills": "word"
  },
  {
    "job_id": 1117967,
    "role_name": "HR Data Analyst- REMOTE",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "59000.0",
    "posted_date": "2023-01-18 11:58:39",
    "company_name": "Ryder System",
    "skills": "sharepoint"
  },
  {
    "job_id": 489565,
    "role_name": "HR Data Analyst- REMOTE",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "59000.0",
    "posted_date": "2023-01-04 08:31:12",
    "company_name": "Ryder System",
    "skills": "excel"
  },
  {
    "job_id": 489565,
    "role_name": "HR Data Analyst- REMOTE",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "59000.0",
    "posted_date": "2023-01-04 08:31:12",
    "company_name": "Ryder System",
    "skills": "tableau"
  },
  {
    "job_id": 489565,
    "role_name": "HR Data Analyst- REMOTE",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "59000.0",
    "posted_date": "2023-01-04 08:31:12",
    "company_name": "Ryder System",
    "skills": "word"
  },
  {
    "job_id": 489565,
    "role_name": "HR Data Analyst- REMOTE",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "59000.0",
    "posted_date": "2023-01-04 08:31:12",
    "company_name": "Ryder System",
    "skills": "sharepoint"
  },
  {
    "job_id": 1091264,
    "role_name": "Logistics Data Analyst (Remote Friendly)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "58000.0",
    "posted_date": "2023-06-19 14:00:09",
    "company_name": "Webstaurant Store",
    "skills": "sql"
  },
  {
    "job_id": 1091264,
    "role_name": "Logistics Data Analyst (Remote Friendly)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "58000.0",
    "posted_date": "2023-06-19 14:00:09",
    "company_name": "Webstaurant Store",
    "skills": "excel"
  },
  {
    "job_id": 441975,
    "role_name": "Data Analyst I",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "57500.0",
    "posted_date": "2023-11-20 19:00:58",
    "company_name": "FiberFirst",
    "skills": "sql"
  },
  {
    "job_id": 441975,
    "role_name": "Data Analyst I",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "57500.0",
    "posted_date": "2023-11-20 19:00:58",
    "company_name": "FiberFirst",
    "skills": "excel"
  },
  {
    "job_id": 441975,
    "role_name": "Data Analyst I",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "57500.0",
    "posted_date": "2023-11-20 19:00:58",
    "company_name": "FiberFirst",
    "skills": "word"
  },
  {
    "job_id": 441975,
    "role_name": "Data Analyst I",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "57500.0",
    "posted_date": "2023-11-20 19:00:58",
    "company_name": "FiberFirst",
    "skills": "powerpoint"
  },
  {
    "job_id": 441975,
    "role_name": "Data Analyst I",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "57500.0",
    "posted_date": "2023-11-20 19:00:58",
    "company_name": "FiberFirst",
    "skills": "outlook"
  },
  {
    "job_id": 441975,
    "role_name": "Data Analyst I",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "57500.0",
    "posted_date": "2023-11-20 19:00:58",
    "company_name": "FiberFirst",
    "skills": "visio"
  },
  {
    "job_id": 346462,
    "role_name": "Remote Data Analyst II",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "57500.0",
    "posted_date": "2023-10-26 13:00:07",
    "company_name": "The Difference Card",
    "skills": "sql"
  },
  {
    "job_id": 346462,
    "role_name": "Remote Data Analyst II",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "57500.0",
    "posted_date": "2023-10-26 13:00:07",
    "company_name": "The Difference Card",
    "skills": "sql server"
  },
  {
    "job_id": 346462,
    "role_name": "Remote Data Analyst II",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "57500.0",
    "posted_date": "2023-10-26 13:00:07",
    "company_name": "The Difference Card",
    "skills": "excel"
  },
  {
    "job_id": 346462,
    "role_name": "Remote Data Analyst II",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "57500.0",
    "posted_date": "2023-10-26 13:00:07",
    "company_name": "The Difference Card",
    "skills": "power bi"
  },
  {
    "job_id": 346462,
    "role_name": "Remote Data Analyst II",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "57500.0",
    "posted_date": "2023-10-26 13:00:07",
    "company_name": "The Difference Card",
    "skills": "word"
  },
  {
    "job_id": 346462,
    "role_name": "Remote Data Analyst II",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "57500.0",
    "posted_date": "2023-10-26 13:00:07",
    "company_name": "The Difference Card",
    "skills": "powerpoint"
  },
  {
    "job_id": 346462,
    "role_name": "Remote Data Analyst II",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "57500.0",
    "posted_date": "2023-10-26 13:00:07",
    "company_name": "The Difference Card",
    "skills": "visio"
  },
  {
    "job_id": 1635949,
    "role_name": "Remote Data Analyst II",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "57500.0",
    "posted_date": "2023-10-23 13:00:01",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 1635949,
    "role_name": "Remote Data Analyst II",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "57500.0",
    "posted_date": "2023-10-23 13:00:01",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql server"
  },
  {
    "job_id": 1635949,
    "role_name": "Remote Data Analyst II",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "57500.0",
    "posted_date": "2023-10-23 13:00:01",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "power bi"
  },
  {
    "job_id": 1635949,
    "role_name": "Remote Data Analyst II",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "57500.0",
    "posted_date": "2023-10-23 13:00:01",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "word"
  },
  {
    "job_id": 1635949,
    "role_name": "Remote Data Analyst II",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "57500.0",
    "posted_date": "2023-10-23 13:00:01",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "powerpoint"
  },
  {
    "job_id": 1635949,
    "role_name": "Remote Data Analyst II",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "57500.0",
    "posted_date": "2023-10-23 13:00:01",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "visio"
  },
  {
    "job_id": 785489,
    "role_name": "Data Management Analyst- Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "57500.0",
    "posted_date": "2023-09-28 13:15:57",
    "company_name": "Stafford Consulting Company, Inc.",
    "skills": "powerpoint"
  },
  {
    "job_id": 785489,
    "role_name": "Data Management Analyst- Remote",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "57500.0",
    "posted_date": "2023-09-28 13:15:57",
    "company_name": "Stafford Consulting Company, Inc.",
    "skills": "microsoft teams"
  },
  {
    "job_id": 739541,
    "role_name": "Healthcare Data SAS Analyst I",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "57300.0",
    "posted_date": "2023-07-14 19:53:59",
    "company_name": "Ascendo Resources",
    "skills": "sas"
  },
  {
    "job_id": 739541,
    "role_name": "Healthcare Data SAS Analyst I",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "57300.0",
    "posted_date": "2023-07-14 19:53:59",
    "company_name": "Ascendo Resources",
    "skills": "excel"
  },
  {
    "job_id": 739541,
    "role_name": "Healthcare Data SAS Analyst I",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "57300.0",
    "posted_date": "2023-07-14 19:53:59",
    "company_name": "Ascendo Resources",
    "skills": "sas"
  },
  {
    "job_id": 739541,
    "role_name": "Healthcare Data SAS Analyst I",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "57300.0",
    "posted_date": "2023-07-14 19:53:59",
    "company_name": "Ascendo Resources",
    "skills": "word"
  },
  {
    "job_id": 1598725,
    "role_name": "Lead Data Analyst/Data Architect",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "55500.0",
    "posted_date": "2023-11-20 08:01:24",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "aws"
  },
  {
    "job_id": 1598725,
    "role_name": "Lead Data Analyst/Data Architect",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "55500.0",
    "posted_date": "2023-11-20 08:01:24",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "snowflake"
  },
  {
    "job_id": 562116,
    "role_name": "Environmental Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "55000.0",
    "posted_date": "2023-01-13 21:03:57",
    "company_name": "JARBO Employment Group",
    "skills": "word"
  },
  {
    "job_id": 562116,
    "role_name": "Environmental Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "55000.0",
    "posted_date": "2023-01-13 21:03:57",
    "company_name": "JARBO Employment Group",
    "skills": "flow"
  },
  {
    "job_id": 837423,
    "role_name": "CCBHC Data Analyst (Grant Funded Position)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "55000.0",
    "posted_date": "2023-01-17 00:22:01",
    "company_name": "State of Georgia",
    "skills": "sql"
  },
  {
    "job_id": 837423,
    "role_name": "CCBHC Data Analyst (Grant Funded Position)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "55000.0",
    "posted_date": "2023-01-17 00:22:01",
    "company_name": "State of Georgia",
    "skills": "html"
  },
  {
    "job_id": 837423,
    "role_name": "CCBHC Data Analyst (Grant Funded Position)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "55000.0",
    "posted_date": "2023-01-17 00:22:01",
    "company_name": "State of Georgia",
    "skills": "crystal"
  },
  {
    "job_id": 837423,
    "role_name": "CCBHC Data Analyst (Grant Funded Position)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "55000.0",
    "posted_date": "2023-01-17 00:22:01",
    "company_name": "State of Georgia",
    "skills": "excel"
  },
  {
    "job_id": 486466,
    "role_name": "Data Analyst - US Healthcare (REMOTE)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "54540.0",
    "posted_date": "2023-05-08 08:02:56",
    "company_name": "WALGREENS",
    "skills": "sql"
  },
  {
    "job_id": 486466,
    "role_name": "Data Analyst - US Healthcare (REMOTE)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "54540.0",
    "posted_date": "2023-05-08 08:02:56",
    "company_name": "WALGREENS",
    "skills": "sas"
  },
  {
    "job_id": 486466,
    "role_name": "Data Analyst - US Healthcare (REMOTE)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "54540.0",
    "posted_date": "2023-05-08 08:02:56",
    "company_name": "WALGREENS",
    "skills": "c++"
  },
  {
    "job_id": 486466,
    "role_name": "Data Analyst - US Healthcare (REMOTE)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "54540.0",
    "posted_date": "2023-05-08 08:02:56",
    "company_name": "WALGREENS",
    "skills": "excel"
  },
  {
    "job_id": 486466,
    "role_name": "Data Analyst - US Healthcare (REMOTE)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "54540.0",
    "posted_date": "2023-05-08 08:02:56",
    "company_name": "WALGREENS",
    "skills": "tableau"
  },
  {
    "job_id": 486466,
    "role_name": "Data Analyst - US Healthcare (REMOTE)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "54540.0",
    "posted_date": "2023-05-08 08:02:56",
    "company_name": "WALGREENS",
    "skills": "sas"
  },
  {
    "job_id": 486466,
    "role_name": "Data Analyst - US Healthcare (REMOTE)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "54540.0",
    "posted_date": "2023-05-08 08:02:56",
    "company_name": "WALGREENS",
    "skills": "word"
  },
  {
    "job_id": 486466,
    "role_name": "Data Analyst - US Healthcare (REMOTE)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "54540.0",
    "posted_date": "2023-05-08 08:02:56",
    "company_name": "WALGREENS",
    "skills": "sharepoint"
  },
  {
    "job_id": 486466,
    "role_name": "Data Analyst - US Healthcare (REMOTE)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "54540.0",
    "posted_date": "2023-05-08 08:02:56",
    "company_name": "WALGREENS",
    "skills": "powerpoint"
  },
  {
    "job_id": 486466,
    "role_name": "Data Analyst - US Healthcare (REMOTE)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "54540.0",
    "posted_date": "2023-05-08 08:02:56",
    "company_name": "WALGREENS",
    "skills": "cognos"
  },
  {
    "job_id": 198826,
    "role_name": "Statistical Data Analyst (Buyer Engagement Strategist)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "53000.0",
    "posted_date": "2023-08-21 21:04:32",
    "company_name": "University of South Florida",
    "skills": "excel"
  },
  {
    "job_id": 198826,
    "role_name": "Statistical Data Analyst (Buyer Engagement Strategist)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "53000.0",
    "posted_date": "2023-08-21 21:04:32",
    "company_name": "University of South Florida",
    "skills": "word"
  },
  {
    "job_id": 198826,
    "role_name": "Statistical Data Analyst (Buyer Engagement Strategist)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "53000.0",
    "posted_date": "2023-08-21 21:04:32",
    "company_name": "University of South Florida",
    "skills": "powerpoint"
  },
  {
    "job_id": 198826,
    "role_name": "Statistical Data Analyst (Buyer Engagement Strategist)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "53000.0",
    "posted_date": "2023-08-21 21:04:32",
    "company_name": "University of South Florida",
    "skills": "outlook"
  },
  {
    "job_id": 667237,
    "role_name": "E-Commerce Digital Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "52500.0",
    "posted_date": "2023-04-11 15:17:43",
    "company_name": "Fitsoftware OU",
    "skills": "sql"
  },
  {
    "job_id": 667237,
    "role_name": "E-Commerce Digital Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "52500.0",
    "posted_date": "2023-04-11 15:17:43",
    "company_name": "Fitsoftware OU",
    "skills": "javascript"
  },
  {
    "job_id": 667237,
    "role_name": "E-Commerce Digital Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "52500.0",
    "posted_date": "2023-04-11 15:17:43",
    "company_name": "Fitsoftware OU",
    "skills": "html"
  },
  {
    "job_id": 667237,
    "role_name": "E-Commerce Digital Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "52500.0",
    "posted_date": "2023-04-11 15:17:43",
    "company_name": "Fitsoftware OU",
    "skills": "css"
  },
  {
    "job_id": 667237,
    "role_name": "E-Commerce Digital Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "52500.0",
    "posted_date": "2023-04-11 15:17:43",
    "company_name": "Fitsoftware OU",
    "skills": "excel"
  },
  {
    "job_id": 667237,
    "role_name": "E-Commerce Digital Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "52500.0",
    "posted_date": "2023-04-11 15:17:43",
    "company_name": "Fitsoftware OU",
    "skills": "qlik"
  },
  {
    "job_id": 74841,
    "role_name": "Data Quality Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "52500.0",
    "posted_date": "2023-10-04 10:00:19",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 74841,
    "role_name": "Data Quality Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "52500.0",
    "posted_date": "2023-10-04 10:00:19",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "excel"
  },
  {
    "job_id": 74841,
    "role_name": "Data Quality Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "52500.0",
    "posted_date": "2023-10-04 10:00:19",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "spreadsheet"
  },
  {
    "job_id": 902110,
    "role_name": "Junior Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "52500.0",
    "posted_date": "2023-02-24 18:00:55",
    "company_name": "Phoenix Capital Group Holdings LLC",
    "skills": "julia"
  },
  {
    "job_id": 902110,
    "role_name": "Junior Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "52500.0",
    "posted_date": "2023-02-24 18:00:55",
    "company_name": "Phoenix Capital Group Holdings LLC",
    "skills": "phoenix"
  },
  {
    "job_id": 902110,
    "role_name": "Junior Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "52500.0",
    "posted_date": "2023-02-24 18:00:55",
    "company_name": "Phoenix Capital Group Holdings LLC",
    "skills": "excel"
  },
  {
    "job_id": 1203514,
    "role_name": "Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "52500.0",
    "posted_date": "2023-01-14 09:43:54",
    "company_name": "Acosta, Inc.",
    "skills": "windows"
  },
  {
    "job_id": 1203514,
    "role_name": "Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "52500.0",
    "posted_date": "2023-01-14 09:43:54",
    "company_name": "Acosta, Inc.",
    "skills": "excel"
  },
  {
    "job_id": 1203514,
    "role_name": "Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "52500.0",
    "posted_date": "2023-01-14 09:43:54",
    "company_name": "Acosta, Inc.",
    "skills": "power bi"
  },
  {
    "job_id": 1203514,
    "role_name": "Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "52500.0",
    "posted_date": "2023-01-14 09:43:54",
    "company_name": "Acosta, Inc.",
    "skills": "word"
  },
  {
    "job_id": 1203514,
    "role_name": "Data Analyst (Remote)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "52500.0",
    "posted_date": "2023-01-14 09:43:54",
    "company_name": "Acosta, Inc.",
    "skills": "powerpoint"
  },
  {
    "job_id": 862094,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "52500.0",
    "posted_date": "2023-05-12 19:01:22",
    "company_name": "Kaye/Bassman International",
    "skills": "sql"
  },
  {
    "job_id": 862094,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "52500.0",
    "posted_date": "2023-05-12 19:01:22",
    "company_name": "Kaye/Bassman International",
    "skills": "excel"
  },
  {
    "job_id": 862094,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "52500.0",
    "posted_date": "2023-05-12 19:01:22",
    "company_name": "Kaye/Bassman International",
    "skills": "sheets"
  },
  {
    "job_id": 862094,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "52500.0",
    "posted_date": "2023-05-12 19:01:22",
    "company_name": "Kaye/Bassman International",
    "skills": "smartsheet"
  },
  {
    "job_id": 1049427,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "52000.0",
    "posted_date": "2023-01-18 14:00:12",
    "company_name": "Spark451 Inc.",
    "skills": "sql"
  },
  {
    "job_id": 1049427,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "52000.0",
    "posted_date": "2023-01-18 14:00:12",
    "company_name": "Spark451 Inc.",
    "skills": "mongodb"
  },
  {
    "job_id": 1049427,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "52000.0",
    "posted_date": "2023-01-18 14:00:12",
    "company_name": "Spark451 Inc.",
    "skills": "mongodb"
  },
  {
    "job_id": 1049427,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "52000.0",
    "posted_date": "2023-01-18 14:00:12",
    "company_name": "Spark451 Inc.",
    "skills": "tableau"
  },
  {
    "job_id": 1049427,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "52000.0",
    "posted_date": "2023-01-18 14:00:12",
    "company_name": "Spark451 Inc.",
    "skills": "word"
  },
  {
    "job_id": 1049427,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "52000.0",
    "posted_date": "2023-01-18 14:00:12",
    "company_name": "Spark451 Inc.",
    "skills": "powerpoint"
  },
  {
    "job_id": 642310,
    "role_name": "OPEN RANK: Qualitative Research Data Analyst or Senior Research...",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "51500.0",
    "posted_date": "2023-12-18 19:00:13",
    "company_name": "University of Maryland, Baltimore",
    "skills": "sas"
  },
  {
    "job_id": 642310,
    "role_name": "OPEN RANK: Qualitative Research Data Analyst or Senior Research...",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "51500.0",
    "posted_date": "2023-12-18 19:00:13",
    "company_name": "University of Maryland, Baltimore",
    "skills": "excel"
  },
  {
    "job_id": 642310,
    "role_name": "OPEN RANK: Qualitative Research Data Analyst or Senior Research...",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "51500.0",
    "posted_date": "2023-12-18 19:00:13",
    "company_name": "University of Maryland, Baltimore",
    "skills": "sas"
  },
  {
    "job_id": 642310,
    "role_name": "OPEN RANK: Qualitative Research Data Analyst or Senior Research...",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "51500.0",
    "posted_date": "2023-12-18 19:00:13",
    "company_name": "University of Maryland, Baltimore",
    "skills": "spss"
  },
  {
    "job_id": 1073885,
    "role_name": "Sr. Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "51059.0",
    "posted_date": "2023-01-23 00:00:38",
    "company_name": "Jacksonville",
    "skills": "python"
  },
  {
    "job_id": 1073885,
    "role_name": "Sr. Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "51059.0",
    "posted_date": "2023-01-23 00:00:38",
    "company_name": "Jacksonville",
    "skills": "java"
  },
  {
    "job_id": 1073885,
    "role_name": "Sr. Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "51059.0",
    "posted_date": "2023-01-23 00:00:38",
    "company_name": "Jacksonville",
    "skills": "mongodb"
  },
  {
    "job_id": 1073885,
    "role_name": "Sr. Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "51059.0",
    "posted_date": "2023-01-23 00:00:38",
    "company_name": "Jacksonville",
    "skills": "ruby"
  },
  {
    "job_id": 1073885,
    "role_name": "Sr. Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "51059.0",
    "posted_date": "2023-01-23 00:00:38",
    "company_name": "Jacksonville",
    "skills": "mongodb"
  },
  {
    "job_id": 1073885,
    "role_name": "Sr. Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "51059.0",
    "posted_date": "2023-01-23 00:00:38",
    "company_name": "Jacksonville",
    "skills": "ruby"
  },
  {
    "job_id": 1073885,
    "role_name": "Sr. Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "51059.0",
    "posted_date": "2023-01-23 00:00:38",
    "company_name": "Jacksonville",
    "skills": "ruby on rails"
  },
  {
    "job_id": 44448,
    "role_name": "Data Quality Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "51000.0",
    "posted_date": "2023-11-27 10:02:29",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 44448,
    "role_name": "Data Quality Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "51000.0",
    "posted_date": "2023-11-27 10:02:29",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "excel"
  },
  {
    "job_id": 44448,
    "role_name": "Data Quality Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "51000.0",
    "posted_date": "2023-11-27 10:02:29",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "ssis"
  },
  {
    "job_id": 1086455,
    "role_name": "Data Analysis & Reporting Specialist",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "50500.0",
    "posted_date": "2023-12-14 07:34:00",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "excel"
  },
  {
    "job_id": 1086455,
    "role_name": "Data Analysis & Reporting Specialist",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "50500.0",
    "posted_date": "2023-12-14 07:34:00",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "tableau"
  },
  {
    "job_id": 1278164,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "50000.0",
    "posted_date": "2023-12-16 08:00:01",
    "company_name": "Get It Recruit - Transportation",
    "skills": "python"
  },
  {
    "job_id": 1278164,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "50000.0",
    "posted_date": "2023-12-16 08:00:01",
    "company_name": "Get It Recruit - Transportation",
    "skills": "r"
  },
  {
    "job_id": 1278164,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "50000.0",
    "posted_date": "2023-12-16 08:00:01",
    "company_name": "Get It Recruit - Transportation",
    "skills": "excel"
  },
  {
    "job_id": 1278164,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "50000.0",
    "posted_date": "2023-12-16 08:00:01",
    "company_name": "Get It Recruit - Transportation",
    "skills": "tableau"
  },
  {
    "job_id": 1278164,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "50000.0",
    "posted_date": "2023-12-16 08:00:01",
    "company_name": "Get It Recruit - Transportation",
    "skills": "power bi"
  },
  {
    "job_id": 1672776,
    "role_name": "Data Entry Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "50000.0",
    "posted_date": "2023-09-21 19:01:03",
    "company_name": "Get It Recruit - Administrative",
    "skills": "excel"
  },
  {
    "job_id": 269335,
    "role_name": "Data Analyst I - Healthcare Analytics",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "50000.0",
    "posted_date": "2023-05-30 11:01:58",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "python"
  },
  {
    "job_id": 269335,
    "role_name": "Data Analyst I - Healthcare Analytics",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "50000.0",
    "posted_date": "2023-05-30 11:01:58",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "r"
  },
  {
    "job_id": 1605573,
    "role_name": "Clinical Data Analyst (Entry to Mid Level)",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "48500.0",
    "posted_date": "2023-08-24 16:01:04",
    "company_name": "Allied Technologies & Consulting",
    "skills": "excel"
  },
  {
    "job_id": 1262617,
    "role_name": "Financial Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "47500.0",
    "posted_date": "2023-10-10 20:38:56",
    "company_name": "Ali Awad Law, P.C.",
    "skills": "sql"
  },
  {
    "job_id": 1262617,
    "role_name": "Financial Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "47500.0",
    "posted_date": "2023-10-10 20:38:56",
    "company_name": "Ali Awad Law, P.C.",
    "skills": "excel"
  },
  {
    "job_id": 229128,
    "role_name": "Data Analyst / Engineer",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "47500.0",
    "posted_date": "2023-01-19 01:28:29",
    "company_name": "Men's Health Clinic (MHC)",
    "skills": "sql"
  },
  {
    "job_id": 229128,
    "role_name": "Data Analyst / Engineer",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "47500.0",
    "posted_date": "2023-01-19 01:28:29",
    "company_name": "Men's Health Clinic (MHC)",
    "skills": "python"
  },
  {
    "job_id": 229128,
    "role_name": "Data Analyst / Engineer",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "47500.0",
    "posted_date": "2023-01-19 01:28:29",
    "company_name": "Men's Health Clinic (MHC)",
    "skills": "r"
  },
  {
    "job_id": 229128,
    "role_name": "Data Analyst / Engineer",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "47500.0",
    "posted_date": "2023-01-19 01:28:29",
    "company_name": "Men's Health Clinic (MHC)",
    "skills": "c++"
  },
  {
    "job_id": 229128,
    "role_name": "Data Analyst / Engineer",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "47500.0",
    "posted_date": "2023-01-19 01:28:29",
    "company_name": "Men's Health Clinic (MHC)",
    "skills": "c"
  },
  {
    "job_id": 229128,
    "role_name": "Data Analyst / Engineer",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "47500.0",
    "posted_date": "2023-01-19 01:28:29",
    "company_name": "Men's Health Clinic (MHC)",
    "skills": "aws"
  },
  {
    "job_id": 229128,
    "role_name": "Data Analyst / Engineer",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "47500.0",
    "posted_date": "2023-01-19 01:28:29",
    "company_name": "Men's Health Clinic (MHC)",
    "skills": "excel"
  },
  {
    "job_id": 229128,
    "role_name": "Data Analyst / Engineer",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "47500.0",
    "posted_date": "2023-01-19 01:28:29",
    "company_name": "Men's Health Clinic (MHC)",
    "skills": "power bi"
  },
  {
    "job_id": 229128,
    "role_name": "Data Analyst / Engineer",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "47500.0",
    "posted_date": "2023-01-19 01:28:29",
    "company_name": "Men's Health Clinic (MHC)",
    "skills": "powerpoint"
  },
  {
    "job_id": 229128,
    "role_name": "Data Analyst / Engineer",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "47500.0",
    "posted_date": "2023-01-19 01:28:29",
    "company_name": "Men's Health Clinic (MHC)",
    "skills": "flow"
  },
  {
    "job_id": 1619146,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "46500.0",
    "posted_date": "2023-11-05 07:00:06",
    "company_name": "Get It Recruit - Administrative",
    "skills": "sql"
  },
  {
    "job_id": 1619146,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "46500.0",
    "posted_date": "2023-11-05 07:00:06",
    "company_name": "Get It Recruit - Administrative",
    "skills": "sas"
  },
  {
    "job_id": 1619146,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "46500.0",
    "posted_date": "2023-11-05 07:00:06",
    "company_name": "Get It Recruit - Administrative",
    "skills": "oracle"
  },
  {
    "job_id": 1619146,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "46500.0",
    "posted_date": "2023-11-05 07:00:06",
    "company_name": "Get It Recruit - Administrative",
    "skills": "excel"
  },
  {
    "job_id": 1619146,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "46500.0",
    "posted_date": "2023-11-05 07:00:06",
    "company_name": "Get It Recruit - Administrative",
    "skills": "sas"
  },
  {
    "job_id": 1619146,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "46500.0",
    "posted_date": "2023-11-05 07:00:06",
    "company_name": "Get It Recruit - Administrative",
    "skills": "sharepoint"
  },
  {
    "job_id": 473213,
    "role_name": "Data Analyst-Operations",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "42500.0",
    "posted_date": "2023-02-28 15:00:06",
    "company_name": "U.S. Wire and Cable Company/ Flexon Industries",
    "skills": "windows"
  },
  {
    "job_id": 473213,
    "role_name": "Data Analyst-Operations",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "42500.0",
    "posted_date": "2023-02-28 15:00:06",
    "company_name": "U.S. Wire and Cable Company/ Flexon Industries",
    "skills": "excel"
  },
  {
    "job_id": 473213,
    "role_name": "Data Analyst-Operations",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "42500.0",
    "posted_date": "2023-02-28 15:00:06",
    "company_name": "U.S. Wire and Cable Company/ Flexon Industries",
    "skills": "wire"
  },
  {
    "job_id": 512966,
    "role_name": "Ecommerce Business Analyst/Data Analyst with Good exp with SQL",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "41000.0",
    "posted_date": "2023-02-15 02:00:35",
    "company_name": "BayOne Solutions",
    "skills": "sql"
  },
  {
    "job_id": 512966,
    "role_name": "Ecommerce Business Analyst/Data Analyst with Good exp with SQL",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "41000.0",
    "posted_date": "2023-02-15 02:00:35",
    "company_name": "BayOne Solutions",
    "skills": "tableau"
  },
  {
    "job_id": 994565,
    "role_name": "Remote Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "39000.0",
    "posted_date": "2023-04-28 12:01:30",
    "company_name": "Get It Recruit - Administrative",
    "skills": "excel"
  },
  {
    "job_id": 1349849,
    "role_name": "Financial Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "36000.0",
    "posted_date": "2023-06-08 08:46:41",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "sql"
  },
  {
    "job_id": 1349849,
    "role_name": "Financial Data Analyst",
    "location": "Anywhere",
    "job_type": "Full-time",
    "salary_year_avg": "36000.0",
    "posted_date": "2023-06-08 08:46:41",
    "company_name": "Get It Recruit - Information Technology",
    "skills": "excel"
  },
  {
    "job_id": 1178688,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "35000.0",
    "posted_date": "2023-06-20 21:57:57",
    "company_name": "Jobmatchingpartner Ltd",
    "skills": "sql"
  },
  {
    "job_id": 1178688,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "35000.0",
    "posted_date": "2023-06-20 21:57:57",
    "company_name": "Jobmatchingpartner Ltd",
    "skills": "python"
  },
  {
    "job_id": 1178688,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "35000.0",
    "posted_date": "2023-06-20 21:57:57",
    "company_name": "Jobmatchingpartner Ltd",
    "skills": "r"
  },
  {
    "job_id": 1178688,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "35000.0",
    "posted_date": "2023-06-20 21:57:57",
    "company_name": "Jobmatchingpartner Ltd",
    "skills": "spark"
  },
  {
    "job_id": 1178688,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "35000.0",
    "posted_date": "2023-06-20 21:57:57",
    "company_name": "Jobmatchingpartner Ltd",
    "skills": "hadoop"
  },
  {
    "job_id": 1178688,
    "role_name": "Data Analyst",
    "location": "Anywhere",
    "job_type": "Contractor",
    "salary_year_avg": "35000.0",
    "posted_date": "2023-06-20 21:57:57",
    "company_name": "Jobmatchingpartner Ltd",
    "skills": "looker"
  }
]