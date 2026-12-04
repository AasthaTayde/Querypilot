-- QueryPilot: create tables
-- Run as the MySQL root (admin) user.

USE querypilot_db;

-- Drop in reverse dependency order so the script can be re-run safely
DROP TABLE IF EXISTS attendance;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
    department_id   INT AUTO_INCREMENT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE employees (
    employee_id   INT AUTO_INCREMENT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    email         VARCHAR(150) NOT NULL UNIQUE,
    department_id INT NOT NULL,
    designation   VARCHAR(100) NOT NULL,
    salary        DECIMAL(10,2) NOT NULL COMMENT 'Annual salary in INR (8 LPA = 800000)',
    joining_date  DATE NOT NULL,
    CONSTRAINT fk_employees_department
        FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

CREATE TABLE projects (
    project_id   INT AUTO_INCREMENT PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    description  TEXT,
    status       ENUM('Planned', 'In Progress', 'Completed', 'On Hold') NOT NULL,
    start_date   DATE NOT NULL,
    end_date     DATE NULL
);

CREATE TABLE tasks (
    task_id              INT AUTO_INCREMENT PRIMARY KEY,
    task_title           VARCHAR(200) NOT NULL,
    project_id           INT NOT NULL,
    assigned_employee_id INT NULL,
    priority             ENUM('Low', 'Medium', 'High') NOT NULL,
    status               ENUM('Pending', 'In Progress', 'Completed') NOT NULL,
    due_date             DATE NULL,
    CONSTRAINT fk_tasks_project
        FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_tasks_employee
        FOREIGN KEY (assigned_employee_id) REFERENCES employees(employee_id)
);

CREATE TABLE attendance (
    attendance_id     INT AUTO_INCREMENT PRIMARY KEY,
    employee_id       INT NOT NULL,
    attendance_date   DATE NOT NULL,
    attendance_status ENUM('Present', 'Absent', 'Leave', 'Half Day') NOT NULL,
    CONSTRAINT fk_attendance_employee
        FOREIGN KEY (employee_id) REFERENCES employees(employee_id),
    CONSTRAINT uq_attendance_employee_date
        UNIQUE (employee_id, attendance_date)
);