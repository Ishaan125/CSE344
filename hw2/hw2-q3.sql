SELECT F.tail_num AS tail_num,
    C.cname AS carrier,
    A.mfr AS mfr,
    A.model AS model,
    COUNT(*) AS cnt
FROM Flights AS F
    JOIN Carriers AS C ON F.cid = C.cid
    JOIN N_Numbers AS N ON F.tail_num = N.n_number
    JOIN Aircraft_Types AS A ON N.mfr_mdl_code = A.atid
WHERE F.cancelled = 0
GROUP BY F.tail_num,
    F.cid,
    C.cname,
    A.atid,
    A.mfr,
    A.model
ORDER BY cnt DESC,
    F.tail_num ASC
LIMIT 25;
