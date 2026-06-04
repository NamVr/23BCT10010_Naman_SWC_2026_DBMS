/*CREATE TABLE dept_scores_tbl
(
    eid INT,
    dept VARCHAR(10),
    scores NUMERIC(5,2)
);
INSERT INTO dept_scores_tbl
VALUES
(1, 'D1', 1),
(2, 'D1', 5.28),
(3, 'D1', 4),
(4, 'D2', 8),
(5, 'D1', 2.5),
(6, 'D2', 7),
(7, 'D3', 9),
(8, 'D4', 10.2);

SELECT * from dept_scores_tbl;*/

-----------------------------------------

-- METHOD 1

SELECT A.EID, B.DEPT, B.MAX_SCORE
FROM dept_scores_tbl AS A
JOIN
	(
		SELECT DEPT, MAX(SCORES) AS MAX_SCORE
		FROM dept_scores_tbl GROUP BY DEPT
	) AS B
ON A.DEPT = B.DEPT;

-- METHOD 2

UPDATE dept_scores_tbl AS A
SET SCORES = (
	SELECT MAX(B.SCORES)
	FROM dept_scores_tbl AS B
	WHERE A.DEPT = B.DEPT
);

SELECT * FROM dept_scores_tbl;