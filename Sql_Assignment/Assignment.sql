3. sum:  Retrieve the names and ages of employees who have taken more than 10 days of vacation in the last year.
Employees (employee_id, name, age)
vacations(employee_id, vacation_date, duration_days)

solution:
select e.name, e.age 
From Employees e
Join Vacations v  on e.employee_id = v.employee_id
Where v.vacation_date >= Date_sub(curdate(), Interval 1 year)
group by e.employee_id, e.name, e.age
having sum(v.duration_days) > 10;


4. sum: List the projects along with their respective department names and project heads.
Projects(project_id, project_name, department_id, project_head_id)
departments(department_id, department_name)
Employees(employee_id, name)

select
   p.project_name,
   d.department_name,n
   e.name AS project_head
   from Projects p
   join departments d ON p.department_id = d.department_id
   Join Employees e ON p.project_head_id = e.employee_id;

5.  Find the total salary expenditure for each department.

Employees(employee_id, name, department_id, salary)
Departments(department_id, department_name)

SELECT 
    d.department_name, 
    SUM(e.salary) AS total_salary_expenditure
FROM Employees e
JOIN Departments d ON e.department_id = d.department_id
GROUP BY d.department_name;

6. Identify employees who have not received any salary increase in the past year.

SalaryHistory(employee_id, salary, change_date)

Employees(employee_id, name)

SELECT e.name
FROM Employees e
LEFT JOIN SalaryHistory s ON e.employee_id = s.employee_id
WHERE s.change_date >= DATE_SUB(CURDATE(), INTERVAL 1 YEAR)
GROUP BY e.employee_id, e.name
HAVING COUNT(s.salary) = 1 AND MIN(salary) = MAX(salary);


7.Get the details of employees who are working on projects with a budget greater than $100000.

Employees(employee_id, name)

Projects(project_id, project_name, budget)

EmployeeProjects(employee_id, project_id)

SELECT e.*
FROM Employees e
JOIN EmployeeProjects ep ON e.employee_id = ep.employee_id
JOIN Projects p ON ep.project_id = p.project_id
WHERE p.budget > 100000;

8.  List the names of employees along with their department names and salary amounts.   

Employees(employee_id, name, department_id, salary)

Departments(department_id, department_name)

SELECT 
    e.name AS employee_name, 
    d.department_name, 
    e.salary
FROM Employees e
JOIN Departments d ON e.department_id = d.department_id;


9.Find the top 5 highest-paid employees in the company.

Employees(employee_id, name, salary)

SELECT name, salary
FROM Employees
ORDER BY salary DESC
LIMIT 5;

10. Retrieve the names of employees who have taken more than 15 days of vacation in the last six months.

Employees(employee_id, name)

Vacations(employee_id, vacation_date, duration_days)

SELECT e.name
FROM Employees e
JOIN Vacations v ON e.employee_id = v.employee_id
WHERE v.vacation_date >= DATE_SUB(CURDATE(), INTERVAL 6 MONTH)
GROUP BY e.employee_id, e.name
HAVING SUM(v.duration_days) > 15;
