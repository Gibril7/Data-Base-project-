-- Query 1
SELECT s.First_Name, s.Last_Name, r.File_Name, r.Upload_Date
FROM Student s
JOIN Resume r ON s.StudentID = r.StudentID
ORDER BY s.Last_Name;

-- Query 2
SELECT j.Job_Title, j.Company_Name, m.Match_Score
FROM Job_Posting j
JOIN Match_Notification m ON j.JobID = m.JobID
WHERE m.Student_Interest = 'Y'
  AND m.Match_Score >= 90
ORDER BY m.Match_Score DESC;

-- Query 3
SELECT AVG(Match_Score) AS Avg_Score,
       MAX(Match_Score) AS Highest_Score,
       MIN(Match_Score) AS Lowest_Score
FROM Match_Notification;

-- Query 4
SELECT Major, COUNT(StudentID) AS Student_Count
FROM Student
GROUP BY Major
ORDER BY Student_Count DESC;

-- Query 5
SELECT sk.Skill_Name, COUNT(rs.ResumeID) AS Resume_Count
FROM Skill sk
JOIN Resume_Skill rs ON sk.Skill_ID = rs.Skill_ID
GROUP BY sk.Skill_Name
HAVING COUNT(rs.ResumeID) > 1
ORDER BY Resume_Count DESC;

-- Query 6
SELECT StudentID, First_Name, Last_Name, Major
FROM Student
WHERE Major = 'Computer Science'
UNION
SELECT StudentID, First_Name, Last_Name, Major
FROM Student
WHERE Major = 'Cybersecurity'
ORDER BY StudentID;

-- Query 7
SELECT sk.Skill_ID, sk.Skill_Name
FROM Skill sk
JOIN Resume_Skill rs ON sk.Skill_ID = rs.Skill_ID
INTERSECT
SELECT sk.Skill_ID, sk.Skill_Name
FROM Skill sk
JOIN Job_Skill js ON sk.Skill_ID = js.Skill_ID
WHERE js.Is_Required = 'Y'
ORDER BY Skill_ID;

-- Query 8
SELECT StudentID, First_Name, Last_Name
FROM Student
MINUS
SELECT s.StudentID, s.First_Name, s.Last_Name
FROM Student s
JOIN Resume r ON s.StudentID = r.StudentID;

-- Query 9
SELECT m.MatchID, j.Job_Title, j.Company_Name, m.Match_Score
FROM Match_Notification m
JOIN Job_Posting j ON m.JobID = j.JobID
WHERE m.Student_Interest IS NULL;

-- Query 10
SELECT MatchID, ResumeID, JobID, Match_Score
FROM Match_Notification
WHERE Match_Score > (SELECT AVG(Match_Score) FROM Match_Notification)
ORDER BY Match_Score DESC;

-- View 1
CREATE OR REPLACE VIEW vw_student_resumes AS
SELECT s.First_Name, s.Last_Name, r.File_Name, r.Upload_Date
FROM Student s
JOIN Resume r ON s.StudentID = r.StudentID;

SELECT * FROM vw_student_resumes ORDER BY Last_Name;

-- View 2
CREATE OR REPLACE VIEW vw_top_interested_matches AS
SELECT j.Job_Title, j.Company_Name, m.Match_Score
FROM Job_Posting j
JOIN Match_Notification m ON j.JobID = m.JobID
WHERE m.Student_Interest = 'Y'
  AND m.Match_Score >= 90;

SELECT * FROM vw_top_interested_matches ORDER BY Match_Score DESC;