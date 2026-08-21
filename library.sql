CREATE TABLE branch
(
            branch_id VARCHAR(10) PRIMARY KEY,
            manager_id VARCHAR(10),
            branch_address VARCHAR(30),
            contact_no VARCHAR(15)
);

CREATE TABLE  employees
(
            emp_id VARCHAR(10) PRIMARY KEY,
            emp_name VARCHAR(30),
            position VARCHAR(30),
            salary DECIMAL(10,2),
            branch_id VARCHAR(10),
            FOREIGN KEY (branch_id) REFERENCES  branch(branch_id)
);

CREATE TABLE members
(
            member_id VARCHAR(10) PRIMARY KEY,
            member_name VARCHAR(30),
            member_address VARCHAR(30),
            reg_date DATE
);

CREATE TABLE books

(
            isbn VARCHAR(50) PRIMARY KEY,
            book_title VARCHAR(80),
            category VARCHAR(30),
            rental_price DECIMAL(10,2),
            status VARCHAR(10),
            author VARCHAR(30),
            publisher VARCHAR(30)
);

CREATE TABLE issued_status
(
            issued_id VARCHAR(10) PRIMARY KEY,
            issued_member_id VARCHAR(30),
            issued_book_name VARCHAR(80),
            issued_date DATE,
            issued_book_isbn VARCHAR(50),
            issued_emp_id VARCHAR(10),
            FOREIGN KEY (issued_member_id) REFERENCES members(member_id),
            FOREIGN KEY (issued_emp_id) REFERENCES employees(emp_id),
            FOREIGN KEY (issued_book_isbn) REFERENCES books(isbn) 
);

CREATE TABLE return_status
(
            return_id VARCHAR(10) PRIMARY KEY,
            issued_id VARCHAR(30),
            return_book_name VARCHAR(80),
            return_date DATE,
            return_book_isbn VARCHAR(50),
            FOREIGN KEY (return_book_isbn) REFERENCES books(isbn)
);

--==================================================================
--==================================================================
--                   ### 2. CRUD Operations
--==================================================================
--==================================================================

--===================================================================
-- Task 1. Create a New Book Record
-- "978-1-60129-456-2', 'To Kill a Mockingbird', 'Classic', 6.00, 'yes', 'Harper Lee', 'J.B. Lippincott & Co.')"
--===================================================================
INSERT INTO books
    (isbn, book_title, category, rental_price, status, author, publisher)
VALUES
    ('978-1-60129-456-2',
     'To Kill a Mockingbird',
     'Classic',
     6.00,
     'yes',
     'Harper Lee',
     'J.B. Lippincott & Co.');
	 
select * from books
where isbn = '978-1-60129-456-2' ;
--===================================================================
-- Task 2: Update an Existing Member's Address
--===================================================================
select * from members

UPDATE members
SET member_address = '125 Main St'
WHERE member_id = 'C101';

--===================================================================
-- Task 3: Delete a Record from the Issued Status Table
-- Objective: Delete the record with issued_id = 'IS107' from the issued_status table.
--===================================================================
select * from issued_status

DELETE FROM issued_status
WHERE issued_id = 'IS107' ;

--===================================================================
-- Task 4: Retrieve All Books Issued by a Specific Employee
-- Objective: Select all books issued by the employee with emp_id = 'E101'.
--===================================================================
select * from issued_status

SELECT * FROM issued_status
WHERE issued_emp_id = 'E101' ;

--===================================================================
-- Task 5: List Members Who Have Issued More Than One Book
-- Objective: Use GROUP BY to find members who have issued more than one book.
--===================================================================
select * from issued_status

SELECT 
    issued_member_id,
    COUNT(*) AS total_books
FROM issued_status
GROUP BY issued_member_id
HAVING COUNT(*) > 1;

--===================================================================
--===================================================================
-- ### 3. CTAS (Create Table As Select)
--===================================================================
--===================================================================

