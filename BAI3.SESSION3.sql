CREATE DATABASE DULIEUBAI3;
USE DULIEUBAI3;

CREATE TABLE CUSTOMERS (
    CustomerID INT PRIMARY KEY IDENTITY(1,1),
    FullName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE, -- Không trùng
    City VARCHAR(50),
    LastPurchaseDate DATE,
    Status VARCHAR(20) CHECK (Status IN ('Active', 'Locked')),  
    Gender VARCHAR(10),
    DateOfBirth DATE,
    Points INT CHECK (Points >= 0), -- Không âm
    Address VARCHAR(255)
);

INSERT INTO CUSTOMERS (FullName, Email, City, LastPurchaseDate, Status, Points)
VALUES
(N'Nguyen Van A', 'anv@gmail.com', N'Ha Noi', '2025-05-20', 'Active', 100),
(N'Tran Thi B', 'btt@gmail.com', N'Ha Noi', '2026-02-10', 'Active', 200),
(N'Le Van C', 'levanc@gmail.com', N'Ha Noi', '2025-01-15', 'Active', 50),
(N'Pham Minh D', 'dpm@gmail.com', N'Ha Noi', '2024-12-01', 'Locked', 0),
(N'Hoang An E', 'eha@gmail.com', N'TP HCM', '2025-03-01', 'Active', 150);

SELECT * FROM CUSTOMERS;