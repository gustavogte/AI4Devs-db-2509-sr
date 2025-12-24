## ADDED Requirements

### Requirement: Company Management
The system SHALL support storing and managing company information.

#### Scenario: Create company
- **WHEN** a new company is created
- **THEN** the system stores company name with a unique identifier

### Requirement: Employee Management
The system SHALL support storing and managing employee information linked to companies.

#### Scenario: Create employee
- **WHEN** a new employee is created with company association
- **THEN** the system stores employee name, email, role, and active status linked to the company

### Requirement: Position Management
The system SHALL support storing comprehensive job position information.

#### Scenario: Create position
- **WHEN** a new position is created
- **THEN** the system stores position details including title, description, status, location, salary range, employment type, benefits, and application deadline linked to a company and interview flow

### Requirement: Interview Flow Management
The system SHALL support defining reusable interview processes.

#### Scenario: Create interview flow
- **WHEN** a new interview flow is created
- **THEN** the system stores the flow description and allows multiple steps to be associated

### Requirement: Interview Step Management
The system SHALL support defining individual steps within an interview flow.

#### Scenario: Create interview step
- **WHEN** a new interview step is created
- **THEN** the system stores step name, order index, and associates it with an interview flow and interview type

### Requirement: Interview Type Management
The system SHALL support categorizing interview types.

#### Scenario: Create interview type
- **WHEN** a new interview type is created
- **THEN** the system stores interview type name and description

### Requirement: Application Management
The system SHALL support tracking candidate applications to positions.

#### Scenario: Create application
- **WHEN** a candidate applies to a position
- **THEN** the system stores application date, status, and optional notes linking the candidate to the position

### Requirement: Interview Scheduling and Results
The system SHALL support scheduling interviews and recording results.

#### Scenario: Schedule interview
- **WHEN** an interview is scheduled for an application
- **THEN** the system stores interview date, associated interview step, conducting employee, result, score, and notes

### Requirement: Database Performance Optimization
The system SHALL include appropriate database indexes for query performance.

#### Scenario: Query positions by company
- **WHEN** querying positions filtered by company
- **THEN** the query uses an index on company_id for optimal performance

#### Scenario: Query applications by candidate
- **WHEN** querying applications filtered by candidate
- **THEN** the query uses an index on candidate_id for optimal performance

#### Scenario: Query interviews by application
- **WHEN** querying interviews filtered by application
- **THEN** the query uses an index on application_id for optimal performance

