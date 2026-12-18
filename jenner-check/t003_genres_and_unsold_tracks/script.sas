PROC SQL;
title 'Insights on Genres, Tracks and Media types';
SELECT DISTINCT (a.Quantity) as Nbr_SongCopiesSold, 
		b.name as TrackName, b.Composer as TrackComposer, 
		(b.Milliseconds)/60000 as Song_Minutes, (b.Bytes)/1000000 as Megabytes, 
		c.Name as MediaType, f.Genre as AlbumGenre, I.title as AlbumTitle, g.Name as TrackGenre
	FROM chinook.invoice_items as a, chinook.tracks as b, chinook.media_types as c, chinook.playlist_track as d, 
		 chinook.playlists as e, chinook.album_genre as f, chinook.ALBUMS as I, chinook.genres as g
	WHERE a.trackId = b.trackId 
		and b.mediatypeid = c.mediatypeid 
		and b.trackID = d.trackID 
		and d.playlistid = e.playlistid 
		and b.albumID = i.albumID 
		and i.albumID = f.albumID 
		and b.genreID = g.genreID
	GROUP BY TrackName;
QUIT;

/*Yearly Purchasing Trend of High Priced Tracks (i.e Unit Price = 1.99 or != 0.99)*/

PROC SQL;
title 'Yearly purchase trend of High Price Tracks';
SELECT year(datepart(c.invoicedate)) as Year, count(a.invoiceID) 'Nbr_Tracks', b.unitprice
	FROM chinook.invoice_items as a, chinook.tracks as b, chinook.invoices as c
	WHERE a.trackid = b.trackid and a.invoiceid = c.invoiceid
	GROUP BY b.UnitPrice, Year
	Having b.UnitPrice > 1;
QUIT;

/*Are there tracks that have no sales? How many bytes do we save by deleting them?*/

PROC SQL;
title 'List of Unsold Songs';
SELECT unique(b.trackID) 'Track_ID', b.name 'Track_Name', (b.bytes)/1000000 'Track_Size_in_MB'
	FROM chinook.tracks as b
	WHERE b.trackID NOT IN (SELECT trackID FROM chinook.invoice_items);
QUIT;

PROC SQL;
title 'Bytes Saved by Deleting Unsold Tracks';
SELECT count(unique(b.trackID)) 'Number of Unsold Tracks', sum((b.bytes)/1000000) 'Total_Bytes_Saved in MB'
	FROM chinook.tracks as b
	WHERE b.trackID NOT IN (SELECT trackID FROM chinook.invoice_items);
QUIT;

/* Are there any characteristics related to these tracks? (Analyzed as per AlbumID, MediaType and GenreID)*/

PROC SQL outobs=5;
title 'Top 5 Albums with MAX Unsold Songs';
SELECT b.albumid as AlbumID, count(b.albumid) as Nbr_UnsoldSongs
	FROM chinook.tracks as b
	WHERE b.trackID NOT IN (SELECT trackID FROM chinook.invoice_items)
	GROUP BY b.albumid
	ORDER BY 2 desc;
QUIT;

PROC SQL outobs=5;
title 'Top 5 Genres with MAX Unsold Songs';
SELECT b.genreid as GenreID, count(b.genreid) as Nbr_UnsoldSongs
	FROM chinook.tracks as b
	WHERE b.trackID NOT IN (SELECT trackID FROM chinook.invoice_items)
	GROUP BY b.genreid
	ORDER BY 2 desc;
QUIT;

PROC SQL outobs=5;
title 'Top 5 MediaTypes with MAX Unsold Songs';
SELECT b.mediatypeid as MediaTypeID, count(b.mediatypeid) as Nbr_UnsoldSongs
	FROM chinook.tracks as b
	WHERE b.trackID NOT IN (SELECT trackID FROM chinook.invoice_items)
	GROUP BY b.mediatypeid
	ORDER BY 2 desc;
QUIT;

