PROC SQL;
title 'No. of Customers per Company';
SELECT Count(CUSTOMERID) as Number_of_Customers, Company 
	FROM chinook.customers
	GROUP BY Company;
QUIT; 

/*Give insight into the tenure of customers (how long are they already with the company).*/

PROC SQL outobs=10;
title 'Top 10 Customers by Tenure';
SELECT CustomerID, Count(InvoiceID) as Number_Of_Orders, Max(InvoiceDate) as Most_Recent_Order format = DATETIME7. , Min(InvoiceDate) as First_Order format = datetime7., int((Max(Datepart(InvoiceDate)) - Min(Datepart(InvoiceDate))))/365.25 as Tenure,  Mean(Total) as Average_Sales
	FROM chinook.invoices
	GROUP BY CustomerID
	ORDER BY Tenure DESC;
QUIT;

/*Where are our customers located and what is our biggest market (sales per market)? Note that a market may also be US/Europe/Asia.*/

PROC SQL;
title 'Customer distribution Countrywise';
SELECT DISTINCT(a.Country), Count(a.CustomerID) as Number_Of_Customers, Sum(b.Total) as Total, 
		case when a.country = 'USA' or a.country = 'Canada' or a.country = 'Brazil' or a.country = 'Argentina' or a.country = 'Chile' then 'Americas'
          	 when a.country = 'France' or a.country = 'Germany' or a.country = 'Spain' or a.country = 'Poland' or a.country = 'United Kingdom' or a.country = 'Portugal' or a.country = 'Czech Republic' or a.country = 'Austria' or a.country = 'Hungary' or a.country = 'Finland' or a.country = 'Belgium' or a.country = 'Italy' or a.country = 'Sweden' or a.country = 'Denmark' or a.country = 'Norway' or a.country = 'Netherlands' or a.country = 'Ireland' then 'Europe'
			 else 'Asia' end as Region                                                                                       
	FROM chinook.customers as a, chinook.invoices as b
	GROUP BY Country
	ORDER BY Total desc;
QUIT;

PROC SQL;
title 'Customer distribution Regionwise';
SELECT Count(b.InvoiceID) as Number_Of_Orders, Sum(b.Total) as Total, 
		case when a.country = 'USA' or a.country = 'Canada' or a.country = 'Brazil' or a.country = 'Argentina' or a.country = 'Chile' then 'Americas'
             when a.country = 'France' or a.country = 'Germany' or a.country = 'Spain' or a.country = 'Poland' or a.country = 'United Kingdom' or a.country = 'Portugal' or a.country = 'Czech Republic' or a.country = 'Austria' or a.country = 'Hungary' or a.country = 'Finland' or a.country = 'Belgium' or a.country = 'Italy' or a.country = 'Sweden' or a.country = 'Denmark' or a.country = 'Norway' or a.country = 'Netherlands' or a.country = 'Ireland' then 'Europe'
			 else 'Asia' end as Region                                                                                       
	FROM chinook.customers as a, chinook.invoices as b
	GROUP BY Region
	ORDER BY Total desc;
QUIT;

