--DATA BASE DESIGN 
CREATE TABLE Users(
    ID INT PRIMARY KEY IDENTITY(1,1),
    UserName VARCHAR(256) NOT NULL UNIQUE,
    Password VARCHAR(60) NOT NULL,
    Role VARCHAR(60) CHECK (Role IN ('Instructor', 'Student'))
)

CREATE TABLE Cities(
    ID INT PRIMARY KEY IDENTITY(1,1),
    Name VARCHAR(50) UNIQUE NOT NULL
)

CREATE TABLE Instructors(
    ID INT PRIMARY KEY IDENTITY(1,1),
    UserID INT NOT NULL,
    Name VARCHAR(255) NOT NULL,
    ProfilePhoto VARCHAR(Max),
    FOREIGN KEY (UserID) REFERENCES USERS(ID)



)
CREATE TABLE Students(
    ID INT PRIMARY KEY IDENTITY(1,1),
    UserID INT NOT NULL,
    CityID INT NOT NULL,
    Name VARCHAR(255) NOT NULL,
    ProfilePhoto VARCHAR(Max),
    FOREIGN KEY (UserID) REFERENCES USERS(ID),
    FOREIGN KEY (CityID) REFERENCES Cities(ID)

)
CREATE TABLE Courses(
    ID INT PRIMARY KEY IDENTITY(1,1),
    InstructorID INT NOT NULL,
    Title VARCHAR(255),
    Hour TIME,
    FOREIGN KEY (InstructorID) REFERENCES Instructors(ID)


)
CREATE TABLE StudentCourses(
    ID INT PRIMARY KEY IDENTITY(1,1),
    StudentID INT,
    CourseID INT,
    EnrollmentDate DATE,
    Grade DECIMAL(5,2),
    Status VARCHAR(15) CHECK (Status IN ('Completed', 'In Progress', 'Dropped')),
    FOREIGN KEY (StudentID) REFERENCES Students(ID),
    FOREIGN KEY (CourseID) REFERENCES Courses(ID)

)



--INSERT 


    --USERS
INSERT INTO Users VALUES
        -- Instructors (8)
('ahmad.khalil', 'Pass123!', 'Instructor'),
('lina.saleh', 'Pass123!', 'Instructor'),
('omar.rashid', 'Pass123!', 'Instructor'),
('rana.qasem', 'Pass123!', 'Instructor'),
('fadi.zayed', 'Pass123!', 'Instructor'),
('maya.tarawneh', 'Pass123!', 'Instructor'),
('khalid.smadi', 'Pass123!', 'Instructor'),
('dina.hijazi', 'Pass123!', 'Instructor'),
        -- Students (8)
('sara.hamdan', 'Pass123!', 'Student'),
('yousef.odeh', 'Pass123!', 'Student'),
('huda.nasser', 'Pass123!', 'Student'),
('sami.awad', 'Pass123!', 'Student'),
('nour.zaid', 'Pass123!', 'Student'),
('ali.dwairi', 'Pass123!', 'Student'),
('lama.freij', 'Pass123!', 'Student'),
('bilal.shaer', 'Pass123!', 'Student');

    --Cities
INSERT INTO Cities VALUES
('Amman'),
('Irbid'),
('Zarqa'),
('Aqaba'),
('Salt'),
('Madaba'),
('Karak'),
('Mafraq');


    --Instructors 
INSERT INTO Instructors VALUES
(1, 'Ahmad Khalil', 'photos/ahmad.jpg'),
(2, 'Lina Saleh', 'photos/lina.jpg'),
(3, 'Omar Rashid', 'photos/omar.jpg'),
(4, 'Rana Qasem', 'photos/rana.jpg'),
(5, 'Fadi Zayed', 'photos/fadi.jpg'),
(6, 'Maya Tarawneh', 'photos/maya.jpg'),
(7, 'Khalid Smadi', 'photos/khalid.jpg'),
(8, 'Dina Hijazi', 'photos/dina.jpg');


    --Students
INSERT INTO Students VALUES
(9, 1, 'Sara Hamdan', 'photos/sara.jpg'),
(10, 2, 'Yousef Odeh', 'photos/yousef.jpg'),
(11, 3, 'Huda Nasser', 'photos/huda.jpg'),
(12, 4, 'Sami Awad', 'photos/sami.jpg'),
(13, 1, 'Nour Zaid', 'photos/nour.jpg'),
(14, 5, 'Ali Dwairi', 'photos/ali.jpg'),
(15, 2, 'Lama Freij', 'photos/lama.jpg'),
(16, 6, 'Bilal Shaer', 'photos/bilal.jpg');

    --Courses
INSERT INTO Courses VALUES
(1, 'Introduction to Programming', '09:00:00'),
(2, 'Database Fundamentals', '11:00:00'),
(3, 'Web Development Basics', '13:00:00'),
(4, 'Data Structures', '10:00:00'),
(5, 'Business English', '14:00:00'),
(6, 'Graphic Design Principles', '15:00:00'),
(7, 'Networking Essentials', '09:00:00'),
(8, 'Digital Marketing', '12:00:00');

    --StudentCourses
