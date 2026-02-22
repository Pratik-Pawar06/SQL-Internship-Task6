USE library_lib;
SELECT title
FROM books
WHERE author_id IN (
    SELECT author_id
    FROM authors
);
SELECT 
    title,
    (SELECT AVG(published_year) FROM books) AS avg_year
FROM books;
SELECT *
FROM (
    SELECT title, published_year
    FROM books
) AS book_info;
SELECT name
FROM members m
WHERE EXISTS (
    SELECT 1
    FROM borrow b
    WHERE b.member_id = m.member_id
);
SELECT title, published_year
FROM books b1
WHERE published_year > (
    SELECT AVG(published_year)
    FROM books b2
    WHERE b1.category_id = b2.category_id
);
SELECT *
FROM books
WHERE author_id = (
    SELECT author_id
    FROM authors
    WHERE author_name = 'Chetan Bhagat'
);