--From the table EMPLOYEE perform the following queries:  
SELECT * FROM EMPLOYEE
--Part – A:  
--1. Create a stored procedure to generate department-wise salary statistics like total salary, average 
--salary, minimum salary, and maximum salary. (User enter only department name) 
CREATE OR ALTER PROC D_S
@DEP VARCHAR(50)
AS
BEGIN
     SELECT AVG(SALARY) AS AVG,SUM(SALARY) AS SUM,MAX(SALARY) AS MAX,MIN(SALARY) AS MIN
	  FROM EMPLOYEE
	 WHERE DEPARTMENT=@DEP
END

EXEC D_S 'IT'
--2. Create a stored procedure that accepts a joining year and displays employees who joined that year.
CREATE OR ALTER PROC D_S2
@YR INT
AS
BEGIN
     SELECT *
	  FROM EMPLOYEE
	 WHERE JOININGYEAR=@YR
END

EXEC D_S2 2026
--3. Create a stored procedure for dynamic employee search using parameters (User may enter partial city 
--name). 
CREATE OR ALTER PROC D_S3
@CT VARCHAR(50)
AS
BEGIN
     SELECT *
	  FROM EMPLOYEE
	 WHERE CITY=@CT
END

EXEC D_S3 'AHMEDABAD'
--4. Create a stored procedure that accepts a salary amount and displays employees earning more than the 
--entered salary. 
CREATE OR ALTER PROC D_S4
@SAL DECIMAL(8,2) 
AS
BEGIN
     SELECT *
	  FROM EMPLOYEE
	 WHERE SALARY > @SAL
END

EXEC D_S4 13000
--5. Create a stored procedure to display top N highest paid employees from each department (Value of N 
--is entered by user). 
CREATE OR ALTER PROC D_S5
@N INT
AS
BEGIN
   WITH CTE AS(
     SELECT  *,
	 DENSE_RANK() OVER(PARTITION BY DEPARTMENT ORDER BY SALARY DESC) AS RN
	  FROM EMPLOYEE
	  )
	  SELECT * FROM CTE
	 WHERE RN=@N
END

EXEC D_S5 1
--6. Create a stored procedure to increase salary department-wise by a given percentage. (User Enter 
--Department Name and %, e.g. Computer 10). 
CREATE OR ALTER PROC D_S6
@DEP VARCHAR(50),
@PER DECIMAL(4,2)
AS
BEGIN
 
	 UPDATE EMPLOYEE
	 SET SALARY=SALARY+(SALARY*@PER/100)
	 WHERE DEPARTMENT=@DEP
END

EXEC D_S6 'IT',10
--7. Create a stored procedure to display employees having experience greater than or equal to the entered 
--years. 
CREATE OR ALTER PROC D_S7
@EXP INT
AS
BEGIN
      SELECT * FROM EMPLOYEE
	  WHERE YEAR(GETDATE())-JOININGYEAR > @EXP
END

EXEC D_S7 2
--8. Create a stored procedure that accepts a number as input and displays details of the last N employees 
--who joined the organization. 
CREATE OR ALTER PROC D_S8
@EXP INT
AS
BEGIN
      SELECT  TOP (@EXP)* FROM EMPLOYEE 
	  ORDER BY JOININGYEAR DESC
END

EXEC D_S8 5
--From the table AUTHOR, PUBLISHER and BOOK perform the following queries:  
SELECT * FROM AUTHOR
SELECT * FROM PUBLISHER
SELECT * FROM BOOK
-- 9. Display all books written by a specific author name
CREATE OR ALTER PROC PROC_BOOKS_BY_AUTHOR
    @AUTHOR_NAME VARCHAR(100)
AS
BEGIN
    SELECT 
        B.BOOKID, 
        B.TITLE, 
        B.PRICE, 
        B.PUBLICATIONYEAR,
        A.AURHORNAME
    FROM BOOK B
    INNER JOIN AUTHOR A ON B.AUTHORID = A.AUTHORID
    WHERE A.AURHORNAME = @AUTHOR_NAME;
