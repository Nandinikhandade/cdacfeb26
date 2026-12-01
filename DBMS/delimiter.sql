create database triggerss;
use triggerss ;

CREATE TABLE salary_history (
    emp_id INT,
    first_name VARCHAR(50),
    old_salary DECIMAL(10, 2),
    new_salary DECIMAL(10, 2),
    department_id INT
);


CREATE TABLE employee (
  employee_id INT,
  name VARCHAR(50),
  salary FLOAT,
  department_id INT
);


INSERT INTO employee (employee_id, name, salary, department_id)
VALUES
  (1, 'John Smith', 50000.0, 101),
  (2, 'Jane Doe', 60000.0, 102),
  (3, 'Bob Johnson', 55000.0, 101),
  (4, 'Mary Brown', 65000.0, 103),
  (5, 'Tom Davis', 70000.0, 102);

delimiter $$
create trigger before_insert_into_employee
before insert on employee
for each row
begin
	-- new === this take new value 
    -- old == this take old vvalues in the table
    if new.salary is null then
		set new.salary=15000.0;
	end if;
    
end;;
$$
delimiter ;
INSERT INTO employee (employee_id, name,  department_id)
VALUES(6, 'Karen Smith', 101);

select * from employee;

delimiter $$
create trigger before_insert_into_employee_eg2
before insert on employee
for each row
begin
	
    if new.department_id is null then
		set new.department_id=100;
	end if;
    
end;;
$$
delimiter ;


delimiter $$
create trigger before_insert_into_employee_eg3
before insert on employee
for each row
begin
	
    if new.email not like '%@%' then
		signal SQLSTATE '45000'
			set message_text="Invalid email type";
        
	end if;
    
end;;
$$
delimiter ;
INSERT INTO employese (employee_id, name)
VALUES(7, ' Will Smith');

INSERT INTO `employees` (`EMPLOYEE_ID`, `FIRST_NAME`, `LAST_NAME`, `EMAIL`, `PHONE_NUMBER`, `HIRE_DATE`, `JOB_ID`, `SALARY`, `COMMISSION_PCT`, `MANAGER_ID`, `DEPARTMENT_ID`) VALUES
('1001', 'Steven', 'King', 'SKING', '515.123.4567', '1987-06-17', 'AD_PRES', '24000.00', '0.00', '0', '90');


-- create admin notification table

create table admin_notification(
	notification_id int auto_increment primary key,
    message varchar(285),
    notification_type varchar(50),
    created_at timestamp default current_timestamp);
delete from employee_1 
