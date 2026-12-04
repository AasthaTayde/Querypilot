-- QueryPilot: insert synthetic sample data
-- Run as the MySQL root (admin) user. Safe to re-run: it empties the tables first.
-- All data is fictional.

USE querypilot_db;

SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE attendance;
TRUNCATE TABLE tasks;
TRUNCATE TABLE projects;
TRUNCATE TABLE employees;
TRUNCATE TABLE departments;
SET FOREIGN_KEY_CHECKS = 1;

-- ---------------------------------------------------------------
-- Departments
-- ---------------------------------------------------------------
INSERT INTO departments (department_id, department_name) VALUES
(1, 'Development'),
(2, 'Quality Assurance'),
(3, 'DevOps'),
(4, 'Human Resources'),
(5, 'Data Science');

-- ---------------------------------------------------------------
-- Employees (salary = annual INR; 8 LPA = 800000)
-- ---------------------------------------------------------------
INSERT INTO employees
(employee_id, employee_name, email, department_id, designation, salary, joining_date) VALUES
(1,  'Aarav Sharma',     'aarav.sharma@examplecorp.com',     1, 'Senior Software Engineer',   1500000, '2019-06-10'),
(2,  'Priya Nair',       'priya.nair@examplecorp.com',       1, 'Software Engineer',           900000, '2021-03-15'),
(3,  'Rohan Mehta',      'rohan.mehta@examplecorp.com',      1, 'Software Engineer',           750000, '2022-07-01'),
(4,  'Sneha Kulkarni',   'sneha.kulkarni@examplecorp.com',   1, 'Junior Developer',            500000, '2024-01-08'),
(5,  'Vikram Singh',     'vikram.singh@examplecorp.com',     1, 'Tech Lead',                  1800000, '2017-11-20'),
(6,  'Ananya Iyer',      'ananya.iyer@examplecorp.com',      1, 'Frontend Developer',          800000, '2022-09-12'),
(7,  'Karan Patel',      'karan.patel@examplecorp.com',      2, 'QA Lead',                    1100000, '2019-02-18'),
(8,  'Meera Joshi',      'meera.joshi@examplecorp.com',      2, 'QA Engineer',                 600000, '2022-05-23'),
(9,  'Rahul Verma',      'rahul.verma@examplecorp.com',      2, 'QA Engineer',                 550000, '2023-08-14'),
(10, 'Divya Reddy',      'divya.reddy@examplecorp.com',      2, 'Automation Tester',           700000, '2021-12-06'),
(11, 'Arjun Desai',      'arjun.desai@examplecorp.com',      3, 'DevOps Engineer',            1200000, '2020-04-27'),
(12, 'Neha Gupta',       'neha.gupta@examplecorp.com',       3, 'Cloud Engineer',             1000000, '2021-10-04'),
(13, 'Sanjay Rao',       'sanjay.rao@examplecorp.com',       3, 'Site Reliability Engineer',  1400000, '2019-09-30'),
(14, 'Pooja Bhatt',      'pooja.bhatt@examplecorp.com',      4, 'HR Manager',                 1300000, '2018-01-15'),
(15, 'Amit Kumar',       'amit.kumar@examplecorp.com',       4, 'HR Executive',                450000, '2023-06-19'),
(16, 'Kavya Menon',      'kavya.menon@examplecorp.com',      4, 'Recruiter',                   500000, '2024-03-11'),
(17, 'Ishaan Malhotra',  'ishaan.malhotra@examplecorp.com',  5, 'Data Scientist',             1600000, '2020-08-03'),
(18, 'Tanvi Shah',       'tanvi.shah@examplecorp.com',       5, 'ML Engineer',                1500000, '2021-05-17'),
(19, 'Harsh Pandey',     'harsh.pandey@examplecorp.com',     5, 'Data Analyst',                850000, '2022-11-28'),
(20, 'Riya Chopra',      'riya.chopra@examplecorp.com',      5, 'Junior Data Analyst',         600000, '2024-07-22');

