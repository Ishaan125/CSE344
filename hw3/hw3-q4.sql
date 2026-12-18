SELECT DISTINCT C.cname AS carrier_name
FROM Flights F
JOIN Carriers C ON F.cid = C.cid
WHERE F.cancelled = 0
  AND F.cid NOT IN (
      SELECT cid
      FROM Flights
      WHERE cancelled = 0
      GROUP BY cid, year, month, day_of_month
      HAVING (SUM(CASE WHEN arr_delay <= 15 THEN 1.0 ELSE 0.0 END) / COUNT(*)) < 0.70
  );
