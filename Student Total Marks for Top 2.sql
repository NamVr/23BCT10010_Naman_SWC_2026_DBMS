CREATE TABLE StudentTop2 (
	sname VARCHAR(1),
	sid VARCHAR(1),
	marks INT
);

INSERT INTO StudentTop2 (sname, sid, marks) VALUES 
('A', 'X', 75),
('A', 'Y', 75),
('A', 'Z', 80),
('B', 'X', 90),
('B', 'Y', 91),
('B', 'Z', 75);

SELECT sname,
       MAX(marks) +
       (
           SELECT MAX(marks)
           FROM StudentTop2 t2
           WHERE t2.sname = t1.sname
             AND t2.marks < MAX(t1.marks)
       ) AS TotalMarks
FROM StudentTop2 t1
GROUP BY sname
ORDER BY sname;