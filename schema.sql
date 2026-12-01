-- ============================================
-- FlowerShopBlooms Database Schema
-- schema.sql
-- ============================================

DROP DATABASE IF EXISTS FlowerShopBlooms;
CREATE DATABASE FlowerShopBlooms CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE FlowerShopBlooms;

CREATE TABLE SUPPLIER (
    SupplierID INT PRIMARY KEY,
    SupplierName VARCHAR(100) NOT NULL UNIQUE,
    ContactPersonID INT,
    Phone VARCHAR(20) UNIQUE,
    Email VARCHAR(100),
    Address VARCHAR(200)
);

CREATE TABLE FLOWER (
    FlowerID INT PRIMARY KEY,
    FlowerName VARCHAR(100) NOT NULL,
    FlowerDescription VARCHAR(200),
    Color VARCHAR(50),
    Price DECIMAL(10,2) NOT NULL CHECK (Price BETWEEN 1 AND 100),
    SupplierID INT NOT NULL,
    FlowerType ENUM('Y', 'S') NOT NULL,
    FOREIGN KEY (SupplierID) REFERENCES SUPPLIER(SupplierID)
        ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE YEARROUND (
    FlowerID INT PRIMARY KEY,
    GreenhouseType ENUM('Indoor', 'Outdoor', 'Hybrid'),
    ClimateControl ENUM('Yes', 'No'),
    FOREIGN KEY (FlowerID) REFERENCES FLOWER(FlowerID)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CHECK (
        (SELECT FlowerType FROM FLOWER WHERE FlowerID = YEARROUND.FlowerID) = 'Y'
    )
);

CREATE TABLE SEASONAL (
    FlowerID INT PRIMARY KEY,
    Season ENUM('Spring', 'Summer', 'Fall', 'Winter') NOT NULL,
    BloomStart DATE,
    BloomEnd DATE,
    FOREIGN KEY (FlowerID) REFERENCES FLOWER(FlowerID)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CHECK (
        (SELECT FlowerType FROM FLOWER WHERE FlowerID = SEASONAL.FlowerID) = 'S'
    )
);

CREATE TABLE CATEGORY (
    CategoryID INT PRIMARY KEY,
    CategoryName VARCHAR(50) NOT NULL UNIQUE,
    CategoryDescription VARCHAR(150)
);

CREATE TABLE EMPLOYEE (
    EmployeeID INT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Position VARCHAR(50),
    HireDate DATE,
    Phone VARCHAR(20) UNIQUE
);

CREATE TABLE FLOWER_CATEGORY (
    FlowerID INT,
    CategoryID INT,
    PRIMARY KEY (FlowerID, CategoryID),
    FOREIGN KEY (FlowerID) REFERENCES FLOWER(FlowerID)
        ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (CategoryID) REFERENCES CATEGORY(CategoryID)
        ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE CUSTOMER (
    CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Phone VARCHAR(20) UNIQUE,
    Address VARCHAR(200),
    EmployeeID INT,
    CustomerStatus VARCHAR(20) NOT NULL DEFAULT 'Regular',
    FOREIGN KEY (EmployeeID) REFERENCES EMPLOYEE(EmployeeID)
        ON DELETE SET NULL ON UPDATE CASCADE
);

CREATE TABLE EVENT (
    EventID INT PRIMARY KEY,
    EventName VARCHAR(100),
    EventDate DATE,
    Location VARCHAR(100),
    EventTheme VARCHAR(100)
);

CREATE TABLE `ORDER` (
    OrderID INT PRIMARY KEY,
    OrderDate DATE NOT NULL DEFAULT (CURDATE()),
    Status ENUM('Pending', 'Completed', 'Cancelled') NOT NULL DEFAULT 'Pending',
    TotalAmount DECIMAL(10,2) NOT NULL DEFAULT 0.00 CHECK (TotalAmount >= 0),
    CustomerID INT NOT NULL,
    EmployeeID INT,
    EventID INT,
    FOREIGN KEY (CustomerID) REFERENCES CUSTOMER(CustomerID)
        ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (EmployeeID) REFERENCES EMPLOYEE(EmployeeID)
        ON DELETE SET NULL ON UPDATE CASCADE,
    FOREIGN KEY (EventID) REFERENCES EVENT(EVENTID)
        ON DELETE SET NULL ON UPDATE CASCADE
);

CREATE TABLE FLOWER_ORDER (
    FlowerID INT,
    OrderID INT,
    Quantity INT NOT NULL CHECK (Quantity > 0),
    UnitPrice DECIMAL(10,2) NOT NULL CHECK (UnitPrice >= 0),
    PRIMARY KEY (FlowerID, OrderID),
    FOREIGN KEY (FlowerID) REFERENCES FLOWER(FlowerID)
        ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (OrderID) REFERENCES `ORDER`(OrderID)
        ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE SUPPLIER_EVENT (
    SupplierID INT,
    EventID INT,
    SuppliedDate DATE,
    PRIMARY KEY (SupplierID, EventID),
    FOREIGN KEY (SupplierID) REFERENCES SUPPLIER(SupplierID)
        ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (EventID) REFERENCES EVENT(EventID)
        ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE INDEX idx_Seasonal_FlowerID ON SEASONAL(FlowerID);
CREATE INDEX idx_OrderDate ON `ORDER`(OrderDate);
CREATE INDEX idx_FlowerOrder_FlowerID ON FLOWER_ORDER(FlowerID);
CREATE INDEX idx_FlowerOrder_OrderID ON FLOWER_ORDER(OrderID);
CREATE INDEX idx_CustomerStatus ON CUSTOMER(CustomerStatus);
