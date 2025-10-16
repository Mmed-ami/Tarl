# Assessment Service Documentation

## Overview

The Assessment Service handles all assessment-related functionality including creating assessments, managing questions, tracking student progress, and calculating scores. It provides RESTful APIs for assessment management, with a special focus on adaptive positioning tests for CE2-CE6 students.

## Technologies

- Spring Boot
- PostgreSQL
- JPA/Hibernate
- Spring Validation

## API Endpoints

### Student Levels

#### Get Student Level for Subject
- **Endpoint**: `GET /api/student-levels/student/{studentId}/subject/{subject}`
- **Description**: Retrieves the current level of a student for a specific subject
- **Response**:
  ```json
  {
    "id": 1,
    "studentId": 123,
    "subject": "maths",
    "level": "CE4",
    "lastUpdated": "2023-01-01T00:00:00Z"
  }
  ```

#### Get All Student Levels
- **Endpoint**: `GET /api/student-levels/student/{studentId}`
- **Description**: Retrieves all levels for a student across all subjects
- **Response**: Array of student level objects

#### Save Student Level
- **Endpoint**: `POST /api/student-levels/student/{studentId}/subject/{subject}/level/{level}`
- **Description**: Updates or creates a student's level for a subject
- **Response**: The updated student level object

### Test Results

#### Get Test Results by Student ID
- **Endpoint**: `GET /api/test-results/student/{studentId}`
- **Description**: Retrieves all test results for a student
- **Response**: Array of test result objects

#### Get Test Results by Student ID and Subject
- **Endpoint**: `GET /api/test-results/student/{studentId}/subject/{subject}`
- **Description**: Retrieves all test results for a student in a specific subject
- **Response**: Array of test result objects

#### Save Test Result
- **Endpoint**: `POST /api/test-results`
- **Description**: Saves a test result
- **Request Body**:
  ```json
  {
    "studentId": 123,
    "subject": "maths",
    "testLevel": "CE3",
    "score": 85.5,
    "passed": true,
    "correctAnswers": 7,
    "totalQuestions": 8,
    "timeSpent": 300
  }
  ```
- **Response**: The created test result object

### Test Sessions

#### Get Test Sessions by Student ID
- **Endpoint**: `GET /api/test-sessions/student/{studentId}`
- **Description**: Retrieves all test sessions for a student
- **Response**: Array of test session objects

#### Get Test Sessions by Student ID and Subject
- **Endpoint**: `GET /api/test-sessions/student/{studentId}/subject/{subject}`
- **Description**: Retrieves all test sessions for a student in a specific subject
- **Response**: Array of test session objects

#### Get Active Test Session
- **Endpoint**: `GET /api/test-sessions/student/{studentId}/subject/{subject}/active`
- **Description**: Retrieves the active test session for a student in a subject
- **Response**: Test session object or 404 if no active session

#### Start Test Session
- **Endpoint**: `POST /api/test-sessions/student/{studentId}/subject/{subject}/start/{startingLevel}`
- **Description**: Starts a new test session
- **Response**: The created test session object

#### Update Test Session
- **Endpoint**: `PUT /api/test-sessions`
- **Description**: Updates a test session
- **Request Body**: Test session object
- **Response**: The updated test session object

#### Complete Test Session
- **Endpoint**: `PUT /api/test-sessions/{sessionId}/complete/{finalLevel}`
- **Description**: Completes a test session with a final level
- **Response**: The completed test session object

### Main Assessment Endpoints

#### Start Adaptive Test
- **Endpoint**: `POST /api/assessment/student/{studentId}/subject/{subject}/start/{startingLevel}`
- **Description**: Starts an adaptive test session
- **Response**: Test session object

#### Process Test Result
- **Endpoint**: `POST /api/assessment/student/{studentId}/subject/{subject}/process-result`
- **Description**: Processes a test result and determines next level
- **Request Body**: Test result object
- **Response**: Updated test session object

#### Get Active Test Session
- **Endpoint**: `GET /api/assessment/student/{studentId}/subject/{subject}/active-session`
- **Description**: Retrieves the active test session for a student in a subject
- **Response**: Test session object or 404 if no active session

