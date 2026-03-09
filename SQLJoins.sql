/* joins: select all the computers from the products table:
using the products table and the categories table, return the product name and the category name */
select p.name, c.name 
From products as p
Inner Join categories as c 
On p.CategoryID = c.CategoryID
where c.name = 'Computers' ; 

/* joins: find all product names, product prices, and products ratings that have a rating of 5 */
select p.name, p.price, r.rating
from products as p
Inner join reviews as r 
On r.ProductID = p.ProductID
Where rating = 5;  

/* joins: find the employee with the most total quantity sold.  use the sum() function and group by */
Select e.FirstName, e.LastName, Sum(s.Quantity) As TotalSold
From employees as e 
Inner Join sales as s 
On e.EmployeeID = s.EmployeeID 
Group by e.FirstName, e.LastName 
ORDER BY TotalSold DESC
Limit 3;

/* joins: find the name of the department, and the name of the category for Appliances and Games */
select c.Name, d.Name
From categories as c
Inner Join departments as d 
on c.DepartmentID = d.DepartmentID 
Where c.Name = 'Appliances' or c.Name = 'Games'; 

/* joins: find the product name, total # sold, and total price sold,
 for Eagles: Hotel California --You may need to use SUM() */
select p.Name, 
		SUM(s.Quantity), 
        SUM(s.Quantity * s.PricePerUnit) 
from products as p
Inner Join sales as s
On p.ProductID = s.ProductID
Where p.Name = 'Eagles: Hotel California';     
	
/* joins: find Product name, reviewer name, rating, and comment on the Visio TV. (only return for the lowest rating!) */
Select p.Name , e.FirstName, e.LastName, r.Rating, r.Comment
From products as p 
Inner Join reviews as r 
On p.ProductID = r.ProductID
Inner Join employees as e
On r.Reviewer = e.EmployeeID
Where p.Name = 'Visio TV' 
and r.Rating = 1; 

SELECT * 
FROM reviews r 
JOIN products p 
ON r.ProductID = p.ProductID
WHERE p.Name = 'Visio TV'
and r.Rating = 1; 

-- ------------------------------------------ Extra - May be difficult
/* Your goal is to write a query that serves as an employee sales report.
This query should return:
-  the employeeID
-  the employee's first and last name
-  the name of each product
-  and how many of that product they sold */

Select e.EmployeeID, e.FirstName, e.LastName , p.Name, SUM(s.Quantity) as TotalSold
From employees as e 
Inner Join sales as s 
On e.EmployeeID = s.EmployeeID
Inner Join products as p 
On s.ProductID = p.ProductID
group by e.EmployeeID, e.FirstName, e.LastName, p.Name
Order By e.EmployeeID; 








