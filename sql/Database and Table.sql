-- ===== 0) ONE-TIME: ensure LOCAL INF-- ILE is enabled =====
SET GLOBAL local_infile = 1;

-- ===== 1) Fresh database =====
DROP DATABASE IF EXISTS retail_sales_analytics;
CREATE DATABASE IF NOT EXISTS retail_sales_analytics
	DEFAULT CHARACTER SET utf8mb4
	DEFAULT COLLATE utf8mb4_0900_ai_ci;
USE retail_sales_analytics;

-- Sanity: confirm we’re in the right schema
SELECT DATABASE();

-- ===== 2) Tables =====
DROP TABLE IF EXISTS Customers;
CREATE TABLE Customers (
  CustomerID INT PRIMARY KEY,
  Name       VARCHAR(100) NOT NULL,
  Email      VARCHAR(120) NOT NULL,
  JoinDate   DATE NOT NULL,
  UNIQUE KEY uq_customers_email (Email)
) ENGINE=InnoDB;

SELECT * FROM customers;
DROP TABLE IF EXISTS Products;
CREATE TABLE Products (
  ProductID   INT PRIMARY KEY,
  ProductName VARCHAR(150) NOT NULL,
  Category    VARCHAR(80)  NOT NULL,
  Price       DECIMAL(10,2) NOT NULL CHECK (Price >= 0)
) ENGINE=InnoDB;
 SELECT * FROM products;

CREATE TABLE Stores (
  StoreID   INT PRIMARY KEY,
  StoreName VARCHAR(140) NOT NULL,
  Region    VARCHAR(80)  NOT NULL
) ENGINE=InnoDB;
 SELECT * FROM stores;

CREATE TABLE Orders (
  OrderID       INT PRIMARY KEY,
  OrderDate     DATE NOT NULL,
  CustomerID    INT NOT NULL,
  StoreID       INT NOT NULL,
  TotalAmount   DECIMAL(12,2) NOT NULL CHECK (TotalAmount >= 0),
  PaymentMethod VARCHAR(40) NOT NULL,
  CONSTRAINT fk_orders_customer FOREIGN KEY (CustomerID)
    REFERENCES Customers(CustomerID)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_orders_store FOREIGN KEY (StoreID)
    REFERENCES Stores(StoreID)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

SELECT * FROM Orders;

CREATE TABLE OrderItems (
  OrderID   INT NOT NULL,
  ProductID INT NOT NULL,
  Quantity  INT NOT NULL CHECK (Quantity > 0),
  UnitPrice DECIMAL(10,2) NOT NULL CHECK (UnitPrice >= 0),
  PRIMARY KEY (OrderID, ProductID),
  CONSTRAINT fk_oi_order   FOREIGN KEY (OrderID)  REFERENCES Orders(OrderID)
    ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT fk_oi_product FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

SELECT * FROM OrderItems;