-- ---------------------------------------------------------------
-- Projects
-- ---------------------------------------------------------------
INSERT INTO projects
(project_id, project_name, description, status, start_date, end_date) VALUES
(1, 'Customer Portal Revamp',     'Redesign of the customer-facing web portal.',          'In Progress', '2026-01-10', NULL),
(2, 'Mobile Banking App',         'Cross-platform mobile app for retail banking clients.', 'In Progress', '2026-03-01', NULL),
(3, 'Internal HR System',         'Employee records, leave, and onboarding system.',       'Completed',   '2025-02-01', '2025-09-30'),
(4, 'Data Analytics Dashboard',   'Dashboards and ML models for sales analytics.',         'In Progress', '2026-05-15', NULL),
(5, 'Cloud Migration',            'Migration of on-premise services to the cloud.',        'On Hold',     '2026-02-01', NULL),
(6, 'Chatbot Support Assistant',  'AI chatbot to assist with customer support queries.',   'Planned',     '2027-01-15', NULL);

-- ---------------------------------------------------------------
-- Tasks
-- ---------------------------------------------------------------
INSERT INTO tasks
(task_title, project_id, assigned_employee_id, priority, status, due_date) VALUES
-- Aarav (1): 4 pending
('Design REST API for portal',          1, 1, 'High',   'Pending',     '2026-12-15'),
('Implement authentication module',     1, 1, 'High',   'Pending',     '2026-12-20'),
('Optimize database queries',           2, 1, 'Medium', 'Pending',     '2026-12-28'),
('Write API documentation',             2, 1, 'Low',    'Pending',     '2027-01-05'),
('Set up project repository',           1, 1, 'Low',    'Completed',   '2026-01-20'),
-- Rohan (3): 5 pending
('Build login page UI',                 1, 3, 'High',   'Pending',     '2026-12-12'),
('Fix payment form validation',         2, 3, 'High',   'Pending',     '2026-12-18'),
('Integrate notification service',      2, 3, 'Medium', 'Pending',     '2026-12-22'),
('Refactor user profile component',     1, 3, 'Low',    'Pending',     '2027-01-08'),
('Add unit tests for services',         2, 3, 'Medium', 'Pending',     '2027-01-12'),
('Create landing page',                 1, 3, 'Medium', 'Completed',   '2026-03-10'),
-- Priya (2)
('Develop account summary screen',      2, 2, 'High',   'In Progress', '2026-12-10'),
('Implement transaction history API',   2, 2, 'Medium', 'Completed',   '2026-09-30'),
('Add pagination to listings',          1, 2, 'Low',    'Pending',     '2026-12-30'),
-- Sneha (4)
('Fix responsive layout bugs',          1, 4, 'Medium', 'In Progress', '2026-12-09'),
('Update footer links',                 1, 4, 'Low',    'Completed',   '2026-11-15'),
('Write sample test data scripts',      2, 4, 'Low',    'Pending',     '2027-01-10'),
-- Vikram (5)
('Review architecture design',          2, 5, 'High',   'Completed',   '2026-04-01'),
('Code review sprint 12',               1, 5, 'Medium', 'In Progress', '2026-12-08'),
-- Ananya (6)
('Build dashboard charts UI',           4, 6, 'High',   'In Progress', '2026-12-14'),
('Create reusable table component',     4, 6, 'Medium', 'Completed',   '2026-10-20'),
-- Karan (7)
('Prepare test plan for mobile app',    2, 7, 'High',   'Completed',   '2026-04-15'),
('Review regression suite',             1, 7, 'Medium', 'In Progress', '2026-12-11'),
-- Meera (8): exactly 3 pending
('Test payment flows',                  2, 8, 'High',   'Pending',     '2026-12-16'),
('Test login scenarios',                1, 8, 'Medium', 'Pending',     '2026-12-19'),
('Verify notification emails',          2, 8, 'Low',    'Pending',     '2027-01-06'),
('Smoke test release build',            1, 8, 'Medium', 'Completed',   '2026-11-20'),
-- Rahul (9)
('Execute cross-browser tests',         1, 9, 'Medium', 'In Progress', '2026-12-13'),
('Log defects for portal',              1, 9, 'Low',    'Completed',   '2026-10-05'),
-- Divya (10)
('Automate login test suite',           1, 10, 'High',  'Completed',   '2026-09-12'),
('Automate payment test suite',         2, 10, 'High',  'Pending',     '2026-12-21'),
-- Arjun (11): 4 pending
('Configure CI/CD pipeline',            1, 11, 'High',  'Pending',     '2026-12-14'),
('Set up staging environment',          2, 11, 'High',  'Pending',     '2026-12-17'),
('Plan cloud migration steps',          5, 11, 'Medium','Pending',     '2026-12-29'),
('Configure monitoring alerts',         2, 11, 'Medium','Pending',     '2027-01-09'),
('Provision test servers',              1, 11, 'Low',   'Completed',   '2026-02-25'),
-- Neha (12)
('Set up cloud storage buckets',        5, 12, 'Medium','In Progress', '2026-12-12'),
('Review cloud costs',                  5, 12, 'Low',   'Pending',     '2026-12-31'),
-- Sanjay (13)
('Improve system uptime reporting',     2, 13, 'High',  'In Progress', '2026-12-15'),
('Create incident runbook',             1, 13, 'Medium','Completed',   '2026-08-18'),
-- HR team (14, 15, 16)
('Design onboarding workflow',          3, 14, 'Medium','Completed',   '2025-06-30'),
('Finalize leave policy module',        3, 14, 'High',  'Completed',   '2025-08-15'),
('Enter employee records',              3, 15, 'Low',   'Completed',   '2025-05-20'),
('Test HR report generation',           3, 16, 'Medium','Completed',   '2025-09-10'),
-- Data Science team (17 to 20)
('Build churn prediction model',        4, 17, 'High',  'In Progress', '2026-12-20'),
('Evaluate model accuracy',             4, 17, 'Medium','Pending',     '2027-01-07'),
('Train recommendation model',          4, 18, 'High',  'In Progress', '2026-12-18'),
('Deploy model API',                    4, 18, 'High',  'Pending',     '2027-01-15'),
('Clean sales dataset',                 4, 19, 'Medium','Completed',   '2026-09-25'),
('Create weekly KPI report',            4, 19, 'Low',   'Pending',     '2026-12-26'),
('Prepare data dictionary',             4, 20, 'Low',   'In Progress', '2026-12-09'),
-- Unassigned task
('Collect chatbot requirements',        6, NULL,'Medium','Pending',    '2027-01-20');

