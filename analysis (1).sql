-- Run setup.sql first
USE hr_analytics;

-- Q1. Overall attrition
SELECT COUNT(*) AS employees,
       SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS leavers,
       ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 1) AS attrition_pct
FROM employees;

-- Q2. Attrition by department
SELECT Department AS dept,
       COUNT(*) AS employees,
       SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS leavers,
       ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 1) AS attrition_pct
FROM employees
GROUP BY dept
ORDER BY attrition_pct DESC;

-- Q3. Attrition by job role
SELECT JobRole AS role,
       COUNT(*) AS employees,
       SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS leavers,
       ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 1) AS attrition_pct
FROM employees
GROUP BY role
ORDER BY attrition_pct DESC;

-- Q4. Does overtime matter?
SELECT OverTime AS overtime,
       COUNT(*) AS employees,
       SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS leavers,
       ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 1) AS attrition_pct
FROM employees
GROUP BY overtime
ORDER BY attrition_pct DESC;

-- Q5. Attrition by monthly income band
SELECT CASE WHEN MonthlyIncome < 3000 THEN '1. Under 3k'
            WHEN MonthlyIncome < 6000 THEN '2. 3k to 6k'
            WHEN MonthlyIncome < 10000 THEN '3. 6k to 10k'
            ELSE '4. 10k and above' END AS income_band,
       COUNT(*) AS employees,
       SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS leavers,
       ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 1) AS attrition_pct
FROM employees
GROUP BY income_band
ORDER BY income_band;

-- Q6. Attrition by years at the company
SELECT CASE WHEN YearsAtCompany <= 2 THEN '1. 0-2 years'
            WHEN YearsAtCompany <= 5 THEN '2. 3-5 years'
            WHEN YearsAtCompany <= 10 THEN '3. 6-10 years'
            ELSE '4. Over 10 years' END AS tenure,
       COUNT(*) AS employees,
       SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS leavers,
       ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 1) AS attrition_pct
FROM employees
GROUP BY tenure
ORDER BY tenure;

-- Q7. Highest-paid employee in each department (window function)
WITH ranked AS (
  SELECT Department, EmployeeNumber, JobRole, MonthlyIncome,
         RANK() OVER (PARTITION BY Department ORDER BY MonthlyIncome DESC) AS pay_rank
  FROM employees
)
SELECT Department, EmployeeNumber, JobRole, MonthlyIncome
FROM ranked
WHERE pay_rank = 1
ORDER BY Department;
