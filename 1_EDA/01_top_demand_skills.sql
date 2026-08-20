/*
Question: What are the most in-demand skills for data engineers?
- Join job postings to inner join table similar to query 2
- Identify the top 10 in-demand skills for data engineers
- Focus on remote job postings
- Why? Retrieves the top 10 skills with the highest demand in the remote job market,
    providing insights into the most valuable skills for data engineers seeking remote work
*/

SELECT sd.skills,
       COUNT(j.*) AS demand_count
FROM job_fact j
         INNER JOIN skill_job_dim sj
                    ON j.job_id = sj.job_id
         INNER JOIN skills_dim sd
                    ON sj.skill_id = sd.skill_id
WHERE j.job_title_short = 'Data Engineer'
  AND j.job_work_from_home = True
GROUP BY ALL
ORDER BY demand_count DESC
LIMIT 10;

