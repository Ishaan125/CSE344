SELECT CC.description AS cancellation_reason,
    COUNT(F.fid) AS num_flights
FROM Cancellation_Codes AS CC
    LEFT OUTER JOIN Flights AS F ON CC.ccid = F.cancellation_code
GROUP BY CC.ccid,
    CC.description;
