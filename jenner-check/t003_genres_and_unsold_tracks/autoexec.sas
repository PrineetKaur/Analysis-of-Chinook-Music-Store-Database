/* cap input rows for the captured run */
options obs=100;

/* small stand-in for the Chinook tables the script reads (the original libname points at a local drive) */
libname chinook ".";

data chinook.customers;
  input CustomerID FirstName :$10. LastName :$10. Company :$12. Country :$14. SupportRepID;
  datalines;
1 Ana Silva Embraer Brazil 3
2 Lars Berg . Norway 4
3 Mia Koch . Germany 3
4 Tom Gray Acme USA 5
5 Eva Novak . Austria 4
6 Jon Fox . Canada 5
7 Kim Lee . Finland 3
8 Pia Roca . Spain 4
9 Leo Diaz . Chile 5
10 Amy Lund . France 3
;
run;

data chinook.employees;
  infile datalines dlm='|';
  input EmployeeID LastName :$10. FirstName :$10. Title :$30. BirthDate :datetime18. HireDate :datetime18. Country :$8.;
  format BirthDate HireDate datetime20.;
  datalines;
1|Adams|Andrew|General Manager|18FEB1962:00:00:00|14AUG2002:00:00:00|Canada
3|Peacock|Jane|Sales Support Agent|29AUG1973:00:00:00|01APR2002:00:00:00|Canada
4|Park|Margaret|Sales Support Agent|19MAR1947:00:00:00|03MAY2003:00:00:00|Canada
5|Johnson|Steve|Sales Support Agent|03MAR1965:00:00:00|17OCT2003:00:00:00|Canada
;
run;

data chinook.invoices;
  input InvoiceID CustomerID InvoiceDate :datetime18. BillingCountry :$14. Total;
  format InvoiceDate datetime20.;
  datalines;
1 1 05JAN2009:00:00:00 Brazil 1.98
2 2 22FEB2009:00:00:00 Norway 3.96
3 3 03MAR2010:00:00:00 Germany 5.94
4 4 11APR2010:00:00:00 USA 0.99
5 5 19MAY2011:00:00:00 Austria 1.98
6 6 02JUN2011:00:00:00 Canada 3.96
7 7 14JUL2012:00:00:00 Finland 8.91
8 8 25AUG2012:00:00:00 Spain 1.98
9 9 06SEP2013:00:00:00 Chile 3.96
10 10 17OCT2013:00:00:00 France 5.94
11 4 28NOV2013:00:00:00 USA 1.98
12 6 09DEC2013:00:00:00 Canada 0.99
;
run;

data chinook.invoice_items;
  input InvoiceLineID InvoiceID TrackID UnitPrice Quantity;
  datalines;
1 1 1 0.99 1
2 1 2 0.99 1
3 2 3 0.99 1
4 2 4 0.99 1
5 2 5 1.99 1
6 3 1 0.99 1
7 4 2 0.99 1
8 5 3 0.99 1
9 5 6 0.99 1
10 6 4 1.99 1
11 6 5 1.99 1
12 7 7 0.99 1
13 8 1 0.99 2
14 9 8 1.99 2
15 10 9 0.99 1
16 11 2 0.99 2
17 12 3 0.99 1
;
run;

data chinook.tracks;
  input TrackID Name :$14. Composer :$10. MediaTypeID GenreID AlbumID Milliseconds Bytes UnitPrice;
  datalines;
1 Thunder Rivers 1 1 1 240000 8000000 0.99
2 Skyline Rivers 1 1 1 200000 6500000 0.99
3 Harbor Lee 2 2 2 180000 5000000 0.99
4 Midnight Lee 1 3 2 260000 9000000 1.99
5 Parade Fox 1 3 3 300000 9500000 1.99
6 Lantern Fox 2 2 3 210000 7000000 0.99
7 Oasis Gray 1 1 1 190000 6000000 0.99
8 Echo Gray 1 3 2 250000 8500000 1.99
9 Ember Roca 2 2 3 220000 7200000 0.99
10 Static Roca 1 1 1 230000 7400000 0.99
11 Drift Roca 2 2 2 170000 5200000 0.99
12 Haze Diaz 1 3 3 205000 6600000 0.99
;
run;

data chinook.media_types;
  input MediaTypeID Name :$20.;
  datalines;
1 MPEG_audio
2 AAC_audio
;
run;

data chinook.genres;
  input GenreID Name :$10.;
  datalines;
1 Rock
2 Jazz
3 Pop
;
run;

data chinook.artists;
  input ArtistID Name :$12.;
  datalines;
1 The_Rivers
2 Lee_Trio
3 Fox_Band
;
run;

data chinook.albums;
  input AlbumID Title :$14. ArtistID;
  datalines;
1 First_Light 1
2 Night_Sets 2
3 Open_Air 3
;
run;

data chinook.playlists;
  input PlaylistID Name :$12.;
  datalines;
1 Music
2 Favorites
;
run;

data chinook.playlist_track;
  input PlaylistID TrackID;
  datalines;
1 1
1 2
1 3
1 4
1 5
1 6
1 7
1 8
1 9
2 1
2 4
;
run;

data chinook.album_genre;
  input AlbumID Genre :$10.;
  datalines;
1 Rock
2 Jazz
3 Pop
;
run;
