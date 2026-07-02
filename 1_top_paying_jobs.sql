--  What are the top paying data analyst jobs?
SELECT 
    job_id,
    name AS company_name,
    job_title_short AS title,
    salary_year_avg AS salary,
    job_location AS location,
    job_via AS via,
    job_posted_date::DATE AS date
FROM job_postings_fact
LEFT JOIN company_dim
ON job_postings_fact.company_id = company_dim.company_id
WHERE job_title_short = 'Data Analyst' AND
      job_location = 'Anywhere' AND
      salary_year_avg IS NOT NULL
ORDER BY salary_year_avg DESC
LIMIT 10;

