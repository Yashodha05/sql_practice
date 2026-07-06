create database attendance_system;
USE attendance_system;
CREATE TABLE IF NOT EXISTS employee_details (
    emp_id VARCHAR(20) PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    department VARCHAR(50) NOT NULL,
    position VARCHAR(50) NOT NULL
);

CREATE TABLE IF NOT EXISTS employee_attendance (
	id int auto_increment unique ,
    emp_id VARCHAR(20) NOT NULL,
    name VARCHAR(100) NOT NULL,
    department VARCHAR(50) NOT NULL,
    position VARCHAR(50) NOT NULL,
    date DATE NOT NULL,
    login_time TIME,
    logout_time TIME,
    status VARCHAR(10),
    PRIMARY KEY (emp_id, date),  #-- Composite Primary Key
    FOREIGN KEY (emp_id) REFERENCES employee_details(emp_id)
);

INSERT INTO employee_details (emp_id, name, department, position) 
VALUES 
('119CS22063', 'Debaki', 'IT', 'Manager'),
('119CS22064', 'keerthana', 'HR', 'Assistant'),
('119CS22065', 'yashodha', 'Finance', 'Analyst'),
('119CS22028', 'madhu', 'Account', 'Head'),
('119CS22037', 'nithya', 'Software', 'Engineer');

-- Retrieve all records from the employee_details table
SELECT * FROM employee_details;
describe employee_details;
-- Retrieve all records from the employee_attendance table
SELECT * FROM employee_attendance;
-- Describe the structure of the employee_attendance table
DESCRIBE employee_attendance;
ALTER TABLE employee_details ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_attendance MODIFY COLUMN status VARCHAR(50);
