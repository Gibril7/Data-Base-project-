CREATE TABLE Student (
    StudentID       NUMBER(10)      NOT NULL,
    First_Name      VARCHAR2(50)    NOT NULL,
    Last_Name       VARCHAR2(50)    NOT NULL,
    Email           VARCHAR2(100)   NOT NULL,
    Major           VARCHAR2(100)   NOT NULL,
    Graduation_Date DATE            NOT NULL,
    CONSTRAINT pk_student PRIMARY KEY (StudentID),
    CONSTRAINT uq_student_email UNIQUE (Email),
    CONSTRAINT chk_student_email CHECK (Email LIKE '%@%.%')
);

CREATE TABLE Job_Posting (
    JobID           NUMBER(10)      NOT NULL,
    Job_Title       VARCHAR2(100)   NOT NULL,
    Company_Name    VARCHAR2(100)   NOT NULL,
    Job_URL         VARCHAR2(255)   NOT NULL,
    Post_Date       DATE            NOT NULL,
    CONSTRAINT pk_job_posting PRIMARY KEY (JobID),
    CONSTRAINT chk_job_url CHECK (Job_URL LIKE 'http%://%')
);

CREATE TABLE Skill (
    Skill_ID        NUMBER(10)      NOT NULL,
    Skill_Name      VARCHAR2(50)    NOT NULL,
    Skill_Category  VARCHAR2(50)    NOT NULL,
    CONSTRAINT pk_skill PRIMARY KEY (Skill_ID),
    CONSTRAINT uq_skill_name UNIQUE (Skill_Name),
    CONSTRAINT chk_skill_category CHECK (Skill_Category IN ('Technical', 'Soft', 'Certification'))
);

CREATE TABLE Resume (
    ResumeID        NUMBER(10)      NOT NULL,
    StudentID       NUMBER(10)      NOT NULL,
    File_Name       VARCHAR2(255)   NOT NULL,
    Upload_Date     DATE            NOT NULL,
    File_Location   VARCHAR2(255)   NOT NULL,
    CONSTRAINT pk_resume PRIMARY KEY (ResumeID),
    CONSTRAINT fk_resume_student FOREIGN KEY (StudentID)
        REFERENCES Student(StudentID)
);

CREATE TABLE Resume_Skill (
    ResumeID        NUMBER(10)      NOT NULL,
    Skill_ID        NUMBER(10)      NOT NULL,
    CONSTRAINT pk_resume_skill PRIMARY KEY (ResumeID, Skill_ID),
    CONSTRAINT fk_resumeskill_resume FOREIGN KEY (ResumeID)
        REFERENCES Resume(ResumeID),
    CONSTRAINT fk_resumeskill_skill FOREIGN KEY (Skill_ID)
        REFERENCES Skill(Skill_ID)
);

CREATE TABLE Job_Skill (
    JobID           NUMBER(10)      NOT NULL,
    Skill_ID        NUMBER(10)      NOT NULL,
    Is_Required     CHAR(1)         NOT NULL,
    CONSTRAINT pk_job_skill PRIMARY KEY (JobID, Skill_ID),
    CONSTRAINT fk_jobskill_job FOREIGN KEY (JobID)
        REFERENCES Job_Posting(JobID),
    CONSTRAINT fk_jobskill_skill FOREIGN KEY (Skill_ID)
        REFERENCES Skill(Skill_ID),
    CONSTRAINT chk_jobskill_req CHECK (Is_Required IN ('Y', 'N'))
);

CREATE TABLE Match_Notification (
    MatchID          NUMBER(10)     NOT NULL,
    ResumeID         NUMBER(10)     NOT NULL,
    JobID            NUMBER(10)     NOT NULL,
    Match_Score      NUMBER(5, 2)   NOT NULL,
    Student_Interest CHAR(1)        NULL,
    CONSTRAINT pk_match_notification PRIMARY KEY (MatchID),
    CONSTRAINT fk_match_resume FOREIGN KEY (ResumeID)
        REFERENCES Resume(ResumeID),
    CONSTRAINT fk_match_job FOREIGN KEY (JobID)
        REFERENCES Job_Posting(JobID),
    CONSTRAINT chk_match_score CHECK (Match_Score BETWEEN 0.00 AND 100.00),
    CONSTRAINT chk_student_interest CHECK (Student_Interest IN ('Y', 'N'))
);
