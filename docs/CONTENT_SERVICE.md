# Content Service Documentation

## Overview

The Content Service manages all educational content including videos, PDFs, exercises, and other learning materials. It provides RESTful APIs for content management and delivery.

## Technologies

- Spring Boot
- PostgreSQL
- JPA/Hibernate
- Spring Validation

## API Endpoints

### Content Management

#### Create Content
- **Endpoint**: `POST /api/content`
- **Description**: Creates a new content item
- **Request Body**:
  ```json
  {
    "title": "Introduction to Addition",
    "description": "Learn the basics of addition with visual examples",
    "contentType": "VIDEO",
    "contentUrl": "https://example.com/addition-video.mp4",
    "skillLevel": "BEGINNER",
    "subject": "Mathematics",
    "duration": 15
  }
  ```
- **Response**: The created content object

#### Get Content by ID
- **Endpoint**: `GET /api/content/{id}`
- **Description**: Retrieves a content item by ID
- **Response**: The content object

#### Get All Content
- **Endpoint**: `GET /api/content`
- **Description**: Retrieves all content items
- **Response**: Array of content objects

#### Get Content by Subject
- **Endpoint**: `GET /api/content/subject/{subject}`
- **Description**: Retrieves content items by subject
- **Response**: Array of content objects

#### Get Content by Skill Level
- **Endpoint**: `GET /api/content/skill-level/{skillLevel}`
- **Description**: Retrieves content items by skill level
- **Response**: Array of content objects

#### Update Content
- **Endpoint**: `PUT /api/content/{id}`
- **Description**: Updates a content item
- **Request Body**: Updated content fields
- **Response**: The updated content object

#### Delete Content
- **Endpoint**: `DELETE /api/content/{id}`
- **Description**: Deletes a content item
- **Response**:
  ```json
  {
    "message": "Content deleted successfully"
  }
  ```

## Database Schema

The Content Service uses a PostgreSQL database with the following table:

```sql
CREATE TABLE content (
    id BIGSERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    content_type VARCHAR(50) NOT NULL,
    content_url TEXT NOT NULL,
    skill_level VARCHAR(50) NOT NULL,
    subject VARCHAR(100) NOT NULL,
    thumbnail_url TEXT,
    duration INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
```

## Content Types

1. **VIDEO**: Educational videos
2. **PDF**: PDF documents and worksheets
3. **EXERCISE**: Interactive exercises
4. **QUIZ**: Self-assessment quizzes
5. **ARTICLE**: Reading materials and articles

## Skill Levels

1. **BEGINNER**: Basic level content
2. **INTERMEDIATE**: Intermediate level content
3. **ADVANCED**: Advanced level content

## Subjects

The platform supports various subjects including:
- Mathematics
- Reading
- Science
- Social Studies
- Arabic Language
- French Language
- English Language

## Configuration

The service can be configured through the `application.yml` file:

```yaml
server:
  port: 8084

spring:
  application:
    name: content-service
  datasource:
    url: jdbc:postgresql://localhost:5432/tarl_content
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