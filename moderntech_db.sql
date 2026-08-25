DROP DATABASE IF EXISTS modern_tech_hr;
CREATE DATABASE modern_tech_hr;
USE modern_tech_hr;

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS payroll_records;
DROP TABLE IF EXISTS attendance_records;
DROP TABLE IF EXISTS time_off_requests;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS employees;

SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE employees (
    id VARCHAR(10) PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone VARCHAR(30),
    department VARCHAR(100) NOT NULL,
    position VARCHAR(100) NOT NULL,
    hire_date DATE NOT NULL,
    salary DECIMAL(12,2) NOT NULL,
    employment_type ENUM('Full-time', 'Part-time', 'Contract', 'Temporary', 'Intern') NOT NULL,
    status ENUM('active', 'inactive', 'terminated', 'on_leave') NOT NULL DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    full_name VARCHAR(200) NOT NULL,
    role VARCHAR(100) NOT NULL,
    employee_id VARCHAR(10) NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_users_employee
        FOREIGN KEY (employee_id) REFERENCES employees(id)
        ON DELETE SET NULL
        ON UPDATE CASCADE
);

CREATE TABLE attendance_records (
    id VARCHAR(10) PRIMARY KEY,
    employee_id VARCHAR(10) NOT NULL,
    employee_name VARCHAR(200) NOT NULL,
    attendance_date DATE NOT NULL,
    check_in TIME NULL,
    check_out TIME NULL,
    hours_worked DECIMAL(5,2) NOT NULL DEFAULT 0,
    status ENUM('present', 'absent', 'late', 'half-day', 'leave') NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_attendance_employee
        FOREIGN KEY (employee_id) REFERENCES employees(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT uq_employee_date UNIQUE (employee_id, attendance_date)
);

CREATE TABLE payroll_records (
    id VARCHAR(10) PRIMARY KEY,
    employee_id VARCHAR(10) NOT NULL,
    employee_name VARCHAR(200) NOT NULL,
    payroll_month VARCHAR(20) NOT NULL,
    payroll_year INT NOT NULL,
    base_salary DECIMAL(12,2) NOT NULL,
    hours_worked DECIMAL(6,2) NOT NULL DEFAULT 0,
    overtime_hours DECIMAL(6,2) NOT NULL DEFAULT 0,
    bonus DECIMAL(12,2) NOT NULL DEFAULT 0,
    deductions DECIMAL(12,2) NOT NULL DEFAULT 0,
    net_salary DECIMAL(12,2) NOT NULL,
    status ENUM('pending', 'processed', 'paid', 'cancelled') NOT NULL DEFAULT 'pending',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_payroll_employee
        FOREIGN KEY (employee_id) REFERENCES employees(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT uq_employee_pay_period UNIQUE (employee_id, payroll_month, payroll_year)
);

CREATE TABLE time_off_requests (
    id VARCHAR(10) PRIMARY KEY,
    employee_id VARCHAR(10) NOT NULL,
    employee_name VARCHAR(200) NOT NULL,
    type ENUM('sick', 'personal', 'vacation', 'other') NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    days INT NOT NULL,
    reason VARCHAR(255) NOT NULL,
    status ENUM('pending', 'approved', 'rejected', 'cancelled') NOT NULL DEFAULT 'pending',
    submitted_date DATE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_timeoff_employee
        FOREIGN KEY (employee_id) REFERENCES employees(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE INDEX idx_employees_department ON employees(department);
CREATE INDEX idx_employees_status ON employees(status);
CREATE INDEX idx_attendance_employee_id ON attendance_records(employee_id);
CREATE INDEX idx_attendance_date ON attendance_records(attendance_date);
CREATE INDEX idx_payroll_employee_id ON payroll_records(employee_id);
CREATE INDEX idx_payroll_period ON payroll_records(payroll_month, payroll_year);
CREATE INDEX idx_timeoff_employee_id ON time_off_requests(employee_id);
CREATE INDEX idx_timeoff_status ON time_off_requests(status);

INSERT INTO employees (
    id, first_name, last_name, email, phone, department, position, hire_date, salary, employment_type, status
) VALUES
('EMP001', 'Sibongile', 'Nkosi', 'sibongile.nkosi@moderntech.com', '+27 11 123 4001', 'Development', 'Software Engineer', '2015-01-01', 70000.00, 'Full-time', 'active'),
('EMP002', 'Lungile', 'Moyo', 'lungile.moyo@moderntech.com', '+27 11 123 4002', 'HR', 'HR Manager', '2013-01-01', 80000.00, 'Full-time', 'active'),
('EMP003', 'Thabo', 'Molefe', 'thabo.molefe@moderntech.com', '+27 11 123 4003', 'QA', 'Quality Analyst', '2018-01-01', 55000.00, 'Full-time', 'active'),
('EMP004', 'Keshav', 'Naidoo', 'keshav.naidoo@moderntech.com', '+27 11 123 4004', 'Sales', 'Sales Representative', '2020-01-01', 60000.00, 'Full-time', 'active'),
('EMP005', 'Zanele', 'Khumalo', 'zanele.khumalo@moderntech.com', '+27 11 123 4005', 'Marketing', 'Marketing Specialist', '2019-01-01', 58000.00, 'Full-time', 'active'),
('EMP006', 'Sipho', 'Zulu', 'sipho.zulu@moderntech.com', '+27 11 123 4006', 'Design', 'UI/UX Designer', '2016-01-01', 65000.00, 'Full-time', 'active'),
('EMP007', 'Naledi', 'Moeketsi', 'naledi.moeketsi@moderntech.com', '+27 11 123 4007', 'IT', 'DevOps Engineer', '2017-01-01', 72000.00, 'Full-time', 'active'),
('EMP008', 'Farai', 'Gumbo', 'farai.gumbo@moderntech.com', '+27 11 123 4008', 'Marketing', 'Content Strategist', '2021-01-01', 56000.00, 'Full-time', 'active'),
('EMP009', 'Karabo', 'Dlamini', 'karabo.dlamini@moderntech.com', '+27 11 123 4009', 'Finance', 'Accountant', '2018-01-01', 62000.00, 'Full-time', 'active'),
('EMP010', 'Fatima', 'Patel', 'fatima.patel@moderntech.com', '+27 11 123 4010', 'Support', 'Customer Support Lead', '2016-01-01', 58000.00, 'Full-time', 'active');

INSERT INTO users (
    username, password, full_name, role, employee_id
) VALUES
('admin', 'admin123', 'Lungile Moyo', 'HR Manager', 'EMP002');

INSERT INTO attendance_records (
    id, employee_id, employee_name, attendance_date, check_in, check_out, hours_worked, status
) VALUES
('ATT001', 'EMP001', 'Sibongile Nkosi', '2025-07-25', '08:55:00', '17:30:00', 8.50, 'present'),
('ATT002', 'EMP001', 'Sibongile Nkosi', '2025-07-26', NULL, NULL, 0.00, 'absent'),
('ATT003', 'EMP001', 'Sibongile Nkosi', '2025-07-27', '09:00:00', '17:30:00', 8.50, 'present'),
('ATT004', 'EMP001', 'Sibongile Nkosi', '2025-07-28', '09:00:00', '17:30:00', 8.50, 'present'),
('ATT005', 'EMP001', 'Sibongile Nkosi', '2025-07-29', '09:00:00', '17:30:00', 8.50, 'present'),

('ATT006', 'EMP002', 'Lungile Moyo', '2025-07-25', '08:45:00', '17:30:00', 8.75, 'present'),
('ATT007', 'EMP002', 'Lungile Moyo', '2025-07-26', '08:45:00', '17:30:00', 8.75, 'present'),
('ATT008', 'EMP002', 'Lungile Moyo', '2025-07-27', NULL, NULL, 0.00, 'absent'),
('ATT009', 'EMP002', 'Lungile Moyo', '2025-07-28', '08:45:00', '17:30:00', 8.75, 'present'),
('ATT010', 'EMP002', 'Lungile Moyo', '2025-07-29', '08:45:00', '17:30:00', 8.75, 'present'),

('ATT011', 'EMP003', 'Thabo Molefe', '2025-07-25', '09:00:00', '17:30:00', 8.50, 'present'),
('ATT012', 'EMP003', 'Thabo Molefe', '2025-07-26', '09:00:00', '17:30:00', 8.50, 'present'),
('ATT013', 'EMP003', 'Thabo Molefe', '2025-07-27', '09:00:00', '17:30:00', 8.50, 'present'),
('ATT014', 'EMP003', 'Thabo Molefe', '2025-07-28', NULL, NULL, 0.00, 'absent'),
('ATT015', 'EMP003', 'Thabo Molefe', '2025-07-29', '09:00:00', '17:30:00', 8.50, 'present'),

('ATT016', 'EMP004', 'Keshav Naidoo', '2025-07-25', NULL, NULL, 0.00, 'absent'),
('ATT017', 'EMP004', 'Keshav Naidoo', '2025-07-26', '09:00:00', '17:30:00', 8.50, 'present'),
('ATT018', 'EMP004', 'Keshav Naidoo', '2025-07-27', '09:00:00', '17:30:00', 8.50, 'present'),
('ATT019', 'EMP004', 'Keshav Naidoo', '2025-07-28', '09:00:00', '17:30:00', 8.50, 'present'),
('ATT020', 'EMP004', 'Keshav Naidoo', '2025-07-29', '09:00:00', '17:30:00', 8.50, 'present'),

('ATT021', 'EMP005', 'Zanele Khumalo', '2025-07-25', '09:00:00', '17:30:00', 8.50, 'present'),
('ATT022', 'EMP005', 'Zanele Khumalo', '2025-07-26', '09:00:00', '17:30:00', 8.50, 'present'),
('ATT023', 'EMP005', 'Zanele Khumalo', '2025-07-27', NULL, NULL, 0.00, 'absent'),
('ATT024', 'EMP005', 'Zanele Khumalo', '2025-07-28', '09:00:00', '17:30:00', 8.50, 'present'),
('ATT025', 'EMP005', 'Zanele Khumalo', '2025-07-29', '09:00:00', '17:30:00', 8.50, 'present'),

('ATT026', 'EMP006', 'Sipho Zulu', '2025-07-25', '09:00:00', '17:30:00', 8.50, 'present'),
('ATT027', 'EMP006', 'Sipho Zulu', '2025-07-26', '09:00:00', '17:30:00', 8.50, 'present'),
('ATT028', 'EMP006', 'Sipho Zulu', '2025-07-27', NULL, NULL, 0.00, 'absent'),
('ATT029', 'EMP006', 'Sipho Zulu', '2025-07-28', '09:00:00', '17:30:00', 8.50, 'present'),
('ATT030', 'EMP006', 'Sipho Zulu', '2025-07-29', '09:00:00', '17:30:00', 8.50, 'present'),

('ATT031', 'EMP007', 'Naledi Moeketsi', '2025-07-25', '08:30:00', '17:30:00', 9.00, 'present'),
('ATT032', 'EMP007', 'Naledi Moeketsi', '2025-07-26', '08:30:00', '17:30:00', 9.00, 'present'),
('ATT033', 'EMP007', 'Naledi Moeketsi', '2025-07-27', '08:30:00', '17:30:00', 9.00, 'present'),
('ATT034', 'EMP007', 'Naledi Moeketsi', '2025-07-28', NULL, NULL, 0.00, 'absent'),
('ATT035', 'EMP007', 'Naledi Moeketsi', '2025-07-29', '08:30:00', '17:30:00', 9.00, 'present'),

('ATT036', 'EMP008', 'Farai Gumbo', '2025-07-25', '09:00:00', '17:30:00', 8.50, 'present'),
('ATT037', 'EMP008', 'Farai Gumbo', '2025-07-26', NULL, NULL, 0.00, 'absent'),
('ATT038', 'EMP008', 'Farai Gumbo', '2025-07-27', '09:00:00', '17:30:00', 8.50, 'present'),
('ATT039', 'EMP008', 'Farai Gumbo', '2025-07-28', '09:00:00', '17:30:00', 8.50, 'present'),
('ATT040', 'EMP008', 'Farai Gumbo', '2025-07-29', '09:00:00', '17:30:00', 8.50, 'present'),

('ATT041', 'EMP009', 'Karabo Dlamini', '2025-07-25', '09:00:00', '17:30:00', 8.50, 'present'),
('ATT042', 'EMP009', 'Karabo Dlamini', '2025-07-26', '09:00:00', '17:30:00', 8.50, 'present'),
('ATT043', 'EMP009', 'Karabo Dlamini', '2025-07-27', '09:00:00', '17:30:00', 8.50, 'present'),
('ATT044', 'EMP009', 'Karabo Dlamini', '2025-07-28', NULL, NULL, 0.00, 'absent'),
('ATT045', 'EMP009', 'Karabo Dlamini', '2025-07-29', '09:00:00', '17:30:00', 8.50, 'present'),

('ATT046', 'EMP010', 'Fatima Patel', '2025-07-25', '09:00:00', '17:30:00', 8.50, 'present'),
('ATT047', 'EMP010', 'Fatima Patel', '2025-07-26', '09:00:00', '17:30:00', 8.50, 'present'),
('ATT048', 'EMP010', 'Fatima Patel', '2025-07-27', NULL, NULL, 0.00, 'absent'),
('ATT049', 'EMP010', 'Fatima Patel', '2025-07-28', '09:00:00', '17:30:00', 8.50, 'present'),
('ATT050', 'EMP010', 'Fatima Patel', '2025-07-29', '09:00:00', '17:30:00', 8.50, 'present');

INSERT INTO payroll_records (
    id, employee_id, employee_name, payroll_month, payroll_year, base_salary, hours_worked, overtime_hours, bonus, deductions, net_salary, status
) VALUES
('PAY001', 'EMP001', 'Sibongile Nkosi', 'July', 2025, 5833.33, 160.00, 0.00, 0.00, 500.00, 69500.00, 'paid'),
('PAY002', 'EMP002', 'Lungile Moyo', 'July', 2025, 6666.67, 150.00, 0.00, 0.00, 1000.00, 79000.00, 'paid'),
('PAY003', 'EMP003', 'Thabo Molefe', 'July', 2025, 4583.33, 170.00, 10.00, 0.00, 200.00, 54800.00, 'processed'),
('PAY004', 'EMP004', 'Keshav Naidoo', 'July', 2025, 5000.00, 165.00, 5.00, 0.00, 300.00, 59700.00, 'processed'),
('PAY005', 'EMP005', 'Zanele Khumalo', 'July', 2025, 4833.33, 158.00, 0.00, 0.00, 150.00, 57850.00, 'processed'),
('PAY006', 'EMP006', 'Sipho Zulu', 'July', 2025, 5416.67, 168.00, 8.00, 0.00, 200.00, 64800.00, 'paid'),
('PAY007', 'EMP007', 'Naledi Moeketsi', 'July', 2025, 6000.00, 175.00, 15.00, 0.00, 200.00, 71800.00, 'paid'),
('PAY008', 'EMP008', 'Farai Gumbo', 'July', 2025, 4666.67, 160.00, 0.00, 0.00, 0.00, 56000.00, 'pending'),
('PAY009', 'EMP009', 'Karabo Dlamini', 'July', 2025, 5166.67, 155.00, 0.00, 0.00, 500.00, 61500.00, 'processed'),
('PAY010', 'EMP010', 'Fatima Patel', 'July', 2025, 4833.33, 162.00, 2.00, 0.00, 250.00, 57750.00, 'pending');

INSERT INTO time_off_requests (
    id, employee_id, employee_name, type, start_date, end_date, days, reason, status, submitted_date
) VALUES
('TO001', 'EMP001', 'Sibongile Nkosi', 'sick', '2025-07-22', '2025-07-22', 1, 'Sick Leave', 'approved', '2025-07-22'),
('TO002', 'EMP001', 'Sibongile Nkosi', 'personal', '2024-12-01', '2024-12-01', 1, 'Personal', 'pending', '2024-11-25'),
('TO003', 'EMP002', 'Lungile Moyo', 'personal', '2025-07-15', '2025-07-15', 1, 'Family Responsibility', 'rejected', '2025-07-12'),
('TO004', 'EMP002', 'Lungile Moyo', 'vacation', '2024-12-02', '2024-12-02', 1, 'Vacation', 'approved', '2024-11-20'),
('TO005', 'EMP003', 'Thabo Molefe', 'sick', '2025-07-10', '2025-07-10', 1, 'Medical Appointment', 'approved', '2025-07-08'),
('TO006', 'EMP003', 'Thabo Molefe', 'personal', '2024-12-05', '2024-12-05', 1, 'Personal', 'pending', '2024-11-28'),
('TO007', 'EMP004', 'Keshav Naidoo', 'other', '2025-07-20', '2025-07-20', 1, 'Bereavement', 'approved', '2025-07-18'),
('TO008', 'EMP005', 'Zanele Khumalo', 'personal', '2024-12-01', '2024-12-01', 1, 'Childcare', 'pending', '2024-11-22'),
('TO009', 'EMP006', 'Sipho Zulu', 'sick', '2025-07-18', '2025-07-18', 1, 'Sick Leave', 'approved', '2025-07-17'),
('TO010', 'EMP007', 'Naledi Moeketsi', 'vacation', '2025-07-22', '2025-07-22', 1, 'Vacation', 'pending', '2025-07-15'),
('TO011', 'EMP008', 'Farai Gumbo', 'sick', '2024-12-02', '2024-12-02', 1, 'Medical Appointment', 'approved', '2024-12-01'),
('TO012', 'EMP009', 'Karabo Dlamini', 'personal', '2025-07-19', '2025-07-19', 1, 'Childcare', 'rejected', '2025-07-16'),
('TO013', 'EMP010', 'Fatima Patel', 'vacation', '2024-12-03', '2024-12-03', 1, 'Vacation', 'pending', '2024-11-25');

SELECT 
    e.id,
    CONCAT(e.first_name, ' ', e.last_name) AS employee_name,
    e.department,
    p.payroll_month,
    p.payroll_year,
    p.net_salary,
    p.status
FROM employees e
JOIN payroll_records p ON e.id = p.employee_id
ORDER BY e.id;

SELECT
    employee_id,
    employee_name,
    COUNT(*) AS total_days,
    SUM(CASE WHEN status = 'present' THEN 1 ELSE 0 END) AS present_days,
    SUM(CASE WHEN status = 'absent' THEN 1 ELSE 0 END) AS absent_days,
    SUM(hours_worked) AS total_hours
FROM attendance_records
GROUP BY employee_id, employee_name
ORDER BY employee_id;

INSERT INTO `modern_tech_solutions`.`departments` (`department_id`, `department_name`) VALUES ('1', 'Development');
INSERT INTO `modern_tech_solutions`.`departments` (`department_id`, `department_name`) VALUES ('2', 'Human Resources ');
INSERT INTO `modern_tech_solutions`.`departments` (`department_id`, `department_name`) VALUES ('3', 'QA');
INSERT INTO `modern_tech_solutions`.`departments` (`department_id`, `department_name`) VALUES ('4', 'Sales');
INSERT INTO `modern_tech_solutions`.`departments` (`department_id`, `department_name`) VALUES ('5', 'Marketing');
INSERT INTO `modern_tech_solutions`.`departments` (`department_id`, `department_name`) VALUES ('6', 'Design');
INSERT INTO `modern_tech_solutions`.`departments` (`department_id`, `department_name`) VALUES ('7', 'IT');
INSERT INTO `modern_tech_solutions`.`departments` (`department_id`, `department_name`) VALUES ('8', 'Finance');
INSERT INTO `modern_tech_solutions`.`departments` (`department_id`, `department_name`) VALUES ('9', 'Support');

