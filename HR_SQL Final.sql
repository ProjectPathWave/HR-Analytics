create database hranalytics;
use hranalytics;
create table master_table (
    EmployeeNumber INT,
    Attrition VARCHAR(3),
    Department VARCHAR(50),
    HourlyRate INT,
    Gender VARCHAR(10),
    JobRole VARCHAR(50),
    MonthlyIncome INT,
    TotalWorkingYears INT,
    WorkLifeBalance INT,
    YearsSinceLastPromotion INT,
    AverageAttrition TINYINT,
    IncomeGroups VARCHAR(20)
);

-- KPI 1 Average Attrition rate for all Departments
select Department, count(*) as Total_Employees, SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS AttritionCount, CONCAT(ROUND((SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0) / COUNT(*),2),'%') AS Average_Attrition from master_table 
group by Department
order by Average_Attrition desc;

-- KPI 2 Average hourly rate of Male Research Scientist
SELECT 
  AVG(HourlyRate) AS Average_Hourly_Rate
FROM 
  master_Table
WHERE 
  Gender = 'Male'
  AND JobRole = 'Research Scientist';

-- KPI 3 Attrition rate vs Monthly income stats
SELECT 
    IncomeGroups, 
    COUNT(*) AS TotalEmployees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS AttritionCount,
    CONCAT(
        ROUND(
            (SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0) / COUNT(*),
            2
        ),
        '%'
    ) AS AttritionRatePercent
FROM 
    master_table
GROUP BY 
    IncomeGroups
ORDER BY 
    AttritionRatePercent Desc;

-- KPI 4 Average working years for each Department
select  Department,round(avg(TotalWorkingYears),2) as AverageWorkingYears from master_table
group by department
order by AverageWorkingYears desc;

-- By job role
select  jobrole,round(avg(TotalWorkingYears),2) as AverageWorkingYears from master_table
group by jobrole
order by AverageWorkingYears desc;

-- By Gender
select  gender,round(avg(TotalWorkingYears),2) as AverageWorkingYears from master_table
group by gender
order by AverageWorkingYears desc;

-- By Attrition
select  attrition,round(avg(TotalWorkingYears),2) as AverageWorkingYears from master_table
group by attrition
order by AverageWorkingYears desc;

-- KPI 5 Job role vs Work life balance
select JobRole, avg(WorkLifeBalance) AS "Average Work-Life Balance" from master_table
group by JobRole
order by "Average Work-Life Balance" desc;

-- KPI 6 Attrition rate vs Year since last promotion relation
SELECT
    YearsSinceLastPromotion,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS attrition_yes,
    concat(ROUND(
        (SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0) / COUNT(*),
        2
    ),"%") AS attrition_rate_percent
FROM
    master_table
GROUP BY
    YearsSinceLastPromotion
ORDER BY
    YearsSinceLastPromotion;