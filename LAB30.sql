--Part – A:
--1. Handle Divide by Zero Error and Print message like: Error occurs that is - Divide by zero error.
DECLARE @V1 INT;
DECLARE @V2 INT;
BEGIN TRY
         SET @V1=10;
         SET @V2=@V1/0;
END TRY
BEGIN CATCH
PRINT 'THE ERROR OCCURES BECAUSE OF THIS:'+ERROR_MESSAGE()
END CATCH
--2. Try to convert string to integer and handle the error using try…catch block.
DECLARE @I1 INT;
DECLARE @S2 VARCHAR(10);
BEGIN TRY
         SET @S2='HEELO';
         SET @I1=10+@S2;
END TRY
BEGIN CATCH
PRINT 'THE ERROR OCCURES BECAUSE OF THIS:'+ERROR_MESSAGE()
END CATCH
-- 3. Create a procedure that prints the sum of two numbers: take both numbers as integer & handle 
-- exception with all error functions if any one enters string value in numbers otherwise print result.
CREATE OR ALTER PROC P1
    @N1 VARCHAR(50) = '10',
    @N2 VARCHAR(50) = '5'
AS
BEGIN
    BEGIN TRY
        DECLARE @V INT, @VV INT;
        SET @V = CAST(@N1 AS INT);
        SET @VV = CAST(@N2 AS INT);
        PRINT 'SUM = ' + CAST((@V + @VV) AS VARCHAR(20));
    END TRY
    BEGIN CATCH
        PRINT 'Error Message  : ' + ERROR_MESSAGE();
        PRINT 'Error Number   : ' + CAST(ERROR_NUMBER() AS VARCHAR(10));
        PRINT 'Error Severity : ' + CAST(ERROR_SEVERITY() AS VARCHAR(10));
        PRINT 'Error State    : ' + CAST(ERROR_STATE() AS VARCHAR(10));
        PRINT 'Error Line     : ' + CAST(ERROR_LINE() AS VARCHAR(10));
        PRINT 'Error Procedure: ' + ISNULL(ERROR_PROCEDURE(), 'N/A');
    END CATCH
END;
GO

-- Example Execution
EXEC P1 @N1 = '10', @N2 = '5';
EXEC P1 @N1 = '10', @N2 = 'ABC';
GO


-- 4. Handle a Primary Key Violation while inserting data into STUDENT_INFO table and print the error 
-- details such as the error message, error number, severity, and state.
CREATE OR ALTER PROC PR_INSERT_STUDENT_INFO
    @RNO INT,
    @NAME VARCHAR(50)
AS
BEGIN
    BEGIN TRY
        INSERT INTO STUDENT_INFO (RNO, NAME)
        VALUES (@RNO, @NAME);
        PRINT 'Record inserted successfully.';
    END TRY
    BEGIN CATCH
        PRINT 'Primary Key Violation or Insertion Error Occurred:';
        PRINT 'Error Message  : ' + ERROR_MESSAGE();
        PRINT 'Error Number   : ' + CAST(ERROR_NUMBER() AS VARCHAR(10));
        PRINT 'Error Severity : ' + CAST(ERROR_SEVERITY() AS VARCHAR(10));
        PRINT 'Error State    : ' + CAST(ERROR_STATE() AS VARCHAR(10));
    END CATCH
END;
GO
SELECT * FROM STUDENT_INFO
EXEC PR_INSERT_STUDENT_INFO 107,'RAMESH'
-- 5. Throw custom exception using stored procedure which accepts RNO as input & that throws Error like 
-- no RNO is available in database.
CREATE OR ALTER PROC PR_CHECK_STUDENT_RNO
    @RNO INT
AS
BEGIN
    IF NOT EXISTS (SELECT 1 FROM STUDENT_INFO WHERE RNO = @RNO)
    BEGIN
        DECLARE @ErrMsg VARCHAR(100) = 'Error: Roll No ' + CAST(@RNO AS VARCHAR(10)) + ' is not available in database.';
        THROW 50001, @ErrMsg, 1;
    END
    ELSE
    BEGIN
        SELECT * FROM STUDENT_INFO WHERE RNO = @RNO;
    END
END;
GO


-- ============================================================================
-- PART B
-- ============================================================================

-- 6. Create a stored procedure to update employee SALARY and throw custom exception if salary is 
-- negative or zero (Use EMPLOYEE Table).
CREATE OR ALTER PROC PR_UPDATE_EMPLOYEE_SALARY
    @EID INT,
    @SALARY DECIMAL(10,2)
AS
BEGIN
    IF @SALARY <= 0
    BEGIN
        THROW 50002, 'Salary must be greater than zero.', 1;
    END
    
    UPDATE EMPLOYEE 
    SET SALARY = @SALARY 
    WHERE EID = @EID;
    
    PRINT 'Salary updated successfully.';
END;
GO


