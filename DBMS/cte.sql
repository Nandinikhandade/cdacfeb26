use hr1;
-- find regions where all countries have at least on location
select r.region_id,r.region_name
from regions r where 0<
all(select count(l.location_id) from countries c
left join locations l on c.country_id=l.country_id
);

select count(l.location_id) from countries c left join locations l on c.country_id=l.country_id;

-- employee eraning more than all employees in finance dept

select department_id from departments where department_name='Finance';

select first_name,salary,department_id from employees where salary
>all(select salary from employees where department_id
=(select department_id from departments where department_name ='Finance')
);

select department_id,department_name from departments d 
where exists
(select 1 from employees e where e.department_id=d.department_id);

select department_id,avg(salary) avg_sal
from employees
group by department_id
having avg(salary) > (select avg(salary) from employees);

select department_id,avg(salary) avg_sal
from employees
group by department_id;

select avg(salary) avg_sal from employees;

-- -------------------------------- CTE COMMON TABLE EXPRESSION ---------------------------------

with to_check_dept as(
select department_id from departments
where department_name ='Finance'
)
select first_name,salary
from employees e,to_check_dept t
where e.department_id=t.department_id;


with to_check_manager as(
select department_id,location_id,manager_id from departments
)
select distinct e.manager_id,first_name,salary
from employees e,to_check_manager t
where e.manager_id=t.manager_id;


with emp_grt_total_avg_sal as
(
	select avg(salary) avg_sal from employees
)
select first_name, salary,department_id
from employees, emp_grt_total_avg_Sal s where salary > s.avg_sal;

-- dept>5 emp
with more_5_emp as
(
	select count(employee_id)no_of ,department_id from employees
    group by department_id
)
select distinct m.department_id, m.no_of
from departments, more_5_emp m
where m.no_of > 5;

-- find the highest salary in each department
select max(salary),department_id from employees
group by department_id;


with abc as
(
	select max(salary)mx,department_id from employees
	group by department_id
)
select e.department_id,first_name,salary
from employees e join abc a
on e.department_id=a.department_id
and e.salary=a.mx;

with sal_band as(
	select first_name,salary,
    case
		when salary < 10000 then 'low salary'
        when salary >= 10000 and  salary < 15000 then 'mid range salary'
        when salary >= 15000 and salary <30000 then 'high range salary'
	else 'other'
    end as salary_band
    from employees
    )
select count(*),salary_band
from sal_band
group by salary_band;

-- find the employees who are earing more than their manager
-- cte - manager/salary
-- emp salar>manager salary

with mang_sal as(
select employee_id mng_id,first_name,salary,manager_id from employees
)
select e.first_name,e.salary,concat(m.first_name) as manger_name,m.salary 
from employees e
join mang_sal m
on m.mng_id=e.manager_id
where e.salary>m.salary;

-- find employee who earn more than vag sala and have been in the company more than the avh tenure
with avg_sal as
(select first_name, avg(salary) as sal_avg from employees),

yrs_exp as (
		select year(hire_date) h_date from employees
)
select first_name, sal_avg, h_date from 
avg_sal s join yrs_exp y
on y.salary > s .sal_avg;


show databases;


use movie_db;
show tables;


SHOW VARIABLES LIKE 'secure_file_priv';











