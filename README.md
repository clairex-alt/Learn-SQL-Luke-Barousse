# Data Analyst Job Market Analysis

## Introduction
This project explores the data analyst job market using SQL
and 2023 job posting data. It focuses on identifying
top-paying roles, in-demand skills, and skills associated
with higher salaries.

The goal is to understand which technical skills offer
the best balance between market demand and earning potential.

🔍Check out the SQL queries here: [project_sql_folder](project_sql/)

## Background
This project was completed as part of Luke Barousse's SQL
for Data Analytics course, using a dataset of job postings
from 2023.

The dataset includes information on job titles, companies,
locations, salaries, and required skills. By analyzing these
data, I aim to better understand the technical skills valued
in the data analyst job market and identify learning priorities.

### Questions Explored
1. What are the top-paying data analyst jobs?
2. What skills are required for these top-paying jobs?
3. What are the most in-demand skills for data analysts?
4. What are the highest-paying skills for data analysts?
5. What are the most optimal skills to learn, considering both demand and salary?

## Tools I Used
- **SQL:** Used to query, filter, aggregate, and analyze
  job market data.
- **PostgreSQL:** Used as the relational database management
  system to store and manage the dataset.
- **pgAdmin:** Used to manage the database and import CSV files.
- **Visual Studio Code:** Used to write, execute, and organize
  SQL queries.
- **Git & GitHub:** Used for version control, project
  documentation, and sharing SQL scripts.

## The Analysis
### 1. Top-Paying Data Analyst Jobs

This query identifies the top 10 highest-paying remote
data analyst positions with specified annual salaries.

```sql
SELECT
    job_id,
    job_title,
    salary_year_avg,
    name as company_name
FROM 
    job_postings_fact
LEFT JOIN company_dim on job_postings_fact.company_id = company_dim.company_id
WHERE
    job_title_short = 'Data Analyst'
    AND job_location = 'Anywhere'
    AND salary_year_avg IS NOT NULL
ORDER BY
    salary_year_avg DESC
LIMIT 10
```

| Job Title | Company | Average Annual Salary |
|---|---|---:|
| Associate Director - Data Insights | AT&T | $255,830 |
| Data Analyst, Marketing | Pinterest | $232,423 |
| Data Analyst (Hybrid/Remote) | UCLA Health | $217,000 |
| Principal Data Analyst (Remote) | SmartAsset | $205,000 |

*Table showing selected high-paying data analyst job postings.*


### 2. Skills Required for Top-Paying Jobs

This query examines the skills required for the highest-paying
data analyst positions to identify valuable technical capabilities.

![Top Paying Job Skills](assets/top-paying-job-skills.png)
*Bar graph visualizing the most frequently requested skills
among the top-paying data analyst jobs.*

### 3. Most In-Demand Skills

This query identifies the most frequently requested skills
across data analyst job postings.
| Skill | Demand Count |
|:---|---:|
| SQL | 7,291 |
| Excel | 4,611 |
| Python | 4,330 |
| Tableau | 3,745 |
| Power BI | 2,609 |

*Table showing the five most in-demand skills for data analysts.*

### 4. Highest-Paying Skills

This query calculates the average annual salary associated
with each skill to identify skills linked to higher compensation.

![Highest Paying Skills](assets/highest-paying-skills.png)
*Bar graph visualizing the most frequently requested skills
among the top-paying data analyst jobs.*

### 5. Optimal Skills to Learn

This query combines skill demand and average annual salary
to identify skills that offer a balance between employment
opportunities and earning potential among remote positions
with disclosed salaries.

![Optimal Skills](assets/optimal-skills.png)

*Scatter plot illustrating the relationship between skill
demand and average annual salary for remote data analyst
positions with disclosed salaries.*

- **Balance of Demand and Salary:** Python and R offer
  an attractive combination of relatively high demand
  and average annual salaries exceeding $100,000.
- **Specialized Technical Skills:** Go, Snowflake, Hadoop,
  and Azure are associated with higher salaries but
  comparatively fewer job opportunities.
- **Visualization Skills:** Tableau demonstrates strong
  demand with 230 job postings and an average annual
  salary of approximately $99,288.

## What I Learned
Through this project, I developed practical SQL skills
and gained a better understanding of relational databases.

- **SQL Querying:** Used filtering, sorting, conditional logic,
  and aggregate functions to answer analytical questions.
- **Relational Databases:** Learned how tables are connected
  through primary and foreign keys.
- **Table Joins:** Combined information from multiple tables
  using INNER JOIN and LEFT JOIN.
- **Advanced Queries:** Used subqueries and Common Table
  Expressions (CTEs) to structure multi-step analyses.
- **Database Management:** Gained hands-on experience in
  creating tables, importing CSV files, and creating indexes.
- **Version Control:** Learned how to manage SQL scripts
  and track changes using Git and GitHub.
- **Data Interpretation:** Applied SQL to existing business
  analysis techniques, translating query results into
  meaningful insights and actionable conclusions.

## Conclusions
### Key Takeaways

- **Foundational Skills:** SQL, Python, and Tableau were
  the most frequently requested skills among the selected
  high-paying data analyst jobs with available skill records.
- **Specialized Skills:** Big data processing, machine learning,
  and software development tools were associated with
  higher average salaries.
- **Learning Priorities:** Both market demand and salary
  potential should be considered when evaluating which
  technical skills to develop.

### Limitations

The analysis is based on historical job postings from 2023
and may not fully reflect current market conditions.
Salary-related analyses exclude postings without disclosed
annual salaries. The relationship between skills and salaries
does not necessarily imply causation.

### Closing Thoughts

This project allowed me to extend my existing experience
in Excel-based data analysis and business research to
SQL and relational databases.

It provided a practical foundation for working with
larger datasets, querying multiple related tables, and
developing reproducible analytical workflows.