INSERT INTO StudentCourses VALUES
(1, 1, '2026-01-10', 85.5, 'Completed'),
(1, 2, '2026-02-05', 72.0, 'In Progress'),
(2, 1, '2026-01-12', 91.0, 'Completed'),
(2, 3, '2026-03-01', 60.0, 'Dropped'),
(3, 2, '2026-01-15', 78.5, 'In Progress'),
(3, 4, '2026-02-20', 88.0, 'Completed'),
(4, 3, '2026-01-20', 95.0, 'Completed'),
(4, 5, '2026-03-10', 69.0, 'In Progress'),
(5, 4, '2026-02-01', 82.0, 'Completed'),
(5, 6, '2026-03-15', 74.0, 'In Progress'),
(6, 5, '2026-01-25', 55.0, 'Dropped'),
(6, 7, '2026-02-28', 89.5, 'Completed'),
(7, 6, '2026-01-05', 90.0, 'Completed'),
(7, 8, '2026-03-05', 65.0, 'In Progress'),
(8, 7, '2026-02-10', 77.0, 'Completed'),
(8, 8, '2026-03-20', 80.0, 'In Progress');


--SELECT

    --1,2,3
SELECT * FROM Students
SELECT * FROM Instructors
SELECT * FROM Courses

    --4,5
SELECT Title FROM Courses INNER JOIN StudentCourses ON Courses.id = StudentCourses.CourseID WHERE Status = 'Completed'
SELECT Name FROM Students INNER JOIN StudentCourses ON Students.id = StudentCourses.StudentID WHERE Grade > 80

    --6,7
SELECT Students.Name FROM Students INNER JOIN Cities ON Students.CityID = Cities.ID WHERE Cities.Name = 'Amman'
SELECT Title FROM Courses INNER JOIN Instructors ON Courses.InstructorID = Instructors.ID WHERE Instructors.Name = 'Ahmad Khalil'

    --8,9,10
SELECT Name FROM Students INNER JOIN StudentCourses ON Students.id = StudentCourses.StudentID WHERE EnrollmentDate > '2026-01-25'
SELECT * FROM Students WHERE Name LIKE 'A%'
SELECT Name FROM Students INNER JOIN StudentCourses ON Students.id = StudentCourses.StudentID WHERE Grade BETWEEN 70 AND 90



--UPDATE

UPDATE StudentCourses SET Grade = 92.5 WHERE StudentID = 1 AND CourseID = 1;
UPDATE Students SET CityID = 3 WHERE ID = 1;
UPDATE Courses SET Title = 'Advanced Programming' WHERE ID = 1;
UPDATE Instructors SET Name = 'Ahmad A. Khalil', ProfilePhoto = 'photos/ahmad_new.jpg' WHERE ID = 1;
UPDATE StudentCourses SET Status = 'Completed' WHERE StudentID = 4 AND CourseID = 5;

--DELETE
    --1
DELETE StudentCourses FROM StudentCourses JOIN Students ON StudentCourses.StudentID = Students.ID WHERE Students.Name = 'Bilal Shaer';
DELETE FROM Students WHERE Name = 'Bilal Shaer';
DELETE FROM Users WHERE UserName = 'bilal.shaer';

    --2
DELETE StudentCourses FROM StudentCourses JOIN Courses ON StudentCourses.CourseID = Courses.ID WHERE Courses.Title = 'Digital Marketing';
DELETE FROM Courses WHERE Title = 'Digital Marketing';

    --3
DELETE FROM StudentCourses WHERE StudentID = 1 AND CourseID = 2;

    --4
DELETE StudentCourses FROM StudentCourses JOIN StudentCourses AS Dropped ON StudentCourses.StudentID = Dropped.StudentID WHERE Dropped.Status = 'Dropped';
DELETE Students FROM Students LEFT JOIN StudentCourses ON Students.ID = StudentCourses.StudentID WHERE StudentCourses.ID IS NULL;
DELETE Users FROM Users LEFT JOIN Students ON Users.ID = Students.UserID WHERE Users.Role = 'Student' AND Students.ID IS NULL;

    --5
DELETE FROM StudentCourses WHERE Grade < 60;

--JOIN

    --1
SELECT Students.Name AS StudentName, Courses.Title AS CourseName
FROM Students
INNER JOIN StudentCourses ON Students.ID = StudentCourses.StudentID
INNER JOIN Courses ON StudentCourses.CourseID = Courses.ID;

    --2
SELECT Students.Name AS StudentName, Instructors.Name AS InstructorName
FROM Students
LEFT JOIN StudentCourses ON Students.ID = StudentCourses.StudentID
LEFT JOIN Courses ON StudentCourses.CourseID = Courses.ID
LEFT JOIN Instructors ON Courses.InstructorID = Instructors.ID;

    --3
SELECT Students.Name AS StudentName, Cities.Name AS CityName
FROM Students
LEFT JOIN Cities ON Students.CityID = Cities.ID;

    --4
SELECT Courses.Title AS CourseName, Instructors.Name AS InstructorName
FROM Courses
RIGHT JOIN Instructors ON Courses.InstructorID = Instructors.ID;

    --5
SELECT Students.Name AS StudentName, Courses.Title AS CourseName, StudentCourses.Grade, StudentCourses.Status
FROM StudentCourses
FULL OUTER JOIN Students ON StudentCourses.StudentID = Students.ID
FULL OUTER JOIN Courses ON StudentCourses.CourseID = Courses.ID;

--ALTER
    --1
EXEC sp_rename 'Cities', 'CitiesList';

    --2
EXEC sp_rename 'Instructors.ProfilePhoto', 'PhotoPath', 'COLUMN';

    --3.
ALTER TABLE Students ADD Email VARCHAR(255);

    --4
ALTER TABLE Students DROP COLUMN ProfilePhoto;

    --5
ALTER TABLE Courses ALTER COLUMN Title VARCHAR(300);

--BOUNS