-- Complete Database Schema Initialization
-- This script creates all tables including base tables and position management system
-- Run this on a fresh database

-- ============================================
-- Base Tables (Candidate, Education, WorkExperience, Resume)
-- ============================================

CREATE TABLE IF NOT EXISTS "Candidate" (
    "id" SERIAL NOT NULL,
    "firstName" VARCHAR(100) NOT NULL,
    "lastName" VARCHAR(100) NOT NULL,
    "email" VARCHAR(255) NOT NULL,
    "phone" VARCHAR(15),
    "address" VARCHAR(100),

    CONSTRAINT "Candidate_pkey" PRIMARY KEY ("id"),
    CONSTRAINT "Candidate_email_key" UNIQUE ("email")
);

CREATE INDEX IF NOT EXISTS "Candidate_email_idx" ON "Candidate"("email");

CREATE TABLE IF NOT EXISTS "Education" (
    "id" SERIAL NOT NULL,
    "institution" VARCHAR(100) NOT NULL,
    "title" VARCHAR(250) NOT NULL,
    "startDate" TIMESTAMP(3) NOT NULL,
    "endDate" TIMESTAMP(3),
    "candidateId" INTEGER NOT NULL,

    CONSTRAINT "Education_pkey" PRIMARY KEY ("id")
);

CREATE INDEX IF NOT EXISTS "Education_candidateId_idx" ON "Education"("candidateId");

ALTER TABLE "Education" ADD CONSTRAINT "Education_candidateId_fkey" 
    FOREIGN KEY ("candidateId") REFERENCES "Candidate"("id") ON DELETE CASCADE ON UPDATE CASCADE;

CREATE TABLE IF NOT EXISTS "WorkExperience" (
    "id" SERIAL NOT NULL,
    "company" VARCHAR(100) NOT NULL,
    "position" VARCHAR(100) NOT NULL,
    "description" VARCHAR(200),
    "startDate" TIMESTAMP(3) NOT NULL,
    "endDate" TIMESTAMP(3),
    "candidateId" INTEGER NOT NULL,

    CONSTRAINT "WorkExperience_pkey" PRIMARY KEY ("id")
);

CREATE INDEX IF NOT EXISTS "WorkExperience_candidateId_idx" ON "WorkExperience"("candidateId");

ALTER TABLE "WorkExperience" ADD CONSTRAINT "WorkExperience_candidateId_fkey" 
    FOREIGN KEY ("candidateId") REFERENCES "Candidate"("id") ON DELETE CASCADE ON UPDATE CASCADE;

CREATE TABLE IF NOT EXISTS "Resume" (
    "id" SERIAL NOT NULL,
    "filePath" VARCHAR(500) NOT NULL,
    "fileType" VARCHAR(50) NOT NULL,
    "uploadDate" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "candidateId" INTEGER NOT NULL,

    CONSTRAINT "Resume_pkey" PRIMARY KEY ("id")
);

CREATE INDEX IF NOT EXISTS "Resume_candidateId_idx" ON "Resume"("candidateId");

ALTER TABLE "Resume" ADD CONSTRAINT "Resume_candidateId_fkey" 
    FOREIGN KEY ("candidateId") REFERENCES "Candidate"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- ============================================
-- Position Management System Tables
-- ============================================

CREATE TABLE IF NOT EXISTS "Company" (
    "id" SERIAL NOT NULL,
    "name" VARCHAR(255) NOT NULL,

    CONSTRAINT "Company_pkey" PRIMARY KEY ("id")
);

CREATE INDEX IF NOT EXISTS "Company_name_idx" ON "Company"("name");

CREATE TABLE IF NOT EXISTS "InterviewType" (
    "id" SERIAL NOT NULL,
    "name" VARCHAR(100) NOT NULL,
    "description" TEXT,

    CONSTRAINT "InterviewType_pkey" PRIMARY KEY ("id"),
    CONSTRAINT "InterviewType_name_key" UNIQUE ("name")
);

CREATE INDEX IF NOT EXISTS "InterviewType_name_idx" ON "InterviewType"("name");

CREATE TABLE IF NOT EXISTS "InterviewFlow" (
    "id" SERIAL NOT NULL,
    "description" TEXT,

    CONSTRAINT "InterviewFlow_pkey" PRIMARY KEY ("id")
);