#### Get Student Level
- **Endpoint**: `GET /api/assessment/student/{studentId}/subject/{subject}/level`
- **Description**: Retrieves the current validated level for a student in a subject
- **Response**: Level string (e.g., "CE3") or 404 if no level set

### Assessments (Legacy)

#### Create Assessment
- **Endpoint**: `POST /api/assessments`
- **Description**: Creates a new assessment
- **Request Body**:
  ```json
  {
    "userId": 1,
    "subject": "Mathematics",
    "skillLevel": "BEGINNER",
    "assessmentType": "PLACEMENT"
  }
  ```
- **Response**:
  ```json
  {
    "id": 1,
    "userId": 1,
    "subject": "Mathematics",
    "skillLevel": "BEGINNER",
    "assessmentType": "PLACEMENT",
    "status": "IN_PROGRESS",
    "startedAt": "2023-01-01T00:00:00Z"
  }
  ```

#### Get Assessment by ID
- **Endpoint**: `GET /api/assessments/{id}`
- **Description**: Retrieves an assessment by ID
- **Response**:
  ```json
  {
    "id": 1,
    "userId": 1,
    "subject": "Mathematics",
    "skillLevel": "BEGINNER",
    "assessmentType": "PLACEMENT",
    "score": 8.5,
    "maxScore": 10.0,
    "status": "COMPLETED",
    "startedAt": "2023-01-01T00:00:00Z",
    "completedAt": "2023-01-01T00:15:00Z",
    "timeSpent": 900
  }
  ```

#### Get Assessments by User ID
- **Endpoint**: `GET /api/assessments/user/{userId}`
- **Description**: Retrieves all assessments for a user
- **Response**: Array of assessments

#### Update Assessment
- **Endpoint**: `PUT /api/assessments/{id}`
- **Description**: Updates an assessment
- **Request Body**:
  ```json
  {
    "status": "COMPLETED",
    "score": 8.5,
    "maxScore": 10.0,
    "completedAt": "2023-01-01T00:15:00Z",
    "timeSpent": 900
  }
  ```

#### Delete Assessment
- **Endpoint**: `DELETE /api/assessments/{id}`
- **Description**: Deletes an assessment
- **Response**:
  ```json
  {
    "message": "Assessment deleted successfully"
  }
  ```

### Assessment Questions (Legacy)

#### Add Question to Assessment
- **Endpoint**: `POST /api/assessments/{assessmentId}/questions`
- **Description**: Adds a question to an assessment
- **Request Body**:
  ```json
  {
    "questionText": "What is 2 + 2?",
    "questionType": "MULTIPLE_CHOICE",
    "options": {
      "A": "3",
      "B": "4",
      "C": "5",
      "D": "6"
    },
    "correctAnswer": "B",
    "maxScore": 1.0
  }
  ```
- **Response**: The created question object

#### Get Questions by Assessment ID
- **Endpoint**: `GET /api/assessments/{assessmentId}/questions`
- **Description**: Retrieves all questions for an assessment
- **Response**: Array of questions

#### Update Question
- **Endpoint**: `PUT /api/assessments/questions/{questionId}`
- **Description**: Updates a question
- **Request Body**:
  ```json
  {
    "userAnswer": "B",
    "score": 1.0
  }
  ```

#### Delete Question
- **Endpoint**: `DELETE /api/assessments/questions/{questionId}`
- **Description**: Deletes a question
- **Response**:
  ```json
  {
    "message": "Question deleted successfully"
  }
  ```

## Database Schema

The Assessment Service uses a PostgreSQL database with the following tables:

