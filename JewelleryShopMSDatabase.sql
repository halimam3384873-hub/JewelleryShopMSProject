CREATE DATABASE JewelleryShopDB;
USE JewelleryShopDB;

-- Login Screen / Users
CREATE TABLE Users (
    UserID INT IDENTITY(1,1) PRIMARY KEY,
    Username VARCHAR(50) NOT NULL UNIQUE,
    PasswordHash VARCHAR(255) NOT NULL,
    Role VARCHAR(20) DEFAULT 'Admin' CHECK (Role IN ('Admin', 'Staff'))
);

-- Customer Management Screen
CREATE TABLE Customers (
    CustomerID INT IDENTITY(1,1) PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    Phone VARCHAR(20) NOT NULL UNIQUE,
    Email VARCHAR(100),
    Address VARCHAR(255)
);

-- Jewellery & Inventory Management Screen
CREATE TABLE JewelleryItems (
    ItemID INT IDENTITY(1,1) PRIMARY KEY,
    ItemCode VARCHAR(20) NOT NULL UNIQUE,
    ItemName VARCHAR(100) NOT NULL,
    Category VARCHAR(50) NOT NULL, 
    WeightInGrams DECIMAL(10,2) CHECK (WeightInGrams > 0),
    UnitPrice DECIMAL(10,2) NOT NULL CHECK (UnitPrice >= 0),
    StockQuantity INT NOT NULL DEFAULT 0 CHECK (StockQuantity >= 0),
    LowStockAlert INT NOT NULL DEFAULT 5 CHECK (LowStockAlert >= 0)
);

-- Sales & Billing Screen 
CREATE TABLE Sales (
    SaleID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT NOT NULL,
    UserID INT NOT NULL, 
    SaleDate DATETIME DEFAULT GETDATE(),
    TotalAmount DECIMAL(12,2) DEFAULT 0 CHECK (TotalAmount >= 0),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (UserID) REFERENCES Users(UserID)
);

-- Sales & Billing Screen 
CREATE TABLE SaleDetails (
    SaleDetailID INT IDENTITY(1,1) PRIMARY KEY,
    SaleID INT NOT NULL,
    ItemID INT NOT NULL,
    Quantity INT NOT NULL CHECK (Quantity > 0),
    UnitPrice DECIMAL(10,2) NOT NULL CHECK (UnitPrice >= 0),
    SubTotal DECIMAL(12,2) NOT NULL CHECK (SubTotal >= 0),
    FOREIGN KEY (SaleID) REFERENCES Sales(SaleID) ON DELETE CASCADE,
    FOREIGN KEY (ItemID) REFERENCES JewelleryItems(ItemID)
);
GO

-- 2. TRIGGERS (Automatic Actions)
CREATE TRIGGER trg_AfterInsertSaleDetail
ON SaleDetails
AFTER INSERT
AS
BEGIN
    -- 1. Deduct Stock Quantity in Inventory
    UPDATE J
    SET J.StockQuantity = J.StockQuantity - I.Quantity
    FROM JewelleryItems J
    INNER JOIN inserted I ON J.ItemID = I.ItemID;

    -- 2. Automatically Calculate and Update TotalAmount in Sales
    UPDATE S
    SET S.TotalAmount = S.TotalAmount + I.SubTotal
    FROM Sales S
    INNER JOIN inserted I ON S.SaleID = I.SaleID;
END;
GO

-- 3. FUNCTIONS

CREATE FUNCTION fn_GetLowStockItems ()
RETURNS TABLE
AS
RETURN (
    SELECT ItemID, ItemCode, ItemName, StockQuantity, LowStockAlert
    FROM JewelleryItems
    WHERE StockQuantity <= LowStockAlert
);
GO

CREATE FUNCTION fn_GetCustomerTotalSpent (@CustID INT)
RETURNS DECIMAL(12,2)
AS
BEGIN
    DECLARE @TotalSpent DECIMAL(12,2);
    SELECT @TotalSpent = ISNULL(SUM(TotalAmount), 0)
    FROM Sales
    WHERE CustomerID = @CustID;
    RETURN @TotalSpent;
END;
GO

-- 4. STORED PROCEDURES (Insert, Update, Delete)

-- INSERT: 
CREATE PROCEDURE sp_AddJewelleryItem
    @ItemCode VARCHAR(20),
    @ItemName VARCHAR(100),
    @Category VARCHAR(50),
    @WeightInGrams DECIMAL(10,2),
    @UnitPrice DECIMAL(10,2),
    @StockQuantity INT,
    @LowStockAlert INT
AS
BEGIN
    INSERT INTO JewelleryItems (ItemCode, ItemName, Category, WeightInGrams, UnitPrice, StockQuantity, LowStockAlert)

    VALUES (@ItemCode, @ItemName, @Category, @WeightInGrams, @UnitPrice, @StockQuantity, @LowStockAlert);
END;
GO

-- UPDATE: 
CREATE PROCEDURE sp_UpdateJewellery
    @ItemID INT,
    @UnitPrice DECIMAL(10,2),
    @StockQuantity INT
AS
BEGIN
    UPDATE JewelleryItems
    SET UnitPrice = @UnitPrice,
        StockQuantity = @StockQuantity
    WHERE ItemID = @ItemID;
END;
GO

-- DELETE: 
CREATE PROCEDURE sp_DeleteCustomer
    @CustomerID INT
AS
BEGIN
    DELETE FROM Customers WHERE CustomerID = @CustomerID;
END;
GO
INSERT INTO Users (Username, PasswordHash, Role) 
VALUES ('admin', 'admin123', 'Admin');

INSERT INTO Customers (FullName, Phone, Address) VALUES ('Ahmed Ali', '03001234567', 'Karachi');

INSERT INTO JewelleryItems (ItemCode, ItemName, Category, WeightInGrams, UnitPrice, StockQuantity) 
VALUES ('R001', 'Gold Ring', 'Ring', 5.0, 50000, 10);

select * from users

ALTER LOGIN jewel_admin WITH PASSWORD = 'Areeba123';
GO
ALTER LOGIN sa WITH PASSWORD = '123';
GO
ALTER LOGIN sa ENABLE;
GO

ALTER LOGIN sa WITH CHECK_POLICY = OFF, CHECK_EXPIRATION = OFF;
GO
select * from JewelleryItems

ALTER TABLE Sales ADD 
    DiscountAmount DECIMAL(18,2) DEFAULT 0,
    NetTotal DECIMAL(18,2) DEFAULT 0;
    select * from Sales

ALTER TABLE Sales ADD 
    DiscountAmount DECIMAL(18,2) DEFAULT 0, 
    NetTotal DECIMAL(18,2) DEFAULT 0;
  INSERT INTO JewelleryItems (ItemCode, ItemName, Category, WeightInGrams, UnitPrice, StockQuantity, LowStockAlert)
VALUES ('R0001', 'Ruby Silver Ring', 'Ring', 5.50, 15000.00, 50, 5);

UPDATE JewelleryItems 
SET StockQuantity = StockQuantity + 20 
WHERE ItemName = 'Ruby Silver Ring';
