-- Platform:   StrataScratch
-- Problem:    Average Salaries (ID 9917)
-- Link:       <TODO: paste the exercise URL>
-- Difficulty: Easy
-- Techniques: CTE, GROUP BY, AVG, INNER JOIN
-- Dialect:    PostgreSQL
--
-- Task (in my words): for each employee, show department, first name,
-- salary and the average salary of their department.
--
-- Notes:
--   * Aggregate first (average per department in a CTE), then join it back
--     to the detail rows. A plain GROUP BY on employee would collapse them.

WITH department_salaries AS (
  SELECT
    department,
    AVG(salary) AS avg_dept_salary
  FROM employee
  GROUP BY department
)
SELECT
  e.department,
  e.first_name,
  e.salary,
  ds.avg_dept_salary
FROM employee AS e
INNER JOIN department_salaries AS ds
  ON e.department = ds.department;

-- ---------------------------------------------------------------
-- Alternative: window function (keeps all rows, no join needed)
-- ---------------------------------------------------------------
-- SELECT
--   department,
--   first_name,
--   salary,
--   AVG(salary) OVER (PARTITION BY department) AS avg_dept_salary
-- FROM employee;
