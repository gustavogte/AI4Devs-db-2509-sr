# Initial Prompts: Position Management System Database Migration

## Overview
This document contains the initial prompts and context for implementing the Position Management System database migration. This migration expands the LTI (Talent Tracking System) database to support the complete application flow for various positions.

## ERD Context

The following entities were added to support position management:

### Core Entities
- **Company**: Organizations that post job positions
- **Employee**: Company staff (recruiters, interviewers) who conduct interviews
- **Position**: Job openings with comprehensive details (title, description, salary range, location, etc.)
- **InterviewFlow**: Reusable interview processes that can be assigned to positions
- **InterviewStep**: Individual steps within an interview flow
- **InterviewType**: Categories of interview types (technical, behavioral, HR screening, etc.)
- **Application**: Links candidates to positions they applied for
- **Interview**: Tracks scheduled interviews and their results

### Relationships
- Company → Employee (one-to-many)
- Company → Position (one-to-many)
- Position → InterviewFlow (many-to-one)
- InterviewFlow → InterviewStep (one-to-many)
- InterviewStep → InterviewType (many-to-one)
- Position → Application (one-to-many)
- Candidate → Application (one-to-many)
- Application → Interview (one-to-many)
- InterviewStep → Interview (one-to-many)
- Employee → Interview (one-to-many)

## Database Design Decisions

### Normalization
- All entities are properly normalized to third normal form (3NF)
- Foreign key relationships enforce referential integrity
- Cascade deletes configured appropriately (e.g., deleting a company deletes its employees and positions)
- Restrict deletes for critical relationships (e.g., cannot delete InterviewType if used by InterviewStep)

### Indexes
The following indexes were added for query performance:
- **Company**: `name` (for searching companies)
- **Employee**: `companyId`, `email`, `isActive` (for filtering and lookups)
- **Position**: `companyId`, `interviewFlowId`, `status`, `isVisible`, `applicationDeadline` (for filtering and sorting)
- **Application**: `positionId`, `candidateId`, `status`, `applicationDate` (for filtering and reporting)
- **Interview**: `applicationId`, `interviewStepId`, `employeeId`, `interviewDate`, `result` (for scheduling and reporting)
- **InterviewStep**: `interviewFlowId`, `interviewTypeId` (for flow navigation)
- **InterviewType**: `name` (for lookups)
- **Candidate**: `email` (already unique, added index for performance)
- **Resume**: `candidateId` (for candidate resume queries)

### Data Types
- **Strings**: Used VARCHAR with appropriate lengths for text fields
- **Text**: Used TEXT for longer content (descriptions, notes, requirements)
- **Decimal**: Used DECIMAL(10, 2) for salary ranges to ensure precision
- **Boolean**: Used BOOLEAN with DEFAULT true where appropriate
- **DateTime**: Used TIMESTAMP(3) for date/time fields with millisecond precision
- **Integer**: Used SERIAL for auto-incrementing primary keys

### Constraints
- **Unique Constraints**: 
  - Employee email (one email per employee)
  - InterviewType name (unique interview type names)
  - Application (positionId, candidateId) - prevents duplicate applications
  - InterviewStep (interviewFlowId, orderIndex) - ensures unique ordering within a flow
- **Foreign Key Constraints**: All relationships properly defined with appropriate ON DELETE actions
- **Default Values**: 
  - `isActive` defaults to `true` for employees
  - `isVisible` defaults to `true` for positions
  - `applicationDate` defaults to current timestamp

## Migration Script Location
- **SQL Migration**: `backend/prisma/migrations/add_position_management_system.sql`
- **Prisma Schema**: `backend/prisma/schema.prisma`

## Verification Steps

### 1. Database Connection
```sql
-- Verify connection to PostgreSQL
SELECT version();
```

