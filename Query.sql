WITH RankedEmployees AS (
    -- Rank employees by salary within each department
    SELECT e.emp_id, e.name, e.dept_id, e.salary,
           RANK() OVER (PARTITION BY e.dept_id ORDER BY e.salary DESC) AS salary_rank
    FROM Employees e
),
DeptAvg AS (
    -- Average salary per department
    SELECT dept_id, AVG(salary) AS avg_salary
    FROM Employees
    GROUP BY dept_id
),
NoDeptEmployees AS (
    -- Employees without a department (Anti JOIN)
    SELECT e.emp_id, e.name
    FROM Employees e
    LEFT JOIN Departments d ON e.dept_id = d.dept_id
    WHERE d.dept_id IS NULL
),
SelfComparison AS (
    -- Compare employees in the same department (Self JOIN)
    SELECT e1.name AS emp1_name, e2.name AS emp2_name,
           e1.dept_id, e1.salary - e2.salary AS salary_diff
    FROM Employees e1
    JOIN Employees e2 ON e1.dept_id = e2.dept_id
    WHERE e1.emp_id <> e2.emp_id
)
-- Final SELECT combining everything
SELECT re.name AS ranked_emp,
       re.salary_rank,
       da.avg_salary,
       nd.name AS no_dept_emp,
       sc.emp1_name, sc.emp2_name, sc.salary_diff,
       d.dept_name
FROM RankedEmployees re
LEFT JOIN DeptAvg da ON re.dept_id = da.dept_id
LEFT JOIN NoDeptEmployees nd ON re.emp_id = nd.emp_id
LEFT JOIN SelfComparison sc ON re.name = sc.emp1_name
FULL OUTER JOIN Departments d ON re.dept_id = d.dept_id;
