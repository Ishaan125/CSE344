SELECT N.n_number AS n_number,
    A.num_seats AS capacity,
    A.model AS model
FROM N_Numbers AS N
    JOIN Aircraft_Types AS A 
        ON N.mfr_mdl_code = A.atid
WHERE N.name = 'UNIVERSITY OF WASHINGTON'
ORDER BY A.model ASC,
    N.n_number ASC;
