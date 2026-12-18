WITH ConnectionFactors AS (
    SELECT origin AS airport, COUNT(DISTINCT dest) AS connection_factor
    FROM Flights
    GROUP BY origin
)
SELECT DISTINCT CF.airport AS airport
FROM ConnectionFactors CF
WHERE CF.airport NOT IN (
    SELECT DISTINCT F.origin
    FROM Flights F
    JOIN ConnectionFactors CF_orig ON F.origin = CF_orig.airport
    LEFT JOIN ConnectionFactors CF_dest ON F.dest = CF_dest.airport
    WHERE CF_orig.connection_factor >= COALESCE(CF_dest.connection_factor, 0)
);
