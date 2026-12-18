SELECT A.atid, A.mfr, A.model, A.num_seats, COUNT(N.n_number) AS count_n_numbers
FROM Aircraft_Types A
JOIN N_Numbers N ON A.atid = N.mfr_mdl_code
WHERE N.n_number NOT IN (
    SELECT DISTINCT tail_num 
    FROM Flights 
    WHERE tail_num IS NOT NULL
) AND A.num_seats > 500
GROUP BY A.atid, A.mfr, A.model, A.num_seats
ORDER BY count_n_numbers DESC;
