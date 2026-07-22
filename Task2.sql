CREATE TABLE Department(
    ID INT PRIMARY KEY IDENTITY(1,1),
    Name VARCHAR(50) NOT NULL UNIQUE,
)

CREATE TABLE Users(
    ID INT PRIMARY KEY IDENTITY(1,1),
    UserName VARCHAR(256) NOT NULL,
    Password VARCHAR(60) NOT NULL,
    Role VARCHAR(60) CHECK (Role IN ('Manager', 'Employee'))
)

CREATE TABLE Manager(
    ID INT PRIMARY KEY IDENTITY(1,1),
    UserID INT,
    Name VARCHAR(256),
    Age INT,
    FOREIGN KEY (UserID) REFERENCES USERS(ID),
    
)

CREATE TABLE Employees(
    ID INT PRIMARY KEY IDENTITY(1,1),
    UserID INT,
    Name VARCHAR(256),
    BirthDay DATE , 
    Phone VARCHAR(10),
    NationalID VARCHAR(10) UNIQUE,
    nationality VARCHAR(50),
    MaritalStatus VARCHAR(50),
    PersonalPhoto VARCHAR(255),
    EntryDate DATE,
    DepartmentID INT,
    FOREIGN KEY (UserID) REFERENCES USERS(ID),
    FOREIGN KEY (DepartmentID) REFERENCES Department(ID),

);


CREATE TABLE Tasks(
    ID INT PRIMARY KEY IDENTITY(1,1),
    Title VARCHAR(50) NOT NULL,
    StartDate DATE,
    DueDate DATE,
    Description VARCHAR(255),
    ImportanceLevel INT, 
    EmployeeID INT NOT NULL,
    FOREIGN KEY (EmployeeID) REFERENCES Employees(ID),
)

CREATE TABLE ContactUs(
    ID INT PRIMARY KEY IDENTITY(1,1),
    Email VARCHAR(255) NOT NULL,
    Text VARCHAR(MAX),
    SentAT DATETIME,
)
