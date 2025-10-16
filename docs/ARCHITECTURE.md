# TARL Platform Architecture

## Overview

The TARL Platform is a microservices-based system built with Spring Boot and React. It follows a cloud-native architecture with separate services for different functionalities, all communicating through a central API Gateway.

## System Components

### Frontend
- **Technology**: React with Tailwind CSS
- **Features**: 
  - Responsive user interface
  - Multi-language support (French, English, Arabic)
  - Role-based dashboards
  - Authentication and user management

### Backend Services

#### 1. User Service
- **Technology**: Spring Boot with Spring Security
- **Database**: PostgreSQL (tarl_users)
- **Features**:
  - User registration and authentication
  - JWT token management
  - Role-based access control
  - User profile management

#### 2. Assessment Service
- **Technology**: Spring Boot
- **Database**: PostgreSQL (tarl_assessments)
- **Features**:
  - Assessment creation and management
  - Question bank management
  - Progress tracking
  - Score calculation

#### 3. Content Service
- **Technology**: Spring Boot
- **Database**: PostgreSQL (tarl_content)
- **Features**:
  - Content management (videos, PDFs, exercises)
  - Content categorization by subject and skill level
  - Content delivery and tracking

#### 4. AI Service
- **Technology**: Spring Boot
- **Database**: PostgreSQL (tarl_ai)
- **Features**:
  - Learning path generation
  - AI-driven content recommendations
  - Adaptive learning algorithms

#### 5. Analytics Service
- **Technology**: Spring Boot
- **Database**: PostgreSQL (tarl_analytics)
- **Features**:
  - User progress tracking
  - Class performance analysis
  - Reporting and dashboard data

#### 6. Gateway Service
- **Technology**: Spring Cloud Gateway
- **Features**:
  - API routing
  - Load balancing
  - Security filtering
  - Request/response transformation

### Infrastructure
- **Service Discovery**: Netflix Eureka
- **Database**: PostgreSQL (separate instances per service)
- **Containerization**: Docker
- **Orchestration**: Docker Compose

## Data Flow

1. User accesses frontend application
2. Frontend makes API calls to Gateway Service
3. Gateway routes requests to appropriate backend service
4. Backend service processes request and interacts with database
5. Response is returned through Gateway to Frontend

## Security

- JWT-based authentication
- Role-based access control
- Password encryption with BCrypt
- Input validation and sanitization
- HTTPS enforcement

## Deployment

The platform can be deployed using Docker Compose, which manages all services and their dependencies including PostgreSQL databases.