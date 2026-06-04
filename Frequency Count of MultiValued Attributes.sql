-- Frequency Count of Multi Valued Attributes.

CREATE TABLE MVA_tbl (
	COL1 INT,
	COL2 VARCHAR(50)
);

INSERT INTO MVA_tbl VALUES 
(1, 'A, B, C'),
(2, 'A, B'),
(3, 'A');

SELECT COL1, value
FROM MVA_tbl
CROSS APPLY STRING_SPLIT(COL2, ',');