CREATE INDEX IF NOT EXISTS "InterviewFlow_id_idx" ON "InterviewFlow"("id");

CREATE TABLE IF NOT EXISTS "Employee" (
    "id" SERIAL NOT NULL,
    "companyId" INTEGER NOT NULL,
    "name" VARCHAR(100) NOT NULL,
    "email" VARCHAR(255) NOT NULL,
    "role" VARCHAR(100) NOT NULL,
    "isActive" BOOLEAN NOT NULL DEFAULT true,

    CONSTRAINT "Employee_pkey" PRIMARY KEY ("id"),
    CONSTRAINT "Employee_email_key" UNIQUE ("email")
);

CREATE INDEX IF NOT EXISTS "Employee_companyId_idx" ON "Employee"("companyId");
CREATE INDEX IF NOT EXISTS "Employee_email_idx" ON "Employee"("email");
CREATE INDEX IF NOT EXISTS "Employee_isActive_idx" ON "Employee"("isActive");

ALTER TABLE "Employee" ADD CONSTRAINT "Employee_companyId_fkey" 
    FOREIGN KEY ("companyId") REFERENCES "Company"("id") ON DELETE CASCADE ON UPDATE CASCADE;

CREATE TABLE IF NOT EXISTS "InterviewStep" (
    "id" SERIAL NOT NULL,
    "interviewFlowId" INTEGER NOT NULL,
    "interviewTypeId" INTEGER NOT NULL,
    "name" VARCHAR(100) NOT NULL,
    "orderIndex" INTEGER NOT NULL,

    CONSTRAINT "InterviewStep_pkey" PRIMARY KEY ("id"),
    CONSTRAINT "InterviewStep_interviewFlowId_orderIndex_key" UNIQUE ("interviewFlowId", "orderIndex")
);

CREATE INDEX IF NOT EXISTS "InterviewStep_interviewFlowId_idx" ON "InterviewStep"("interviewFlowId");
CREATE INDEX IF NOT EXISTS "InterviewStep_interviewTypeId_idx" ON "InterviewStep"("interviewTypeId");

ALTER TABLE "InterviewStep" ADD CONSTRAINT "InterviewStep_interviewFlowId_fkey" 
    FOREIGN KEY ("interviewFlowId") REFERENCES "InterviewFlow"("id") ON DELETE CASCADE ON UPDATE CASCADE;
ALTER TABLE "InterviewStep" ADD CONSTRAINT "InterviewStep_interviewTypeId_fkey" 
    FOREIGN KEY ("interviewTypeId") REFERENCES "InterviewType"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

CREATE TABLE IF NOT EXISTS "Position" (
    "id" SERIAL NOT NULL,
    "companyId" INTEGER NOT NULL,
    "interviewFlowId" INTEGER NOT NULL,
    "title" VARCHAR(255) NOT NULL,
    "description" TEXT,
    "status" VARCHAR(50) NOT NULL,
    "isVisible" BOOLEAN NOT NULL DEFAULT true,
    "location" VARCHAR(255),
    "jobDescription" TEXT,
    "requirements" TEXT,
    "responsibilities" TEXT,
    "salaryMin" DECIMAL(10, 2),
    "salaryMax" DECIMAL(10, 2),
    "employmentType" VARCHAR(50),
    "benefits" TEXT,
    "companyDescription" TEXT,
    "applicationDeadline" TIMESTAMP(3),
    "contactInfo" VARCHAR(255),

    CONSTRAINT "Position_pkey" PRIMARY KEY ("id")
);

CREATE INDEX IF NOT EXISTS "Position_companyId_idx" ON "Position"("companyId");
CREATE INDEX IF NOT EXISTS "Position_interviewFlowId_idx" ON "Position"("interviewFlowId");
CREATE INDEX IF NOT EXISTS "Position_status_idx" ON "Position"("status");
CREATE INDEX IF NOT EXISTS "Position_isVisible_idx" ON "Position"("isVisible");
CREATE INDEX IF NOT EXISTS "Position_applicationDeadline_idx" ON "Position"("applicationDeadline");

