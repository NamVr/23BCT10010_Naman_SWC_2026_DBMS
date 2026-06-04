/** CREATE TABLE employee
(
    id INT,
    name VARCHAR(50),
    salary INT,
    department_id INT
);

CREATE TABLE department1
(
    id INT,
    dept_name VARCHAR(50)
);

INSERT INTO employee
VALUES
(1, 'JOE', 70000, 1),
(2, 'JIM', 90000, 1),
(3, 'HENRY', 80000, 2),
(4, 'SAM', 60000, 2),
(5, 'MAX', 90000, 1);

INSERT INTO department1
VALUES
(1, 'IT'),
(2, 'SALES'); **/

SELECT D.DEPT_NAME, E.NAME, E.SALARY
FROM employee E
JOIN department1 D
ON E.department_id = D.id
WHERE E.SALARY = (
	SELECT MAX(E2.SALARY)
	FROM employee E2
	WHERE E2.department_id = E.department_id
);