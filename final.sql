CREATE TABLE Students (
    StudentID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(30) NOT NULL,
    LastName VARCHAR(30) NOT NULL,
    Email VARCHAR(50) UNIQUE NOT NULL,
    BirthDate DATE NOT NULL,
    EnrollmentDate DATE NOT NULL
);

INSERT INTO Students (StudentID, FirstName, LastName, Email, BirthDate, EnrollmentDate)
VALUES
(1, 'John', 'Doe', 'john.doe@email.com', '2000-01-15', '2022-08-01'),
(2, 'Jane', 'Smith', 'jane.smith@email.com', '1999-05-25', '2021-08-01');


CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(30) NOT NULL,
    DepartmentID INT NOT NULL,
    Credits INT NOT NULL
);

INSERT INTO Courses (CourseID, CourseName, DepartmentID, Credits)
VALUES
(101, 'Introduction to SQL', 1, 3),
(102, 'Data Structures', 2, 4);


CREATE TABLE Instructors (
    InstructorID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(30) NOT NULL,
    LastName VARCHAR(30) NOT NULL,
    Email VARCHAR(50) UNIQUE NOT NULL,
    DepartmentID INT NOT NULL
);

INSERT INTO Instructors (InstructorID, FirstName, LastName, Email, DepartmentID)
VALUES
(1, 'Alice', 'Johnson', 'alice.johnson@univ.com', 1),
(2, 'Bob', 'Lee', 'bob.lee@univ.com', 2);



CREATE TABLE Enrollments (
    EnrollmentID INT PRIMARY KEY,
    StudentID INT NOT NULL,
    CourseID INT NOT NULL,
    EnrollmentDate DATE NOT NULL,
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);

INSERT INTO Enrollments (EnrollmentID, StudentID, CourseID, EnrollmentDate)
VALUES
(1, 1, 101, '2022-08-01'),
(2, 2, 102, '2021-08-01');



CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(30) NOT NULL
);

INSERT INTO Departments (DepartmentID, DepartmentName)
VALUES
(1, 'Computer Science'),
(2, 'Mathematics');



----1----

INSERT INTO Students (StudentID, FirstName, LastName, Email, BirthDate, EnrollmentDate)
VALUES (3, 'Mike', 'Brown', 'mike.brown@email.com', '2001-03-10', '2023-01-01');

SELECT * FROM Students;

UPDATE Students
SET Email = 'john.doe123@email.com'
WHERE StudentID = 1;

DELETE FROM Students
WHERE StudentID = 3;


----2----

SELECT *
FROM Students
WHERE YEAR(EnrollmentDate) > 2022;

----3----

SELECT *
FROM Courses
WHERE DepartmentID = (
    SELECT DepartmentID FROM Departments WHERE DepartmentName = 'Mathematics'
)
LIMIT 5;


----4----

SELECT CourseID, COUNT(StudentID) AS StudentCount
FROM Enrollments
GROUP BY CourseID
HAVING COUNT(StudentID) > 5;

----5----

SELECT s.*
FROM Students s
WHERE s.StudentID IN (
    SELECT StudentID FROM Enrollments e
    JOIN Courses c ON e.CourseID = c.CourseID
    WHERE c.CourseName = 'SQL'
)
AND s.StudentID IN (
    SELECT StudentID FROM Enrollments e
    JOIN Courses c ON e.CourseID = c.CourseID
    WHERE c.CourseName = 'Data Structures'
);


----6----

SELECT DISTINCT s.*
FROM Students s
JOIN Enrollments e ON s.StudentID = e.StudentID
JOIN Courses c ON e.CourseID = c.CourseID
WHERE c.CourseName IN ('SQL', 'Data Structures');


----7----

SELECT AVG(Credits) AS AvgCredits
FROM Courses;

----8----

ALTER TABLE Instructors
ADD Salary DECIMAL(10,2);

UPDATE Instructors
SET Salary = 65000
WHERE InstructorID = 1;

UPDATE Instructors
SET Salary = 72000
WHERE InstructorID = 2;

SELECT MAX(Salary) AS MaxSalary
FROM Instructors
WHERE DepartmentID = (
    SELECT DepartmentID FROM Departments WHERE DepartmentName = 'Computer Science'
);


----9----

SELECT d.DepartmentName, COUNT(e.StudentID) AS StudentCount
FROM Departments d
JOIN Courses c ON d.DepartmentID = c.DepartmentID
JOIN Enrollments e ON c.CourseID = e.CourseID
GROUP BY d.DepartmentName;


----10----

SELECT s.FirstName, s.LastName, c.CourseName
FROM Students s
INNER JOIN Enrollments e ON s.StudentID = e.StudentID
INNER JOIN Courses c ON e.CourseID = c.CourseID;


----11----

SELECT s.FirstName, s.LastName, c.CourseName
FROM Students s
LEFT JOIN Enrollments e ON s.StudentID = e.StudentID
LEFT JOIN Courses c ON e.CourseID = c.CourseID;


----12----

SELECT *
FROM Students
WHERE StudentID IN (
    SELECT StudentID
    FROM Enrollments
    WHERE CourseID IN (
        SELECT CourseID
        FROM Enrollments
        GROUP BY CourseID
        HAVING COUNT(StudentID) > 10
    )
);

----13----

SELECT StudentID, FirstName, LastName, YEAR(EnrollmentDate) AS EnrollmentYear
FROM Students;


----14----

SELECT CONCAT(FirstName, ' ', LastName) AS InstructorFullName
FROM Instructors;

----15----

SELECT e.CourseID, COUNT(e.StudentID) AS StudentsInCourse,
       SUM(COUNT(e.StudentID)) OVER (ORDER BY e.CourseID) AS RunningTotal
FROM Enrollments e
GROUP BY e.CourseID;


----16----

SELECT StudentID, FirstName, LastName,
       CASE
           WHEN TIMESTAMPDIFF(YEAR, EnrollmentDate, CURDATE()) > 4 THEN 'Senior'
           ELSE 'Junior'
       END AS Status
FROM Students;
