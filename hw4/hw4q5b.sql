-- For each query, an output value of 1 for max_<attribute> means that
-- the displayed FD holds. A value greater than 1 means that it fails.
-- The queries test all minimal non-trivial FDs found in the data.

-- Candidate determinant: a
SELECT MAX(cnt_b) AS max_b, MAX(cnt_c) AS max_c, MAX(cnt_d) AS max_d,
       MAX(cnt_e) AS max_e, MAX(cnt_f) AS max_f, MAX(cnt_day) AS max_day
FROM (
    SELECT COUNT(DISTINCT b) AS cnt_b, COUNT(DISTINCT c) AS cnt_c,
           COUNT(DISTINCT d) AS cnt_d, COUNT(DISTINCT e) AS cnt_e,
           COUNT(DISTINCT f) AS cnt_f,
           COUNT(DISTINCT day_of_month) AS cnt_day
    FROM Travel
    GROUP BY a
);
-- Results: 9, 2, 2, 9, 16, 31. No non-trivial FD has determinant a.

-- Candidate determinant: b
SELECT MAX(cnt_a) AS max_a, MAX(cnt_c) AS max_c, MAX(cnt_d) AS max_d,
       MAX(cnt_e) AS max_e, MAX(cnt_f) AS max_f, MAX(cnt_day) AS max_day
FROM (
    SELECT COUNT(DISTINCT a) AS cnt_a, COUNT(DISTINCT c) AS cnt_c,
           COUNT(DISTINCT d) AS cnt_d, COUNT(DISTINCT e) AS cnt_e,
           COUNT(DISTINCT f) AS cnt_f,
           COUNT(DISTINCT day_of_month) AS cnt_day
    FROM Travel
    GROUP BY b
);
-- Results: 7, 5, 8, 1, 16, 31. Therefore b -> e.

-- Candidate determinant: c
SELECT MAX(cnt_a) AS max_a, MAX(cnt_b) AS max_b, MAX(cnt_d) AS max_d,
       MAX(cnt_e) AS max_e, MAX(cnt_f) AS max_f, MAX(cnt_day) AS max_day
FROM (
    SELECT COUNT(DISTINCT a) AS cnt_a, COUNT(DISTINCT b) AS cnt_b,
           COUNT(DISTINCT d) AS cnt_d, COUNT(DISTINCT e) AS cnt_e,
           COUNT(DISTINCT f) AS cnt_f,
           COUNT(DISTINCT day_of_month) AS cnt_day
    FROM Travel
    GROUP BY c
);
-- Results: 3, 13, 3, 11, 17, 32. No non-trivial FD has determinant c.

-- Candidate determinant: d
SELECT MAX(cnt_a) AS max_a, MAX(cnt_b) AS max_b, MAX(cnt_c) AS max_c,
       MAX(cnt_e) AS max_e, MAX(cnt_f) AS max_f, MAX(cnt_day) AS max_day
FROM (
    SELECT COUNT(DISTINCT a) AS cnt_a, COUNT(DISTINCT b) AS cnt_b,
           COUNT(DISTINCT c) AS cnt_c, COUNT(DISTINCT e) AS cnt_e,
           COUNT(DISTINCT f) AS cnt_f,
           COUNT(DISTINCT day_of_month) AS cnt_day
    FROM Travel
    GROUP BY d
);
-- Results: 1, 9, 1, 9, 16, 31. Therefore d -> a and d -> c.

-- Candidate determinant: e
SELECT MAX(cnt_a) AS max_a, MAX(cnt_b) AS max_b, MAX(cnt_c) AS max_c,
       MAX(cnt_d) AS max_d, MAX(cnt_f) AS max_f, MAX(cnt_day) AS max_day
FROM (
    SELECT COUNT(DISTINCT a) AS cnt_a, COUNT(DISTINCT b) AS cnt_b,
           COUNT(DISTINCT c) AS cnt_c, COUNT(DISTINCT d) AS cnt_d,
           COUNT(DISTINCT f) AS cnt_f,
           COUNT(DISTINCT day_of_month) AS cnt_day
    FROM Travel
    GROUP BY e
);
-- Results: 7, 4, 5, 8, 16, 31. No non-trivial FD has determinant e.

