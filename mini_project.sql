CREATE DATABASE elearning_management;
USE elearning_management;

CREATE TABLE Student (
    StudentID VARCHAR(20) PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    DateOfBirth DATE,
    Email VARCHAR(100) NOT NULL UNIQUE
);


CREATE TABLE Instructor (
    InstructorID VARCHAR(20) PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Course (
    CourseID VARCHAR(20) PRIMARY KEY,
    CourseName VARCHAR(100) NOT NULL,
    Description TEXT,
    NumberOfLessons INT CHECK (NumberOfLessons > 0),
    InstructorID VARCHAR(20),
    FOREIGN KEY (InstructorID) REFERENCES Instructor(InstructorID)
);

CREATE TABLE Enrollment (
    EnrollmentID INT AUTO_INCREMENT PRIMARY KEY,
    StudentID VARCHAR(20),
    CourseID VARCHAR(20),
    EnrollmentDate DATE NOT NULL,
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID),
    UNIQUE (StudentID, CourseID)
);

CREATE TABLE Result (
    StudentID VARCHAR(20),
    CourseID VARCHAR(20),
    MidtermScore DECIMAL(4,2) CHECK (MidtermScore BETWEEN 0 AND 10),
    FinalScore DECIMAL(4,2) CHECK (FinalScore BETWEEN 0 AND 10),
    PRIMARY KEY (StudentID, CourseID),
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID)
);


INSERT INTO Instructor (InstructorID, FullName, Email) 
VALUES
('INS01', 'Viktor Axelsen', 'viktor@university.edu'),
('INS02', 'Lin Dan', 'lin@university.edu'),
('INS03', 'Cristiano Messi', 'leo@university.edu'),
('INS04', 'Lionel Ronaldo', 'cr7@university.edu'),
('INS05', 'David Hello', 'hisae@university.edu');

INSERT INTO Course (CourseID, CourseName, Description, NumberOfLessons, InstructorID) 
VALUES
('CS101', 'C++ Programming', 'Basic to advanced C++', 15, 'INS01'),
('CS102', 'Data Structures', 'Advanced data structures', 20, 'INS02'),
('CS103', 'Database Systems', 'SQL and Database Design', 15, 'INS03'),
('CS104', 'Computer Networks', 'Intro to Networking', 12, 'INS04'),
('CS105', 'Frontend Web', 'HTML, CSS, and JS', 18, 'INS05');

INSERT INTO Student (StudentID, FullName, DateOfBirth, Email) 
VALUES
('STU01', 'Nguyen Minh Hieu', '2004-05-10', 'hieunm@student.edu'),
('STU02', 'Vu Tran Lam', '2004-11-20', 'lamvu@student.edu'),
('STU03', 'Ngo Manh Hung', '2003-02-15', 'hungnm@student.edu'),
('STU04', 'Ngo Tien Tu', '2004-08-05', 'tungo@student.edu'),
('STU05', 'Nguyen Viet Dung', '2004-12-30', 'vietdung@student.edu');

INSERT INTO Enrollment (StudentID, CourseID, EnrollmentDate) 
VALUES
('STU01', 'CS103', '2026-04-01'),
('STU02', 'CS101', '2026-04-01'),
('STU03', 'CS105', '2026-04-02'),
('STU04', 'CS103', '2026-04-03'),
('STU05', 'CS102', '2026-04-05');

INSERT INTO Result (StudentID, CourseID, MidtermScore, FinalScore) 
VALUES
('STU01', 'CS103', 8.5, 9.0),
('STU02', 'CS101', 7.0, 8.0),
('STU03', 'CS105', 9.0, 9.5),
('STU04', 'CS103', 6.5, 7.5),
('STU05', 'CS102', 8.0, 8.5);

-- Update Student Email
UPDATE Student SET Email = 'hieu1109@student.edu' WHERE StudentID = 'STU01';

-- Update Course Description
UPDATE Course SET Description = 'Advanced SQL and Database Optimization' WHERE CourseID = 'CS103';

-- Update Final Score
UPDATE Result SET FinalScore = 10.0 WHERE StudentID = 'STU01' AND CourseID = 'CS103';

DELETE FROM Result WHERE StudentID = 'STU04' AND CourseID = 'CS103';
DELETE FROM Enrollment WHERE StudentID = 'STU04' AND CourseID = 'CS103';


SELECT * FROM Student;
SELECT * FROM Instructor;
SELECT * FROM Course;


SELECT s.FullName, s.DateOfBirth, c.CourseName, e.EnrollmentDate
FROM Enrollment e, Student s, Course c
Where e.StudentID = s.StudentID
AND e.CourseID = c. CourseID;


SELECT s.FullName, c.CourseName, r.MidTermScore, r.FinalScore
FROM Result r, Student s, Course c
Where r.StudentID = s.StudentID
AND r.CourseID = c. CourseID;


