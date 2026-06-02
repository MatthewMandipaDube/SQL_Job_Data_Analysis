/*
Question: What are the most in-demand skills for remote data analysts?
- Join job postings to inner join table similar to query 2
- Identify the top 5 in-demand skills for a remote data analyst.
- Focus on all job postings with work from home option.
- Why? Retrieves the top 5 skills with the highest demand in the 
  remote job market, providing insights into the most valuable 
  skills for data analysts seeking remote opportunities.
*/

SELECT 
    skills,
    COUNT(skills_job_dim.job_id) AS demand_count
FROM job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
    job_title_short = 'Data Analyst' 
    AND job_work_from_home = True 
GROUP BY
    skills
ORDER BY
    demand_count DESC
LIMIT 5;

/*
Key Findings - Most Demanded Skills Across Remote Data Analyst Jobs:

1. Core Foundations: SQL and Excel continue to be the most 
   requested skills for remote roles, highlighting that data 
   processing and spreadsheet proficiency remain non-negotiable 
   even in remote work environments.

2. Technical Skills Growing: Programming languages like Python 
   and visualization tools such as Tableau and Power BI appear 
   frequently, reflecting a growing expectation for remote analysts 
   to both manipulate data and communicate insights effectively.
   
RESULTS
=======

[
  {
    "skills": "sql",
    "demand_count": "7291"
  },
  {
    "skills": "excel",
    "demand_count": "4611"
  },
  {
    "skills": "python",
    "demand_count": "4330"
  },
  {
    "skills": "tableau",
    "demand_count": "3745"
  },
  {
    "skills": "power bi",
    "demand_count": "2609"
  }
]
*/