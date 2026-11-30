
SELECT * FROM employee ORDER BY employee_id ASC;
SELECT * FROM album;
SELECT  * FROM artist  ORDER BY artist_id DESC;
SELECT * FROM customer ORDER BY customer_id;
SELECT * FROM genre;
SELECT * FROM invoice;
SELECT * FROM invoice_line;
SELECT * FROM media_type;
SELECT * FROM playlist;
SELECT * FROM playlist_track;
SELECT * FROM track;


                --EASY QUESTIONS--

-- Q1: Who is the senior most employee based on job title?

SELECT first_name,
       title,
       levels 
FROM employee
ORDER BY levels DESC
LIMIT 1;

/* Insight:
This query identifies the employee with the highest organizational level,helping us understand
who holds the most senior position in the company.This can be useful for identifying senior management
and understanding the company's organizational hierarchy. */

------------------------------------------------------------------------------------------------------------
--Q2: who is the oldest employee?

SELECT first_name ,
       title ,
       AGE ( CURRENT_DATE, hire_date ) AS DAYS_WORKED 
from employee 
ORDER BY DAYS_WORKED DESC LIMIT 1;

/* Insight:
This query identifies employees who have been with the company for the longest period of time.
It can provide insight into employee experience and organizational tenure. */

---------------------------------------------------------------------------------------------------------------
--Q3 ARTIST WHO SANG THE MOST NO. OF SONGS?
					
SELECT artist.artist_id, artist.name, COUNT( track.track_id) as total_songs 
FROM artist JOIN album ON artist.artist_id = album.artist_id
            JOIN track ON album.album_id = track.album_id
GROUP BY artist.artist_id, artist.name ORDER BY total_songs DESC LIMIT 1;

/* This query identifies the artist who has performed the highest number of songs,
highlighting the artist with the largest contribution to the music library. */

-------------------------------------------------------------------------------------------------------------------
--Q4 WHICH COUNTRY HAS THE HIGHEST REVENUE?

SELECT invoice.billing_country,
SUM ( invoice.total ) as total_sales
FROM invoice
GROUP BY invoice.billing_country
ORDER BY total_sales DESC
LIMIT 1;

/* This query identifies the country generating the highest total revenue,
highlighting the company's most profitable market based on customer spending. */

---------------------------------------------------------------------------------------------------------------------

--Q5: which countries have the most invoices?

SELECT billing_country,
       COUNT ( billing_country) AS total_invoices
FROM invoice 
GROUP BY billing_country 
ORDER BY total_invoices DESC;

/*Insight:
This query identifies the countries with the highest number of invoices,
showing which countries have the most customer transactions. */

--------------------------------------------------------------------------------------------------------------------
--Q6: what are top 3 values of total invoice?

SELECT * 
from invoice 
order by total desc limit 3 ;

/* Insight:
This query identifies the three highest-value invoices,
highlighting the company's largest individual customer transactions. */

------------------------------------------------------------------------------------------------------------------------
--Q7. Which artists have the highest number of songs? 

SELECT artist.name, 
       COUNT ( track.track_id) AS total_tracks
FROM artist JOIN album 
                ON artist.artist_id = album.artist_id
			JOIN track 
			    ON album.album_id = track.album_id
GROUP BY artist.artist_id
ORDER BY total_tracks DESC;

/* Insight:
This query identifies the artists with the highest number of songs, 
highlighting which artists have the largest presence in the music library. */

-----------------------------------------------------------------------------------------------------------------------

--Q8. Which music genres contain the most tracks */	   

SELECT g.name,
       COUNT(t.track_id) AS total_tracks
FROM genre g JOIN track t
       ON g.genre_id = t.genre_id
GROUP BY g.genre_id
ORDER BY total_tracks DESC
LIMIT 1;

/* Insight:
This query identifies the music genre with the highest number of tracks,
highlighting the most prevalent genre in the music library. */ 

----------------------------------------------------------------------------------------------------------------
/* Q9: Which city has the best customers? We would like to throw a promotional Music 
Festival in the city we made the most money. Write a query that returns one city that 
has the highest sum of invoice totals. Return both the city name & sum of all invoice 
totals */ 

