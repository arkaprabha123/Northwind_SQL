/* IMPORTANT INSTRUCTIONS FOR LEARNERS
1) DO NOT CHANGE THE ORDER OF COLUMNS.
2) YOUR QUERY SHOULD DISPLAY COLUMNS IN THE SAME ORDER AS MENTIONED IN ALL QUESTIONS.
3) YOU CAN FIND THE ORDER OF COLUMNS IN QUESTION TEMPLATE SECTION OF EACH QUESTION.
4) USE ALIASING AS MENTIONED IN QUESTION TEMPLATE FOR ALL COLUMNS
5) DO NOT CHANGE COLUMN NAMES*/
                   
-- Question 1 (Marks: 2)
-- Objective: Retrieve data using basic SELECT statements
-- List the names of all customers in the database.
-- Question Template: Display CustomerName Column
use northwind;
-- Write your SQL solution here
select CustomerName from Customers;



-- Question 2 (Marks: 2)
-- Objective: Apply filtering using the WHERE clause
-- Retrieve the names and prices of all products that cost less than $15.
-- Question Template: Display ProductName Column

-- Write your SQL solution here

select ProductName from Products where price < 15;

-- Question 3 (Marks: 2)
-- Objective: Use SELECT to extract multiple fields
-- Display all employees first and last names.
-- Question Template: Display FirstName, LastName Columns

-- Write your SQL solution here
select FirstName, LastName from Employees;

-- Question 4 (Marks: 2)
-- Objective: Filter data using a function on date values
-- List all orders placed in the year 1997.
-- Question Template: Display OrderID, OrderDate Columns

-- Write your SQL solution here
Select OrderID, OrderDate from Orders where year (OrderDate) = 1997;


-- Question 5 (Marks: 2)
-- Objective: Apply numeric filters
-- List all products that have a price greater than $50.
-- Question Template: Display ProductName, Price Column

-- Write your SQL solution here
select ProductName, Price from Products where price > 50;


-- Question 6 (Marks: 3)
-- Objective: Perform multi-table JOIN operations
-- Show the names of customers and the names of the employees who handled their orders.
-- Question Template: Display CustomerName, FirstName, LastName Columns

-- Write your SQL solution here
select a.CustomerName, b.FirstName, b.LastName from Customers a 
join Employees b 
on a.CustomerID = b.EmployeeId
join Orders c
on a.CustomerID =  c.CustomerID;



-- Question 7 (Marks: 3)
-- Objective: Use GROUP BY for aggregation
-- List each country along with the number of customers from that country.
-- Question Template: Display Country, CustomerCount Columns

-- Write your SQL solution here
select country,count(CustomerId) as CustomerCount from Customers group by country;

-- Question 8 (Marks: 3)
-- Objective: Group data by a foreign key relationship and apply aggregation
-- Find the average price of products grouped by category.
-- Question Template: Display CategoryName, AvgPrice Columns

-- Write your SQL solution here
select a.categoryname, avg(b.price) as AvgPrice from Categories a 
join Products b 
on a.categoryId= b.productID 
group by a.CategoryName;


-- Question 9 (Marks: 3)
-- Objective: Use aggregation to count records per group
-- Show the number of orders handled by each employee.
-- Question Template: Display EmployeeID, OrderCount Columns

-- Write your SQL solution here
select a. EmployeeID, count(c.Quantity) as OrderCount from Employees a
join Orders b
on a. EmployeeID = b. EmployeeID
join OrderDetails c
on b.OrderID = c.OrderID 
group by a.EmployeeID;


-- Question 10 (Marks: 3)
-- Objective: Filter results using values from a joined table
-- List the names of products supplied by "Exotic Liquids".
-- Question Template: Display ProductName Column

-- Write your SQL solution here
select b.ProductName from Suppliers a
join Products b on a.supplierId = b.supplierId
where a.SupplierName = 'Exotic Liquid';


-- Question 11 (Marks: 5)
-- Objective: Rank records using aggregation and sort
-- List the top 3 most ordered products (by quantity).
-- Question Template: Display ProductID, TotalOrdered Columns

-- Write your SQL solution here
select a.ProductID, Sum(b.quantity) as totalOrdered from products a
join OrderDetails b
on b.ProductID = a.ProductID
group by a.ProductID
order by totalOrdered desc limit 3;


-- Question 12 (Marks: 5)
-- Objective: Use GROUP BY and HAVING to filter on aggregates
-- Find customers who have placed orders worth more than $10,000 in total.
-- Question Template: Display CustomerName, TotalSpent Columns


-- Write your SQL solution here
-- First options
SELECT 
    c.CustomerName,
    SUM(p.Price * od.Quantity) AS TotalSpent
FROM 
    Customers c
    JOIN Orders o ON c.CustomerID = o.CustomerID
    JOIN OrderDetails od ON o.OrderID = od.OrderID
    JOIN Products p ON od.ProductID = p.ProductID
GROUP BY 
    c.CustomerID, c.CustomerName
HAVING 
    SUM(p.Price * od.Quantity) > 10000;
    
  -- Alternativ way  
  
with total_price as (select a.customername, b.OrderID, sum(b.quantity * c.price) as TotalSpent 
from customers a
join Orders d
on a.customerid= d.customerid
join OrderDetails b
on d. OrderID = b.OrderID
join Products c
on b.ProductID = c.ProductID
group by a. CustomerName,b.orderid)
SELECT CustomerName, TotalSpent
FROM total_price
where TotalSpent >'10000'
;

-- Question 13 (Marks: 5)
-- Objective: Aggregate and filter at the order level
-- Display order IDs and total order value for orders that exceed $2,000 in value.
-- Question Template: Display OrderID, OrderValue Columns

-- Write your SQL solution here

with total_price as (select a.customername, b.OrderID, sum(b.quantity * c.price) as TotalSpent 
from customers a
join Orders d
on a.customerid= d.customerid
join OrderDetails b
on d. OrderID = b.OrderID
join Products c
on b.ProductID = c.ProductID
group by a. CustomerName,b.orderid)
SELECT OrderID, TotalSpent
FROM total_price
where TotalSpent >= '2000';

-- Question 14 (Marks: 5)
-- Objective: Use subqueries in HAVING clause
-- Find the name(s) of the customer(s) who placed the largest single order (by value).
-- Question Template: Display CustomerName, OrderID, TotalValue Column

-- Write your SQL solution here
with total_price as (select a.customername, b.OrderID, sum(b.quantity * c.price) as TotalSpent 
from customers a
join Orders d
on a.customerid= d.customerid
join OrderDetails b
on d. OrderID = b.OrderID
join Products c
on b.ProductID = c.ProductID
group by a. CustomerName,b.orderid)
select customername, orderid, max(TotalSpent) as Total_value from total_price
GROUP BY CustomerName, OrderID
order by Total_value desc limit 1;


-- Question 15 (Marks: 5)
-- Objective: Identify records using NOT IN with subquery
-- Get a list of products that have never been ordered.
-- Question Template: Display ProductName Columns

-- Write your SQL solution here

SELECT ProductName
FROM Products
WHERE ProductID NOT IN (
    SELECT ProductID
    FROM OrderDetails
);