END;
GO
EXEC PROC_BOOKS_BY_AUTHOR 'CHETAN BHAGAT';

-- 10. Display books published after a given publication year
CREATE OR ALTER PROC PROC_BOOKS_AFTER_YEAR
    @PUB_YEAR INT
AS
BEGIN
    SELECT 
        BOOKID, 
        TITLE, 
        PRICE, 
        PUBLICATIONYEAR
    FROM BOOK
    WHERE PUBLICATIONYEAR > @PUB_YEAR;
END;
GO
EXEC PROC_BOOKS_AFTER_YEAR 2000;

-- 11. Display all authors from a given country along with their books
CREATE OR ALTER PROC PROC_AUTHORS_AND_BOOKS_BY_COUNTRY
    @COUNTRY VARCHAR(50)
AS
BEGIN
    SELECT 
        A.AUTHORID, 
        A.AURHORNAME, 
        A.COUNTRY, 
        B.BOOKID, 
        B.TITLE, 
        B.PRICE
    FROM AUTHOR A
    LEFT JOIN BOOK B ON A.AUTHORID = B.AUTHORID
    WHERE A.COUNTRY = @COUNTRY;
END;
GO
EXEC PROC_AUTHORS_AND_BOOKS_BY_COUNTRY 'INDIA';

-- 12. Display Top N most expensive books with author and publisher details
CREATE OR ALTER PROC PROC_TOP_EXPENSIVE_BOOKS
    @N INT
AS
BEGIN
    SELECT TOP (@N) 
        B.BOOKID, 
        B.TITLE, 
        B.PRICE, 
        A.AURHORNAME, 
        P.PUBLISHERNAME
    FROM BOOK B
    INNER JOIN AUTHOR A ON B.AUTHORID = A.AUTHORID
    INNER JOIN PUBLISHER P ON B.PUBLISHERID = P.PUBLISHERID
    ORDER BY B.PRICE DESC;
END;
GO
EXEC PROC_TOP_EXPENSIVE_BOOKS 3;
 
--Part – C:  
-- 13. Total number of books published by a specific publisher
CREATE OR ALTER PROC PROC_BOOK_COUNT_BY_PUBLISHER
    @PUBLISHER_NAME VARCHAR(100)
AS
BEGIN
    SELECT 
        P.PUBLISHERNAME, 
        COUNT(B.BOOKID) AS TOTAL_BOOKS
    FROM PUBLISHER P
    LEFT JOIN BOOK B ON P.PUBLISHERID = B.PUBLISHERID
    WHERE P.PUBLISHERNAME = @PUBLISHER_NAME
    GROUP BY P.PUBLISHERNAME;
END;
GO
EXEC PROC_BOOK_COUNT_BY_PUBLISHER 'RUPA PUBLICATIONS';

-- 14. Display books falling within a specific price range (Min Price - Max Price)
CREATE OR ALTER PROC PROC_BOOKS_BY_PRICE_RANGE
    @MIN_PRICE DECIMAL(8,2),
    @MAX_PRICE DECIMAL(8,2)
AS
BEGIN
    SELECT 
        BOOKID, 
        TITLE, 
        PRICE, 
        PUBLICATIONYEAR
    FROM BOOK
    WHERE PRICE BETWEEN @MIN_PRICE AND @MAX_PRICE;
END;
GO
EXEC PROC_BOOKS_BY_PRICE_RANGE 200.00, 300.00;

-- 15. Delete all books written by a specific Author ID
CREATE OR ALTER PROC PROC_DELETE_BOOKS_BY_AUTHOR
    @AUTHOR_ID INT
AS
BEGIN
    DELETE FROM BOOK
    WHERE AUTHORID = @AUTHOR_ID;
END;
GO
EXEC PROC_DELETE_BOOKS_BY_AUTHOR 1;