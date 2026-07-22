CREATE TABLE Customers(
    ID INT PRIMARY KEY IDENTITY(1,1),
    Name VARCHAR(255) NOT NULL,
    Age INT,
    Email VARCHAR(255) UNIQUE
)


CREATE TABLE Orders(
    ID INT PRIMARY KEY IDENTITY(1,1),
    TotalPrice  DECIMAL(10,2) NOT NULL,
    TotalAmount INT,
    Location VARCHAR(256)
)



CREATE TABLE Products(
    id INT PRIMARY KEY IDENTITY(1,1), 
    ProductName VARCHAR(50) NOT NULL,
    Price  DECIMAL(10,2) NOT NULL

);


CREATE TABLE Employees(
    ID INT PRIMARY KEY IDENTITY(1,1), 
    Name VARCHAR(256) NOT NULL,
    Salary DECIMAL(10,2) NOT NULL
);



INSERT INTO Customers VALUES
('Dawud', 25, 'dawud@gmail.com'),
('Ahmad', 30, 'ahmad@gmail.com'),
('Yousef', 19, 'yousef@gmail.com');

INSERT INTO Orders VALUES
(875.50, 2, 'Amman, Jordan'),
(45.00, 1, 'Zarqa, Jordan'),
(199.99, 1, 'Irbid, Jordan');

INSERT INTO Products VALUES
('Laptop', 850.00),
('Mouse', 25.50),
('Keyboard', 45.00),
('Monitor', 199.99);

INSERT INTO Employees VALUES
('Ali Code', 1200.50),
('Sara Test', 950.00),
('Omar Tech', 1100.00);

