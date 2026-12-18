PRAGMA foreign_keys = ON;

-- A maximum count of 1 means the corresponding FD holds.

SELECT 'b -> e' AS fd
WHERE NOT EXISTS (
    SELECT b FROM Travel GROUP BY b HAVING COUNT(DISTINCT e) > 1
);

SELECT 'd -> a, c' AS fd
WHERE NOT EXISTS (
    SELECT d FROM Travel
    GROUP BY d
    HAVING COUNT(DISTINCT a) > 1 OR COUNT(DISTINCT c) > 1
);

SELECT 'ac -> d' AS fd
WHERE NOT EXISTS (
    SELECT a, c FROM Travel GROUP BY a, c HAVING COUNT(DISTINCT d) > 1
);

SELECT '(a,b,day_of_month) -> c, d' AS fd
WHERE NOT EXISTS (
    SELECT a, b, day_of_month
    FROM Travel
    GROUP BY a, b, day_of_month
    HAVING COUNT(DISTINCT c) > 1 OR COUNT(DISTINCT d) > 1
);

SELECT '(a,e,day_of_month) -> c, d' AS fd
WHERE NOT EXISTS (
    SELECT a, e, day_of_month
    FROM Travel
    GROUP BY a, e, day_of_month
    HAVING COUNT(DISTINCT c) > 1 OR COUNT(DISTINCT d) > 1
);

SELECT '(a,f,day_of_month) -> c, d' AS fd
WHERE NOT EXISTS (
    SELECT a, f, day_of_month
    FROM Travel
    GROUP BY a, f, day_of_month
    HAVING COUNT(DISTINCT c) > 1 OR COUNT(DISTINCT d) > 1
);

-- BCNF decomposition using the meaningful dependencies b -> e and d -> a,c.
CREATE TABLE Vehicle (
    d VARCHAR(255) PRIMARY KEY,
    a VARCHAR(255) NOT NULL,
    c VARCHAR(255) NOT NULL
);

CREATE TABLE Resident (
    b VARCHAR(255) PRIMARY KEY,
    e VARCHAR(255) NOT NULL
);

CREATE TABLE Trip (
    b VARCHAR(255) NOT NULL,
    d VARCHAR(255) NOT NULL,
    f VARCHAR(255) NOT NULL,
    day_of_month INT NOT NULL,
    PRIMARY KEY (b, d, f, day_of_month),
    FOREIGN KEY (b) REFERENCES Resident(b),
    FOREIGN KEY (d) REFERENCES Vehicle(d)
);

INSERT INTO Vehicle (d, a, c)
SELECT DISTINCT d, a, c
FROM Travel;

INSERT INTO Resident (b, e)
SELECT DISTINCT b, e
FROM Travel;

INSERT INTO Trip (b, d, f, day_of_month)
SELECT DISTINCT b, d, f, day_of_month
FROM Travel;