SELECT billing_city, SUM( total ) AS invoice_total
FROM invoice GROUP BY billing_city ORDER BY invoice_total DESC LIMIT 1; 

/* Insight:
This query identifies the city generating the highest total revenue,
highlighting the city with the strongest customer spending. */

-------------------------------------------------------------------------------------------------------------------
/* Q10 Who is the best customer? The customer who has spent the most money will be 
declared the best customer. Write a query that returns the person who has spent the 
most money */

SELECT customer.customer_id,
       customer.first_name, 
	   customer.last_name, 
	   SUM(invoice.total) AS total_spendings
FROM customer JOIN invoice 
                  ON customer.customer_id = invoice.customer_id
GROUP BY customer.customer_id
ORDER BY total_spendings DESC
LIMIT 1;

/* Insight:
This query identifies the customer who has spent the most money,
highlighting the company's highest-value customer based on total spending. */

-----------------------------------------------------------------------------------------------------------------
/* Q11 Return all the track names that have a song length longer than the average song length. 
Return the Name and Milliseconds for each track. Order by the song length with the 
longest songs listed first */

SELECT track.name, track.milliseconds 
from track
WHERE track.milliseconds > ( SELECT AVG(track.milliseconds)
                             FROM track)
ORDER BY track.milliseconds DESC;

/* Insight: 
This query identifies tracks that are longer than the average track duration, 
highlighting the longest songs in the music library. */

--------------------------------------------------------------------------------------------------------------------
                                --MODERATE QUESTIONS--
								
/* Q12 Write query to return the email, first name, last name, & Genre of all Rock Music 
listeners. Return your list ordered alphabetically by email starting with */ 

SELECT DISTINCT c.first_name,
                c.last_name,
                c.email,
                g.name AS ROCK_LISTENERS
FROM customer c JOIN invoice i 
                    ON c.customer_id = i.customer_id
                JOIN invoice_line y
				    ON i.invoice_id = y.invoice_id
				JOIN track t 
				    ON y.track_id = t.track_id
				JOIN genre g 
				    ON g.genre_id = t.genre_id

WHERE g.name = 'Rock'
ORDER BY c.email ASC ;

/* Insight:
This query identifies customers who have listened to Rock music,
providing their contact details and allowing the business to identify and target Rock music listeners. */

------------------------------------------------------------------------------------------------------------
/* Q13  Let's invite the artists who have written the most rock music in our dataset. Write a 
query that returns the Artist name and total track count of the top 10 rock bands  */

SELECT
    artist.artist_id,
    artist.name,
    COUNT(track.track_id) AS number_of_songs
FROM artist
JOIN album
    ON artist.artist_id = album.artist_id
JOIN track
    ON album.album_id = track.album_id
WHERE track.genre_id = '1'
GROUP BY artist.artist_id, artist.name
ORDER BY number_of_songs DESC
LIMIT 10;

/* Insight:
This query identifies the top 10 artists with the highest number of Rock tracks, 
highlighting the most prominent Rock artists in the music library. */

--------------------------------------------------------------------------------------------------------
                               
-- Q14 Which artists generate the highest revenue?

SELECT artist.name, 
       SUM( invoice_line.unit_price  * invoice_line.quantity) AS total_revenue
FROM artist JOIN album
               ON artist.artist_id = album.artist_id
			JOIN track
               ON track.album_id = album.album_id
			JOIN invoice_line
			   ON track.track_id = invoice_line.track_id
GROUP BY artist.artist_id, artist.name
ORDER BY total_revenue DESC;

/* Insight:
This query identifies the artists generating the highest revenue from track sales,
highlighting the most commercially successful artists in the music library. */

-------------------------------------------------------------------------------------------------------------					
-- Q15 What is the average amount spent by customers in each country?

WITH customer_spending AS (
    SELECT customer_id,
           billing_country,
           SUM(total) AS total_spent
    FROM invoice
    GROUP BY customer_id, billing_country
)

SELECT billing_country,
       AVG(total_spent) AS average_customer_spending
FROM customer_spending
GROUP BY billing_country
ORDER BY average_customer_spending DESC;

/* Insight:
This query calculates the average amount spent by customers in each country,
highlighting the countries where customers have the highest average spending. */

