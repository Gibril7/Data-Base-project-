-- 1. Student (6 records)
INSERT INTO Student VALUES (101, 'Marcus', 'Reed', 'mreed@towson.edu', 'Information Technology', DATE '2027-05-20');
INSERT INTO Student VALUES (102, 'Elena', 'Vance', 'evance@towson.edu', 'Computer Science', DATE '2027-05-20');
INSERT INTO Student VALUES (103, 'Devon', 'Brooks', 'dbrooks@towson.edu', 'Cybersecurity', DATE '2028-05-18');
INSERT INTO Student VALUES (104, 'Priya', 'Patel', 'ppatel@towson.edu', 'Information Systems', DATE '2027-12-15');
INSERT INTO Student VALUES (105, 'Jordan', 'Kim', 'jkim@towson.edu', 'Computer Science', DATE '2028-05-18');
INSERT INTO Student VALUES (106, 'Taylor', 'Morgan', 'tmorgan@towson.edu', 'Information Technology', DATE '2027-05-20');

-- 2. Job_Posting (6 records)
INSERT INTO Job_Posting VALUES (201, 'Cybersecurity Analyst Intern', 'Capital One', 'https://careers.capitalone.com/job/201', DATE '2026-10-15');
INSERT INTO Job_Posting VALUES (202, 'AI Security Research Intern', 'MITRE', 'https://careers.mitre.org/job/202', DATE '2026-10-20');
INSERT INTO Job_Posting VALUES (203, 'Software Engineering Intern', 'Anduril Industries', 'https://anduril.com/careers/203', DATE '2026-10-25');
INSERT INTO Job_Posting VALUES (204, 'Network Security Intern', 'Northrop Grumman', 'https://northropgrumman.com/jobs/204', DATE '2026-11-01');
INSERT INTO Job_Posting VALUES (205, 'Database Administrator Intern', 'T. Rowe Price', 'https://troweprice.com/careers/205', DATE '2026-11-05');
INSERT INTO Job_Posting VALUES (206, 'Cloud Security Intern', 'Booz Allen Hamilton', 'https://boozallen.com/careers/206', DATE '2026-11-10');

-- 3. Skill (7 records)
INSERT INTO Skill VALUES (301, 'Python', 'Technical');
INSERT INTO Skill VALUES (302, 'SQL', 'Technical');
INSERT INTO Skill VALUES (303, 'CompTIA Security+', 'Certification');
INSERT INTO Skill VALUES (304, 'Linux Administration', 'Technical');
INSERT INTO Skill VALUES (305, 'Project Management', 'Soft');
INSERT INTO Skill VALUES (306, 'AWS Cloud', 'Technical');
INSERT INTO Skill VALUES (307, 'Technical Writing', 'Soft');

-- 4. Resume (6 records)
INSERT INTO Resume VALUES (401, 101, 'Marcus_Cyber_Resume.pdf', DATE '2026-10-01', '/uploads/101/Marcus_Cyber_Resume.pdf');
INSERT INTO Resume VALUES (402, 101, 'Marcus_General_IT.pdf', DATE '2026-10-12', '/uploads/101/Marcus_General_IT.pdf');
INSERT INTO Resume VALUES (403, 102, 'Elena_SWE_Resume.pdf', DATE '2026-10-05', '/uploads/102/Elena_SWE_Resume.pdf');
INSERT INTO Resume VALUES (404, 103, 'Devon_Sec_Resume.pdf', DATE '2026-10-18', '/uploads/103/Devon_Sec_Resume.pdf');
INSERT INTO Resume VALUES (405, 104, 'Priya_DB_Resume.pdf', DATE '2026-10-22', '/uploads/104/Priya_DB_Resume.pdf');
INSERT INTO Resume VALUES (406, 105, 'Jordan_Cloud_Resume.pdf', DATE '2026-11-02', '/uploads/105/Jordan_Cloud_Resume.pdf');

-- 5. Resume_Skill (8 records)
INSERT INTO Resume_Skill VALUES (401, 301);
INSERT INTO Resume_Skill VALUES (401, 303);
INSERT INTO Resume_Skill VALUES (401, 304);
INSERT INTO Resume_Skill VALUES (402, 302);
INSERT INTO Resume_Skill VALUES (403, 301);
INSERT INTO Resume_Skill VALUES (404, 303);
INSERT INTO Resume_Skill VALUES (405, 302);
INSERT INTO Resume_Skill VALUES (406, 306);

-- 6. Job_Skill (8 records)
INSERT INTO Job_Skill VALUES (201, 301, 'Y');
INSERT INTO Job_Skill VALUES (201, 303, 'Y');
INSERT INTO Job_Skill VALUES (202, 301, 'Y');
INSERT INTO Job_Skill VALUES (202, 304, 'N');
INSERT INTO Job_Skill VALUES (203, 301, 'Y');
INSERT INTO Job_Skill VALUES (204, 303, 'Y');
INSERT INTO Job_Skill VALUES (205, 302, 'Y');
INSERT INTO Job_Skill VALUES (206, 306, 'Y');

-- 7. Match_Notification (6 records)
INSERT INTO Match_Notification VALUES (501, 401, 201, 95.50, 'Y');
INSERT INTO Match_Notification VALUES (502, 401, 202, 88.00, 'Y');
INSERT INTO Match_Notification VALUES (503, 402, 205, 82.25, 'N');
INSERT INTO Match_Notification VALUES (504, 403, 203, 91.00, 'Y');
INSERT INTO Match_Notification VALUES (505, 404, 204, 79.50, NULL);
INSERT INTO Match_Notification VALUES (506, 406, 206, 94.00, 'Y');

COMMIT;