-- Candidate determinant: f
SELECT MAX(cnt_a) AS max_a, MAX(cnt_b) AS max_b, MAX(cnt_c) AS max_c,
       MAX(cnt_d) AS max_d, MAX(cnt_e) AS max_e, MAX(cnt_day) AS max_day
FROM (
    SELECT COUNT(DISTINCT a) AS cnt_a, COUNT(DISTINCT b) AS cnt_b,
           COUNT(DISTINCT c) AS cnt_c, COUNT(DISTINCT d) AS cnt_d,
           COUNT(DISTINCT e) AS cnt_e,
           COUNT(DISTINCT day_of_month) AS cnt_day
    FROM Travel
    GROUP BY f
);
-- Results: 7, 10, 5, 7, 7, 32. No non-trivial FD has determinant f.

-- Candidate determinant: day_of_month
SELECT MAX(cnt_a) AS max_a, MAX(cnt_b) AS max_b, MAX(cnt_c) AS max_c,
       MAX(cnt_d) AS max_d, MAX(cnt_e) AS max_e, MAX(cnt_f) AS max_f
FROM (
    SELECT COUNT(DISTINCT a) AS cnt_a, COUNT(DISTINCT b) AS cnt_b,
           COUNT(DISTINCT c) AS cnt_c, COUNT(DISTINCT d) AS cnt_d,
           COUNT(DISTINCT e) AS cnt_e, COUNT(DISTINCT f) AS cnt_f
    FROM Travel
    GROUP BY day_of_month
);
-- Results: 7, 12, 5, 7, 9, 12. No non-trivial FD has this determinant.

-- Candidate determinant: (a, c)
SELECT MAX(cnt_d) AS max_d, MAX(cnt_b) AS max_b, MAX(cnt_e) AS max_e,
       MAX(cnt_f) AS max_f, MAX(cnt_day) AS max_day
FROM (
    SELECT COUNT(DISTINCT d) AS cnt_d, COUNT(DISTINCT b) AS cnt_b,
           COUNT(DISTINCT e) AS cnt_e, COUNT(DISTINCT f) AS cnt_f,
           COUNT(DISTINCT day_of_month) AS cnt_day
    FROM Travel
    GROUP BY a, c
);
-- Results: 1, 13, 13, 17, 32. Therefore ac -> d.

-- Candidate determinant: (a, b, day_of_month)
SELECT MAX(cnt_c) AS max_c, MAX(cnt_d) AS max_d, MAX(cnt_e) AS max_e,
       MAX(cnt_f) AS max_f
FROM (
    SELECT COUNT(DISTINCT c) AS cnt_c, COUNT(DISTINCT d) AS cnt_d,
           COUNT(DISTINCT e) AS cnt_e, COUNT(DISTINCT f) AS cnt_f
    FROM Travel
    GROUP BY a, b, day_of_month
);
-- Results: 1, 1, 1, 2. Therefore (a,b,day_of_month) -> c and d.

-- Candidate determinant: (a, e, day_of_month)
SELECT MAX(cnt_b) AS max_b, MAX(cnt_c) AS max_c, MAX(cnt_d) AS max_d,
       MAX(cnt_f) AS max_f
FROM (
    SELECT COUNT(DISTINCT b) AS cnt_b, COUNT(DISTINCT c) AS cnt_c,
           COUNT(DISTINCT d) AS cnt_d, COUNT(DISTINCT f) AS cnt_f
    FROM Travel
    GROUP BY a, e, day_of_month
);
-- Results: 2, 1, 1, 2. Therefore (a,e,day_of_month) -> c and d.

-- Candidate determinant: (a, f, day_of_month)
SELECT MAX(cnt_b) AS max_b, MAX(cnt_c) AS max_c, MAX(cnt_d) AS max_d,
       MAX(cnt_e) AS max_e
FROM (
    SELECT COUNT(DISTINCT b) AS cnt_b, COUNT(DISTINCT c) AS cnt_c,
           COUNT(DISTINCT d) AS cnt_d, COUNT(DISTINCT e) AS cnt_e
    FROM Travel
    GROUP BY a, f, day_of_month
);
-- Results: 2, 1, 1, 2. Therefore (a,f,day_of_month) -> c and d.

-- The remaining FDs follow from these minimal FDs by augmentation and
-- transitivity. For example, bd -> a, c, e follows from b -> e and d -> a, c.