ALTER TABLE "Position" ADD CONSTRAINT "Position_companyId_fkey" 
    FOREIGN KEY ("companyId") REFERENCES "Company"("id") ON DELETE CASCADE ON UPDATE CASCADE;
ALTER TABLE "Position" ADD CONSTRAINT "Position_interviewFlowId_fkey" 
    FOREIGN KEY ("interviewFlowId") REFERENCES "InterviewFlow"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

CREATE TABLE IF NOT EXISTS "Application" (
    "id" SERIAL NOT NULL,
    "positionId" INTEGER NOT NULL,
    "candidateId" INTEGER NOT NULL,
    "applicationDate" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "status" VARCHAR(50) NOT NULL,
    "notes" TEXT,

    CONSTRAINT "Application_pkey" PRIMARY KEY ("id"),
    CONSTRAINT "Application_positionId_candidateId_key" UNIQUE ("positionId", "candidateId")
);

CREATE INDEX IF NOT EXISTS "Application_positionId_idx" ON "Application"("positionId");
CREATE INDEX IF NOT EXISTS "Application_candidateId_idx" ON "Application"("candidateId");
CREATE INDEX IF NOT EXISTS "Application_status_idx" ON "Application"("status");
CREATE INDEX IF NOT EXISTS "Application_applicationDate_idx" ON "Application"("applicationDate");

ALTER TABLE "Application" ADD CONSTRAINT "Application_positionId_fkey" 
    FOREIGN KEY ("positionId") REFERENCES "Position"("id") ON DELETE CASCADE ON UPDATE CASCADE;
ALTER TABLE "Application" ADD CONSTRAINT "Application_candidateId_fkey" 
    FOREIGN KEY ("candidateId") REFERENCES "Candidate"("id") ON DELETE CASCADE ON UPDATE CASCADE;

CREATE TABLE IF NOT EXISTS "Interview" (
    "id" SERIAL NOT NULL,
    "applicationId" INTEGER NOT NULL,
    "interviewStepId" INTEGER NOT NULL,
    "employeeId" INTEGER NOT NULL,
    "interviewDate" TIMESTAMP(3) NOT NULL,
    "result" VARCHAR(50),
    "score" INTEGER,
    "notes" TEXT,

    CONSTRAINT "Interview_pkey" PRIMARY KEY ("id")
);

CREATE INDEX IF NOT EXISTS "Interview_applicationId_idx" ON "Interview"("applicationId");
CREATE INDEX IF NOT EXISTS "Interview_interviewStepId_idx" ON "Interview"("interviewStepId");
CREATE INDEX IF NOT EXISTS "Interview_employeeId_idx" ON "Interview"("employeeId");
CREATE INDEX IF NOT EXISTS "Interview_interviewDate_idx" ON "Interview"("interviewDate");
CREATE INDEX IF NOT EXISTS "Interview_result_idx" ON "Interview"("result");

ALTER TABLE "Interview" ADD CONSTRAINT "Interview_applicationId_fkey" 
    FOREIGN KEY ("applicationId") REFERENCES "Application"("id") ON DELETE CASCADE ON UPDATE CASCADE;
ALTER TABLE "Interview" ADD CONSTRAINT "Interview_interviewStepId_fkey" 
    FOREIGN KEY ("interviewStepId") REFERENCES "InterviewStep"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE "Interview" ADD CONSTRAINT "Interview_employeeId_fkey" 
    FOREIGN KEY ("employeeId") REFERENCES "Employee"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- ============================================
-- Comments for documentation
-- ============================================
COMMENT ON TABLE "Company" IS 'Represents organizations that post job positions';
COMMENT ON TABLE "Employee" IS 'Represents company staff who can conduct interviews';
COMMENT ON TABLE "Position" IS 'Represents job openings with comprehensive details';
COMMENT ON TABLE "InterviewFlow" IS 'Defines reusable interview processes';
COMMENT ON TABLE "InterviewStep" IS 'Individual steps within an interview flow';
COMMENT ON TABLE "InterviewType" IS 'Categories of interview types (technical, behavioral, etc.)';
COMMENT ON TABLE "Application" IS 'Links candidates to positions they applied for';
COMMENT ON TABLE "Interview" IS 'Tracks scheduled interviews and their results';

