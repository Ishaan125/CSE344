WITH DailyModelCounts AS (
    SELECT F.day_of_month, A.model, COUNT(*) AS cnt
    FROM Flights F
    JOIN N_Numbers N ON F.tail_num = N.n_number
    JOIN Aircraft_Types A ON N.mfr_mdl_code = A.atid
    WHERE F.cancelled = 0
    GROUP BY F.day_of_month, A.model),
DailyMinCounts AS (
    SELECT day_of_month, MIN(cnt) AS min_cnt
    FROM DailyModelCounts
    GROUP BY day_of_month)
SELECT DMC.day_of_month, DMC.model, DMC.cnt
FROM DailyModelCounts DMC
JOIN DailyMinCounts DMIN 
    ON DMC.day_of_month = DMIN.day_of_month 
    AND DMC.cnt = DMIN.min_cnt
ORDER BY DMC.day_of_month ASC, DMC.model ASC;