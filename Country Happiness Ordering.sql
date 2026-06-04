/*CREATE TABLE tbl_happiness
(
    rankings INT,
    country VARCHAR(50)
);

INSERT INTO tbl_happiness (rankings, country)
VALUES
(1, 'Finland'),
(2, 'Denmark'),
(3, 'Iceland'),
(4, 'Israel'),
(5, 'Netherlands'),
(6, 'Sweden'),
(7, 'Norway'),
(126, 'India'),
(128, 'Sri Lanka');*/

SELECT Rankings, Country
FROM tbl_happiness
ORDER BY
	CASE
		WHEN Country = 'India' THEN 1
		WHEN Country = 'Sri Lanka' THEN 2
		ELSE 3
	END DESC,
	Rankings DESC;