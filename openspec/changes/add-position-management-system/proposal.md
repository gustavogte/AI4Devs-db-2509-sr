# Change: Add Position Management System

## Why
The current system only supports basic candidate management. To enable complete application flow for various positions, we need to add support for:
- Companies and their employees
- Job positions with detailed information
- Interview flows and steps
- Application tracking linking candidates to positions
- Interview scheduling and results

This change expands the database schema to support the full recruitment lifecycle from position creation through interview completion.

## What Changes
- **ADDED**: Company entity to represent organizations
- **ADDED**: Employee entity to represent company staff (recruiters, interviewers)
- **ADDED**: Position entity with comprehensive job details (title, description, salary range, location, etc.)
- **ADDED**: InterviewFlow entity to define reusable interview processes
- **ADDED**: InterviewStep entity to represent individual steps in an interview flow
- **ADDED**: InterviewType entity to categorize interview types (technical, behavioral, etc.)
- **ADDED**: Application entity to link candidates to positions
- **ADDED**: Interview entity to track scheduled interviews and results
- **MODIFIED**: Candidate entity relationships to support applications
- **Database**: Added indexes for performance optimization and proper foreign key constraints

## Impact
- **Affected specs**: Database schema, candidate management
- **Affected code**: 
  - `backend/prisma/schema.prisma` - Schema updates
  - `backend/prisma/migrations/` - New migration file
  - Future: Domain models, services, and controllers for new entities
- **Breaking changes**: None (additive changes only)
- **Migration required**: Yes - SQL migration script will be provided