--------------------------------------------------------------------------------------------------------------------
--Q16 write a query returning customer names and thier total spendings and assign a rank also.

WITH customer_spendings AS (
SELECT c.first_name,
       c.last_name,
       SUM( il.unit_price * il.quantity) AS total_spendings
FROM customer c JOIN invoice ON c.customer_id = invoice.customer_id
                JOIN invoice_line il ON invoice.invoice_id = il.invoice_id
				GROUP BY c.first_name, c.last_name
				)
				
SELECT first_name,
       last_name,
	   total_spendings,
       DENSE_RANK() OVER ( ORDER BY total_spendings DESC  ) AS rank FROM customer_spendings;

/* Insight:
This query calculates each customer's total spending and assigns a rank based on their spending,
highlighting the highest-value customers and their relative position among all customers. */

-----------------------------------------------------------------------------------------------------------------------
                             --ADVANCE QUESTIONS--
							 
/*17. Find how much amount spent by each customer on artists? Write a query to return 
customer name, artist name and total spent */

WITH custom AS ( SELECT customer.first_name,
                        customer.last_name,
						artist.name, 
						SUM( il.unit_price * il.quantity) AS total_spendings
FROM customer 
                JOIN invoice 
				            ON customer.customer_id = invoice.customer_id
                JOIN invoice_line il 
				            ON il.invoice_id = invoice.invoice_id
				JOIN track 
				            ON track.track_id = il.track_id
				JOIN album 
				            ON album.album_id = track.album_id
				JOIN artist 
				            ON artist.artist_id = album.artist_id

GROUP BY customer.first_name,customer.last_name, artist.name
ORDER BY total_spendings DESC, customer.first_name,customer.last_name )

SELECT first_name ,last_name, name, total_spendings FROM custom ORDER BY  first_name , name , total_spendings DESC;

/* Insight:
This query calculates how much each customer has spent on each artist, 
helping identify customer preferences and the artists generating the most spending from individual customers. */

----------------------------------------------------------------------------------------------------------------------
/* 18. We want to find out the most popular music Genre for each country. We determine the 
most popular genre as the genre with the highest amount of purchases. Write a query 
that returns each country along with the top Genre. For countries where the maximum 
number of purchases is shared return all Genres */

WITH popular_genre AS ( 
SELECT invoice.billing_country AS country,
       genre.name AS genre, 
       COUNT(il.quantity) AS purchases,
	   ROW_NUMBER() OVER( PARTITION BY invoice.billing_country ORDER BY COUNT(il.quantity ) DESC) as row_num

FROM invoice JOIN invoice_line il ON invoice.invoice_id = il.invoice_id
             JOIN track ON track.track_id = il.track_id
			 JOIN genre ON track.genre_id = genre.genre_id
GROUP BY 1,2 
ORDER BY 1,3 DESC;) 

SELECT * FROM popular_genre WHERE row_num = 1;

/* Insight:
This query identifies the most popular music genre in each country based on the number of purchases, 
helping reveal country-specific music preferences and demand patterns. */

----------------------------------------------------------------------------------------------------------------------
/* 19. Write a query that determines the customer that has spent the most on music for each 
country. Write a query that returns the country along with the top customer and how 
much they spent. For countries where the top amount spent is shared, provide all 
customers who spent this amount */

WITH customer_with_country AS (
SELECT c.first_name,
       c.last_name,
	   c.country,
	   SUM( il.unit_price * il.quantity) AS total_spent,
	   ROW_NUMBER () OVER( PARTITION BY c.country ORDER BY SUM(il.unit_price * il.quantity) DESC) AS row_num
FROM customer c JOIN invoice i ON c.customer_id = i.customer_id
                JOIN invoice_line il ON il.invoice_id = i.invoice_id
GROUP BY 1,2,3
ORDER BY 3,4,5 )

SELECT * FROM customer_with_country WHERE row_num = 1 ORDER BY total_spent DESC;

/* Insight:
This query identifies the highest-spending customer in each country,
helping reveal the top customer in every market and the countries with the most valuable individual customers. */
-----------------------------------------------------------------------------------------------------------------------



