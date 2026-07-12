-- 1. what is the total number of employees in the company?
select count(*) as total_employees 
from hrdata;

-----------------------------------------------------

-- 2. what is the total number of attritions?
select count(active_employee) as total_attritions
from hrdata
where active_employee = '0';

------------------------------------------------------

-- 3. what is the overall attrition rate percentage?
with t1 as (
    select count(*) as total_employees
    from hrdata
),
t2 as (
    select count(*) as total_attritions
    from hrdata
    where active_employee = '0'
)
select (100 * total_attritions / total_employees) || '%' as attrition_rate
from t1, t2;

------------------------------------------------------

-- 4. what is the total number of currently active employees?
select count(*) as active_employees
from hrdata
where active_employee = '1'; 

------------------------------------------------------

-- 5. what is the average age of employees in the company?
select round(avg(age), 0) as average_age
from hrdata;

------------------------------------------------------

-- 6. what is the attrition count and its percentage (share) across different departments?
select 
    department,
    count(*) as attrition_by_department,
    round(count(*) * 100.0 / (select count(*) from hrdata where active_employee = '0'), 1) as dept_attrition_pct
from hrdata
where active_employee = '0' 
group by department
order by count(*) desc;

------------------------------------------------------

-- 7. what is the distribution of employees across different ages?
select age, count(*) as number_of_employees
from hrdata
group by age 
order by age; 

------------------------------------------------------

-- 8. which education fields have the highest number of attritions?
select education_field, count(*) as attrition_by_education_field
from hrdata
where active_employee = '0'
group by education_field
order by count(*) desc;

------------------------------------------------------

-- 9. what is the attrition distribution and percentage by gender within each age band?
select 
    age_band,
    gender,
    count(*) as number_of_attrition,
    round(100.0 * count(*) / sum(count(*)) over (partition by age_band), 1) as attrition_pct
from hrdata
where active_employee = '0'
group by age_band, gender
order by age_band;

------------------------------------------------------

-- 10. how is job satisfaction distributed across different job roles? (pivot/matrix table)
create extension if not exists tablefunc;

select *
from crosstab(
'select job_role, job_satisfaction, sum(employee_count)
from hrdata
group by job_role, job_satisfaction
order by job_role, job_satisfaction'
) as ct(job_role varchar(50), one numeric, two numeric, three numeric, four numeric)
order by job_role;
