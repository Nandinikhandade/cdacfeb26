USE hr1;

DELIMITER $$

CREATE FUNCTION to_get_emp_details(emp_id INT)
RETURNS VARCHAR(100)
DETERMINISTIC
BEGIN
    DECLARE full_name VARCHAR(100);
    SELECT CONCAT(first_name, ' ', last_name)
    INTO full_name
    FROM employees
    WHERE employee_id = emp_id;
    RETURN full_name;
END$$
DELIMITER ;

select to_get_emp_details(102);
select to_get_emp_details(102);

DELIMITER $$

CREATE FUNCTION to_get_annual_in (emp_id INT)
RETURNS decimal(7,1)
DETERMINISTIC
BEGIN
    DECLARE ann_inc decimal(7,1);
    SELECT Salary*12
    INTO ann_inc
    FROM employees
    WHERE employee_id = emp_id;
    RETURN ann_inc;
END$$
DELIMITER ;

DELIMITER $$


-- find numbe rof emp - by dept_id
CREATE FUNCTION to_get_emp_id (dept_id INT)
RETURNS int
DETERMINISTIC
BEGIN
    DECLARE number_of_emp int;
    SELECT count(*) into number_of_emp
    FROM employees where department_id =dept_id
    group by department_id;
    RETURN number_of_emp;
END$$
DELIMITER ;
select to_get_emp_id(90);

-- pass the empl_id and inrement in the salary


CREATE FUNCTION to_get_emp_id_incr (emp_id INT,incr decimal(8,2))
RETURNS decimal(10,2)
DETERMINISTIC
BEGIN
    DECLARE incr_sal decimal(10,2) ;
    SELECT salary+(salary*incre) into incr_sal
    FROM employees where employee_id =emp_id;
    return incr_sal;
END;;
$$
DELIMITER ;
select to_get_emp_id(90);
drop function

-- pass the empl-id and increment in the salary , fetch salary 
delimiter $$

create function to_get_emp_id_expr(join_date date)
returns varchar(100)
deterministic
begin
    declare yr_ex int;

    set yr_ex = timestampdiff(year, join_date, curdate());

    if yr_ex >= 10 then
        return concat(yr_ex, ' senior emp');
    elseif yr_ex >= 5 then
        return concat(yr_ex, ' mid level exp');
    else
        return concat(yr_ex, ' new join');
    end if;

end$$

delimiter ;



select to_get_emp_id_expr('1987-09-9');

select 
    department_id,
    group_concat(to_get_emp_id_expr(hire_date) separator '-') as hire_band
from employees
group by department_id;

-- Error Code: 1418. 
-- This function has none of DETERMINISTIC, 
-- NO SQL, or READS SQL DATA in 
-- its declaration and binary logging is 
-- enabled (you *might* want to use the less 
-- safe log_bin_trust_function_creators variable)
drop function to_get_emp_id_expr;

select hire_date into hire_dt from employees;

-- get department current budget 

delimiter $$
create function to_get_budegt(dep_id int)
returns decimal(10,2)
deterministic
begin
    declare total_budget decimal (10,2);
    select sum(salary) into total_budget
    from employees
    where department_id =dep_id;
    
    return total_budget;
    
end$$

delimiter ;
select to_get_budegt(20);

-- get department name and employee name

delimiter $$
create function to_get_detail_in()
returns varchar(100)
deterministic
begin
	declare emp_name varchar(100);
    declare dept_name varchar(100);
    select first_name,department_name
    into emp_name,dept_name
	from employees e
	join departments d
	on e.department_id = d.department_id
    limit 1;

	return concat(emp_name, ' - ' ,dept_name);
end$$
delimiter ;

select to_get_detail_in(100);

delimiter $$
create function to_get_details(emp_id int)
returns varchar(100)
deterministic
begin
    declare result varchar(100);

    select concat(e.first_name, ' - ', d.department_name)
    into result
    from employees e
    join departments d
    on e.department_id = d.department_id
    where e.employee_id = emp_id;

    return result;
end $$

delimiter ;

select to_get_details(100);

-- ---------------------------- 	PROCEDURE.   --------------------------------------

delimiter $$
create procedure read_all_emp()
deterministic
begin
	select * from employees;
end$$

delimiter ;

call read_all_emp();

-- without parameter
delimiter $$
create procedure read_by_dept_name()
deterministic
begin
	select first_name,department_name
	from employees e
	join departments d
	on e.department_id = d.department_id;
end$$

delimiter ;

call read_by_dept_name();

-- USING PARAMETER
delimiter $$
create procedure get_all_emp_using_iddetails(in emp_id int)
deterministic
begin
	select * from employees where employee_id=emp_id;
end$$

delimiter ;

call  get_all_emp_using_iddetails(100)

-- find employee id using department

delimiter $$
create procedure get_all_emp_using_dept(in dept_id int)
deterministic
begin
	select * from departments where department_id=dept_id;
end$$

delimiter ;

call  get_all_emp_using_dept(100)
delimiter $$
-- create procedure
create procedure insert_in_student(in st_id int, in s_n varchar(50),in m int)
begin
	insert into students values (st_id,s_n,m);
    end	$$
delimiter ;
call insert_in_student(11,'ABC',70);
select * from students;



delimiter $$
create procedure emp_detail_using_dept_name
(in emp_id int,out full_name varchar(50),out sal float(10,2), out dept_name varchar(50))
begin
	select concat(first_name,' ',last_name),
    salary, department_name into full_name, sal,dept_name
    from employees e
    join departments d
    on d.department_id=e.department_id
    where e.employee_id=emp_id;
end$$
delimiter ;
call emp_detail_using_dept_name(101,@full_name,@sal,@dept_name);
select @full_name as emp_name,@sal as salary,@dept_name as department_name;


delimiter $$
create procedure dept_name_city
(in dept_id int,out department_name_city varchar(50), out dept_name varchar(50),out c_name varchar(50))
begin
	select concat(first_name,' ',last_name),
    salary.department_name into full_name, sal,dept_name
    from employees e
    join departments d
    on d.department_id=e.department_id
    where e.employee_id=emp_id;
end$$
delimiter ;
call emp_detail_using_dept_name(101,@full_name,@sal,@dept_name);
select @full_name as emp_name,@sal as salary,@dept_name as department_name;





#################################

delimiter $$
create procedure emp_dep_inout(inout emp_id int,out dept_id int ,out full_name varchar(50))
begin
	select concat(first_name,' ',last_name),department_id into full_name,dept_id
    from employees where employee_id=emp-id;
end
$$
delimiter ;
set @emp_id=109;
call emp_dep_inout(@emp_id,@dept_id,@full_name);
select @emp_id as employee_id,@dept_id as dept_id ,@full_name as full_name;


-- ------------------------------------ VIEW -------------------------------------------
-- view
create view emp_name_dept as
select concat(first_name,' ', last_name)as full_name,
salary,
department_id
from employees;

select * from emp_name_dept;

create view emp_name_dept1 as
select distinct department_id,employee_id, (first_name,' ', last_name)as full_name,
salary,
department_id
from employees;-- tricky
-- distinct can not hold value  -- distinct does not work in view -- Error Code: 1241. Operand should contain 1 column(s)

select * from emp_name_dept1;

select * from employees;
update employees set first_name='ABC' where employee_id=100;