-- ---------------------------------------------------------------
-- Attendance: every weekday of the last 60 days, every employee.
-- 'rn' = the weekday number within each month (1st working day = 1, ...),
-- which lets us plant a known number of absences in ANY month.
-- ---------------------------------------------------------------
INSERT INTO attendance (employee_id, attendance_date, attendance_status)
WITH RECURSIVE days AS (
    SELECT CURDATE() - INTERVAL 60 DAY AS d
    UNION ALL
    SELECT d + INTERVAL 1 DAY FROM days WHERE d < CURDATE() - INTERVAL 1 DAY
),
workdays AS (
    SELECT d,
           ROW_NUMBER() OVER (PARTITION BY YEAR(d), MONTH(d) ORDER BY d) AS rn
    FROM days
    WHERE WEEKDAY(d) < 5
)
SELECT e.employee_id,
       w.d,
       CASE
           WHEN e.employee_id = 9  AND w.rn IN (2, 5, 8, 11, 14)  THEN 'Absent'   -- 5 per month
           WHEN e.employee_id = 15 AND w.rn IN (3, 7, 12, 18, 20) THEN 'Absent'   -- 5 per month
           WHEN e.employee_id = 3  AND w.rn IN (4, 9, 13, 17)     THEN 'Absent'   -- 4 per month
           WHEN e.employee_id = 12 AND w.rn IN (5, 10, 16)        THEN 'Absent'   -- exactly 3
           WHEN e.employee_id = 6  AND w.rn IN (6, 15)            THEN 'Absent'   -- 2
           WHEN e.employee_id = 20 AND w.rn IN (8, 19)            THEN 'Absent'   -- 2
           WHEN e.employee_id IN (2, 10, 14) AND w.rn IN (7, 14)  THEN 'Leave'
           WHEN e.employee_id IN (4, 16)     AND w.rn = 11        THEN 'Half Day'
           ELSE 'Present'
       END
FROM workdays w
CROSS JOIN employees e;