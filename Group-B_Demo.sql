-- Display how long a rental car was rented out for 
SELECT 
	(c.FirstName || ' ' || c.LastName) AS CustomerName,
	(v.Make || ' ' || v.Model || ' ' || v.Year) AS Vehicle,
	((s.FinalPrice / r.RentRate) || ' days') AS Duration,
	s.SaleDate AS StartDate
FROM Customer c
	JOIN Sale s ON (s.CustomerID = c.CustomerID)
	JOIN Vehicle v ON (v.VehicleID = s.VehicleID)
	JOIN Rental r ON (r.VehicleID = v.VehicleID)
WHERE v.ForRent = 1 AND v.ForSale = 0;

-- Display the total revenue of all dealerships, in descending order
SELECT
	d.DealershipName,
	'$' || SUM(s.FinalPrice) AS Revenue
FROM Dealership d
	JOIN Vehicle v ON (v.DealershipID = d.DealershipID)
	JOIN Sale s ON (s.VehicleID = v.VehicleID)
GROUP BY d.DealershipID
ORDER BY SUM(s.FinalPrice) DESC;

-- Display the average budget of customers grouped by city
SELECT
	CustomerCity AS City,
	AVG(Budget) AS AverageBudget
FROM Customer
GROUP BY City;