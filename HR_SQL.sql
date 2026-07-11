select count(*) from hrdata as total_rmployees

-----------------------------------------------------

select count(active_employee) as total_attritions
from hrdata
where active_employee='0'

------------------------------------------------------
with T1 as  (select count(*) as Total_employees
from hrdata
),
T2 as (select count(*) as Total_attritions
from hrdata
where active_employee='0'
)

select (100*Total_attritions/Total_employees)||'%' as attrition_rate
from T1,T2 
------------------------------------------------------

select count (*)as Active_employees
from hrdata
where active_employee='1' 

------------------------------------------------------

select round(avg(age),0) as average_age
from hrdata

------------------------------------------------------

select department,count(*) as attrition_by_department,round(count(*)*100.0/(select count(*) from hrdata where active_employee='0'),1)  as dept_attrition_pct
from hrdata
where active_employee='0' 
group by department
order by count(*) desc

------------------------------------------------------

select age,count(*) as number_of_employees
from hrdata
group by age 
order by age 

------------------------------------------------------

select education_field,count(*) as attrition_by_education_field
from hrdata
where active_employee='0'
group by education_field
order by count(*) desc

------------------------------------------------------

select age_band,gender,count(*) as number_of_attrition,round(100.0*count(*)/sum(count(*)) over (partition by age_band),1) as attrition_pct
from hrdata
where active_employee='0'
group by age_band,gender
order by age_band

------------------------------------------------------

CREATE  EXTENSION IF NOT EXISTS  tablefunc;

SELECT *
FROM crosstab(
  'SELECT job_role, job_satisfaction, sum(employee_count)
   FROM hrdata
   GROUP BY job_role, job_satisfaction
   ORDER BY job_role, job_satisfaction'
	) AS ct(job_role varchar(50), one numeric, two numeric, three numeric, four numeric)
ORDER BY job_role;




