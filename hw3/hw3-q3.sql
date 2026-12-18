SELECT num_carriers as competition_factor, COUNT(*) AS num_routes
FROM (SELECT origin, dest, COUNT(DISTINCT cid) AS num_carriers
    FROM Flights F
    GROUP BY origin, dest) AS subquery
GROUP BY num_carriers
ORDER BY competition_factor DESC;
