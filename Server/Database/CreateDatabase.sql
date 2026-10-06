-- Creates the CarsDB database used by the DriveWay project (SQL Server LocalDB)
-- Run it in Visual Studio (SQL Server Object Explorer -> (localdb)\MSSQLLocalDB) or in SSMS.

IF DB_ID('CarsDB') IS NULL CREATE DATABASE CarsDB;
GO
USE CarsDB;
GO

CREATE TABLE dbo.Cars (
    code                     INT   NOT NULL PRIMARY KEY,
    numSeats                 INT   NOT NULL,
    level                    INT   NOT NULL,
    priceForDay              FLOAT NOT NULL,
    priceForThreeDaysAndMore FLOAT NOT NULL
);

CREATE TABLE dbo.Cities (
    code INT           NOT NULL PRIMARY KEY,
    name NVARCHAR(50)  NOT NULL
);

CREATE TABLE dbo.Payments (
    code        INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    creaditCard NVARCHAR(50) NOT NULL,   -- stored masked: only the last 4 digits
    validity    NVARCHAR(50) NOT NULL,
    cvc         INT NOT NULL             -- always 0, the CVC is never stored
);

CREATE TABLE dbo.Customers (
    Id          INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    firstName   NVARCHAR(30) NOT NULL,
    lastName    NVARCHAR(50) NOT NULL,
    codeCity    INT NULL,
    email       NVARCHAR(50) NOT NULL,
    numRents    INT NOT NULL DEFAULT 0,
    codePayment INT NULL,
    address     NVARCHAR(50) NOT NULL,
    password    NVARCHAR(50) NOT NULL,
    CONSTRAINT FK_Customers_Cities   FOREIGN KEY (codeCity)    REFERENCES dbo.Cities (code),
    CONSTRAINT FK_Customers_Payments FOREIGN KEY (codePayment) REFERENCES dbo.Payments (code)
);

CREATE TABLE dbo.Rents (
    code         INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    codeCustomer INT NOT NULL,
    codeCar      INT NOT NULL,
    codePayment  INT NOT NULL,
    startDate    DATETIME NOT NULL,
    endDate      DATETIME NOT NULL,
    goal         NVARCHAR(50) NULL,
    CONSTRAINT FK_Rents_Cars      FOREIGN KEY (codeCar)      REFERENCES dbo.Cars (code),
    CONSTRAINT FK_Rents_Customers FOREIGN KEY (codeCustomer) REFERENCES dbo.Customers (Id),
    CONSTRAINT FK_Rents_Payments  FOREIGN KEY (codePayment)  REFERENCES dbo.Payments (code)
);
GO

-- Sample data so the app has something to show
INSERT INTO dbo.Cities (code, name) VALUES (1, N'Tel Aviv'), (2, N'Jerusalem'), (3, N'Haifa');
INSERT INTO dbo.Cars (code, numSeats, level, priceForDay, priceForThreeDaysAndMore) VALUES
    (1, 4, 1, 180, 150),
    (2, 5, 2, 250, 210),
    (3, 7, 3, 400, 340);
GO
