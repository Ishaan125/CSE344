-- Table for user credentials and wallet
CREATE TABLE Users (
    username VARCHAR(20) PRIMARY KEY,
    salt BYTEA NOT NULL,
    hash BYTEA NOT NULL,
    balance INT NOT NULL
);

-- Table for user reservations
CREATE TABLE Reservations (
    rid INT PRIMARY KEY,
    username VARCHAR(20) NOT NULL REFERENCES Users(username),
    fid1 INT NOT NULL REFERENCES Flights(fid),
    fid2 INT REFERENCES Flights(fid),  -- NULL if direct flight
    paid INT NOT NULL,                 -- 0 = unpaid, 1 = paid
    cancelled INT NOT NULL DEFAULT 0
);