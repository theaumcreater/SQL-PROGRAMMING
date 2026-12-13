SELECT * FROM STUDENT;

-- ============================================================================
-- Part – A
-- ============================================================================

-- 1. INSERT Procedures: Create stored procedures to insert records into STUDENT tables
GO
CREATE OR ALTER PROCEDURE SP_INSERT_STUDENT
    @STDID INT, 
    @SNAME VARCHAR(50), 
    @CITY VARCHAR(50),
    @SPI DECIMAL(4,2), 
    @BRANCH VARCHAR(50)
AS
BEGIN
    INSERT INTO STUDENT (STDID, SNAME, CITY, SPI, BRANCH)
    VALUES (@STDID, @SNAME, @CITY, @SPI, @BRANCH);
END;
GO

EXEC SP_INSERT_STUDENT 115, 'PUSHTI', 'RAJKOT', 9.48, 'COMPUTER';
EXEC SP_INSERT_STUDENT 116, 'NIKUNJ', 'SURAT', 8.80, 'CHEMICAL';

SELECT * FROM DEPOSIT;

-- 2. INSERT Procedures: Create stored procedures to insert records into DEPOSIT tables
GO
CREATE OR ALTER PROC SP_INSERT_DEPOSIT
    @ACTNO INT, 
    @CNAME VARCHAR(50), 
    @BNAME VARCHAR(50),
    @BALANCE DECIMAL(8,2), 
    @ADATE DATETIME
AS
BEGIN
    INSERT INTO DEPOSIT (ACTNO, CNAME, BNAME, AMOUNT, ADATE)
    VALUES (@ACTNO, @CNAME, @BNAME, @BALANCE, @ADATE);
END;
GO

EXEC SP_INSERT_DEPOSIT 118, 'HEMENT', 'BEDI', 16000, '2025-05-05';
EXEC SP_INSERT_DEPOSIT 119, 'RAVI', 'MAVDI', 24000, '2024-07-09';

-- 3. UPDATE Procedures: Create stored procedure SP_UPDATE_STUDENT to update Branch in STUDENT
GO
CREATE OR ALTER PROC SP_UPDATE_STUDENT
    @STDID INT,
    @BRANCH VARCHAR(50)
AS
BEGIN
    UPDATE STUDENT 
    SET BRANCH = @BRANCH
    WHERE STDID = @STDID;
END;
GO

EXEC SP_UPDATE_STUDENT 115, 'ELECTRICAL';
EXEC SP_UPDATE_STUDENT 116, 'MECHANICAL';

-- 4. DELETE Procedures: Create stored procedure SP_DELETE_STUDENT to delete records from STUDENT
GO
CREATE OR ALTER PROC SP_DELETE_STUDENT
    @SNAME VARCHAR(50)
AS
BEGIN
    DELETE FROM STUDENT
    WHERE SNAME = @SNAME;
END;
GO

EXEC SP_DELETE_STUDENT 'RAVI';

-- 5. SELECT BY PRIMARY KEY: Create stored procedure SP_SELECT_STUDENT_BY_ID
GO
CREATE OR ALTER PROC SP_SELECT_STUDENT_BY_ID
    @STDID INT
AS
BEGIN
    SELECT * FROM STUDENT
    WHERE STDID = @STDID;
END;
GO

EXEC SP_SELECT_STUDENT_BY_ID 101;

-- 6. Create a stored procedure that shows details of the first 5 students ordered by SPI (Highest First).
GO
CREATE OR ALTER PROC SP_SELECT_HIGHEST_SPI
AS
BEGIN
    SELECT TOP 5 * FROM STUDENT
    ORDER BY SPI DESC;
END;
GO

EXEC SP_SELECT_HIGHEST_SPI;


-- ============================================================================
-- Part – B
-- ============================================================================

SELECT * FROM EMPLOYEE;

-- 7. Create a stored procedure which displays all employee details.
GO
CREATE OR ALTER PROC EMP_DETAIL
AS
BEGIN
    SELECT * FROM EMPLOYEE;
END;
GO

EXEC EMP_DETAIL;

-- 8. Create a stored procedure that takes department name as input and returns all the employees in that department.
GO
CREATE OR ALTER PROC EMP_DETAIL_DMT
    @DEPARTMENT VARCHAR(50)
AS
BEGIN
    SELECT * FROM EMPLOYEE
    WHERE DEPARTMENT = @DEPARTMENT;
END;
GO

EXEC EMP_DETAIL_DMT 'IT';


-- ============================================================================
-- Part – C
-- ============================================================================

SELECT * FROM EMPLOYEE;

-- 9. Create a stored procedure which displays department-wise maximum, minimum, and average salary of employee.
GO
CREATE OR ALTER PROC EMP_DEPT_AGG_ALL
AS
BEGIN
    SELECT 
        DEPARTMENT,
        MAX(SALARY) AS MAXIMUM,
        MIN(SALARY) AS MINIMUM,
        AVG(SALARY) AS AVERAGE 
    FROM EMPLOYEE
    GROUP BY DEPARTMENT;
END;
GO

EXEC EMP_DEPT_AGG_ALL;

-- 10. Create a stored procedure that accepts department name as parameter and returns total salary of their department.
GO
CREATE OR ALTER PROC EMP_DEPT_TOTAL_SALARY
    @DEPARTMENT VARCHAR(50)
AS
BEGIN
    SELECT 
        DEPARTMENT,
        SUM(SALARY) AS TOTAL_SALARY 
    FROM EMPLOYEE
    WHERE DEPARTMENT = @DEPARTMENT
    GROUP BY DEPARTMENT;
END;
GO

EXEC EMP_DEPT_TOTAL_SALARY 'IT';