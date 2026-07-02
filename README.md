# Optimal Skills Analysis

A comprehensive data analysis project that identifies the most valuable skills for Data Analyst positions by analyzing job market data, salary trends, and skill demand.

## 📋 Project Overview

This project uses SQL queries to analyze job postings data and provide insights into:
- **Top Paying Jobs**: Highest-paying Data Analyst positions
- **Top Paying Skills**: Skills that command the highest salaries
- **Top Demanded Skills**: Most frequently required skills in job postings
- **Optimal Skills**: Skills with the best balance of salary and demand

## 📁 Project Structure

```
Optimal_Skills_Analysis/
├── 1_top_paying_jobs.sql           # Query for highest-paying jobs
├── 2_top_paying_job_skills.sql     # Skills associated with top-paying jobs
├── 3_top_demanding_skills.sql      # Most frequently required skills
├── 4_top_paying_skills.sql         # Skills with highest average salary
├── 5_optimal_skills.sql            # Balanced analysis: demand + salary
└── README.md                        # This file
```

## 🗄️ Data Sources

The analysis uses three main tables:
- **job_postings_fact**: Job listing information including titles, salaries, and locations
- **company_dim**: Company details
- **skills_dim & skills_job_dim**: Skill information and job-skill relationships

## 🚀 How to Use

1. Ensure your PostgreSQL database is set up with the job posting data
2. Run the queries in sequence (1-5) for progressive analysis
3. Each query builds on the previous analysis to provide deeper insights

### Example Query Execution

```sql
-- Find the top 10 highest-paying Data Analyst jobs anywhere
SELECT job_id, company_name, job_title, salary_year_avg 
FROM job_postings_fact...;
```

## 📊 Key Queries

### Query 1: Top Paying Jobs
Identifies the 10 highest-paying Data Analyst positions available remotely.

### Query 2: Top Paying Job Skills
Analyzes which skills are most common in the highest-paying positions.

### Query 3: Top Demanding Skills
Identifies the most frequently required skills across all Data Analyst job postings.

### Query 4: Top Paying Skills
Shows average salaries for each skill among Data Analyst positions.

### Query 5: Optimal Skills
Combines demand metrics with salary data to identify skills that offer the best career value (high demand + high salary).

## 💡 Key Insights

The optimal skills analysis considers:
- **Job Count**: How many positions require the skill (demand indicator)
- **Average Salary**: Mean salary for positions requiring the skill
- **Filtering**: Only considers skills with 10+ job postings for reliability

## 🛠️ Prerequisites

- PostgreSQL
- Job postings dataset loaded into database
- Basic SQL knowledge

## 📝 Notes

- All salary figures are in USD (yearly average)
- Remote positions ("Anywhere") are used for consistency
- Analysis focuses on Data Analyst job title
- Only positions with published salary data are included

## 🔧 Future Enhancements

- Add trend analysis over time
- Include location-based salary variations
- Expand to other job titles
- Create visualization dashboards

---

**Last Updated**: July 2026
