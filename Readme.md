# SQL Advanced Project

This project demonstrates advanced SQL concepts in one query:
- ROW_NUMBER / RANK
- Common Table Expressions (CTEs)
- Anti JOIN
- Self JOIN
- FULL OUTER JOIN

## Files
- `schema.sql` → Creates tables and inserts sample data.
- `query.sql` → Runs one big query combining all techniques.

## How to Run
1. Run `schema.sql` to set up tables and sample data.
2. Run `query.sql` to see the combined output.

## Sample Output
The query produces a table showing:
- Ranked employees by salary
- Department average salaries
- Employees without departments
- Salary differences between colleagues
- All departments included even if no employees are assigned


## Sample Output

| ranked_emp | salary_rank | avg_salary | no_dept_emp | emp1_name | emp2_name | salary_diff | dept_name | 
|------------|-------------|------------|-------------|-----------|-----------|-------------|-----------|
| Ivy        | 1           | NULL       | Ivy         | NULL      | NULL      | NULL        | NULL      |
| Jack       | 2           | NULL       | Jack        | NULL      | NULL      | NULL        | NULL      |
| Bob        | 1           | 55000      | NULL        | Bob       | Alice     | 10000       | HR        |
| Alice      | 2           | 55000      | NULL        | Alice     | Bob       | -10000      | HR        |
| Charlie    | 1           | 77500      | NULL        | Charlie   | David     | 5000        | IT        |
| David      | 2           | 77500      | NULL        | David     | Charlie   | -5000       | IT        |
| Eva        | 1           | 87500      | NULL        | Eva       | Frank     | 5000        | Finance   |
| Frank      | 2           | 87500      | NULL        | Frank     | Eva       | -5000       | Finance   |
| Grace      | 2           | 71000      | NULL        | Grace     | Hank      | -2000       | Marketing |
| Hank       | 1           | 71000      | NULL        | Hank      | Grace     | 2000        | Marketing |