-- 7. Handle a Foreign Key Violation while inserting data into RESULT table and print appropriate error 
-- message (Use RESULT Table).
CREATE OR ALTER PROC PR_INSERT_RESULT
    @RNO INT,
    @SPI DECIMAL(4,2)
AS
BEGIN
    BEGIN TRY
        INSERT INTO RESULT (RNO, SPI)
        VALUES (@RNO, @SPI);
        PRINT 'Result recorded successfully.';
    END TRY
    BEGIN CATCH
        IF ERROR_NUMBER() = 547 -- Foreign Key Violation Error Number in SQL Server
        BEGIN
            PRINT 'Foreign Key Violation: Student Roll No ' + CAST(@RNO AS VARCHAR(10)) + ' does not exist in the primary table.';
        END
        ELSE
        BEGIN
            PRINT 'Error Message: ' + ERROR_MESSAGE();
        END
    END CATCH
END;
GO


-- 8. Handle Invalid Date Format while inserting data into DEPOSIT table.
CREATE OR ALTER PROC PR_INSERT_DEPOSIT
    @ACTNO INT,
    @CNAME VARCHAR(50),
    @BNAME VARCHAR(50),
    @AMOUNT DECIMAL(10,2),
    @ADATE VARCHAR(50)
AS
BEGIN
    BEGIN TRY
        IF ISDATE(@ADATE) = 0
        BEGIN
            THROW 50003, 'Invalid Date Format provided for ADATE.', 1;
        END

        INSERT INTO DEPOSIT (ACTNO, CNAME, BNAME, AMOUNT, ADATE)
        VALUES (@ACTNO, @CNAME, @BNAME, @AMOUNT, CAST(@ADATE AS DATE));
        
        PRINT 'Deposit record inserted successfully.';
    END TRY
    BEGIN CATCH
        PRINT 'Error: ' + ERROR_MESSAGE();
    END CATCH
END;
GO


-- 9. Create a stored procedure that validates gender column and throws error if value is other than male or 
-- female (Use EMPLOYEE Table).
CREATE OR ALTER PROC PR_VALIDATE_AND_INSERT_GENDER
    @EID INT,
    @FIRSTNAME VARCHAR(50),
    @LASTNAME VARCHAR(50),
    @GENDER VARCHAR(10)
AS
BEGIN
    IF LOWER(@GENDER) NOT IN ('male', 'female')
    BEGIN
        THROW 50004, 'Invalid Gender value! Gender must be either Male or Female.', 1;
    END

    INSERT INTO EMPLOYEE (EID, FIRSTNAME, LASTNAME, GENDER)
    VALUES (@EID, @FIRSTNAME, @LASTNAME, @GENDER);
    
    PRINT 'Employee record created successfully.';
END;
GO


-- 10. Create a stored procedure that accepts joiningyear and throws custom exception if entered year is 
-- greater than current year (Use EMPLOYEE Table).
CREATE OR ALTER PROC PR_VALIDATE_JOININGYEAR
    @EID INT,
    @JOININGYEAR INT
AS
BEGIN
    DECLARE @CurrentYear INT = YEAR(GETDATE());

    IF @JOININGYEAR > @CurrentYear
    BEGIN
        DECLARE @Msg VARCHAR(100) = 'Joining year cannot be greater than the current year (' + CAST(@CurrentYear AS VARCHAR(4)) + ').';
        THROW 50005, @Msg, 1;
    END

    UPDATE EMPLOYEE 
    SET JOININGYEAR = @JOININGYEAR 
    WHERE EID = @EID;
    
    PRINT 'Joining year updated successfully.';
END;
GO


-- ============================================================================
-- PART C
-- ============================================================================

-- 10 (Part-C). Create a stored procedure to delete employee record and handle exception if employee does not exist.
CREATE OR ALTER PROC PR_DELETE_EMPLOYEE
    @EID INT
AS
BEGIN
    IF NOT EXISTS (SELECT 1 FROM EMPLOYEE WHERE EID = @EID)
    BEGIN
        THROW 50006, 'Cannot delete: Employee with specified EID does not exist.', 1;
    END

    DELETE FROM EMPLOYEE 
    WHERE EID = @EID;
    
    PRINT 'Employee deleted successfully.';
END;
GO


-- 11 (Part-C). Create a stored procedure that throws custom exception if department name is NULL during insertion.
CREATE OR ALTER PROC PR_INSERT_EMPLOYEE_DEPT
    @EID INT,
    @FIRSTNAME VARCHAR(50),
    @DEPARTMENT VARCHAR(30)
AS
BEGIN
    IF @DEPARTMENT IS NULL OR TRIM(@DEPARTMENT) = ''
    BEGIN
        THROW 50007, 'Department name cannot be NULL or empty.', 1;
    END

    INSERT INTO EMPLOYEE (EID, FIRSTNAME, DEPARTMENT)
    VALUES (@EID, @FIRSTNAME, @DEPARTMENT);
    
    PRINT 'Employee inserted successfully.';
END;
GO