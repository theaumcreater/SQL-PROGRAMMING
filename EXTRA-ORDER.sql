-- Create the database
CREATE DATABASE EXTRA;
GO

-- Switch to the newly created database
USE EXTRA;
GO

-- Create the table
CREATE TABLE ORDER_LIST (
   ORDERID INT,
   CUSTOMERNAME VARCHAR(50),
   CITY VARCHAR(30),
   PRODUCT_ VARCHAR(50),
   CATEGORY VARCHAR(30),
   QUANTITY INT,
   UNITPRICE DECIMAL(10,2),
   ORDERDATE DATE,
   PAYMENTMODE VARCHAR(20)
);
GO

-- Insert the data for 18 customers
INSERT INTO ORDER_LIST (OrderID, CustomerName, City, PRODUCT_, CATEGORY, Quantity, UnitPrice, OrderDate, PaymentMode)
VALUES 
(1, 'Darshan', 'Rajkot', 'Laptop', 'Electronics', 6, 55000.00, '2026-07-01', 'Credit Card'),
(2, 'Aarav', 'Mumbai', 'Smartphone', 'Electronics', 12, 25000.00, '2026-07-01', 'UPI'),
(3, 'Diya', 'Delhi', 'Desk Chair', 'Furniture', 15, 4500.00, '2026-07-02', 'Debit Card'),
(4, 'Ananya', 'Bangalore', 'Headphones', 'Electronics', 8, 3000.00, '2026-07-02', 'UPI'),
(5, 'Kabir', 'Mumbai', 'Coffee Maker', 'Appliances', 4, 7500.00, '2026-07-02', 'Cash on Delivery'),
(6, 'Vivaan', 'Ahmedabad', 'Office Desk', 'Furniture', 7, 12000.00, '2026-07-03', 'Net Banking'),
(7, 'Mira', 'Rajkot', 'Smart Watch', 'Electronics', 3, 15000.00, '2026-07-03', 'UPI'),
(8, 'Arjun', 'Delhi', 'Dining Table', 'Furniture', 2, 45000.00, '2026-07-03', 'Credit Card'),
(9, 'Isha', 'Bangalore', 'Air Conditioner', 'Appliances', 5, 38000.00, '2026-07-04', 'Net Banking'),
(10, 'Rohan', 'Hyderabad', 'Refrigerator', 'Appliances', 3, 52000.00, '2026-07-04', 'Credit Card'),
(11, 'Sanya', 'Chennai', 'Microwave', 'Appliances', 6, 12500.00, '2026-07-04', 'Debit Card'),
(12, 'Aditya', 'Pune', 'Gaming Monitor', 'Electronics', 11, 28000.00, '2026-07-05', 'UPI'),
(13, 'Riya', 'Kolkata', 'Bookshelf', 'Furniture', 8, 8500.00, '2026-07-05', 'Cash on Delivery'),
(14, 'Dev', 'Ahmedabad', 'Vacuum Cleaner', 'Appliances', 4, 14000.00, '2026-07-05', 'UPI'),
(15, 'Kiara', 'Surat', 'Sofa Set', 'Furniture', 1, 65000.00, '2026-07-06', 'Net Banking'),
(16, 'Rahul', 'Jaipur', 'Water Purifier', 'Appliances', 5, 16500.00, '2026-07-06', 'Debit Card'),
(17, 'Nisha', 'Lucknow', 'Tablet', 'Electronics', 9, 22000.00, '2026-07-06', 'UPI'),
(18, 'Yash', 'Indore', 'Washing Machine', 'Appliances', 4, 32000.00, '2026-07-06', 'Credit Card');
GO

-- Verify the inserted records
SELECT * FROM ORDER_LIST;
GO

