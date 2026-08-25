CREATE DATABASE pick_n_steal;

USE pick_n_steal;

CREATE TABLE employees (
    employee_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    position VARCHAR(50),
    salary DECIMAL(10,2)
);

INSERT INTO employees
(first_name, last_name, email, position, salary)
VALUES
('John','Smith','john@gmail.com','Manager',25000),
('Sarah','Jones','sarah@gmail.com','Cashier',12000),
('David','Brown','david@gmail.com','Stock Controller',18000),
('Emily','Williams','emily@gmail.com','Supervisor',22000),
('Michael','Taylor','michael@gmail.com','Cleaner',9000);

CREATE TABLE departments (
    department_id INT AUTO_INCREMENT PRIMARY KEY,
    department_name VARCHAR(100),
    location VARCHAR(100)
);

ALTER TABLE employees
ADD department_id INT;

ALTER TABLE employees
DROP COLUMN department;

ALTER TABLE employees
ADD CONSTRAINT fk_department
FOREIGN KEY (department_id)
REFERENCES departments(department_id);

INSERT INTO departments
(department_name, location)

VALUES
('Sales','South Africa'),
('Finance','South Africa'),
('Marketing','Namibia'),
('HR','Botswana');

UPDATE employees
SET department_id = 1
WHERE employee_id = 1;


