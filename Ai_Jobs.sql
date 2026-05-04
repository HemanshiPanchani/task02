SELECT * FROM ai_jobs;

--Total Jobs Count
SELECT COUNT(*) AS total_jobs
FROM ai_jobs;

--Average Salary
SELECT AVG(salary_usd) AS average_salary
FROM ai_jobs;

--Minimum & Maximum Salary
SELECT MIN(salary_usd) AS min_salary,
       MAX(salary_usd) AS max_salary
FROM ai_jobs;

--Jobs by Country
SELECT country,
       COUNT(*) AS total_jobs
FROM ai_jobs
GROUP BY country
ORDER BY total_jobs DESC;

--Jobs by Industry
SELECT industry,
       COUNT(*) AS total_jobs
FROM ai_jobs
GROUP BY industry
ORDER BY total_jobs DESC;

--Q1: Top 5 Highest Paying Job Titles
SELECT job_title,
       salary_usd
FROM ai_jobs
ORDER BY salary_usd DESC
LIMIT 5;

--Q2: Average Salary by Seniority Level
SELECT seniority_level,
       AVG(salary_usd) AS avg_salary
FROM ai_jobs
GROUP BY seniority_level
ORDER BY avg_salary DESC;

--Q3: AI Mentioned vs Not Mentioned
SELECT ai_mentioned,
       COUNT(*) AS total_jobs
FROM ai_jobs
GROUP BY ai_mentioned;

--Q4: Industry Wise Average Salary
SELECT industry,
       AVG(salary_usd) AS avg_salary
FROM ai_jobs
GROUP BY industry
ORDER BY avg_salary DESC;

--Q5: Automation Risk Distribution
SELECT ai_job_displacement_risk,
       COUNT(*) AS total_jobs
FROM ai_jobs
GROUP BY ai_job_displacement_risk;


--Multivariate Analysis

--Seniority vs Automation Risk
SELECT seniority_level,
       ai_job_displacement_risk,
       COUNT(*) AS total
FROM ai_jobs
GROUP BY seniority_level, ai_job_displacement_risk
ORDER BY seniority_level;

--AI Intensity vs Salary
SELECT 
    ROUND(ai_intensity_score::numeric, 1) AS intensity,
    AVG(salary_usd) AS avg_salary
FROM ai_jobs
GROUP BY intensity
ORDER BY intensity;

--Industry AI Adoption Stage Count
SELECT industry_ai_adoption_stage,
       COUNT(*) AS total
FROM ai_jobs
GROUP BY industry_ai_adoption_stage;

--Seniority Level vs Salary
SELECT seniority_level,
       AVG(salary_usd) AS avg_salary
FROM ai_jobs
GROUP BY seniority_level
ORDER BY avg_salary DESC;

--Correlation Check

--Check salary vs automation risk score:
SELECT CORR(salary_usd, automation_risk_score)
FROM ai_jobs;