--===================================================================
-- Task 6: Create Summary Tables**: 
-- Used CTAS to generate new tables based on query results - each book and total book_issued_cnt
--===================================================================
select * from issued_status

CREATE TABLE book_issued_summary AS
SELECT 
    issued_book_name,
    COUNT(*) AS book_issued_cnt
FROM issued_status
GROUP BY issued_book_name;

select * from book_issued_summary
--===================================================================
--===================================================================
-- ### 4. Data Analysis & Findings
--===================================================================
--===================================================================

--===================================================================
-- Task 7. **Retrieve All Books in a Specific Category:
--===================================================================
SELECT * FROM books
WHERE category = 'Classic';

--===================================================================
-- Task 8: Find Total Rental Income by Category:
--===================================================================
SELECT category , SUM(rental_price) FROM books
GROUP BY 1;


--===================================================================
-- Task 9. **List Members Who Registered in the Last 180 Days**:
--===================================================================
SELECT * FROM members
WHERE reg_date >= CURRENT_DATE - INTERVAL '180 days';

--===================================================================
-- Task 10: List Employees with Their Branch Manager's Name and their branch details**:
--===================================================================
SELECT * FROM branch
SELECT * FROM employees

SELECT
    e.emp_id,
    e.emp_name,
    e.position,
    e.salary,
    b.branch_id,
    b.branch_address,
    b.contact_no,
    m.emp_name AS manager_name
FROM employees e
JOIN branch b
    ON e.branch_id = b.branch_id
JOIN employees m
    ON b.manager_id = m.emp_id;

	
--===================================================================
-- Task 11. Create a Table of Books with Rental Price Above a Certain Threshold
--===================================================================
CREATE TABLE Books_With_Rental AS
select * from books
where rental_price > 7 ;

--===================================================================
-- Task 12: Retrieve the List of Books Not Yet Returned
--===================================================================
SELECT * FROM issued_status i
LEFT JOIN return_status r
    ON i.issued_id = r.issued_id
WHERE r.issued_id IS NULL;

--==================================================================
--==================================================================
-- ### Advanced SQL Operations
--==================================================================
--==================================================================

--==================================================================
-- Task 13: Identify Members with Overdue Books
-- Write a query to identify members who have overdue books (assume a 30-day return period). 
-- Display the member's name, book title, issue date, and days overdue.
--==================================================================
SELECT 
	m.member_name ,
	b.book_title ,
	i.issued_date ,
	CURRENT_DATE - i.issued_date AS days_overdue
FROM members m
JOIN issued_status i
	ON m.member_id = i.issued_member_id
JOIN books b
	ON i.issued_book_isbn = b.isbn
LEFT JOIN return_status r
    ON i.issued_id = r.issued_id
WHERE r.return_id IS NULL
  AND CURRENT_DATE - i.issued_date > 30;

--==================================================================
-- Task 14: Update Book Status on Return
-- Write a query to update the status of books in the books table to "available"
-- when they are returned (based on entries in the return_status table).
--==================================================================
UPDATE books b
SET status = 'available'
WHERE b.isbn IN (
	SELECT i.issued_book_isbn
	FROM issued_status i
	JOIN  return_status r
        ON i.issued_id = r.issued_id
);


--==================================================================
-- Task 15: Branch Performance Report
-- Create a query that generates a performance report for each branch, 
-- showing the number of books issued, the number of books returned, 
-- and the total revenue generated from book rentals.
--==================================================================
SELECT
    br.branch_id,
    br.branch_address,
    COUNT(DISTINCT i.issued_id) AS books_issued,
    COUNT(DISTINCT r.return_id) AS books_returned,
    COALESCE(SUM(b.rental_price), 0) AS total_revenue

FROM branch br

LEFT JOIN employees e
    ON br.branch_id = e.branch_id

LEFT JOIN issued_status i
    ON e.emp_id = i.issued_emp_id

LEFT JOIN books b
    ON i.issued_book_isbn = b.isbn

