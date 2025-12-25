
use k318;
CREATE TABLE hr_attrition4 (
EmployeeID INT,
Age INT,
Gender VARCHAR(10),
Department VARCHAR(50),
JobRole VARCHAR(50),
MonthlyIncome INT,
YearsAtCompany INT,
JobSatisfaction INT,
WorkLifeBalance INT,
OverTime VARCHAR(5),
Attrition VARCHAR(5)
);
select*from  hr_attrition4;
SHOW TABLES;
SELECT COUNT(*) FROM hr_attrition4;
SELECT COUNT(*) FROM `hr_attrition_clean`;
DROP TABLE IF EXISTS hr_attrition4;
RENAME TABLE `hr_attrition_clean` TO hr_attrition4;
SHOW TABLES;
-- 1.total employees
SELECT COUNT(*) FROM hr_attrition4;

-- 2.Attrition Count (Yes / No)
SELECT Attrition, COUNT(*) AS Count
FROM hr_attrition4
GROUP BY Attrition;

-- 3.Attrition Rate (%)
SELECT 
ROUND(SUM(Attrition) * 100.0 / COUNT(*), 2) AS Attrition_Rate
FROM hr_attrition4;

-- --4. Department-wise Attrition
SELECT Department, COUNT(*) AS Attrition_Count
FROM hr_attrition4
WHERE Attrition = 1
GROUP BY Department
ORDER BY Attrition_Count DESC;

-- 5.jobRole-wise Attrition
SELECT JobRole, COUNT(*) AS Attrition_Count
FROM hr_attrition4
WHERE Attrition = 1
GROUP BY JobRole
ORDER BY Attrition_Count DESC;-- 