### 2. Schema Verification
```sql
-- List all tables
SELECT table_name 
FROM information_schema.tables 
WHERE table_schema = 'public' 
ORDER BY table_name;

-- Verify foreign key constraints
SELECT
    tc.table_name, 
    kcu.column_name, 
    ccu.table_name AS foreign_table_name,
    ccu.column_name AS foreign_column_name 
FROM information_schema.table_constraints AS tc 
JOIN information_schema.key_column_usage AS kcu
  ON tc.constraint_name = kcu.constraint_name
JOIN information_schema.constraint_column_usage AS ccu
  ON ccu.constraint_name = tc.constraint_name
WHERE tc.constraint_type = 'FOREIGN KEY'
ORDER BY tc.table_name;
```

### 3. Index Verification
```sql
-- List all indexes
SELECT
    tablename,
    indexname,
    indexdef
FROM pg_indexes
WHERE schemaname = 'public'
ORDER BY tablename, indexname;
```

### 4. Test Data Insertion
```sql
-- Insert test company
INSERT INTO "Company" (name) VALUES ('Test Company Inc.') RETURNING id;

-- Insert test interview type
INSERT INTO "InterviewType" (name, description) 
VALUES ('Technical Interview', 'Assesses technical skills and knowledge') RETURNING id;

-- Insert test interview flow
INSERT INTO "InterviewFlow" (description) 
VALUES ('Standard Technical Hiring Process') RETURNING id;

-- Insert test employee (replace company_id with actual ID)
INSERT INTO "Employee" (companyId, name, email, role, isActive)
VALUES (1, 'John Doe', 'john.doe@testcompany.com', 'Senior Recruiter', true) RETURNING id;

-- Insert test interview step (replace flow_id and type_id with actual IDs)
INSERT INTO "InterviewStep" (interviewFlowId, interviewTypeId, name, orderIndex)
VALUES (1, 1, 'Initial Technical Screening', 1) RETURNING id;

-- Insert test position (replace company_id and flow_id with actual IDs)
INSERT INTO "Position" (
    companyId, interviewFlowId, title, description, status, 
    location, employmentType, salaryMin, salaryMax
)
VALUES (
    1, 1, 'Senior Software Engineer', 
    'We are looking for an experienced software engineer',
    'open', 'Remote', 'full-time', 80000.00, 120000.00
) RETURNING id;
```

### 5. Test Queries
```sql
-- Query positions by company
SELECT p.*, c.name as company_name
FROM "Position" p
JOIN "Company" c ON p."companyId" = c.id
WHERE c.id = 1;

-- Query applications with candidate and position info
SELECT 
    a.id,
    a."applicationDate",
    a.status,
    c."firstName" || ' ' || c."lastName" as candidate_name,
    p.title as position_title
FROM "Application" a
JOIN "Candidate" c ON a."candidateId" = c.id
JOIN "Position" p ON a."positionId" = p.id;

-- Query interviews with related information
SELECT 
    i.id,
    i."interviewDate",
    i.result,
    i.score,
    e.name as interviewer_name,
    ist.name as step_name,
    it.name as interview_type
FROM "Interview" i
JOIN "Employee" e ON i."employeeId" = e.id
JOIN "InterviewStep" ist ON i."interviewStepId" = ist.id
JOIN "InterviewType" it ON ist."interviewTypeId" = it.id;
```

## Next Steps

After verifying the database structure:

1. **Update Domain Models**: Create TypeScript domain models for new entities
2. **Create Services**: Implement business logic services for:
   - Company management
   - Employee management
   - Position management
   - Interview flow management
   - Application management
   - Interview scheduling and results
3. **Create Controllers**: Implement REST API endpoints for all new entities
4. **Create Routes**: Define API routes following existing patterns
5. **Write Tests**: Implement unit and integration tests following TDD principles
6. **Update Frontend**: Create React components for managing positions and applications

## Notes

- All table and column names use PascalCase to match Prisma conventions
- Foreign key columns use camelCase (e.g., `companyId`, `interviewFlowId`)
- The migration script uses `IF NOT EXISTS` to be idempotent
- Indexes are created with `IF NOT EXISTS` to prevent errors on re-runs
- All timestamps use `TIMESTAMP(3)` for millisecond precision
- Salary fields use `DECIMAL(10, 2)` to ensure precision for currency values

