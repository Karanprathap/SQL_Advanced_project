-- Step 1: Create tables
CREATE TABLE Departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50),
    budget DECIMAL(12,2)
);

CREATE TABLE Employees (
    emp_id INT PRIMARY KEY,
    name VARCHAR(50),
    dept_id INT NULL,
    salary DECIMAL(12,2),
    performance_score INT,
    FOREIGN KEY (dept_id) REFERENCES Departments(dept_id)
);

-- Step 2: Insert sample departments
INSERT INTO Departments (dept_id, dept_name, budget) VALUES
(1, 'HR', 100000),
(2, 'IT', 250000),
(3, 'Finance', 200000),
(4, 'Marketing', 150000);

-- Step 3: Insert sample employees
INSERT INTO Employees (emp_id, name, dept_id, salary, performance_score) VALUES
(101, 'Alice', 1, 50000, 85),
(102, 'Bob', 1, 60000, 90),
(103, 'Charlie', 2, 80000, 88),
(104, 'David', 2, 75000, 70),
(105, 'Eva', 3, 90000, 95),
(106, 'Frank', 3, 85000, 80),
(107, 'Grace', 4, 70000, 78),
(108, 'Hank', 4, 72000, 82),
(109, 'Ivy', NULL, 65000, 75),   -- Employee without department
(110, 'Jack', NULL, 55000, 65);  -- Another employee without department