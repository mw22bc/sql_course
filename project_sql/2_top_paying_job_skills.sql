/*What are the top-paying data analyst jobs, and what skills are required?
- Identify the top 10 highest-paying Data Analyst jobs and the specific skills required for these roles.
- Filters for roles with specified salaries that are remote
- Why? It provides a detailed look at which high-paying jobs demand certain skills, helping job seekers understand which skills to develop that align with top salaries
*/

-- Filter the ten highest salary jobs with registered skills
WITH top_paying_jobs AS (
SELECT 
    job_id,
    name AS company_name,
    job_title,
    salary_year_avg
FROM
    job_postings_fact
LEFT JOIN company_dim
    ON job_postings_fact.company_id = company_dim.company_id
WHERE
    job_title_short = 'Data Analyst' AND
    salary_year_avg IS NOT NULL AND
    -- Make sure the jobs have at least one skill before limit to top 10
    EXISTS(
        SELECT 1
        FROM skills_job_dim
        WHERE skills_job_dim.job_id = job_postings_fact.job_id
    )
ORDER BY
    salary_year_avg DESC,
    job_id
LIMIT 10
)
-- Include all skills for the top 10 jobs
SELECT 
    top_paying_jobs.*,
    skills_dim.skills
FROM top_paying_jobs
INNER JOIN skills_job_dim
    ON top_paying_jobs.job_id = skills_job_dim.job_id
INNER JOIN skills_dim
    ON skills_job_dim.skill_id = skills_dim.skill_id
ORDER BY
    salary_year_avg DESC;
