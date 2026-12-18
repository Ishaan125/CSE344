SELECT DISTINCT N.n_number AS n_number,
    N.name AS name,
    N.city AS city
FROM N_Numbers AS N
    JOIN Flights AS F ON N.n_number = F.tail_num
WHERE N.year_mfr = '2024'
    AND UPPER(N.city || ', ' || N.state) = UPPER(F.origin_city);
