SELECT DISTINCT C.cname AS name
FROM Carriers AS C
JOIN Flights AS F 
    ON F.cid = C.cid
WHERE F.origin = 'SEA' 
    AND F.dest_city = 'Chicago, IL';
