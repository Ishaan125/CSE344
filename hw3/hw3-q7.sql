SELECT F.origin, F.fid, F.duration_mins
FROM Flights F
JOIN (
    SELECT origin, MAX(duration_mins) AS max_duration
    FROM Flights
    GROUP BY origin
) S ON F.origin = S.origin AND F.duration_mins = S.max_duration;