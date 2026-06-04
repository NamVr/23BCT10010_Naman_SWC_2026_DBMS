-- Given the employee table, return the EMPID's of those employees whos salary is greater than their managers.

CREATE TABLE manager_salary_tbl (
EMPID INT,
ENAME VARCHAR(100),
SALARY INT,
MANAGERID INT
);

INSERT INTO manager_salary_tbl (EMPID, ENAME, SALARY, MANAGERID) VALUES
(1, 'Aman', 50000, NULL),
(2, 'Shreya', 40000, 1),
(3, 'Piyush', 70000, 1),
(4, 'Neha', 55000, NULL),
(5, 'Nitika', 65000, 4),
(6, 'Manish', 50000, 4);

SELECT A.EMPID, A.ENAME
FROM manager_salary_tbl AS A
WHERE SALARY > (
	SELECT B.SALARY
	FROM manager_salary_tbl AS B
	WHERE A.MANAGERID = B.EMPID
);