--1. Display the Top 5 customers who purchased the highest total quantity.
SELECT TOP 5 * FROM ORDER_LIST
ORDER BY QUANTITY DESC
--2. Display the Top 3 cities having the maximum number of orders.
SELECT TOP 3 CITY FROM ORDER_LIST
ORDER BY QUANTITY DESC
--3. Display the Top 10 products having the highest total revenue.
SELECT TOP 10 PRODUCT_ FROM ORDER_LIST
ORDER BY QUANTITY*UNITPRICE DESC
--4. Display the Top 5 categories having the highest average unit price.
SELECT TOP 5 CATEGORY FROM ORDER_LIST
ORDER BY UNITPRICE DESC
--5. Display the Top 3 payment modes used most frequently.
SELECT TOP 3 PAYMENTMODE,COUNT(PAYMENTMODE) AS FREQUENCY FROM ORDER_LIST
GROUP BY PAYMENTMODE
ORDER BY COUNT(PAYMENTMODE) DESC
--6. Display cities where the total revenue is greater than ₹5,00,000.
SELECT CITY FROM ORDER_LIST
WHERE QUANTITY*UNITPRICE>500000
--7. Display categories where the average quantity is greater than 5.
SELECT CATEGORY FROM ORDER_LIST
GROUP BY CATEGORY
HAVING AVG(QUANTITY)>5
--8. Display customers who placed at least 5 orders.
SELECT CUSTOMERNAME FROM ORDER_LIST
WHERE QUANTITY>=5
--9. Display products sold in more than 3 cities.
SELECT PRODUCT_ ,COUNT(CITY) FROM ORDER_LIST
GROUP BY PRODUCT_
HAVING COUNT(CITY)>3
--10. Display customers who purchased products from more than 2 categories.
SELECT CUSTOMERNAME FROM ORDER_LIST
GROUP BY CUSTOMERNAME
HAVING COUNT(CATEGORY)>2
--11. Display cities having more than 10 distinct customers.
SELECT CITY FROM ORDER_LIST
GROUP BY CITY
HAVING COUNT(DISTINCT CUSTOMERNAME)>10
--12. Display payment modes having more than 100 total quantities sold.
SELECT PAYMENTMODE FROM ORDER_LIST
GROUP BY PAYMENTMODE
HAVING COUNT(QUANTITY)>100
--13. Display the Top 10 products based on the highest average unit price.
SELECT TOP 10 PRODUCT_ FROM ORDER_LIST
ORDER BY UNITPRICE DESC
--14. Display categories where the maximum unit price is greater than ₹50,000.
SELECT CATEGORY FROM ORDER_LIST
GROUP BY CATEGORY
HAVING MAX(UNITPRICE)>50000
--15. Display cities where the minimum unit price is less than ₹5,000.
SELECT CITY FROM ORDER_LIST
GROUP BY CITY
HAVING MIN(UNITPRICE)<50000
--16. Display customers whose maximum purchase quantity is greater than 10.
SELECT CUSTOMERNAME FROM ORDER_LIST
GROUP BY CUSTOMERNAME
HAVING MAX(QUANTITY)>10
--17. Display the Top 5 customers having the highest average unit price.
SELECT  TOP 5 CUSTOMERNAME FROM ORDER_LIST
ORDER BY UNITPRICE DESC
--18. Display the Top 10 products sold in the highest total quantity.
SELECT  TOP 10 PRODUCT_ FROM ORDER_LIST
ORDER BY QUANTITY DESC
--19. Display categories whose total revenue is greater than ₹5,00,000.
SELECT CATEGORY FROM ORDER_LIST
WHERE QUANTITY*UNITPRICE>500000
--20. Display the Top 5 cities having the highest average revenue per order.
SELECT TOP 5 CITY FROM ORDER_LIST
ORDER BY QUANTITY DESC
--21. Display customers who purchased more than 10 distinct products.
SELECT CUSTOMERNAME FROM ORDER_LIST
GROUP BY CUSTOMERNAME
HAVING COUNT(PRODUCT_)>10
--22. Display categories having at least 5 di􀆯erent products.
SELECT CATEGORY FROM ORDER_LIST
GROUP BY CATEGORY 
HAVING COUNT(DISTINCT PRODUCT_)>1
--23. Display payment modes having more than 5 distinct customers.
SELECT PAYMENTMODE FROM ORDER_LIST
GROUP BY PAYMENTMODE
HAVING COUNT( DISTINCT CUSTOMERNAME)>5
--24. Display cities where both the total quantity sold is greater than 100 and the
--average unit price is greater than ₹20,000.
SELECT CITY FROM ORDER_LIST
GROUP BY CITY
HAVING SUM(QUANTITY)>100 AND AVG(UNITPRICE)>20000
--25. Display the Top 10 customers based on:
-- Highest total revenue
SELECT TOP 10 CUSTOMERNAME FROM ORDER_LIST
ORDER BY QUANTITY*UNITPRICE DESC
-- If revenue is the same, higher total quantity
SELECT TOP 10 CUSTOMERNAME FROM ORDER_LIST
ORDER BY QUANTITY*UNITPRICE DESC,QUANTITY DESC
-- If quantity is also the same, sort alphabetically by customer name.
SELECT TOP 10 CUSTOMERNAME FROM ORDER_LIST
ORDER BY QUANTITY*UNITPRICE DESC,QUANTITY DESC,CUSTOMERNAME ASC
