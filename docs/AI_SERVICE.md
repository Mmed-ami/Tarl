# AI Service Documentation

## Overview

The AI Service is responsible for generating personalized learning paths for students based on their assessments, progress, and learning preferences. It uses machine learning algorithms to recommend content and adapt the learning experience.

## Technologies

- Spring Boot
- PostgreSQL
- JPA/Hibernate
- Spring Validation

## API Endpoints

### Learning Paths

#### Create Learning Path
- **Endpoint**: `POST /api/learning-paths`
- **Description**: Creates a new learning path for a user
- **Request Body**:
  ```json
  {
    "userId": 1,
    "subject": "Mathematics",
    "currentLevel": "BEGINNER",
    "targetLevel": "INTERMEDIATE"
  }
  ```
- **Response**: The created learning path object

#### Get Learning Path by ID
- **Endpoint**: `GET /api/learning-paths/{id}`
- **Description**: Retrieves a learning path by ID
- **Response**: The learning path object

#### Get Learning Paths by User ID
- **Endpoint**: `GET /api/learning-paths/user/{userId}`
- **Description**: Retrieves all learning paths for a user
- **Response**: Array of learning paths

#### Update Learning Path
- **Endpoint**: `PUT /api/learning-paths/{id}`
- **Description**: Updates a learning path
- **Request Body**: Updated learning path fields
- **Response**: The updated learning path object

#### Delete Learning Path
- **Endpoint**: `DELETE /api/learning-paths/{id}`
- **Description**: Deletes a learning path
- **Response**:
  ```json
  {
    "message": "Learning path deleted successfully"
  }
  ```

### Path Steps

#### Add Step to Learning Path
- **Endpoint**: `POST /api/learning-paths/steps`
- **Description**: Adds a step to a learning path
- **Request Body**:
  ```json
  {
    "learningPathId": 1,
    "stepOrder": 1,
    "contentId": 1,
    "contentType": "VIDEO",
    "title": "Introduction to Addition",
    "description": "Learn the basics of addition with visual examples",
    "estimatedDuration": 15,
    "skillLevel": "BEGINNER"
  }
  ```
- **Response**: The created path step object

#### Get Steps by Learning Path ID
- **Endpoint**: `GET /api/learning-paths/{learningPathId}/steps`
- **Description**: Retrieves all steps for a learning path
- **Response**: Array of path steps

#### Update Step
- **Endpoint**: `PUT /api/learning-paths/steps/{id}`
- **Description**: Updates a path step
- **Request Body**: Updated step fields
- **Response**: The updated path step object

#### Delete Step
- **Endpoint**: `DELETE /api/learning-paths/steps/{id}`
- **Description**: Deletes a path step
- **Response**:
  ```json
  {
    "message": "Path step deleted successfully"
  }
  ```

## Database Schema

The AI Service uses a PostgreSQL database with the following tables:

```sql
CREATE TABLE learning_path (
    id BIGSERIAL PRIMARY KEY,
    user_id BIGINT NOT NULL,
    subject VARCHAR(100) NOT NULL,
    current_level VARCHAR(50) NOT NULL,
    target_level VARCHAR(50) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE path_step (
    id BIGSERIAL PRIMARY KEY,
    learning_path_id BIGINT NOT NULL,
    step_order INTEGER NOT NULL,
    content_id BIGINT NOT NULL,
    content_type VARCHAR(50) NOT NULL,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    estimated_duration INTEGER,
    skill_level VARCHAR(50) NOT NULL,
    status VARCHAR(50) DEFAULT 'PENDING',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (learning_path_id) REFERENCES learning_path(id) ON DELETE CASCADE
);
```

## Learning Path Generation

The AI Service generates learning paths based on:

1. **Initial Assessment Results**: Placement tests determine starting level
2. **Progress Tracking**: Ongoing assessments update the learning path
3. **Content Performance**: How well a student performs on specific content types
4. **Learning Preferences**: Student's preferred learning style and pace

## Path Step Status

1. **PENDING**: Step is available but not started
2. **IN_PROGRESS**: Student is currently working on this step
3. **COMPLETED**: Student has finished this step

## Configuration

The service can be configured through the `application.yml` file:

```yaml
server:
  port: 8083

spring:
  application:
    name: ai-service
  datasource:
    url: jdbc:postgresql://localhost:5432/tarl_ai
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