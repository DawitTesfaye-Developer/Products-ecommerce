-- ----------------------------------------
-- Database: Digital Products E-commerce
-- ----------------------------------------

-- 1️⃣ Create the database
CREATE DATABASE IF NOT EXISTS DigitalStore;
USE DigitalStore;

-- 2️⃣ Users table
CREATE TABLE Users (
    UserID INT AUTO_INCREMENT PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE,
    Password VARCHAR(255) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 3️⃣ Categories table
CREATE TABLE Categories (
    CategoryID INT AUTO_INCREMENT PRIMARY KEY,
    CategoryName VARCHAR(50) NOT NULL UNIQUE
);

-- 4️⃣ Products table
CREATE TABLE Products (
    ProductID INT AUTO_INCREMENT PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL,
    Description TEXT,
    Price DECIMAL(10,2) NOT NULL,
    CategoryID INT,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID)
);

-- 5️⃣ Orders table
CREATE TABLE Orders (
    OrderID INT AUTO_INCREMENT PRIMARY KEY,
    UserID INT NOT NULL,
    OrderDate TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    TotalAmount DECIMAL(10,2) NOT NULL,
    Status ENUM('Pending', 'Completed', 'Cancelled') DEFAULT 'Pending',
    FOREIGN KEY (UserID) REFERENCES Users(UserID)
);

-- 6️⃣ OrderItems table (Many-to-Many relationship between Orders and Products)
CREATE TABLE OrderItems (
    OrderItemID INT AUTO_INCREMENT PRIMARY KEY,
    OrderID INT NOT NULL,
    ProductID INT NOT NULL,
    Quantity INT NOT NULL CHECK (Quantity > 0),
    Price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID) ON DELETE CASCADE,
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID) ON DELETE CASCADE
);

-- 7️⃣ Payments table (One-to-One relationship with Orders)
CREATE TABLE Payments (
    PaymentID INT AUTO_INCREMENT PRIMARY KEY,
    OrderID INT NOT NULL UNIQUE,
    PaymentDate TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PaymentMethod ENUM('Credit Card', 'PayPal', 'Bank Transfer') NOT NULL,
    Amount DECIMAL(10,2) NOT NULL,
    Status ENUM('Pending', 'Completed', 'Failed') DEFAULT 'Pending',
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID) ON DELETE CASCADE
);

-- ----------------------------------------
-- Optional: Sample Data
-- ----------------------------------------

-- Categories
INSERT INTO Categories (CategoryName) VALUES ('E-book'), ('Software'), ('Music'), ('Video Tutorial');

-- Users
INSERT INTO Users (FullName, Email, Password) 
VALUES ('John Doe', 'john@example.com', 'password123'),
       ('Jane Smith', 'jane@example.com', 'password456');

-- Products
INSERT INTO Products (ProductName, Description, Price, CategoryID)
VALUES ('Learn Python E-book', 'A complete guide to Python programming', 19.99, 1),
       ('Photo Editing Software', 'Professional photo editing tool', 49.99, 2),
       ('Guitar Lessons Video', 'Beginner to advanced guitar tutorials', 29.99, 4);

-- Orders
INSERT INTO Orders (UserID, TotalAmount) VALUES (1, 69.98);

-- OrderItems
INSERT INTO OrderItems (OrderID, ProductID, Quantity, Price) VALUES (1, 1, 1, 19.99), (1, 2, 1, 49.99);

-- Payments
INSERT INTO Payments (OrderID, PaymentMethod, Amount, Status) VALUES (1, 'Credit Card', 69.98, 'Completed');
