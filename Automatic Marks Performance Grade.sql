CREATE TABLE student_tbl
(
    sno INT PRIMARY KEY,
    grades CHAR(1),
    marks INT
);
INSERT INTO student_tbl
VALUES
(1, 'A', 75),
(2, 'B', 30),
(3, 'C', 55),
(4, 'A', 60),
(5, 'D', 91),
(6, 'B', 19),
(7, 'G', 36),
(8, 'S', 65);

ALTER TABLE student_tbl
ADD COLUMN Performance_Grade VARCHAR(20)
GENERATED ALWAYS AS 
(
CASE
	WHEN Marks > 80 THEN 'Very Good'
	WHEN Marks > 70 THEN 'Good'
	WHEN Marks > 60 THEN 'Average'
	WHEN Marks > 50 THEN 'Bad'
	Else 'Fail'
END
)
STORED;

SELECT * FROM student_tbl;