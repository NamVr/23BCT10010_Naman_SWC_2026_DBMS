/*

CREATE TABLE oracle_books_tbl (
BOOK_ID INT,
BOOK_CODE VARCHAR(250)
);

INSERT INTO oracle_books_tbl (BOOK_ID, BOOK_CODE) VALUES
(1, 'NOVEL-HARRY'),
(2, 'STORY-MOANA'),
(3, 'POEM-RIVER');

*/

--------------------------

SELECT SPLIT_PART(BOOK_CODE, '-', 2) FROM oracle_books_tbl;