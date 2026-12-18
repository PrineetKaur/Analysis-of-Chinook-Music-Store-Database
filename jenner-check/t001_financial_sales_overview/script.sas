PROC SQL;
title "Yearly Trend of Invoices";
SELECT Year(datepart(InvoiceDate)) as Year, Count(DISTINCT(b.InvoiceID)) 'Nbr_of_Orders', 
		Sum(b.Quantity)/Count(DISTINCT(b.InvoiceID)) 'Avg_Nbr_Tracks_per_Order', 
		Sum(b.UnitPrice)/Count(DISTINCT(b.InvoiceID)) 'Avg_Revenue_per_Order' 
	FROM chinook.invoice_items as b, chinook.invoices as a
	WHERE a.invoiceID = b.invoiceID
	GROUP BY Year; 
QUIT;


PROC SQL;
title 'Monthy Sales and Number of Invoices';
SELECT DISTINCT(MONTH(DATEPART(InvoiceDate))) as Month, Year(DATEPART(InvoiceDate)) as Year, 
		Sum(TOTAL) as TotalSales, Count(InvoiceID) as Nbr_of_Invoices
	FROM chinook.invoices
	GROUP BY Month, Year
	ORDER BY Year, Month;
QUIT;

/*How many purchases are made per invoice?*/

PROC SQL;
title 'Revenue and Quantity per Invoice';
SELECT DISTINCT(InvoiceID) as Invoice_ID, Count(Quantity) as PurchasesMade, Sum(UnitPrice) as OrderCost
	FROM chinook.invoice_items
	GROUP BY InvoiceID;
QUIT;

PROC SQL;
title 'Overview of Invoices';
SELECT Count(DISTINCT(InvoiceID)) as Nbr_of_Orders, Sum(Quantity)/Count(DISTINCT(InvoiceID)) as Average_QuantityPerOrder, SUM(UnitPrice)/Count(DISTINCT(InvoiceID)) as Average_RevenuePerOrder
	FROM chinook.invoice_items; 
QUIT;

/*Summary of the complete Sales Data*/

PROC SQL;
title 'Overall Sales Overview';
SELECT Count(Distinct(a.InvoiceID)) 'Nbr_of_Orders(Invoices)', Count(Distinct(a.CustomerID)) 'Nbr_of_Customers', 
	   Count(Distinct(b.TrackID)) 'Nbr_TracksSold', Sum(b.Quantity) 'Total_Quantity', Sum(a.Total) 'Total_Revenue', 
	   Count(Distinct(A.BillingCountry)) 'Nbr_of_Countries', 
	   int(max(datepart(a.invoicedate)) - min(datepart(a.invoicedate)))/365.25 'Total_Years'
	FROM chinook.invoices as a, chinook.invoice_items as b
	WHERE a.invoiceID = b.invoiceID; 
QUIT;

