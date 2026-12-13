--From the table STUDENT perform the following queries:  
--Part – A: 
SELECT * FROM STUDENT
--1. Create a table valued function to display all student records. 
GO
CREATE OR ALTER FUNCTION DISP()
RETURNS TABLE
AS
    RETURN (SELECT * FROM STUDENT)
GO
SELECT * FROM DISP()
--2. Create a table valued function that accepts CITY and returns all students from that city. 
GO
CREATE OR ALTER FUNCTION DISP_CITY(@CITY VARCHAR(100))
RETURNS TABLE
AS
    RETURN (SELECT * FROM STUDENT
	        WHERE @CITY=CITY)
GO
SELECT * FROM DISP_CITY('RAJKOT')
--3. Create a table valued function that accepts BRANCH and returns all students of that branch.
GO
CREATE OR ALTER FUNCTION DISP_BRANCH(@BRANCH VARCHAR(100))
RETURNS TABLE
AS
    RETURN (SELECT * FROM STUDENT
	        WHERE @BRANCH=BRANCH)
GO
SELECT * FROM DISP_BRANCH('CIVIL')
--4. Create a table valued function that accepts SPI and returns students whose SPI is greater than entered 
--SPI. 
GO
CREATE OR ALTER FUNCTION DISP_GSPI(@SPI DECIMAL(4,2))
RETURNS TABLE
AS
    RETURN (SELECT * FROM STUDENT
	        WHERE @SPI<SPI)
GO
SELECT * FROM DISP_GSPI(8)
--5. Create a table valued function that accepts MIN_SPI and MAX_SPI and returns students whose SPI lies 
--between given range. 
 GO
CREATE OR ALTER FUNCTION DISP_BSPI(@MINSPI DECIMAL(4,2),@MAXSPI DECIMAL(4,2))
RETURNS TABLE
AS
    RETURN (SELECT * FROM STUDENT
	        WHERE SPI BETWEEN @MINSPI AND @MAXSPI)
GO
SELECT * FROM DISP_BSPI(8,9)
--Part – B:  
--6. Create a table valued function that accepts STDID and returns details of that student. 
GO
CREATE OR ALTER FUNCTION DISP_E(@SID INT)
RETURNS TABLE
AS
    RETURN (SELECT * FROM STUDENT
	        WHERE @SID=STDID)
GO
SELECT * FROM DISP_E(111)
--7. Create a table valued function that accepts CITY and returns students whose SPI is greater than 7 from 
--that city. 
GO
CREATE OR ALTER FUNCTION DISP_C(@CITY VARCHAR(100))
RETURNS TABLE
AS
    RETURN (SELECT * FROM STUDENT
	        WHERE @CITY=CITY AND SPI>7)
GO
SELECT * FROM DISP_C('JAMNAGAR')
--8. Create a table valued function that accepts BRANCH and returns students whose SPI is less than 8 from 
--that branch. 
GO
CREATE OR ALTER FUNCTION DISP_B(@BRANCH VARCHAR(100))
RETURNS TABLE
AS
    RETURN (SELECT * FROM STUDENT
	        WHERE @BRANCH=BRANCH AND SPI<8)
GO
SELECT * FROM DISP_B('COMPUTER')
--9. Create a table valued function that accepts TOPN and returns top N students based on SPI.
GO
CREATE OR ALTER FUNCTION DISP_T(@N INT)
RETURNS TABLE
AS
    RETURN (SELECT  TOP (@N) * FROM STUDENT
	         ORDER BY SPI DESC
	       )
GO
SELECT * FROM DISP_T(5)
--10. Create a table valued function that accepts BRANCH and returns highest SPI student from that branch. 
 GO
CREATE OR ALTER FUNCTION DISP_BR(@BRANCH VARCHAR(100))
RETURNS TABLE
AS
    RETURN (SELECT TOP 1  * FROM STUDENT
	        WHERE BRANCH=@BRANCH
			ORDER BY SPI DESC
			)
GO
SELECT * FROM DISP_BR('COMPUTER')
--Part – C:  
--11. Create a table valued function that accepts CITY and returns total students from that city. 
GO
CREATE OR ALTER FUNCTION DISP_CC(@CITY VARCHAR(100))
RETURNS TABLE
AS
    RETURN (SELECT COUNT(STDID) AS CC,CITY FROM STUDENT
	        WHERE @CITY=CITY 
			GROUP BY CITY)
GO
SELECT * FROM DISP_CC('RAJKOT')
--12. Create a table valued function that accepts BRANCH and returns students ordered by SPI in descending 
--order. 
GO
CREATE OR ALTER FUNCTION DISP_CB(@BRANCH VARCHAR(100))
RETURNS TABLE
AS
    RETURN (SELECT TOP 5 * FROM STUDENT
	        WHERE BRANCH=@BRANCH
			ORDER BY SPI DESC)
GO
SELECT * FROM DISP_CB('COMPUTER')
--13. Create a table valued function that accepts CITY and returns top 3 student from that city based on SPI. 
GO
CREATE OR ALTER FUNCTION DISP_CB2(@CITY VARCHAR(100))
RETURNS TABLE
AS
    RETURN (SELECT TOP 3 * FROM STUDENT
	        WHERE CITY=@CITY
			ORDER BY SPI DESC)
GO
SELECT * FROM DISP_CB2('RAJKOT')
--14. Create a table valued function that accepts STDID and returns student rank based on SPI (RANK). 
GO
CREATE OR ALTER FUNCTION DISP_E(@SID INT)
RETURNS TABLE
AS
    RETURN (
	WITH CTE
	AS(SELECT *,
	RANK() OVER(ORDER BY SPI DESC) AS RANK_ FROM STUDENT)
	
	     SELECT RANK_ FROM CTE 
		 WHERE @SID=STDID )
GO
SELECT * FROM DISP_E(108)
--15. Create a table valued function that accepts BRANCH and returns students having second highest SPI 
--from that branch.
GO
CREATE OR ALTER FUNCTION DISP_EO(@BRANCH VARCHAR(100))
RETURNS TABLE
AS
    RETURN (
	WITH CTE
	AS(SELECT *,
	RANK() OVER(
	PARTITION BY BRANCH ORDER BY SPI DESC) AS RANK_ FROM STUDENT)
	
	     SELECT * FROM CTE 
		 WHERE @BRANCH=BRANCH AND RANK_=2)
GO
SELECT * FROM DISP_EO('COMPUTER')