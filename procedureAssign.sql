
--- procedure

set sql_safe_updates =0;
-- 1.Write a stored procedure to retrieve all employees from the Employees table for a given department ID.
delimiter $$
create procedure new_pro (in dept_id int)
begin
	select * from employees where department_id=dept_id;

end$$
delimiter ;
call new_pro(50);

-- 3.Develop a stored procedure that accepts an employee ID as an input parameter and increases the salary of that employee by a specified percentage.
delimiter $$
create procedure new1(in emp_id int,in percent_increase decimal(5,2))
begin
	update employees set salary = salary + (salary * percent_increase / 100)
    where employee_id = emp_id;
    end $$
delimiter ;
call new1(192,20);
select * from employees where employee_id=192;

###########################################################################################################





