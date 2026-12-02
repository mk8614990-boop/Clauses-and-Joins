CREATE DATABASE IF NOT EXISTS employee_db;
USE employee_db;

DROP TABLE IF EXISTS Employees;
DROP TABLE IF EXISTS Department;
DROP TABLE IF EXISTS Location;

CREATE TABLE Department (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Location (
    location_id INT PRIMARY KEY,
    location_name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    Employee_name VARCHAR(50) NOT NULL,
    Gender ENUM('M', 'F') NOT NULL,
    Age INT NOT NULL,
    Hire_date DATE DEFAULT (CURRENT_DATE),
    Designation VARCHAR(100),
    Salary DECIMAL(10, 2),
    department_id INT,
    location_id INT,
    
    -- Table Constraints
    CONSTRAINT chk_emp_age CHECK (Age >= 18),
    CONSTRAINT fk_emp_department FOREIGN KEY (department_id) 
        REFERENCES Department(department_id) 
        ON UPDATE CASCADE 
        ON DELETE RESTRICT,
    CONSTRAINT fk_emp_location FOREIGN KEY (location_id) 
        REFERENCES Location(location_id) 
        ON UPDATE CASCADE 
        ON DELETE RESTRICT
);

INSERT INTO Department (department_id, department_name) VALUES
(1, 'Human Resources'),
(2, 'Finance'),
(3, 'Engineering'),
(4, 'Marketing'),
(5, 'Research & Development'); -- Intentionally 0 employees for LEFT JOIN & HAVING tests

INSERT INTO Location (location_id, location_name) VALUES
(1, 'New York'),
(2, 'San Francisco'),
(3, 'Chicago'),
(4, 'Austin'),
(5, 'Seattle'); -- Intentionally 0 employees for RIGHT JOIN test


INSERT INTO Employees (employee_id, Employee_name, Gender, Age, Hire_date, Designation, Salary, department_id, location_id) VALUES
(101, 'Aarav Patel',     'M', 32, '2015-06-15', 'Senior Analyst',      65000.00, 2, 1),
(102, 'Priya Sharma',    'F', 28, '2018-03-12', 'Data Analyst',        58000.00, 3, 2),
(103, 'Rohan Verma',     'M', 45, '2014-11-01', 'Finance Manager',     95000.00, 2, 1),
(104, 'Sneha Reddy',     'F', 26, '2018-05-20', 'Marketing Analyst',   52000.00, 4, 3),
(105, 'Vikram Malhotra', 'M', 38, '2017-09-10', 'System Architect',    88000.00, 3, 2),
(106, 'Ananya Iyer',     'F', 24, '2018-01-15', 'Junior Analyst',      48000.00, 2, 3),
(107, 'Rahul Mehta',     'M', 29, '2018-07-22', 'Data Engineer',       72000.00, 3, 4),
(108, 'Neha Kapoor',     'F', 27, '2018-09-05', 'HR Specialist',       45000.00, 1, 3),
(109, 'Kabir Singh',     'M', 34, '2015-04-18', 'Financial Analyst',   62000.00, 2, 1),
(110, 'Ishita Roy',      'F', 25, '2019-02-14', NULL,                  70000.00, 3, 4),
(111, 'Arjun Das',       'M', 40, '2013-08-30', 'HR Director',         85000.00, 1, 1);


SELECT DISTINCT 
    Salary
FROM Employees
ORDER BY Salary DESC;

SELECT 
    employee_id,
    Employee_name,
    Age AS Employee_Age,
    Salary AS Employee_Salary
FROM Employees;

SELECT 
    employee_id,
    Employee_name,
    Hire_date,
    Salary
FROM Employees
WHERE Salary > 50000 
  AND Hire_date < '2016-01-01';

SELECT 
    employee_id,
    Employee_name,
    Designation,
    Salary
FROM Employees
WHERE Designation IS NULL OR Designation = '';

UPDATE Employees
SET Designation = 'Data Scientist'
WHERE employee_id = 110;

SELECT 
    employee_id,
    Employee_name,
    Designation,
    Salary
FROM Employees
WHERE employee_id = 110;

SELECT 
    employee_id,
    Employee_name,
    department_id,
    Salary
FROM Employees
ORDER BY department_id ASC, Salary DESC;

SELECT 
    employee_id,
    Employee_name,
    Hire_date,
    Designation,
    Salary
FROM Employees
WHERE Hire_date BETWEEN '2018-01-01' AND '2018-12-31'
ORDER BY Hire_date ASC
LIMIT 5;

SELECT 
    d.department_name,
    SUM(e.Salary) AS Total_Finance_Salaries
FROM Employees e
INNER JOIN Department d ON e.department_id = d.department_id
WHERE d.department_name = 'Finance'
GROUP BY d.department_name;

SELECT 
    MIN(Age) AS Minimum_Age
FROM Employees;

SELECT 
    l.location_id,
    l.location_name,
    MAX(e.Salary) AS Maximum_Salary
FROM Location l
INNER JOIN Employees e ON l.location_id = e.location_id
GROUP BY l.location_id, l.location_name
ORDER BY l.location_id;

SELECT 
    Designation,
    ROUND(AVG(Salary), 2) AS Average_Salary,
    COUNT(employee_id) AS Employee_Count
FROM Employees
WHERE Designation LIKE '%Analyst%'
GROUP BY Designation
ORDER BY Average_Salary DESC;

SELECT 
    d.department_id,
    d.department_name,
    COUNT(e.employee_id) AS Total_Employees
FROM Department d
LEFT JOIN Employees e ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name
HAVING COUNT(e.employee_id) < 3
ORDER BY Total_Employees ASC;

SELECT 
    l.location_id,
    l.location_name,
    ROUND(AVG(e.Age), 1) AS Average_Female_Age,
    COUNT(e.employee_id) AS Female_Count
FROM Location l
INNER JOIN Employees e ON l.location_id = e.location_id
WHERE e.Gender = 'F'
GROUP BY l.location_id, l.location_name
HAVING AVG(e.Age) < 30
ORDER BY Average_Female_Age ASC;

SELECT 
    e.Employee_name,
    e.Designation,
    d.department_name
FROM Employees e
INNER JOIN Department d ON e.department_id = d.department_id
ORDER BY d.department_name, e.Employee_name;

SELECT 
    d.department_id,
    d.department_name,
    COUNT(e.employee_id) AS Total_Employees
FROM Department d
LEFT JOIN Employees e ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name
ORDER BY d.department_id;

SELECT 
    l.location_id,
    l.location_name,
    e.Employee_name
FROM Employees e
RIGHT JOIN Location l ON e.location_id = l.location_id
ORDER BY l.location_id, e.Employee_name;

SELECT 
    d.department_id,
    d.department_name,
    l.location_id,
    l.location_name
FROM Department d
CROSS JOIN Location l
ORDER BY d.department_id, l.location_id;


SELECT 
    e1.department_id,
    d.department_name,
    e1.Employee_name AS Employee_1,
    e2.Employee_name AS Employee_2
FROM Employees e1
INNER JOIN Employees e2 
    ON e1.department_id = e2.department_id 
   AND e1.employee_id < e2.employee_id
INNER JOIN Department d 
    ON e1.department_id = d.department_id
ORDER BY e1.department_id, e1.Employee_name, e2.Employee_name;

SELECT 
    employee_id,
    Employee_name,
    department_id,
    Salary,
    RANK() OVER (ORDER BY Salary DESC) AS Overall_Salary_Rank
FROM Employees
ORDER BY Overall_Salary_Rank;

SELECT 
    employee_id,
    Employee_name,
    department_id,
    Salary,
    DENSE_RANK() OVER (
        PARTITION BY department_id 
        ORDER BY Salary DESC
    ) AS Dept_Salary_Dense_Rank
FROM Employees
ORDER BY department_id ASC, Dept_Salary_Dense_Rank ASC;

SELECT 
    employee_id,
    Employee_name,
    department_id,
    Salary,
    SUM(Salary) OVER (
        PARTITION BY department_id 
        ORDER BY employee_id
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS Running_Total_Salary_By_Dept
FROM Employees
ORDER BY department_id ASC, employee_id ASC;
