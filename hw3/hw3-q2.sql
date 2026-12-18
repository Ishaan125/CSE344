(SELECT F.origin, F.origin_city, F.dest, F.dest_city, COUNT(*) AS num_flights
FROM Flights F
WHERE cancelled = 0
GROUP BY F.origin, F.origin_city, F.dest, F.dest_city
ORDER BY num_flights DESC
LIMIT 20)
UNION
(SELECT F.origin, F.origin_city, F.dest, F.dest_city, COUNT(*) AS num_flights
FROM Flights F
WHERE cancelled = 0
GROUP BY F.origin, F.origin_city, F.dest, F.dest_city
HAVING COUNT(*) = 1)
ORDER BY num_flights ASC, origin ASC, dest ASC;