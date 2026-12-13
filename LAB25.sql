--Part – A:  
--1. Implement scalar function to return "Welcome to DBMS Lab". 
GO
CREATE OR ALTER FUNCTION F1()
RETURNS VARCHAR(50)
AS
BEGIN
      RETURN 'Welcome to DBMS Lab'
END
GO
SELECT DBO.F1()
--2. Implement scalar function to calculate simple interest. 
GO
CREATE OR ALTER FUNCTION F2(@I DECIMAL(4,2),@R DECIMAL(8,2),@T DECIMAL(4,2))
RETURNS DECIMAL(8,2)
AS
BEGIN
      
	  RETURN (@I*@R*@T)/100
END
GO
SELECT DBO.F2(10.1,5000.1,3.5)
--3. Implement scalar function to find difference in days between two dates. 
GO
CREATE OR ALTER FUNCTION F3(@D1 DATETIME,@D2 DATETIME)
RETURNS DECIMAL(8,2)
AS
BEGIN
      
	  RETURN DATEDIFF(DAY,@D2,@D1)
END
GO
SELECT DBO.F3(GETDATE(),'2008-03-11')
--4. Implement scalar function to check whether number is odd or even. 
GO
CREATE OR ALTER FUNCTION F4(@N INT)
RETURNS VARCHAR(10)
AS
BEGIN
      DECLARE @CHECK VARCHAR(10);
	  IF @N%2=0
	  SET @CHECK='EVEN'
	  ELSE
	  SET @CHECK='ODD'
	  RETURN @CHECK

END
GO
SELECT DBO.F4(11)
--5. Implement scalar function to print numbers from 1 to N. 
 GO
CREATE OR ALTER FUNCTION F5(@N INT)
RETURNS VARCHAR(100)
AS
BEGIN
      DECLARE @SPACE VARCHAR(100)=' ',@I INT;
	 
	  SET @I=1;
	 WHILE  @I<=@N
	 BEGIN
	    SET @SPACE=@SPACE +CAST(@I AS VARCHAR(2)) + ' ';
		SET @I=@I +1
	 END
	 RETURN @SPACE
END
GO
SELECT DBO.F5(11)
--Part – B:  
--6. Implement scalar function to calculate factorial of given number. 
 GO
CREATE OR ALTER FUNCTION F6(@N INT)
RETURNS INT
AS
BEGIN
      DECLARE @FAC INT =1,@I INT=1;
	 WHILE  @I<=@N
	 BEGIN
	   SET @FAC=@FAC * @I;
		SET @I=@I +1
	 END
	 RETURN @FAC
END
GO
SELECT DBO.F6(10)
--7. Implement scalar function to check palindrome number. 
 GO
CREATE OR ALTER FUNCTION F7(@N INT)
RETURNS VARCHAR(10)
AS
BEGIN
      DECLARE @CHECK VARCHAR(10),@REV INT=0,@I INT=1,@ORG INT =@N;
	 WHILE  @N!=0
	 BEGIN
	   SET @REV=@REV*10 +@N%10;
	   SET @N=@N/10
	 END
	 IF @REV=@ORG
	SET @CHECK='YES'
	 ELSE
	SET @CHECK='NO'
	 RETURN @CHECK
END
GO
SELECT DBO.F7(121)
--8. Implement scalar function to find maximum of three numbers. 
 GO
CREATE OR ALTER FUNCTION F8(@N1 INT,@N2 INT,@N3 INT)
RETURNS INT
AS
BEGIN
      DECLARE @MAX INT=0;
	  IF @N1> @N2
	    IF @N1 >@N3
		SET @MAX=@N1
		ELSE SET @MAX=@N3
	ELSE
	  IF @N2>@N1
          IF @N2>@N3
		  SET @MAX=@N2
		  ELSE SET @MAX=@N3
	 RETURN @MAX
END
GO
SELECT DBO.F8(1,2,9)
--9. Implement scalar function to calculate square and cube of a number. 
  GO
CREATE OR ALTER FUNCTION F9(@N INT)
RETURNS VARCHAR(100)
AS
BEGIN
      DECLARE @SQUARE INT,@CUBE INT,@RES VARCHAR(100)='';
	   SET @SQUARE=@N*@N
	   SET @CUBE=@N*@N*@N
	   SET @RES='SQUARE: '+CAST(@SQUARE AS VARCHAR)+' ,CUBE: '+CAST(@CUBE AS VARCHAR)
	 RETURN @RES
END
GO
SELECT DBO.F9(121)
--From the table EMPLOYEE perform the following queries:  
SELECT * FROM EMPLOYEE
--Part – C:  
--10. Implement scalar function to return employee full details using EID. 
 GO
CREATE OR ALTER FUNCTION F10(@N INT)
RETURNS VARCHAR(100)
AS
BEGIN
      DECLARE @RES VARCHAR(100)='';
	  SELECT @RES=CONCAT_WS('|',
	  CAST(EID AS VARCHAR),
	  FIRSTNAME,
	  LASTNAME,
	  DEPARTMENT,
	  CAST(SALARY AS varchar),
	  CITY,
	  GENDER,
	  CAST(JOININGYEAR AS VARCHAR)
	  ) FROM EMPLOYEE
	  WHERE @N=EID
	  RETURN @RES
END
GO
SELECT DBO.F10(101)
--11. Implement scalar function to return highest salary from a given department. 
 GO
CREATE OR ALTER FUNCTION F11(@DEP VARCHAR(100))
RETURNS DECIMAL(8,2)
AS
BEGIN
DECLARE @SAL DECIMAL(8,2);

 SELECT @SAL=MAX(SALARY) FROM EMPLOYEE
WHERE DEPARTMENT=@DEP
	  RETURN @SAL
END
GO
SELECT DBO.F11('IT')
--12. Implement scalar function to count total employees in EMPLOYEE table. 
 GO
CREATE OR ALTER FUNCTION F12()
RETURNS INT
AS
BEGIN
DECLARE @COUNT INT;

 SELECT @COUNT=COUNT(EID) FROM EMPLOYEE
	  RETURN @COUNT
END
GO
SELECT DBO.F12()
--13. Implement scalar function to find total experience of employee using JoiningYear. 
CREATE OR ALTER FUNCTION F13(@JTR INT)
RETURNS INT
AS
BEGIN
    DECLARE @EXP INT;
    
    SET @EXP = YEAR(GETDATE()) - @JTR;
    
    RETURN @EXP;
END;
GO
SELECT DBO.F13(2021) AS TotalExperience;
--14. Implement scalar function to return total number of employees in a given department.
CREATE OR ALTER FUNCTION F14
(
    @Department VARCHAR(100)
)
RETURNS INT
AS
BEGIN
    DECLARE @DeptCount INT;

    SELECT @DeptCount = COUNT(*)
    FROM EMPLOYEE
    WHERE DEPARTMENT = @Department;

    RETURN @DeptCount;
END;
GO

SELECT DBO.F14('HR') AS TotalHREmployees;
--15. Implement scalar function to count total employees from a given city. 
CREATE OR ALTER FUNCTION F15
(
    @City VARCHAR(100)
)
RETURNS INT
AS
BEGIN
    DECLARE @CityCount INT;

    SELECT @CityCount = COUNT(*)
    FROM EMPLOYEE
    WHERE CITY = @City;

    RETURN @CityCount;
END;
GO
SELECT dbo.F15('RAJKOT') AS RajkotEmployeesCount;