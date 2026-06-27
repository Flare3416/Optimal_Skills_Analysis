--  What SKILLS are required for the top paying data analyst jobs?
WITH top_paying_jobs AS (
    SELECT 
        job_id,
        name AS company_name,
        job_title_short AS title,
        salary_year_avg AS salary
    FROM job_postings_fact
    LEFT JOIN company_dim
    ON job_postings_fact.company_id = company_dim.company_id
    WHERE job_title_short = 'Data Analyst' AND
        job_location = 'Anywhere' AND
        salary_year_avg IS NOT NULL
    ORDER BY salary_year_avg DESC
    LIMIT 10
)
SELECT 
    top_paying_jobs.*,
    skills
FROM top_paying_jobs
INNER JOIN skills_job_dim ON skills_job_dim.job_id = top_paying_jobs.job_id
INNER JOIN skills_dim ON skills_dim.skill_id = skills_job_dim.skill_id
ORDER BY salary DESC;

/*
[
  {
    "job_id": 226942,
    "company_name": "Mantys",
    "title": "Data Analyst",
    "salary": "650000.0",
    "location": "Anywhere",
    "via": "via Y Combinator",
    "date": "2023-02-20"
  },
  {
    "job_id": 547382,
    "company_name": "Meta",
    "title": "Data Analyst",
    "salary": "336500.0",
    "location": "Anywhere",
    "via": "via LinkedIn",
    "date": "2023-08-23"
  },
  {
    "job_id": 552322,
    "company_name": "AT&T",
    "title": "Data Analyst",
    "salary": "255829.5",
    "location": "Anywhere",
    "via": "via ZipRecruiter",
    "date": "2023-06-18"
  },
  {
    "job_id": 99305,
    "company_name": "Pinterest Job Advertisements",
    "title": "Data Analyst",
    "salary": "232423.0",
    "location": "Anywhere",
    "via": "via Indeed",
    "date": "2023-12-05"
  },
  {
    "job_id": 1021647,
    "company_name": "Uclahealthcareers",
    "title": "Data Analyst",
    "salary": "217000.0",
    "location": "Anywhere",
    "via": "via Recruit.net",
    "date": "2023-01-17"
  },
  {
    "job_id": 168310,
    "company_name": "SmartAsset",
    "title": "Data Analyst",
    "salary": "205000.0",
    "location": "Anywhere",
    "via": "via Built In NYC",
    "date": "2023-08-09"
  },
  {
    "job_id": 731368,
    "company_name": "Inclusively",
    "title": "Data Analyst",
    "salary": "189309.0",
    "location": "Anywhere",
    "via": "via Indeed",
    "date": "2023-12-07"
  },
  {
    "job_id": 310660,
    "company_name": "Motional",
    "title": "Data Analyst",
    "salary": "189000.0",
    "location": "Anywhere",
    "via": "via LinkedIn",
    "date": "2023-01-05"
  },
  {
    "job_id": 1749593,
    "company_name": "SmartAsset",
    "title": "Data Analyst",
    "salary": "186000.0",
    "location": "Anywhere",
    "via": "via Indeed",
    "date": "2023-07-11"
  },
  {
    "job_id": 387860,
    "company_name": "Get It Recruit - Information Technology",
    "title": "Data Analyst",
    "salary": "184000.0",
    "location": "Anywhere",
    "via": "via Get.It",
    "date": "2023-06-09"
  }
]
*/