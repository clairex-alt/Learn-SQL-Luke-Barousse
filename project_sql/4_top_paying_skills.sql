/*
Answer: What are the top skills based on salary?
- Look at the average salary associated with each skill for Data Analyst positions
- Focuses on roles with specified salaries, regardless of location
- Why? It reveals how different skills impact salary levels for Data Analysts and
helps identify the most financially rewarding skills to acquire or improve
*/
SELECT
  skills,
  ROUND(AVG(salary_year_avg), 0) AS average_salary
FROM
  job_postings_fact
  INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
  INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
  job_postings_fact.job_title_short = 'Data Analyst'
  AND salary_year_avg IS NOT NULL
  And job_work_from_home = TRUE
GROUP BY
  skills
ORDER BY
  average_salary DESC
LIMIT
  25

/*
Key Insights into Top-Paying Data Analyst Skills
1. Big data processing and data engineering skills command high salaries. PySpark leads the ranking with an average annual salary of $208,172, while Databricks ($141,907), Kubernetes ($132,500), and Airflow ($126,103) also feature prominently. This suggests that high-paying analytical roles often involve large-scale data processing and complex data infrastructure.
2. Software development and collaboration tools are associated with higher-paying roles. Bitbucket ($189,155), GitLab ($154,500), Golang ($145,000), and Jenkins ($125,436) indicate that highly compensated analysts may work closely with engineering teams and participate in software development workflows.
3. Advanced analytical and machine learning capabilities are well represented. Watson ($160,515), DataRobot ($155,486), Jupyter ($152,777), Pandas ($151,821), and NumPy ($143,513) suggest that high-paying data analyst roles often extend beyond traditional reporting into programming, statistical modeling, and machine learning.
*/