CREATE DATABASE analytics;
USE  analytics; 
CREATE TABLE employee(
Age INT,
Attrition VARCHAR(10),
BusinessTravel VARCHAR(50),
DailyRate INT,
Department VARCHAR(100),
DistanceFromHome INT,
Education INT,
EducationField VARCHAR(100),
EmployeeCount INT,
EmployeeNumber INT,
EnvironmentSatisfaction INT,
Gender VARCHAR(20),
HourlyRate INT,
JobInvolvement INT,
JobLevel INT,
JobRole VARCHAR(100),
JobSatisfaction INT,
MaritalStatus VARCHAR(20),
MonthlyIncome INT,
MonthlyRate INT,
NumCompaniesWorked INT,
Over18 VARCHAR(5),
OverTime VARCHAR(10),
PercentSalaryHike INT,
PerformanceRating INT,
RelationshipSatisfaction INT,
StandardHours INT,
StockOptionLevel INT,
TotalWorkingYears INT,
TrainingTimesLastYear INT,
WorkLifeBalance INT,
YearsAtCompany INT,
YearsInCurrentRole INT,
YearsSinceLastPromotion INT,
YearsWithCurrManager INT
);
select count(*) from employee;

select count(*) as totalemployees from employee; 

SELECT gender,COUNT(*) AS Total from employee group by gender;

SELECT Department,
COUNT(*) AS Employees
FROM employee
GROUP BY Department; 


SELECT JobRole,
COUNT(*) AS Employees
FROM employee
GROUP BY JobRole;

SELECT Attrition,
COUNT(*) AS Total
FROM employee
GROUP BY Attrition; 

SELECT
ROUND(
SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END)
*100/COUNT(*),2
) AS AttritionRate FROM employee; 

SELECT AVG(MonthlyIncome)
FROM employee; 
  
SELECT MIN(MonthlyIncome)
FROM employee;

SELECT Department ,AVG(MonthlyIncome)
FROM employee 
GROUP BY Department; 

SELECT
JobRole,
ROUND(AVG(MonthlyIncome),2) AS AvgSalary
FROM employee
GROUP BY JobRole
ORDER BY AvgSalary DESC;

SELECT AVG(TotalWorkingYears)
FROM employee; 

SELECT
EmployeeNumber,
TotalWorkingYears
FROM employee
ORDER BY TotalWorkingYears DESC LIMIT 1; 

SELECT
OverTime,
COUNT(*) AS Employees
FROM employee
GROUP BY OverTime; 

SELECT
OverTime,
SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END)
AS AttritionCount
FROM employee
GROUP BY OverTime; 
 
SELECT *
FROM employee
WHERE MonthlyIncome >
(
SELECT AVG(MonthlyIncome)
FROM employee
); 

CREATE VIEW HighSalaryEmployees AS
SELECT *
FROM employee
WHERE MonthlyIncome > 10000; 
SELECT *
FROM HighSalaryEmployees; 

DELIMITER //
CREATE PROCEDURE GetDepartmentinfo
(
IN dept_name VARCHAR(100)
)
BEGIN
SELECT *
FROM employee
WHERE Department = dept_name;
END //
DELIMITER ; 
CALL GetDepartmentinfo('Sales');