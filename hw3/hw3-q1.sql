SELECT C.cname AS carrier_name, F.origin, F.dest, F.distance_mi, COUNT(*) AS num_flights
FROM Flights F
JOIN Carriers C ON F.cid = C.cid
WHERE F.distance_mi IN (
    SELECT DISTINCT distance_mi 
    FROM Flights 
    ORDER BY distance_mi DESC 
    LIMIT 10
)
GROUP BY C.cname, F.origin, F.dest, F.distance_mi
ORDER BY distance_mi DESC, origin ASC, dest ASC, carrier_name ASC;