LEFT JOIN return_status r
    ON i.issued_id = r.issued_id

GROUP BY
    br.branch_id,
    br.branch_address;
	
--==================================================================
-- Task 16: CTAS: Create a Table of Active Members
-- Use the CREATE TABLE AS (CTAS) statement to create a new table active_members 
-- containing members who have issued at least one book in the last 6 months.
--==================================================================
CREATE TABLE active_members AS
SELECT DISTINCT
    m.member_id,
    m.member_name
FROM members m
JOIN issued_status i
    ON i.issued_member_id = m.member_id
WHERE i.issued_date >= CURRENT_DATE - INTERVAL '6 months';

--==================================================================
-- Task 17: Find Employees with the Most Book Issues Processed
-- Write a query to find the top 3 employees who have processed the most book issues. 
-- Display the employee name, number of books processed, and their branch.
--==================================================================
SELECT
    e.emp_name,
    COUNT(i.issued_id) AS books_processed,
    e.branch_id
FROM employees e
JOIN issued_status i
    ON e.emp_id = i.issued_emp_id
GROUP BY
    e.emp_id,
    e.emp_name,
    e.branch_id
ORDER BY books_processed DESC
LIMIT 3;


--==================================================================
-- Task 18: Identify Members Issuing High-Risk Books
-- Write a query to identify members who have issued books more than twice with the status "damaged" in the books table. 
-- Display the member name, book title, and the number of times they've issued damaged books.    
--==================================================================
SELECT
    m.member_name,
    b.book_title,
    COUNT(i.issued_id) AS damaged_issue_count
FROM members m
JOIN issued_status i
    ON m.member_id = i.issued_member_id
JOIN books b
    ON i.issued_book_isbn = b.isbn
WHERE b.status = 'damaged'
GROUP BY
    m.member_id,
    m.member_name,
    b.isbn,
    b.book_title
HAVING COUNT(i.issued_id) > 2;

--==================================================================
-- Task 19: Stored Procedure
-- Objective: Create a stored procedure to manage the status of books in a library system.
--    Description: Write a stored procedure that updates the status of a book based on its issuance or return. Specifically:
--    If a book is issued, the status should change to 'no'.
--    If a book is returned, the status should change to 'yes'.
--==================================================================
CREATE OR REPLACE PROCEDURE manage_book_status(
    p_isbn VARCHAR,
    p_action VARCHAR
)
LANGUAGE plpgsql
AS $$
BEGIN
    IF p_action = 'issued' THEN
        UPDATE books
        SET status = 'no'
        WHERE isbn = p_isbn;
    ELSIF p_action = 'returned' THEN
        UPDATE books
        SET status = 'yes'
        WHERE isbn = p_isbn;
    ELSE
        RAISE EXCEPTION 'Invalid action. Use issued or returned';
    END IF;
END;
$$;

--==================================================================
-- Task 20: Create Table As Select (CTAS)
-- Objective: Create a CTAS (Create Table As Select) query to identify overdue books and calculate fines.

-- Description: Write a CTAS query to create a new table that lists each member and the books they have issued but not returned within 30 days. The table should include:
--    The number of overdue books.
--    The total fines, with each day's fine calculated at $0.50.
--    The number of books issued by each member.
--    The resulting table should show:
--    Member ID
--    Number of overdue books
--    Total fines
--==================================================================
CREATE TABLE overdue_books_fines AS
SELECT
    m.member_id,
    COUNT(i.issued_id) AS number_of_overdue_books,
    SUM(
        (CURRENT_DATE - i.issued_date - 30) * 0.50
    ) AS total_fines
FROM members m
JOIN issued_status i
    ON m.member_id = i.issued_member_id
LEFT JOIN return_status r
    ON i.issued_id = r.issued_id
WHERE r.return_id IS NULL
  AND CURRENT_DATE - i.issued_date > 30
GROUP BY m.member_id;







		