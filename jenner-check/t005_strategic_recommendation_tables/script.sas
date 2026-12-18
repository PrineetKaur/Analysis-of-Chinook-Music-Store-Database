PROC SQL;
title'Table for Purchase Strategy';
	SELECT distinct g.Name as Genre_name, count(i.invoiceId) as Nbr_of_Orders, i.billingcountry as Country
		from chinook.playlists as p,
			 chinook.playlist_track as pt,
			 chinook.genres as g,
			 chinook.tracks as t,
			 chinook.invoice_items as itm,
			 chinook.invoices as i
	where p.playlistID = pt.playlistID
		and g.genreID = t.genreID
		and pt.trackID = t.trackID
		and itm.trackID = t.trackID
		and itm.invoiceID = i.invoiceID
		and  i.billingcountry = 'USA'
	GROUP BY g.Name
	ORDER BY 2 desc;
QUIT;


PROC SQL;
title'Table for Product Sales Strategy';
SELECT Sales_Type,count(invoiceID) as Count_of_Product_Purchased
	FROM 
		(SELECT invoiceID, "Single Track Purchase" as Sales_Type
			FROM chinook.invoice_items
			GROUP BY invoiceID
			HAVING count(distinct TrackID) = 1
		UNION
		SELECT invoiceID, "Multiple Track Purchase" as Sales_Type
			FROM chinook.invoice_items
			GROUP BY invoiceID
			HAVING count(distinct TrackID) ne 1)
GROUP BY Sales_Type;
QUIT;


PROC SQL OUTOBS=20;
title'Table for New Product Development';
	SELECT distinct g.Name as Genre_name, a.Name as Artist_Name, count(i.invoiceId) as Nbr_of_Orders
		from chinook.playlists as p,
			 chinook.playlist_track as pt,
			 chinook.genres as g,
			 chinook.tracks as t,
			 chinook.invoice_items as itm,
			 chinook.invoices as i,
			 chinook.artists as a,
			 chinook.albums as alb
	where p.playlistID = pt.playlistID
		and g.genreID = t.genreID
		and pt.trackID = t.trackID
		and itm.trackID = t.trackID
		and itm.invoiceID = i.invoiceID
		and a.artistID = alb.artistID
		and alb.albumID = t.albumID
		and  i.billingcountry = 'Canada'
	GROUP BY a.Name
	ORDER BY 3 desc;
QUIT;

QUIT;

PROC SQL outobs=10;
title'Table for Operational Efficiency';
SELECT DISTINCT(a.Country), Sum(b.Total) as Total_Sales                                                                                     
	FROM chinook.customers as a, chinook.invoices as b
	GROUP BY Country
	ORDER BY Total_Sales desc;
QUIT;

PROC SQL outobs=5;
title 'Table1 for Marketing Campaigns (Top 5 Countries with Least Customers)';
SELECT DISTINCT(a.Country), Count(a.CustomerID) as Number_Of_Customers                                                                                    
	FROM chinook.customers as a, chinook.invoices as b
	GROUP BY Country
	ORDER BY 2;
QUIT;

PROC SQL;
title'Table2 for Marketing Campaigns (Customers for Target Campaigns)';
SELECT FirstName,LastName,Country
	FROM chinook.customers
WHERE Country IN("Austria","Finland","Spain","Chile", "Norway"); 
QUIT;


PROC SQL outobs=5;
title'Table for Loyalty Rewards';
SELECT DISTINCT i.customerID, c.FirstName as First_Name, c.LastName as Last_Name, 
			 int((Max(Datepart(InvoiceDate)) - Min(Datepart(InvoiceDate))))/365.25 as Loyalty_Period,
			 Count(InvoiceID) as Number_Of_Orders
	FROM chinook.invoices as i,
		 chinook.customers as c
	WHERE i.customerID = c.customerID
	GROUP BY i.CustomerID
	ORDER BY Loyalty_Period DESC;
QUIT;


PROC SQL;
title'Table for Product Marketing Strategy';
SELECT mt.Name as Media_Type_Name, count(distinct t.TrackID) as Nbr_of_Tracks_Sold
	FROM chinook.Tracks as t,
		 chinook.Media_Types as mt
	WHERE t.MediaTypeID = mt.MediaTypeID
	GROUP BY 1
	ORDER BY 2 desc;
QUIT;


PROC SQL;
title'Table for Employee Recognition';
SELECT b.supportRepID as EmployeeID, count(distinct(a.InvoiceID)) as Invoices_Made, Sum(a.Total) as TotalSales
	FROM chinook.invoices as a, chinook.customers as b, chinook.employees as c
	WHERE a.customerID = b.customerID
	GROUP BY b.supportrepID;
QUIT;


PROC SQL;
title'Table for Customer Service';
SELECT DISTINCT e.employeeID as SupportRepID, e.title as Title, e.country as Country, e.Firstname, e.Lastname, 
	year(today()) - year(datepart(e.BirthDate)) as Age, abs(int((Datepart(hiredate)) - (Datepart(today())))/365.25) as Tenure_of_Agent, Sum(i.Total) as Total_Sales
	FROM chinook.employees as e,
		 chinook.customers as c,
		 chinook.invoices as i
	WHERE e.employeeID = c.supportRepID
		AND c.customerID = i.customerID
		AND title contains "Sales Support Agent"
	GROUP BY 1;
QUIT;









