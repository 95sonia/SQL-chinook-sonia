--PRIMERA PARTE
--ejercicio 1: Clientes de Brasil
SELECT firstname, lastname FROM customers WHERE country = 'Brazil'

--ejercicio 2
SELECT lastname, firstname, title FROM employees WHERE title = 'Sales Support Agent'

--ejercicio 3
SELECT name FROM tracks WHERE composer = 'AC/DC'
-- comprobar si alguna otra cancion contiene ese nombre de compositor: SELECT * FROM tracks WHERE composer LIKE '%AC/DC%'

--ejercicio 4: Obtén los campos de los clientes que no sean de USA: Nombre completo, ID, País
SELECT customerid, firstname, lastname, country FROM customers WHERE country != 'USA'

--ejercicio 5: empleados que son agentes de ventas: Nombre completo, Dirección (Ciudad, Estado, País) y email
SELECT firstname || ' ' || lastname AS Nombre_completo, address || ' ' || city || ' ' || state || ' ' || country AS Dirección 
FROM employees 
WHERE title = 'Sales Support Agent' 

--ejercicio 6: países no repetidos a los que se han emitido facturas
SELECT DISTINCT billingcountry FROM invoices

--ejercicio 7: estados de USA no repetidos de donde son los clientes y cuántos clientes en cada uno 
SELECT State, COUNT(*) FROM customers WHERE Country = 'USA' GROUP BY State;

--ejercicio 8: Cuántos artículos tiene la factura 37
SELECT SUM(Quantity) FROM invoice_items WHERE invoiceid = 37

--ejercicio 9: Cuántas canciones tiene ‘AC/DC’
SELECT COUNT(Composer) FROM tracks WHERE Composer = 'AC/DC'
--otra forma: SELECT COUNT(Composer) FROM tracks WHERE Composer like '%AC/DC%'

--ejercicio 10: Cuántos artículos tiene cada factura 
SELECT invoiceid, SUM(quantity) AS SumaArticulos FROM invoice_items GROUP BY invoiceid

--ejercicio 11: Cuántas facturas hay de cada país (REVISAR - tengo 2 columnas, falta sumar los paises que se repiten)
SELECT billingcountry, COUNT(*) AS Facturastotales FROM invoices GROUP BY billingcountry

--ejercicio 12: Cuántas facturas ha habido en 2009 y 2011 (REVISAR!!!!!!)
SELECT COUNT(*) FROM invoices WHERE invoicedate BETWEEN '2009-01-01' AND '2009-12-31'
SELECT COUNT(*) FROM invoices WHERE invoicedate BETWEEN '2011-01-01' AND '2011-12-31'
--(83 + 83 = 166)

--ejercicio 13: Cuántas facturas ha habido entre 2009 y 2011. (RESULTADO  = 249 facturas)
SELECT COUNT(*) FROM invoices WHERE invoicedate BETWEEN '2009-01-01' AND '2011-12-31'

--ejercicio 14: Cuántas clientes hay de España y de Brasil 

SELECT country, COUNT(*) FROM customers where country ='Brazil' AND country = 'Spain' GROUP BY country

--ejercicio 15: Obtén las canciones que su título empieza por ‘You’

SELECT name FROM tracks where name LIKE 'You%'

--SEGUNDA PARTE (Usar JOIN)
--ejercicio 1: facturas de Clientes de Brasil, Nombre del cliente, Id de factura, fecha de la factura y el país de la factura
SELECT c.FirstName, i.InvoiceId, i.InvoiceDate, i.BillingCountry
FROM customers c
JOIN invoices i ON c.CustomerId = i.CustomerId
WHERE c.Country = 'Brazil';

--ejercicio 2: Obtén cada factura asociada a cada agente de ventas con su nombre completo
SELECT e.firstname || ' ' || e.lastname AS Nombre_completo, i.InvoiceId
FROM employees e
JOIN customers c
ON c.SupportRepId = e.EmployeeId
JOIN invoices i
ON i.CustomerId = c.CustomerId
WHERE e.title = 'Sales Support Agent';

--ejercicio 3: Obtén el nombre del cliente, el país, el nombre del agente y el total
--columnas separadas por comas dentro del select!!

SELECT c.firstname || ' ' || c.LastName AS nombre_cliente, 
c.country, e.FirstName || ' ' || e.LastName AS nombre_agente, 
i.Total
FROM customers c
JOIN employees e ON e.EmployeeId = c.SupportRepId
JOIN invoices i ON i.CustomerId = c.CustomerId


--ejercicio 4: Obtén cada artículo de la factura con el nombre de la canción
SELECT i.invoiceid, t.Name
FROM invoices i
JOIN invoice_items ii
ON ii.InvoiceId = i.InvoiceId
JOIN tracks t
ON t.TrackId = ii.TrackId

--ejercicio 5: Muestra todas las canciones con su nombre, formato, álbum y género

SELECT t.name, mt.name,  a.title, g.name
FROM tracks t
JOIN media_types mt
ON mt.MediaTypeId = t.MediaTypeId
JOIN albums a
ON a. albumid = t.AlbumId
JOIN genres g
ON g.GenreId = t.GenreId

--ejercicio 6: Cuántas canciones hay en cada playlist

SELECT p.name, COUNT (*)
FROM playlists p
JOIN playlist_track pt
ON pt.PlaylistId = p.PlaylistId
GROUP BY p.Name

--ejercicio 7: Cuánto ha vendido cada empleado  (SIN TERMINAR)

SELECT e.FirstName || ' ' || e.LastName, e.ReportsTo
FROM employees e




--ejercicio 8: ¿Quién ha sido el agente de ventas que más ha vendido en 2009?
--ejercicio 9: ¿Cuáles son los 3 grupos que más han vendido?


