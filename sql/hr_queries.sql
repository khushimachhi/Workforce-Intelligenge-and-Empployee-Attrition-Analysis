CREATE DATABASE hr_analytics;
USE hr_analytics;

SELECT COUNT(*) AS total_employees
FROM employees;

-- Attrition Distribution
SELECT Attrition,
COUNT(*) AS employee_count
FROM employees
GROUP BY Attrition;

SELECT 
ROUND(
SUM( CASe WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100 / COUNT(*), 2 )
AS attrition_rate 
FROM employees;

SELECT Department,
COUNT(*) AS total_employees,
SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 elSe 0 END) *100 / COUNT(*), 2) AS attrition_rate
FROM employees
GROUP BY Department
ORDER BY attrition_rate DESC;

SELECT Department,
ROUND(AVG(MonthlyIncome),2) AS avg_salary
FROM employees
GROUP BY Department
ORDER BY avg_salary DESC;

SELECT JobRole,
COUNT(*) AS total_employees,
SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSe 0 END) AS employees_left,
ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSe 0 END)*100 / COUNT(*),2) AS attrition_rate
FROM employees
GROUP BY JobRole
ORDER BY attrition_rate DESC;

SELECT OverTime,
COUNT(*) AS total_employees,
SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)*100 / COUNT(*) , 2) AS attrition_rate
FROM employees
GROUP BY OverTime
ORDER BY attrition_rate DESC;

SELECTBusinessTravel,
COUNT(*) AS total_employees,
SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),2) AS attrition_rate
FROM employees
GROUP BY BusinessTravel
ORDER BY attrition_rate DESC;

SELECT JobSatisfaction,
COUNT(*) AS total_employees,
SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END) AS employees_left,
ROUND(SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END) * 100.0/ COUNT(*),2) AS attrition_rate
FROM employees
GROUP BY JobSatisfaction
ORDER BY JobSatisfaction;  

SELECT WorkLifeBalance,
COUNT(*) AS total_employees,
SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END) AS employees_left,
ROUND(SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END) * 100.0/ COUNT(*),2) AS attrition_rate
FROM employees
GROUP BY WorkLifeBalance
ORDER BY WorkLifeBalance;

SELECT JobRole,ROUND(AVG(MonthlyIncome),2) AS avg_salary
FROM employees
GROUP BY JobRole
ORDER BY avg_salary DESC;

SELECT Attrition,ROUND(AVG(MonthlyIncome),2) AS avg_salary
FROM employees
GROUP BY Attrition;

SELECT Attrition,ROUND(AVG(YearsAtCompany),2) AS avg_years
FROM employees
GROUP BY Attrition;