use hr;
-- 1.How can MySQL triggers be used to automatically update employee records when a department is changed?
DELIMITER $$

CREATE TRIGGER update_employee_department
AFTER UPDATE ON departments
FOR EACH ROW
BEGIN
    if old.department_id<> new.department_id then
    update employees set department_id=new.department_id
    where department_id=old.department_id;
    end if;
END$$

DELIMITER ;

UPDATE departments
SET department_id = 1170
WHERE department_id = 70;


select * from departments;
select * from employees;



-- 2. What MySQL trigger can be used to prevent an employee from being deleted if they are currently assigned to a department?
DELIMITER $$

CREATE TRIGGER delete_tri
BEFORE DELETE ON employees
FOR EACH ROW
BEGIN
    IF OLD.department_id IS NOT NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'You cannot delete employee assigned to a department';
    END IF;
END$$

DELIMITER ;
delete from employees where department_id=20;

drop trigger delete_tri;

-- How can a MySQL trigger be used to send an email notification to HR when an employee is hired or terminated?
create table hr_notifications (
id int auto_increment primary key,
    message varchar(255),
    created_at timestamp default current_timestamp
);

delimiter $$
create trigger hired_employee
after insert on employees
for each row
begin 
insert into hr_notifications (message) values(concat(new.employee_id,' ','New Employee hired'));
end
$$
delimiter ;

INSERT INTO employees 
(EMPLOYEE_ID, FIRST_NAME, LAST_NAME, EMAIL, PHONE_NUMBER, HIRE_DATE, JOB_ID, SALARY, COMMISSION_PCT, MANAGER_ID, DEPARTMENT_ID) 
VALUES
(209, 'nikita', 'rakhade', 'rakhad', '999.999.7777', '1987-11-02', 'IT_PRG', 77500.00, 0.00, 103, 60);

select * from employees;

delimiter $$
create trigger terminated_employee
after delete on employees
for each row
begin 
insert into hr_notifications (message) values(concat(old.employee_id,' ','Employee terminated'));
end
$$
delimiter ;
delete from employees where employee_id=209;

select * from hr_notifications;
drop trigger terminated_employee;
-- What MySQL trigger can be used to automatically assign a new employee to a department based on their job title?
-- How can a MySQL trigger be used to calculate and update the total salary budget for a department whenever a new employee is hired or their salary is changed?
-- What MySQL trigger can be used to enforce a maximum number of employees that can be assigned to a department?
-- How can a MySQL trigger be used to update the department manager whenever an employee under their supervision is promoted or leaves the company?
-- What MySQL trigger can be used to automatically archive the records of an employee who has been terminated or has left the company?

