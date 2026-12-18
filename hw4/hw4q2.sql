CREATE TABLE Eatery (
    eid INT PRIMARY KEY,
    name VARCHAR(255),
    address VARCHAR(255)
);
CREATE TABLE Restaurant (
    eid INT PRIMARY KEY REFERENCES Eatery(eid),
    hasDelivery INT
);
CREATE TABLE Cafe (
    eid INT PRIMARY KEY REFERENCES Eatery(eid),
    hasWifi INT
);
CREATE TABLE MenuItem (
    mid INT PRIMARY KEY,
    itemName VARCHAR(255)
);
CREATE TABLE Serves (
    eid INT REFERENCES Eatery(eid),
    mid INT REFERENCES MenuItem(mid),
    PRIMARY KEY (eid, mid)
);
CREATE TABLE Person (
    pid INT PRIMARY KEY,
    name VARCHAR(255)
);
CREATE TABLE Customer (
    pid INT PRIMARY KEY REFERENCES Person(pid),
    phone VARCHAR(255)
);
CREATE TABLE Chef (
    pid INT PRIMARY KEY REFERENCES Person(pid),
    restaurantEid INT REFERENCES Restaurant(eid),
    signatureDishMid INT REFERENCES MenuItem(mid)
);