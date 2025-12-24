# Project Context

## Purpose
LTI (Talent Tracking System) is a full-stack application for tracking and managing candidates, their education, work experience, and resumes. The system allows recruiters to add candidates via web interface or API, store their information, and manage their application lifecycle.

## Tech Stack

### Backend
- **Node.js**: Runtime environment
- **TypeScript**: Type-safe development with strict mode enabled
- **Express.js**: Web application framework
- **Prisma**: ORM for database access
- **PostgreSQL**: Relational database (run via Docker)
- **Jest**: Testing framework with TypeScript support
- **ESLint + Prettier**: Code linting and formatting
- **Swagger/OpenAPI**: API documentation convention (swagger-jsdoc, swagger-ui-express)

### Frontend
- **React**: UI framework (Create React App)
- **TypeScript**: Type-safe development
- **Bootstrap + React Bootstrap**: UI component library
- **React Router**: Client-side routing
- **React DatePicker**: Date input handling

### Infrastructure
- **Docker Compose**: PostgreSQL database containerization
- **Prisma Migrate**: Database migration management
- **Serverless/AWS Lambda**: Planned for future deployment (not currently used)

## Project Conventions

### Code Style
- **Language**: All code, comments, documentation, and commit messages must be in English
- **TypeScript**: Strict mode enabled, full type safety required
- **Naming Conventions**:
  - Backend: camelCase for variables/functions, PascalCase for classes/types
  - Frontend: PascalCase for components, camelCase for variables/functions, UPPER_SNAKE_CASE for constants
- **Formatting**: ESLint + Prettier configured (backend)
- **File Naming**: 
  - Backend: camelCase for files (e.g., `candidateService.ts`)
  - Frontend: PascalCase for components (e.g., `CandidateCard.tsx`), camelCase for utilities

### Architecture Patterns
- **Domain-Driven Design (DDD)**: Backend follows DDD principles with layered architecture:
  - **Presentation Layer** (`src/presentation/`): Controllers and routes handle HTTP requests/responses
  - **Application Layer** (`src/application/`): Services contain business logic and orchestration, validators handle input validation
  - **Domain Layer** (`src/domain/`): Models define core business entities (Candidate, Education, WorkExperience, Resume)
- **Separation of Concerns**: Clear boundaries between layers, controllers use services, services use domain models
- **Dependency Injection**: Prisma client injected via Express middleware

### Testing Strategy
- **Test-Driven Development (TDD)**: Start with failing tests for new functionality
- **Framework**: Jest with TypeScript support (ts-jest)
- **Test Organization**: 
  - Test files co-located with source files (`.test.ts` extension)
  - Use AAA pattern (Arrange-Act-Assert)
  - Descriptive test names: `should_[expected_behavior]_when_[condition]`
- **Coverage**: Target 90% coverage for branches, functions, lines, and statements
- **Test Types**: Unit tests for services/controllers, integration tests for complete flows

### Git Workflow
- **Branching Strategy**: Feature branches with descriptive naming
  - Format: `feature/[ticket-id]-backend` or `feature/[ticket-id]-frontend`
  - Base branch: `main`
- **Commit Messages**: Descriptive commits in English
- **Code Review**: Required before merging
- **Branch Size**: Keep branches small and focused
- **Pre-commit**: Run tests and ESLint validation before commits

## Domain Context
- **Candidates**: Core entity representing job applicants
  - Personal information: firstName, lastName, email (unique), phone, address
  - Related entities: Education, WorkExperience, Resume (CV files)
- **Education**: Academic background with institution, title, start/end dates
- **WorkExperience**: Professional experience with company, position, description, dates
- **Resume**: CV file uploads with file path, type, and upload date
- **File Uploads**: Handled via multer, stored in `../uploads/` directory (relative to backend)
  - Supported file types: PDF and DOCX only
  - Maximum file size: 10MB

## Important Constraints
- **Email Uniqueness**: Candidate emails must be unique (database constraint)
- **CORS**: Backend configured to allow requests from `http://localhost:3000` only
- **Database**: PostgreSQL required, managed via Docker Compose
- **Environment Variables**: Only `DATABASE_URL` required in `.env` file for database connection
- **Ports**: Backend runs on port 3010, frontend on port 3000

## External Dependencies
- **PostgreSQL Database**: Local instance via Docker Compose
  - Default connection: localhost:5432
  - Credentials managed via environment variables
- **File Storage**: Local file system for uploaded CVs (no external storage service currently)
- **No External APIs**: Currently no third-party API integrations

