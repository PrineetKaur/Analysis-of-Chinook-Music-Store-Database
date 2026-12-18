PROC SQL;
title 'Total number of Employees';
SELECT COUNT(employeeID)
	FROM chinook.employees;
QUIT;

PROC SQL;
title 'Employees about to Retire';
SELECT employeeID, Lastname, Firstname, title as Employee_Title
	FROM chinook.employees 
	WHERE (floor(yrdif(datepart(birthdate),today(),"AGE"))) >= 60;
QUIT;

PROC SQL;
title 'Employee Tenure Data';
SELECT employeeID, Lastname, Firstname, title as Employee_Title, 
		abs(int((Datepart(hiredate)) - (Datepart(today())))/365.25) as Tenure_of_Emp
	FROM chinook.employees ;
QUIT;

/*Country wise employee performance (helps understand which employee performs better where)*/

PROC SQL;
title 'Employee Performance across Countries';
SELECT unique(a.FirstName) 'First Name', a.LastName 'Last Name', 
		a.EmployeeID, COUNT(c.InvoiceID) 'Orders(Invoices made)', 
		Count(DISTINCT(C.CustomerID)) 'Nbr_CustomersServed', Sum(c.Total) 'Revenue_Generated', 
		Sum(c.Total)/COUNT(c.InvoiceID) 'Avg_Revenue per Order', c.BillingCountry 'Billing_Country'
	FROM chinook.EMPLOYEES as a, chinook.CUSTOMERS as b, chinook.INVOICES as c
	WHERE a.employeeID = b.supportrepid and c.customerID = b.customerID
	GROUP BY a.employeeID, c.BillingCountry
	ORDER BY a.employeeID;
QUIT;

/*How many sales does each of the salespeople have? How many sales does each of the supervisors have? What areas do they serve?*/

PROC SQL;
title 'Total Sales done by each Salesperson';
SELECT b.supportRepID as EmployeeID, count(distinct(a.InvoiceID)) as Invoices_Made, Sum(a.Total) as TotalSales
	FROM chinook.invoices as a, chinook.customers as b 
	WHERE a.customerID = b.customerID
	GROUP BY b.supportrepID;
QUIT;

PROC SQL;
title 'Total Sales for Supervisors (Sales Manager & General Manager)';
SELECT count(distinct(a.InvoiceID)) as Invoices_Made, Sum(a.Total) as TotalSales
	FROM chinook.invoices as a, chinook.customers as b 
	WHERE a.customerID = b.customerID;
QUIT;

/*Overall employee performance over the years*/

PROC SQL;
title 'Summary of Employee Performance';
SELECT unique(a.FirstName) 'First Name', a.LastName 'Last Name', a.EmployeeID, COUNT(c.InvoiceID) 'Orders(Invoices made)', Count(DISTINCT(C.CustomerID)) 'Customers served', Sum(c.Total) 'Revenue Generated', Sum(c.Total)/COUNT(c.InvoiceID) 'Average revenue per order'
	FROM chinook.EMPLOYEES as a, chinook.CUSTOMERS as b, chinook.INVOICES as c
	WHERE a.employeeID = b.supportrepid and c.customerID = b.customerID
	GROUP BY a.employeeID;
QUIT;


