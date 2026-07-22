
-- SELECT


CREATE TABLE Employees(
    EmployeeID INT PRIMARY KEY IDENTITY(1,1), 
    FirstName CHAR(50),
    LastName CHAR(50),
    Salary INT
);

INSERT INTO Employees
VALUES ('Dawud','Asasfeh',10)


SELECT * FROM Employees;
SELECT Salary FROM Employees;

CREATE TABLE Students(
    ID INT PRIMARY KEY IDENTITY(1,1), 
    Name CHAR(50),
    Age INT,
    Salary INT
);


INSERT INTO Students
VALUES
('Dawud',20,110)
, ('Ahmad',10,110)
, ('Yousef',30,110)

SELECT Name FROM Students;
SELECT Age FROM Students;
SELECT Name,Age FROM Students;
SELECT Name AS Student_Name FROM Students;
SELECT * FROM Students


CREATE TABLE Products(
    id INT PRIMARY KEY IDENTITY(1,1), 
    ProductName CHAR(50)

);
INSERT INTO Products
VALUES
('Milk')
, ('eggs')
, ('chips')

SELECT ProductName FROM Products;




CREATE TABLE USERS(
    id INT PRIMARY KEY IDENTITY(1,1),
    Email VARCHAR(255),
    Password VARCHAR(60),
)

INSERT INTO USERS
VALUES
('Dawud@gmail','Password123')
, ('Ahmad@gmail','Password123')
, ('Yousef@gmail','Password123')

SELECT Email FROM USERS;


CREATE TABLE Customers(
    id INT PRIMARY KEY IDENTITY(1,1),
    Name VARCHAR(255),
    Age VARCHAR(60),
)


INSERT INTO Customers
VALUES
('Dawud',20)
, ('Ahmad',10)
, ('Yousef',30)


SELECT id,Name FROM Customers;



--WHERE 

INSERT INTO Students (Name, Age, Salary)
VALUES
('Ali', 20, 100),
('Omar', 21, 100),
('Sara', 19, 100),
('Sami', 23, 100),
('Lina', 17, 100),
('Nour', 25, 100),
('Yousef', 22, 100),
('Huda', 26, 100),
('Sam', 20, 100),
('Salma', 24, 100);

INSERT INTO Employees (FirstName, LastName, Salary)
VALUES
('Layla', 'Hasan', 600),
('Omar', 'Nasser', 450),
('Rana', 'Odeh', 900),
('Fadi', 'Zayed', 300);

ALTER TABLE Products ADD Price DECIMAL(10,2);

INSERT INTO Products (ProductName, Price)
VALUES
('Notebook', 5),
('Chair', 120),
('Phone Case', 15),
('Desk', 250);


ALTER TABLE Users ADD Age INT;

UPDATE Users SET Age = 25 WHERE Email = 'Dawud@gmail';
UPDATE Users SET Age = 30 WHERE Email = 'Ahmad@gmail';
UPDATE Users SET Age = 30 WHERE Email = 'Yousef@gmail';

INSERT INTO Users (Email, Password, Age)
VALUES ('Sara@gmail', 'Password123', 19);




SELECT * FROM Students WHERE AGE = 20;
SELECT * FROM Students WHERE AGE > 21;
SELECT * FROM Students WHERE AGE < 22;
SELECT * FROM Students WHERE Name = 'Ali';
SELECT * FROM Students WHERE Name Like'S%';
SELECT * FROM Students WHERE Name ='Ali' or Name = 'Omar';

SELECT * From Employees WHERE Salary > 500
SELECT * From Products WHERE Price < 100

SELECT * From USERS WHERE Age <> 30


--INSERT

INSERT INTO Students VALUES
('Yazan' , 23 , 110)

INSERT INTO Employees VALUES
('Yazan' , 'Jaber' , 510)

INSERT INTO Products VALUES
('Water', 1)

INSERT INTO Students VALUES
('Yazan' , 23 , 110),
('Abd' , 24 , 120),
('Omar' , 26 , 160)


INSERT INTO USERS VALUES
('Yazan@gmail.com','pass123',23)

INSERT INTO Products VALUES
('Book', 1.5)

INSERT INTO Products VALUES
('Car', 15000)

INSERT INTO Customers VALUES
('ABD',20)

ALTER TABLE Students ADD Subject VARCHAR(255);
UPDATE Students SET Subject = 'Math' WHERE name = 'dawud'

ALTER TABLE Employees ADD Dept VARCHAR(255);
UPDATE Employees SET Dept = 'Computer Center' WHERE FirstName = 'Dawud'


--Update
UPDATE Students SET Age = '5' WHERE ID = 1
UPDATE Students SET Name = 'Muhsen' WHERE ID = 2
UPDATE Students SET Subject = 'Math', Age = 50  WHERE ID = 3
UPDATE Employees SET Salary = 1000 WHERE EmployeeID = 5
UPDATE Products SET Price = 30 WHERE id = 1
UPDATE USERS SET Email = 'Math@gmail.com' WHERE id = 2
UPDATE Employees SET Dept = 'Engineer' WHERE EmployeeID = 1
UPDATE Customers SET Name = 'YES' , Age = 55 WHERE id = 1

ALTER TABLE Students ADD City VARCHAR(255)
UPDATE Students SET Subject = 'Math' WHERE name = 'dawud'

UPDATE Products SET Price = 5 WHERE ProductName = 'Book'

--DELETE

DELETE FROM Students WHERE id = 1
DELETE FROM Students WHERE Name = 'Ali'
DELETE FROM Employees WHERE EmployeeID = 10
DELETE FROM Products WHERE Price < 50
DELETE FROM Customers WHERE id = 5
DELETE FROM USERS WHERE Age = 18
DELETE FROM Test 
DELETE FROM Products WHERE ProductName = 'Book'
DELETE FROM Employees WHERE dept = 'Math'
DELETE FROM Products WHERE ProductName = 'Car'

--JOIN
SELECT * FROM Students INNER JOIN Marks ON Students.ID = Marks.StudentID
SELECT * FROM Students LEFT JOIN Marks ON Students.ID = Marks.StudentID
SELECT * FROM Students RIGHT JOIN Marks ON Students.ID = Marks.StudentID
SELECT * FROM Students FULL JOIN Marks ON Students.ID = Marks.StudentID
SELECT * FROM Customers FULL JOIN Orders ON Customers.ID = Orders.CustomerID
SELECT * FROM Employees FULL JOIN Departments ON Employees.EmployeeID = Departments.EmployeeID

SELECT Students.Name AS StudentName, Marks.Mark FROM Students INNER JOIN Marks ON Students.ID = Marks.StudentID WHERE Name = 'Ali'
SELECT Customers.Name AS CustomerName, Orders.TotalPrice FROM Customers FULL JOIN Orders ON Customers.ID = Orders.CustomerID WHERE Name = 'Dawud'

SELECT * FROM Students INNER JOIN Marks ON Students.ID = Marks.StudentID INNER JOIN Subjects ON Marks.SubjectID = Subjects.id;


