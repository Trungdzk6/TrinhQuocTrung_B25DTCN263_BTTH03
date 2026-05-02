SELECT I.InstructorName, COUNT(C.CourseID) AS CourseCount
FROM Instructor I
LEFT JOIN Course C ON I.InstructorID = C.InstructorID
GROUP BY I.InstructorID, I.InstructorName;

SELECT C.CourseName, SUM(C.Fee) AS TotalRevenue
FROM Course C
JOIN Enrollment E ON C.CourseID = E.CourseID
GROUP BY C.CourseID, C.CourseName;

SELECT S.StudentName, COUNT(E.CourseID) AS CourseCount
FROM Student S
JOIN Enrollment E ON S.StudentID = E.StudentID
GROUP BY S.StudentID, S.StudentName, E.Term
HAVING COUNT(E.CourseID) >= 3;

SELECT C.CourseName, AVG(G.Grade) AS AverageGrade
FROM Course C
JOIN Grade G ON C.CourseID = G.CourseID
GROUP BY C.CourseID, C.CourseName
HAVING AVG(G.Grade) < 5.0;