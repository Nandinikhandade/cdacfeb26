create database trigger_db;
use trigger_db;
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
create trigger new_insert_trigger
before insert on employee
for each row
begin 
if new.salary is null then set new.salary =50000.00 ;
end if;
end
$$
delimiter ;

insert into employee (employee_id, name, department_id) values(101,'nikita',10);
select * from employee;

delimiter $$
create trigger add_dept_id
before insert on employee
for each row
begin
if new.department_id is null then set new.department_id=1001;
end if;
end ;;
$$
delimiter ;
insert into employee (employee_id, name, salary) values(101,'dipali',100000);
insert into employee (employee_id, name ) values(101,'Arun');

alter table employee add column email varchar(50);

delimiter $$
create trigger new_trigger1
before insert on employee
for each row
begin 
if new.email not like '%@%' then signal sqlstate'45000'
set message_text='Invalid email type';
end if ;
end
$$
delimiter ;
insert into employee (employee_id, name,email ) values(101,'Arun','arunbamne');
insert into employee (employee_id, name,email ) values(101,'Arun','arunbamne@gmail.com');
select * from employee;
###########################################################################################################################
create table employee_log_tb(
employee_log_id int primary key auto_increment,
log_message varchar(255),
log_timestamp timestamp default current_timestamp
);

insert into employee (employee_id, name,email ) values(111,'Rudra','rudra@gmail.com');
select * from employee_log_tb;
delimiter $$
create trigger after_insert_demo
after insert on employee
for each row
begin
insert into employee_log_tb(log_message) values (concat('A new employee has been inserted with is',new.employee_id));
end ;;
$$
delimiter ;


#########################################################################################################################################

create table employee_email(
emp_id int primary key,
emp_email varchar(50),
emp_date timestamp default current_timestamp);

delimiter $$
create trigger demo1
after insert on employee
for each row
begin
insert into employee_email (emp_id,emp_email) values(new.employee_id,concat(lower(replace(new.name,' ','.')),
'@company.com'));
end
$$
delimiter ;
insert into employee (employee_id, name ) values(111,'janu');
select * from employee_email;
############################################################################################################################################

create table deleted_employee(
emp_id int,
name varchar(50),
salary int,
department_id int,
deleted_date varchar(100));

delimiter $$
create trigger delete_trigger_exp
before delete on employee
for each row
begin 
insert into deleted_employee(
emp_id,name,salary,department_id,deleted_date
) values(
old.employee_id,
old.name,
old.salary,
old.department_id,
user());
end
$$
delimiter ;
delete from employee where employee_id=111;
set sql_safe_updates=0;

select * from deleted_employee;
select * from employee;

##################################################################################################################################

use hr2;
delimiter $$
create trigger before_emp_delete
before delete on employees
for each row
begin
if datediff(mow(),old.HIRE_DATE)>3650 then signal sqlstate '45000' set 
message_text='cannot delete the employees has been with the company more than 10 years';
end if;
end ;;
$$
delimiter ;

select * from employees;
delete from employees where HIRE_DATE='1987-06-17';
drop trigger before_emp_delete;
#########################################################################################################################################3

-- AFTER DELETE
use trigger_db;

create table admin_notification(
motification_id int auto_increment primary key,
message varchar(255),
notification_type varchar(40),
created_at timestamp default current_timestamp
);

-- drop table admin_notification;

delimiter $$
create trigger deleted_emp_after
after delete on employee
for each row
begin
INSERT INTO admin_notification(message, notification_type)
VALUES (
    CONCAT('Employee ', OLD.name, ' (id:', OLD.employee_id, ')has been removed from the system'),
    'DELETE'
);
end;;
$$
delimiter ;
select * from employee;
drop trigger deleted_emp_after;
delete from employee where employee_id=2;
select * from admin_notification;

###############################################################################################################
-- UPDATE BEFORE

delimiter $$
create trigger update_before_trigger
before update on employee
for each row
begin
if new.salary < old.salary then 
signal sqlstate '45000'
set message_text='error: salary cannot be decreased';
end if;
if new.salary > (old.salary*1.20) then 
signal sqlstate '45000'
set message_text='error: salary increse cannot by 20%';
end if;
end
$$
delimiter ;
 
 select * from employee;
update employee set salary=10000 where employee_id=5;

drop trigger update_before_trigger;
##############################################################################################
# AFTER UPDATE 

delimiter $$
create trigger after_update_example
after update on employee
for each row
begin
if old.salary <> new.salary then
insert into salary_history (emp_id,first_name,old_salary,new_salary,department_id)
values(old.employee_id,old.name,new.salary,old.department_id);
end if;
end
$$
delimiter ;
drop trigger after_update_example;

select * from employee;
update employee set salary=400 where employee_id=4;
select * from salary_history;