```sql
-- Create student_levels table
CREATE TABLE student_levels (
    id BIGSERIAL PRIMARY KEY,
    student_id BIGINT NOT NULL,
    subject VARCHAR(50) NOT NULL, -- maths, arabe, français
    level VARCHAR(10) NOT NULL, -- CE2, CE3, CE4, CE5, CE6
    last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Create test_results table
CREATE TABLE test_results (
    id BIGSERIAL PRIMARY KEY,
    student_id BIGINT NOT NULL,
    subject VARCHAR(50) NOT NULL, -- maths, arabe, français
    test_level VARCHAR(10) NOT NULL, -- CE2, CE3, CE4, CE5, CE6
    score DECIMAL(5,2), -- Percentage score
    passed BOOLEAN, -- true if score >= 70%
    correct_answers INTEGER,
    total_questions INTEGER,
    time_spent INTEGER, -- in seconds
    test_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Create test_sessions table
CREATE TABLE test_sessions (
    id BIGSERIAL PRIMARY KEY,
    student_id BIGINT NOT NULL,
    subject VARCHAR(50) NOT NULL, -- maths, arabe, français
    starting_level VARCHAR(10) NOT NULL, -- CE2, CE3, CE4, CE5, CE6
    current_level VARCHAR(10), -- Current level being tested
    final_level VARCHAR(10), -- Final validated level
    tests_taken INTEGER DEFAULT 0, -- Number of tests taken in this session
    session_start TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    session_end TIMESTAMP WITH TIME ZONE,
    completed BOOLEAN DEFAULT FALSE, -- Whether the session is completed
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Create assessments table (keeping existing structure for compatibility)
CREATE TABLE assessments (
    id BIGSERIAL PRIMARY KEY,
    user_id BIGINT NOT NULL,
    subject VARCHAR(100) NOT NULL,
    skill_level VARCHAR(50) NOT NULL,
    assessment_type VARCHAR(50) NOT NULL,
    score DECIMAL(5,2),
    max_score DECIMAL(5,2),
    started_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    completed_at TIMESTAMP WITH TIME ZONE,
    time_spent INTEGER, -- in seconds
    status VARCHAR(50) DEFAULT 'IN_PROGRESS',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Create assessment_questions table (keeping existing structure for compatibility)
CREATE TABLE assessment_questions (
    id BIGSERIAL PRIMARY KEY,
    assessment_id BIGINT NOT NULL,
    question_text TEXT NOT NULL,
    question_type VARCHAR(50) NOT NULL, -- MULTIPLE_CHOICE, OPEN_ENDED, etc.
    options JSONB, -- For multiple choice questions
    correct_answer TEXT,
    user_answer TEXT,
    score DECIMAL(5,2),
    max_score DECIMAL(5,2) DEFAULT 1.00,
    difficulty_level VARCHAR(50),
    time_spent INTEGER, -- in seconds
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (assessment_id) REFERENCES assessments(id) ON DELETE CASCADE
);
```

## Adaptive Positioning Test System

### Overview

The adaptive positioning test system is designed for students in CE2 to CE6 levels. It provides adaptive tests in three subjects:
- Mathematics
- Arabic
- French

### Business Rules

1. **Starting Point**: Students start at their registered class level
2. **Progression Rules**:
   - If success (≥70%): Test higher level
   - If failure (<70%): Test lower level
3. **Maximum Tests**: Maximum 5 tests per subject
4. **Final Level**: Last validated level

### Level Progression

The system uses CE levels (CE2, CE3, CE4, CE5, CE6) for all subjects:
- **CE2**: Entry level
- **CE3**: Second year
- **CE4**: Fourth year
- **CE5**: Fifth year
- **CE6**: Sixth year (highest level)

### Test Process

1. Student starts a test session for a subject
2. System determines starting level based on student's class level
3. Student takes test at current level
4. Results are processed:
   - If passed (≥70%) and not at highest level: Move to next higher level
   - If failed (<70%) and not at lowest level: Move to next lower level
   - If at highest/lowest level or maximum tests reached: Complete session
5. Session continues until completion criteria are met
6. Final level is saved as student's validated level for the subject

## Configuration

The service can be configured through the `application.yml` file:

```yaml
server:
  port: 8082

spring:
  application:
    name: assessment-service
  datasource:
    url: jdbc:postgresql://localhost:5432/tarl_assessments
    username: postgres
    password: admin
  jpa:
    hibernate:
      ddl-auto: update
    show-sql: true
    properties:
      hibernate:
        dialect: org.hibernate.dialect.PostgreSQLDialect

eureka:
  client:
    service-url:
      defaultZone: http://localhost:8761/eureka/