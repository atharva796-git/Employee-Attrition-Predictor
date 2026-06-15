select Attrition, COUNT(*) as count
from employees
group by Attrition;


select EmployeeNumber, Age, Department, Attrition
from employees
where Attrition = 'Yes'
limit 10;


select Department, count(*) AS total, 
sum(case when Attrition = 'Yes' then 1 else 0 end) as left_count
from employees
group by Department;


select Department, count(*) AS total, 
sum(case when Attrition = 'Yes' then 1 else 0 end) as left_count,
round(((sum(case when Attrition = 'Yes' then 1 else 0 end)) * 100.0) / count(*), 2) as attrition_rate
from employees
group by Department;


--Overtime vs Attrition
select OverTime, Attrition, count(*) as Count
from employees
group by OverTime, Attrition
order by OverTime;


--Average income and tenure: leavers vs stayers
select Attrition, 
       round(avg(MonthlyIncome), 2) as avg_income,
	   round(avg(YearsAtCompany), 2) as avg_tenure
from employees
group by Attrition


--Job satisfaction amongst leavers
select JobSatisfaction, count(*) as Count
from employees
where Attrition = 'Yes'
group by JobSatisfaction
order by JobSatisfaction;



